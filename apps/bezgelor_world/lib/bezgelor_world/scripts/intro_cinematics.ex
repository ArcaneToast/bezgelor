defmodule BezgelorWorld.Scripts.IntroCinematic do
  @moduledoc """
  The shape of NexusForever's zone intro map scripts (Northern Wilds, Everstar
  Grove, Crimson Isle, Levian Bay): when a player is added to the map and has
  never had the zone's first quest, its arrival cinematic plays
  (`player.QuestManager.GetQuestState(quest) == null` ->
  `CinematicManager.QueueCinematic`). `use` it with `map:`, `quest:` and
  `cinematic:`.
  """

  defmacro __using__(opts) do
    quote bind_quoted: [opts: opts] do
      use BezgelorWorld.Script, map: Keyword.fetch!(opts, :map)

      @quest Keyword.fetch!(opts, :quest)
      @cinematic Keyword.fetch!(opts, :cinematic)

      @doc "The quest whose absence plays the intro."
      def quest, do: @quest

      @doc "The intro cinematic."
      def cinematic, do: @cinematic

      @impl true
      def on_add_to_map(%{type: :player, guid: guid}, ctx) do
        if quest_state(ctx, guid, @quest) == nil, do: [{:cinematic, guid, @cinematic}], else: :ok
      end

      def on_add_to_map(_entity, _ctx), do: :ok
    end
  end
end

defmodule BezgelorWorld.Scripts.NorthernWildsMapScript do
  @moduledoc """
  Northern Wilds (world 426; NF `NorthernWildsMapScript`): the arrival
  cinematic for an Exile who hasn't had "Reporting for Duty" (3480). NF's TODO
  (OnEnterZone for the empowered tower) stays open.
  """
  use BezgelorWorld.Scripts.IntroCinematic,
    map: 426,
    quest: 3480,
    cinematic: BezgelorWorld.Cinematic.NorthernWildsOnCreate
end

defmodule BezgelorWorld.Scripts.EverstarGroveMapScript do
  @moduledoc "Everstar Grove (world 990; NF `EverstarGroveMapScript`): the arrival cinematic without \"Nature's Uprising\" (6296)."
  use BezgelorWorld.Scripts.IntroCinematic,
    map: 990,
    quest: 6296,
    cinematic: BezgelorWorld.Cinematic.EverstarGroveOnCreate
end

defmodule BezgelorWorld.Scripts.CrimsonIsleMapScript do
  @moduledoc """
  Crimson Isle (world 870; NF `CrimsonIsleMapScript`): the arrival cinematic
  without "Mind the Mines, Scrap the Scrab" (5593). NF's TODO (OnEnterZone for
  the Crash Site objective, zone 1611) stays open.
  """
  use BezgelorWorld.Scripts.IntroCinematic,
    map: 870,
    quest: 5593,
    cinematic: BezgelorWorld.Cinematic.CrimsonIsleOnCreate
end

defmodule BezgelorWorld.Scripts.LevianBayMapScript do
  @moduledoc "Levian Bay (world 1387; NF `LevianBayMapScript`): the arrival cinematic without \"Lighting the Way\" (6780)."
  use BezgelorWorld.Scripts.IntroCinematic,
    map: 1387,
    quest: 6780,
    cinematic: BezgelorWorld.Cinematic.LevianBayOnCreate
end

defmodule BezgelorWorld.Scripts.TutorialMapScript do
  @moduledoc """
  The New Player Experience (world 3460; NF `TutorialMapScript`): the arkship
  awakening cinematic plays every time a player is added to the map, as in NF.
  """
  use BezgelorWorld.Script, map: 3460, kind: :instanced_map

  @impl true
  def on_add_to_map(%{type: :player, guid: guid}, _ctx),
    do: [{:cinematic, guid, BezgelorWorld.Cinematic.NoviceTutorialOnEnter}]

  def on_add_to_map(_entity, _ctx), do: :ok
end
