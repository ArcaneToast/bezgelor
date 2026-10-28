defmodule BezgelorWorld.HotDeployTest do
  # Loads modules, changes code paths and the cached build: not async.
  use ExUnit.Case, async: false

  alias BezgelorWorld.BugReport
  alias BezgelorWorld.HotDeploy
  alias BezgelorWorld.ReleaseInfo

  @moduletag :no_client_data
  @moduletag :tmp_dir

  @app :bezgelor_hotdeploy_fixture
  @commit "4549587737c72840885ccdfaea8102f1b1082682"

  setup do
    previous = Code.get_compiler_option(:ignore_module_conflict)
    Code.put_compiler_option(:ignore_module_conflict, true)

    on_exit(fn ->
      Code.put_compiler_option(:ignore_module_conflict, previous)
      BezgelorCore.Build.reset()
      ReleaseInfo.reset()
      :persistent_term.erase({BugReport.Context, :commit})
      :persistent_term.erase({BugReport.Deploy, :boot_at})
    end)

    :ok
  end

  defp compile(module, value) do
    [{^module, binary}] =
      Code.compile_string(
        "defmodule #{inspect(module)} do\n def value, do: #{inspect(value)}\nend"
      )

    unload(module)
    binary
  end

  defp unload(module) do
    :code.purge(module)
    :code.delete(module)
    :code.purge(module)
  end

  # A release root with one bezgelor_* application holding `module` and, optionally, a
  # release_info.json naming `commit`.
  defp release_root(dir, name, module, binary, commit) do
    root = Path.join(dir, name)
    ebin = Path.join([root, "lib", "#{@app}-0.1.0", "ebin"])
    File.mkdir_p!(ebin)
    File.write!(Path.join(ebin, "#{module}.beam"), binary)

    if commit do
      File.mkdir_p!(Path.join([root, "releases", "0.1.0"]))

      File.write!(
        Path.join([root, "releases", "0.1.0", "release_info.json"]),
        Jason.encode!(%{version: "0.1.0", commit: commit, commits: [commit]})
      )
    end

    {root, ebin}
  end

  test "release/2 loads a newer release's changed modules, moves the code path and records its commit; the older root undoes it",
       %{tmp_dir: dir} do
    mod = Module.concat(__MODULE__, "Fixture#{System.unique_integer([:positive])}")
    {old_root, old_ebin} = release_root(dir, "old", mod, compile(mod, :old), nil)
    {new_root, new_ebin} = release_root(dir, "new", mod, compile(mod, :new), @commit)

    true = :code.add_patha(String.to_charlist(old_ebin))

    on_exit(fn ->
      :code.del_path(@app)
      unload(mod)
    end)

    {:module, ^mod} = :code.load_file(mod)
    assert mod.value() == :old
    before = BugReport.Deploy.boot_at()

    assert {:ok, report} = HotDeploy.release(new_root)
    assert report.loaded == [mod]
    assert mod.value() == :new
    assert :code.lib_dir(@app) == String.to_charlist(Path.dirname(new_ebin))

    # The build the health report, the release record and the retest queue name.
    assert BezgelorCore.Build.id() == "4549587737"
    assert ReleaseInfo.commit() == @commit
    assert BugReport.Context.server_commit() == "4549587737"
    assert DateTime.compare(BugReport.Deploy.boot_at(), before) == :gt

    # Rollback: the older release's code and path again.
    assert {:ok, %{loaded: [^mod]}} = HotDeploy.release(old_root)
    assert mod.value() == :old
    assert :code.lib_dir(@app) == String.to_charlist(Path.dirname(old_ebin))
    # The older release records no commit: the id says so, it does not keep the newer one's.
    assert BezgelorCore.Build.id() == "unknown"
    assert ReleaseInfo.get() == nil
  end

  test "release/2 into a release whose release_info.json is unreadable records unknown, not the previous build",
       %{tmp_dir: dir} do
    mod = Module.concat(__MODULE__, "Bad#{System.unique_integer([:positive])}")
    {_old_root, old_ebin} = release_root(dir, "old", mod, compile(mod, :old), @commit)
    {new_root, new_ebin} = release_root(dir, "new", mod, compile(mod, :new), @commit)
    File.write!(Path.join([new_root, "releases", "0.1.0", "release_info.json"]), "{broken")

    true = :code.add_patha(String.to_charlist(old_ebin))

    on_exit(fn ->
      :code.del_path(@app)
      unload(mod)
    end)

    {:module, ^mod} = :code.load_file(mod)
    assert {:ok, %{loaded: [^mod]}} = HotDeploy.release(new_root)
    assert mod.value() == :new
    assert :code.lib_dir(@app) == String.to_charlist(Path.dirname(new_ebin))
    assert BezgelorCore.Build.id() == "unknown"
    assert ReleaseInfo.get() == nil
  end

  test "release/2 with nothing changed loads nothing", %{tmp_dir: dir} do
    mod = Module.concat(__MODULE__, "Same#{System.unique_integer([:positive])}")
    bin = compile(mod, :same)
    {_root, ebin} = release_root(dir, "old", mod, bin, nil)
    {new_root, _} = release_root(dir, "new", mod, bin, @commit)
    true = :code.add_patha(String.to_charlist(ebin))

    on_exit(fn ->
      :code.del_path(@app)
      unload(mod)
    end)

    {:module, ^mod} = :code.load_file(mod)
    assert {:ok, %{loaded: []}} = HotDeploy.release(new_root)
  end

  test "dev/2 loads the modules rebuilt on disk and records the commit", %{tmp_dir: dir} do
    mod = Module.concat(__MODULE__, "Dev#{System.unique_integer([:positive])}")
    ebin = Path.join([dir, "dev", "#{@app}-0.1.0", "ebin"])
    File.mkdir_p!(ebin)
    beam = Path.join(ebin, "#{mod}.beam")
    [before, after_compile] = [compile(mod, :before), compile(mod, :after)]
    File.write!(beam, before)
    true = :code.add_patha(String.to_charlist(ebin))

    on_exit(fn ->
      :code.del_path(@app)
      unload(mod)
    end)

    {:module, ^mod} = :code.load_file(mod)

    # What `mix compile` does under a running server: the .beam is rewritten in place.
    File.write!(beam, after_compile)
    assert :code.module_status(mod) == :modified

    assert {:ok, report} = HotDeploy.dev(@commit)
    assert mod in report.loaded
    assert mod.value() == :after
    assert BezgelorCore.Build.id() == "4549587737"
    assert BugReport.Context.server_commit() == "4549587737"
  end

  test "dev/2 with nothing to load still records the commit (a docs-only change)" do
    assert {:ok, %{loaded: [], errors: [], blocked: []}} = HotDeploy.dev(@commit, modules: [])
    assert BezgelorCore.Build.id() == "4549587737"
  end

  test "dev/2 loads a module again while the previous hot load's old version is idle",
       %{tmp_dir: dir} do
    mod = Module.concat(__MODULE__, "Twice#{System.unique_integer([:positive])}")
    ebin = Path.join([dir, "twice", "#{@app}-0.1.0", "ebin"])
    File.mkdir_p!(ebin)
    beam = Path.join(ebin, "#{mod}.beam")
    [v1, v2, v3] = [compile(mod, 1), compile(mod, 2), compile(mod, 3)]
    File.write!(beam, v1)
    true = :code.add_patha(String.to_charlist(ebin))

    on_exit(fn ->
      :code.del_path(@app)
      unload(mod)
    end)

    {:module, ^mod} = :code.load_file(mod)

    File.write!(beam, v2)
    assert {:ok, %{loaded: [^mod]}} = HotDeploy.dev(@commit, modules: [mod])
    assert mod.value() == 2

    # v1 is the old version now; loading v3 needs it purged first.
    assert :erlang.check_old_code(mod)
    File.write!(beam, v3)
    assert {:ok, %{loaded: [^mod], blocked: []}} = HotDeploy.dev(@commit, modules: [mod])
    assert mod.value() == 3
  end

  test "rpc_dev/2 raises when the load fails, so the calling command exits with an error" do
    # A module that cannot be found on the code path stops the load.
    assert_raise RuntimeError, ~r/hot load failed/, fn ->
      ExUnit.CaptureIO.capture_io(fn ->
        HotDeploy.rpc(BezgelorCore.HotLoad.apply([NoSuchModuleForHotDeploy]))
      end)
    end
  end
end
