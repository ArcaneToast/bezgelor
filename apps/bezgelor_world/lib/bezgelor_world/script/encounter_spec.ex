defmodule BezgelorWorld.Script.EncounterSpec do
  @moduledoc """
  The encounter data format: timed ability rotations and health phases written
  as data, in the instance JSON next to the research that backs them, run by
  `BezgelorWorld.Script.Encounter`.

  A `script` block sits on an encounter of the instance data
  (`BezgelorData.Instances`, format `bezgelor.instance.v2`): a world boss's
  (`world-bosses.json`, `instances[].encounters[0].script`) or a dungeon/raid
  encounter's (`<instance>.json`, `encounters[].script`). Every block carries a `label`
  (derived / reference / guess) and a `basis`, like the rest of the research.

      "script": {
        "label": "guess",
        "basis": "why these timings",
        "encounter": {
          "creature_id": 26732,
          "leash_range": 60.0,             // reset when farther than this from the pull spot
          "despawn_on_reset": true,        // a wipe despawns it (world bosses)
          "auto_attack": true,             // or false, or [spell4 ids] replacing its swings
          "stationary": false,             // never chases (casts at range)
          "interrupt_armor": 2,
          "on_aggro": [actions], "on_reset": [actions], "on_death": [actions],
          "abilities": [                   // in every phase unless "phases" lists some
            {"name": "Pulverize", "spell4_id": 64925, "first_ms": 8000, "every_ms": 20000,
             "jitter_ms": 2000, "target": "target", "phases": [1, 2], "label": "guess"}
            // "veteran_spell4_id": the veteran row of a spell that has one
            // (Thunder Cross 38786 normal, 63231 veteran)
          ],
          "phases": [                      // entered when health drops to health_below percent
            {"id": 1, "health_below": 100},
            {"id": 2, "health_below": 75, "on_enter": [{"cast": 83056, "target": "self"}]}
          ],
          "enrage": {"after_ms": 480000, "actions": [{"cast": 12345, "target": "self"}]}
        },
        "world_boss": { "natural_respawn_hours": [24, 48], "arrival_countdown_ms": 120000 }
      }

  Targets: `target` (its current target), `self`, `random_player` (a live
  player within 40 units), `random_other` (one that isn't its target, when
  there is one), `nearest`, `farthest`.

  Dungeon encounters also take (`stormtalons-lair.json` is the example):

    * `"module"` on the `script` block: the module (under
      `BezgelorWorld.Scripts`) that runs the encounter instead of the generic
      runner, for bespoke mechanics; it `use`s `BezgelorWorld.Script.Encounter`
      and gets the parsed spec as its args;
    * `"tuning"`: per difficulty, `health` (maximum health) and `damage_scale`
      (its damage multiplier), applied when it spawns;
    * `"interrupt_armor": -1`: it can't be interrupted (outside the windows
      its module opens).

  The encounter binds every difficulty's creature (`creature_id` normal and
  veteran).

  `creature_id` may be one id or a map by difficulty (`{"normal": 71287,
  "veteran": 71288}`): the script binds to each id.

  An ability with a `hazard` is not cast by the boss itself: the telegraph of
  a spell is placed where its caster stands, and the retail hazards (the
  exploding portals of Evil from the Ether) explode where the player was. So a
  `hazard` creature is spawned on the chosen player's position, casts the
  spell on itself and is despawned `linger_ms` later (the spell's cast time
  plus a little):

      {"name": "Etheric Burst", "spell4_id": 81986, "target": "random_player",
       "hazard": {"creature": 71132, "linger_ms": 3300}, "every_ms": 12000, ...}

  Text (`say`, `yell`) is a string, a text id (the client's own localized text,
  an integer) or a list of either, of which one is picked each time.

  JSON actions (each an object with one verb key):

    * `{"cast": id, "target": t}`
    * `{"say": text}`, `{"yell": text}`, `{"emote": emote_id}`
    * `{"spawn": creature_id, "count": n, "radius": r, "tag": "adds", "attack": true, "faction": f, "level": l}`
      (a spawned creature has no faction of its own: name the Creature2 row's, or it is neutral)
    * `{"despawn": "adds"}` (a tag) or `{"despawn": "self"}`
    * `{"signal": "map", "name": "boss_reset"}` (to the zone's map scripts)
    * `{"flags": {"invulnerable": true, "passive": false, "stationary": true}}`
    * `{"interrupt_armor": n}`, `{"threat_reset": true}`
    * `{"public_event": "advance", "event": id, "objective": id, "amount": 1}`,
      `{"public_event": "complete", "event": id, "result": "success"}`

  `parse_encounter/1` turns a JSON block (string keys) into the spec map the
  runner uses; it also accepts the same shape with atom keys, so an encounter
  can be written as Elixir data.
  """

  require Logger

  @default_leash 60.0
  @random_player_range 40.0

  @doc "The `random_player` search range (units)."
  def random_player_range, do: @random_player_range

  # -- loading -------------------------------------------------------------------------

  @doc """
  World bosses with a `script` block (`world-bosses.json`, the world boss
  entries of `BezgelorData.Instances`, `encounters[0].script`), by slug: the
  boss, where it spawns, its public event, Data Cache and the parsed encounter.
  """
  @spec load_world_bosses() :: %{String.t() => map()}
  def load_world_bosses do
    for %{"encounters" => [%{"script" => %{} = script} = encounter | _]} = boss <-
          BezgelorData.Instances.world_bosses(),
        into: %{} do
      {boss["slug"], world_boss(boss, encounter, script)}
    end
  rescue
    error ->
      Logger.warning("[Script] world boss script blocks invalid: #{Exception.message(error)}")
      %{}
  end

  defp world_boss(boss, encounter, script) do
    lifecycle = Map.get(script, "world_boss", %{})
    location = encounter["location"] || %{}
    [x, y, z] = location["position"]
    objectives = boss["objectives"] || []
    creature_id = encounter_creature(encounter)

    kill = Enum.find(objectives, &(&1["type"] == 0))
    countdown = Enum.find(objectives, &(&1["type"] == 13 and &1["count"] == 1))

    {min_h, max_h} =
      case lifecycle["natural_respawn_hours"] do
        [a, b] -> {a, b}
        _ -> {24, 48}
      end

    spec =
      script
      |> Map.fetch!("encounter")
      |> Map.put_new("creature_id", creature_id)
      |> Map.put_new("name", boss["name"])
      |> parse_encounter()

    %{
      slug: boss["slug"],
      name: boss["name"],
      world_id: boss["world_id"],
      public_event_id: get_in(boss, ["public_event", "public_event_id"]),
      creature_id: creature_id,
      position: {x / 1, y / 1, z / 1},
      yaw: (lifecycle["yaw"] || 0.0) / 1,
      kill_objective_id: kill && kill["objective_id"],
      countdown_objective_id: countdown && countdown["objective_id"],
      arrival_ms: lifecycle["arrival_countdown_ms"] || boss["arrival_countdown_ms"] || 120_000,
      respawn_hours: {min_h, max_h},
      data_cache: boss["data_cache"] && get_in(boss, ["data_cache", "creature_id"]),
      label: script["label"],
      encounter: spec
    }
  end

  @doc """
  `{source, spec}` for every `encounters[].script.encounter` block of the
  instances (not world bosses) in `BezgelorData.Instances`; `source` is
  `"<file>#<encounter id>"`. An encounter with several creature ids (normal
  and veteran) gives one entry per id.
  """
  @spec load_instance_encounters() :: [{String.t(), map()}]
  def load_instance_encounters do
    for %{"kind" => kind} = instance <- BezgelorData.Instances.all(),
        kind != "world_boss",
        %{"script" => %{"encounter" => %{} = enc} = script} = encounter <- List.wrap(instance["encounters"]),
        creature_id <- encounter_creatures(encounter),
        is_integer(creature_id),
        spec =
          enc
          |> Map.put("creature_id", creature_id)
          |> Map.put_new("creature_ids", encounter_creatures(encounter))
          |> Map.put_new("name", encounter["name"])
          |> Map.put_new("module", script["module"])
          |> Map.put_new("encounter_id", encounter["id"]) do
      file = BezgelorData.Instances.source_file(instance["slug"]) || "#{instance["slug"]}.json"
      {"#{file}##{encounter["id"] || encounter["name"]}", parse_encounter(spec)}
    end
  rescue
    error ->
      Logger.warning("[Script] instance encounter scripts not loaded: #{Exception.message(error)}")
      []
  end

  defp encounter_creature(%{"creature_id" => %{"normal" => id}}), do: id
  defp encounter_creature(%{"creature_id" => id}) when is_integer(id), do: id
  defp encounter_creature(_), do: nil

  # Every Creature2 id of an encounter (normal first, then veteran): the same
  # script binds to each.
  defp encounter_creatures(%{"creature_id" => %{} = ids}) do
    ids
    |> Enum.sort_by(fn {difficulty, _} -> if difficulty == "normal", do: 0, else: 1 end)
    |> Enum.map(&elem(&1, 1))
  end

  defp encounter_creatures(encounter), do: List.wrap(encounter_creature(encounter))

  # -- parsing --------------------------------------------------------------------------

  @doc "A spec map from a JSON encounter block (string keys) or Elixir data (atom keys)."
  @spec parse_encounter(map()) :: map()
  def parse_encounter(enc) do
    phases =
      enc
      |> get(:phases, [])
      |> Enum.map(fn p ->
        %{
          id: get(p, :id),
          health_below: get(p, :health_below, 100) / 1,
          on_enter: actions(get(p, :on_enter, []))
        }
      end)
      |> Enum.sort_by(& &1.health_below, :desc)

    phases = if phases == [], do: [%{id: 1, health_below: 100.0, on_enter: []}], else: phases

    %{
      name: get(enc, :name, "Encounter"),
      creature_id: get(enc, :creature_id),
      leash_range: (get(enc, :leash_range, @default_leash) || @default_leash) / 1,
      aggro_range: get(enc, :aggro_range),
      despawn_on_reset: get(enc, :despawn_on_reset, false),
      auto_attack: get(enc, :auto_attack, true),
      stationary: get(enc, :stationary, false),
      interrupt_armor: get(enc, :interrupt_armor),
      on_spawn: actions(get(enc, :on_spawn, [])),
      on_aggro: actions(get(enc, :on_aggro, [])),
      on_reset: actions(get(enc, :on_reset, [])),
      on_death: actions(get(enc, :on_death, [])),
      phases: phases,
      abilities: enc |> get(:abilities, []) |> Enum.with_index() |> Enum.map(&ability/1),
      enrage: enrage(get(enc, :enrage)),
      label: get(enc, :label),
      creature_ids: Enum.uniq(List.wrap(get(enc, :creature_ids, [])) ++ List.wrap(get(enc, :creature_id))),
      encounter_id: get(enc, :encounter_id),
      module: module(get(enc, :module)),
      tuning: tuning(get(enc, :tuning)),
      extra: get(enc, :extra, %{})
    }
  end

  # `script.module`: the module that runs the encounter instead of the generic
  # `Script.Encounter` (a boss with bespoke mechanics), under BezgelorWorld.Scripts.
  defp module(nil), do: nil
  defp module(m) when is_atom(m), do: m
  defp module(name) when is_binary(name), do: Module.concat(BezgelorWorld.Scripts, name)

  # `tuning`: per difficulty ("normal", "veteran"), `health` (maximum health)
  # and `damage_scale` (multiplies its damage).
  defp tuning(nil), do: %{}

  defp tuning(t) do
    Map.new(t, fn {difficulty, v} ->
      {to_string(difficulty), %{health: get(v, :health), damage_scale: get(v, :damage_scale)}}
    end)
  end

  defp ability({a, index}) do
    %{
      index: index,
      name: get(a, :name, "ability #{index}"),
      spell4_id: get(a, :spell4_id),
      veteran_spell4_id: get(a, :veteran_spell4_id),
      first_ms: get(a, :first_ms, get(a, :every_ms, 10_000)),
      every_ms: get(a, :every_ms),
      jitter_ms: get(a, :jitter_ms, 0),
      target: target(get(a, :target, "target")),
      phases: get(a, :phases),
      hazard: hazard(get(a, :hazard)),
      label: get(a, :label)
    }
  end

  defp hazard(nil), do: nil

  defp hazard(h) do
    %{
      creature: get(h, :creature),
      linger_ms: get(h, :linger_ms, 3_000),
      level: get(h, :level),
      faction: get(h, :faction)
    }
  end

  defp enrage(nil), do: nil
  defp enrage(e), do: %{after_ms: get(e, :after_ms), actions: actions(get(e, :actions, []))}

  @doc "JSON actions (see the moduledoc) to action tuples; Elixir tuples pass through."
  def actions(list), do: list |> List.wrap() |> Enum.flat_map(&action/1)

  defp action(tuple) when is_tuple(tuple), do: [tuple]

  defp action(%{} = a) do
    a = Map.new(a, fn {k, v} -> {to_string(k), v} end)

    cond do
      Map.has_key?(a, "cast") -> [{:cast, :self, a["cast"], target(a["target"] || "target")}]
      Map.has_key?(a, "say") -> [{:say, :self, text(a["say"])}]
      Map.has_key?(a, "yell") -> [{:yell, :self, text(a["yell"])}]
      Map.has_key?(a, "emote") -> [{:emote, :self, a["emote"]}]
      Map.has_key?(a, "spawn") -> [spawn_action(a)]
      Map.has_key?(a, "despawn") -> [{:despawn, despawn_target(a["despawn"])}]
      Map.has_key?(a, "signal") -> [{:signal, String.to_atom(a["signal"]), a["name"], Map.get(a, "data", %{})}]
      Map.has_key?(a, "flags") -> [{:set_flags, :self, Map.new(a["flags"], fn {k, v} -> {String.to_atom(k), v} end)}]
      Map.has_key?(a, "interrupt_armor") -> [{:set_interrupt_armor, :self, a["interrupt_armor"]}]
      Map.has_key?(a, "threat_reset") -> [{:threat_reset, :self}]
      Map.has_key?(a, "public_event") -> [public_event_action(a)]
      true -> raise ArgumentError, "unknown encounter action #{inspect(a)}"
    end
  end

  defp text(id) when is_integer(id), do: {:text_id, id}
  defp text(list) when is_list(list), do: Enum.map(list, &text/1)
  defp text(string) when is_binary(string), do: string

  defp spawn_action(a) do
    opts =
      [
        tag: a["tag"],
        count: a["count"] || 1,
        aggro: a["attack"] == true,
        faction: a["faction"],
        level: a["level"]
      ]
      |> Enum.reject(fn {_, v} -> is_nil(v) end)

    {:spawn, a["spawn"], {:around, :self, (a["radius"] || 5.0) / 1}, opts}
  end

  defp despawn_target("self"), do: :self
  defp despawn_target(tag), do: {:spawned, tag}

  defp public_event_action(%{"public_event" => "advance"} = a),
    do: {:public_event, :advance, a["event"], a["objective"], a["amount"] || 1}

  defp public_event_action(%{"public_event" => "complete"} = a),
    do: {:public_event, :complete, a["event"], String.to_atom(a["result"] || "success")}

  defp public_event_action(%{"public_event" => "start"} = a), do: {:public_event, :start, a["event"]}

  defp target(t) when t in [:target, :self, :random_player, :random_other, :nearest, :farthest], do: t
  defp target("random_other"), do: :random_other
  defp target("target"), do: :target
  defp target("self"), do: :self
  defp target("random_player"), do: :random_player
  defp target("nearest"), do: :nearest
  defp target("farthest"), do: :farthest
  defp target(other), do: raise(ArgumentError, "unknown target #{inspect(other)}")

  defp get(map, key, default \\ nil) do
    case Map.fetch(map, key) do
      {:ok, v} -> v
      :error -> Map.get(map, Atom.to_string(key), default)
    end
  end
end
