defmodule BezgelorCore.HotLoadTest do
  # Loads and purges modules and reads the VM's persistent_term table: not async.
  use ExUnit.Case, async: false

  alias BezgelorCore.HotLoad

  @moduletag :no_client_data
  @moduletag :tmp_dir

  setup do
    previous = Code.get_compiler_option(:ignore_module_conflict)
    Code.put_compiler_option(:ignore_module_conflict, true)
    on_exit(fn -> Code.put_compiler_option(:ignore_module_conflict, previous) end)
    :ok
  end

  # Compile `source` (defining `module`) to a binary without leaving it loaded.
  defp compile(module, source) do
    [{^module, binary}] = Code.compile_string(source)
    unload(module)
    binary
  end

  defp unload(module) do
    :code.purge(module)
    :code.delete(module)
    :code.purge(module)
  end

  defp write_beam(dir, module, binary) do
    path = Path.join(dir, "#{module}.beam")
    File.write!(path, binary)
    path
  end

  defp load_binary(module, path, binary) do
    {:module, ^module} = :code.load_binary(module, String.to_charlist(path), binary)
  end

  defp unique(name),
    do: Module.concat([__MODULE__, "#{name}#{System.unique_integer([:positive])}"])

  defp counter_source(module, step) do
    """
    defmodule #{inspect(module)} do
      use GenServer
      def start_link(n), do: GenServer.start_link(__MODULE__, n)
      def bump(pid), do: GenServer.call(pid, :bump)
      def init(n), do: {:ok, n}
      def handle_call(:bump, _from, n), do: {:reply, n + #{step}, n + #{step}}
    end
    """
  end

  test "a changed module is loaded and a running GenServer keeps its state on the new code",
       %{tmp_dir: dir} do
    mod = unique("Counter")
    v1 = compile(mod, counter_source(mod, 1))
    v2 = compile(mod, counter_source(mod, 100))
    load_binary(mod, write_beam(dir, mod, v1), v1)

    {:ok, pid} = mod.start_link(0)
    assert mod.bump(pid) == 1

    path = write_beam(Path.join(dir, "new") |> tap(&File.mkdir_p!/1), mod, v2)
    assert {:ok, report} = HotLoad.apply([{mod, path}])
    assert report.loaded == [mod]
    assert report.added == []
    assert report.blocked == [] and report.errors == []

    # Same process, same state, new handle_call.
    assert mod.bump(pid) == 101
    assert :code.which(mod) == String.to_charlist(path)
    GenServer.stop(pid)
    unload(mod)
  end

  test "a module whose code did not change is left alone", %{tmp_dir: dir} do
    mod = unique("Same")
    v1 = compile(mod, "defmodule #{inspect(mod)} do\n def a, do: 1\nend")
    path = write_beam(dir, mod, v1)
    load_binary(mod, path, v1)

    assert {:ok, %{loaded: [], unchanged: [^mod]}} = HotLoad.apply([{mod, path}])
    refute :erlang.check_old_code(mod)
    unload(mod)
  end

  test "a module that was not loaded is loaded and reported as new", %{tmp_dir: dir} do
    mod = unique("Fresh")
    v1 = compile(mod, "defmodule #{inspect(mod)} do\n def a, do: :fresh\nend")
    path = write_beam(dir, mod, v1)

    assert {:ok, %{loaded: [^mod], added: [^mod]}} = HotLoad.apply([{mod, path}])
    assert mod.a() == :fresh
    unload(mod)
  end

  test "a process still in the old version blocks the next load; force kills it",
       %{tmp_dir: dir} do
    mod = unique("Looper")

    source = fn tag ->
      """
      defmodule #{inspect(mod)} do
        def tag, do: #{inspect(tag)}
        # A local receive loop: stays in the version it started in.
        def loop do
          receive do
            :stop -> :ok
          end
        end
      end
      """
    end

    v1 = compile(mod, source.(:v1))
    v2 = compile(mod, source.(:v2))
    v3 = compile(mod, source.(:v3))
    load_binary(mod, write_beam(dir, mod, v1), v1)
    pid = spawn(fn -> mod.loop() end)

    # v2: v1 becomes old, the looping process keeps running it.
    assert {:ok, %{loaded: [^mod], lingering: [{^mod, 1}]}} =
             HotLoad.apply([
               {mod, write_beam(Path.join(dir, "2") |> tap(&File.mkdir_p!/1), mod, v2)}
             ])

    assert mod.tag() == :v2

    # v3 would need v1 purged, which would kill the process: refused, nothing loaded.
    v3_path = write_beam(Path.join(dir, "3") |> tap(&File.mkdir_p!/1), mod, v3)

    assert {:error, %{blocked: [{^mod, [^pid]}], loaded: []}} =
             HotLoad.apply([{mod, v3_path}], purge_wait_ms: 50)

    assert mod.tag() == :v2
    assert Process.alive?(pid)

    # force: the process is killed and v3 loads.
    ref = Process.monitor(pid)

    assert {:ok, %{loaded: [^mod]}} =
             HotLoad.apply([{mod, v3_path}], purge_wait_ms: 0, force: true)

    assert_receive {:DOWN, ^ref, :process, ^pid, :killed}
    assert mod.tag() == :v3
    unload(mod)
  end

  test "the wait lets a process leave the old version before the purge", %{tmp_dir: dir} do
    mod = unique("Leaver")

    source = fn tag ->
      """
      defmodule #{inspect(mod)} do
        def tag, do: #{inspect(tag)}
        def loop do
          receive do
            :stop -> :ok
          end
        end
      end
      """
    end

    [v1, v2, v3] = Enum.map([:v1, :v2, :v3], &compile(mod, source.(&1)))
    load_binary(mod, write_beam(dir, mod, v1), v1)
    pid = spawn(fn -> mod.loop() end)

    {:ok, _} =
      HotLoad.apply([{mod, write_beam(Path.join(dir, "2") |> tap(&File.mkdir_p!/1), mod, v2)}])

    # The process leaves the old code while the loader waits.
    Process.send_after(pid, :stop, 100)
    v3_path = write_beam(Path.join(dir, "3") |> tap(&File.mkdir_p!/1), mod, v3)
    assert {:ok, %{loaded: [^mod]}} = HotLoad.apply([{mod, v3_path}], purge_wait_ms: 2_000)
    assert mod.tag() == :v3
    unload(mod)
  end

  test "lazy persistent_term caches of a loaded module are cleared, boot-time ones kept",
       %{tmp_dir: dir} do
    lazy = unique("LazyCache")
    eager = unique("EagerCache")

    lazy_source = fn n ->
      """
      defmodule #{inspect(lazy)} do
        def value do
          case :persistent_term.get({__MODULE__, :v}, nil) do
            nil -> v = #{n}; :persistent_term.put({__MODULE__, :v}, v); v
            v -> v
          end
        end
      end
      """
    end

    eager_source = fn n ->
      """
      defmodule #{inspect(eager)} do
        def load, do: :persistent_term.put({__MODULE__, :v}, #{n})
        def value, do: :persistent_term.get({__MODULE__, :v})
      end
      """
    end

    [l1, l2] = Enum.map([1, 2], &compile(lazy, lazy_source.(&1)))
    [e1, e2] = Enum.map([1, 2], &compile(eager, eager_source.(&1)))
    load_binary(lazy, write_beam(dir, lazy, l1), l1)
    load_binary(eager, write_beam(dir, eager, e1), e1)
    eager.load()
    assert lazy.value() == 1

    new_dir = Path.join(dir, "new") |> tap(&File.mkdir_p!/1)

    assert {:ok, report} =
             HotLoad.apply([
               {lazy, write_beam(new_dir, lazy, l2)},
               {eager, write_beam(new_dir, eager, e2)}
             ])

    assert report.caches_reset == [lazy]
    # The lazy cache is computed again by the new code; the boot-time one is still there.
    assert lazy.value() == 2
    assert eager.value() == 1

    :persistent_term.erase({lazy, :v})
    :persistent_term.erase({eager, :v})
    unload(lazy)
    unload(eager)
  end

  test "a file that cannot be read stops the whole load", %{tmp_dir: dir} do
    good = unique("Good")
    bin = compile(good, "defmodule #{inspect(good)} do\n def a, do: 1\nend")
    good_path = write_beam(dir, good, bin)

    assert {:error, %{errors: [{Missing, _}], loaded: []}} =
             HotLoad.apply([{good, good_path}, {Missing, Path.join(dir, "missing.beam")}])

    refute :code.is_loaded(good)

    # A file that holds another module than the one named.
    assert {:error, %{errors: [{Other, {:beam_holds, ^good}}]}} =
             HotLoad.apply([{Other, good_path}])
  end

  test "changed_in/1 lists the beams of a directory that differ from the loaded code",
       %{tmp_dir: dir} do
    same = unique("Same")
    changed = unique("Changed")
    fresh = unique("Fresh")
    s1 = compile(same, "defmodule #{inspect(same)} do\n def a, do: 1\nend")
    c1 = compile(changed, "defmodule #{inspect(changed)} do\n def a, do: 1\nend")
    c2 = compile(changed, "defmodule #{inspect(changed)} do\n def a, do: 2\nend")
    f1 = compile(fresh, "defmodule #{inspect(fresh)} do\n def a, do: 1\nend")

    load_binary(same, write_beam(dir, same, s1), s1)
    load_binary(changed, write_beam(dir, changed, c1), c1)

    new_dir = Path.join(dir, "new") |> tap(&File.mkdir_p!/1)
    write_beam(new_dir, same, s1)
    changed_path = write_beam(new_dir, changed, c2)
    fresh_path = write_beam(new_dir, fresh, f1)

    assert HotLoad.changed_in([new_dir]) ==
             Enum.sort([{changed, changed_path}, {fresh, fresh_path}])

    unload(same)
    unload(changed)
  end

  test "format/1 summarises a report" do
    text =
      HotLoad.format(%{
        loaded: [A, B],
        added: [B],
        unchanged: [C],
        caches_reset: [],
        blocked: [],
        errors: [],
        lingering: []
      })

    assert text =~ "loaded: A, B"
    assert text =~ "new: B"
    assert text =~ "unchanged: 1 module(s)"
  end
end
