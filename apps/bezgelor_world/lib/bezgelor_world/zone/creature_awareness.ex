defmodule BezgelorWorld.Zone.CreatureAwareness do
  @moduledoc """
  The awareness eye: a creature that would aggro on a player notices one that comes near before it
  attacks (combat audit #41, issue #101; retail patch notes 09/29/2015: "aggro players that hang out in
  his aware radius for too long").

  ## Settings: TEMPORARY, open to change

  All under `config :bezgelor_world, :creature_awareness`:

    * `red_lead_ms` - 1500 (ms): the eye is red when the growing aggro zone is this close to reaching the player, else
      blue. A guess.
    * `stance_delay_ms` - 300 (ms after the eye is cast): the stance, the turn and the aware sound, so that they are
      seen with the eye and not before it. A guess: raise it if the creature still moves first.
    * the ranges, how fast the aggro zone grows, and what the levels and stealth change: listed in
      `BezgelorWorld.Zone.NoticeCone`.

  To change some, put one line in `config/dev.exs` (a local server) with only those that differ, and restart the server:

      config :bezgelor_world, :creature_awareness, front_range: 10.0, grow_ms: 5_000

  Which kinds of creature are humanoids is a list, `@humanoids` in `NoticeCone`, with how to change it beside it.

  Which creatures wait hidden, and so show no eye, is set below too: `@burrowed` (a list) and `@cloaked_sets`.

  Not settings, and TEMPORARY as well: `@refresh_ms` and `@grace_ms` below, the colour chosen by time left, no eye on
  scripted creatures (`eligible?/1`), and ServerUnitAware sent as the eye appears (`CreatureCombat.aware_cue/2`).

  ## What it does

  A creature that is not fighting and has no script becomes **aware** of the nearest player it would fight
  (`CreatureCombat.aware_scan_target/5`: hostile, in the player's level range, not stealthed, every other aggro
  rule but the distance) in its notice range, 20 m on any side:

    * ServerUnitAware to its viewers (its aware sound and OnAware action set), its combat stance
      (StandState Stand, weapons out: the attack-idle pose); it stops if it patrols or wanders, and turns to
      face the player. TEMPORARY: a tester's wish (2026-12-29), not a retail source. It walks on when unaware again.
      Sent `stance_delay_ms/0` after the eye, so that they are seen together;
    * its aggro zone grows (`NoticeCone`: at rest 12 m in front of a humanoid and 6.5 m behind it, 12 m all round any other
      creature; to the whole notice range in 2 to 3 s, in 1 s for one 3 or more levels above the player). It attacks the
      player the zone reaches: one already in it at once, eye or no eye;
    * the eye over its head: Spell4 29658 "Generic (Blue) VFX to display Awareness" while the zone is far from
      reaching the player, 53531 "Generic (Red) VFX to display Awareness" when it is `red_lead_ms/0` or less from it
      (about to aggro). Both are 7 s Fluff auras, but the client plays the eye once a cast, for about 2.2 s (seen
      in the client, 2026-12-29), so the server casts the current one again every `refresh_ms/0`. TEMPORARY: the
      client's own chooser, 41368 "Generic - Choose Color of Awareness Eye", proxies one or the other by a
      prerequisite (type 222) we have not decoded, so the server picks the colour. One eye at a time: as the colour
      changes the old one is taken off in the same look, before the new one is cast.

  A creature that waits **hidden**, burrowed (`burrowed?/1`) or cloaked (`cloaked?/1`), does all of this but shows no eye,
  which would give it away. TEMPORARY: for the burrowed a tester's account of retail (2026-12-29), for the cloaked our
  extension of it.

  A creature looks once a second, so each of these falls on the next look, up to a second late.

  With no player left in the notice range the aggro zone shrinks to its rest, half as fast again as it grew, so one who comes back
  soon is caught sooner. After `grace_ms/0` the eye goes, ServerUnitUnaware
  is sent (its OnUnaware action set: some burrow or sleep again) and the stance is put back. Entering combat any other way (a
  hit) also takes the eye off (`Zone.Creatures`) and ends the growth: the eye is a warning before a fight, never shown
  in one.

  Designed (docs/design/designed-values.md, Combat: creatures): the colour by time is from a player's
  recollection of retail (blue: passing by; red: about to aggro), the ranges and the growth from a tester's
  demonstration (2026-12-29); the numbers are ours. None is from a capture, and
  the client holds none (openstar client specification, spec/rules/threat-and-aggro.md 2.1).
  """

  alias BezgelorData.{RestCycles, Store}
  alias BezgelorWorld.Zone.{CreatureCombat, NoticeCone}

  @blue_eye 29_658
  @red_eye 53_531
  # TEMPORARY: a guess, no retail number.
  @red_lead_ms 1_500
  # TEMPORARY: the eye's animation lasts about 2.2 s in the client; with longer between casts the eye blinks.
  @refresh_ms 2_000
  # TEMPORARY: a guess, so that a player at the edge of the notice range does not make the eye flicker.
  @grace_ms 1_500
  # TEMPORARY: a guess. The server sent the stance and the eye in the same millisecond, and in the client the creature
  # moved before the eye was to be seen (a tester, 2026-12-29): the effect takes a moment to appear.
  @stance_delay_ms 300
  # A creature looks once a second, give or take a few ms: one that looks a little early acts then, not a second late.
  @early_ms 250

  # TEMPORARY, open to change: the creatures that wait burrowed by their action set in the client (Creature2Action of their
  # Creature2ActionSet: the idle visual holds a dug-in pose, and another brings them up). To add one, add its Creature2 id.
  # Those that only burst up once, as they spawn, are not burrowed when a player comes. The dug-in resting creatures
  # (Shoveljaws, Whimthorns) are told by their pose, below.
  @burrowed %{
    # Set 553: burrowed when idle and unaware, stands up OnAware.
    24_167 => "Grove Rootbrute (Deradune)",
    24_168 => "Grove Strangler (Deradune)",
    # Set 945: "on birth - start burrowed".
    37_858 => "Windfall Gronyx (Auroria)",
    # Set 2383: dug in when idle, comes up as it enters combat.
    45_933 => "Elderoot Brute (Everstar Grove)"
  }
  # TEMPORARY, open to change: the client action sets (Creature2.creature2ActionSetId) whose creatures wait cloaked. Set 1626
  # "NPC Stealth" puts a stealth shimmer on them as they spawn, takes it off as a fight begins and puts it back after
  # (ICI and Black Hoods agents, mostly in Whitevale).
  @cloaked_sets [1626]
  # StandState 7 with Emotes 80: Default_Cast_Burrow_Loop.
  @dug_in {7, 80}

  @type vec3 :: {float(), float(), float()}
  @type cast :: {non_neg_integer(), map()}

  @doc "Ms before its aggro zone reaches the player from which a creature's eye is red."
  @spec red_lead_ms() :: non_neg_integer()
  def red_lead_ms, do: setting(:red_lead_ms, @red_lead_ms)

  @doc """
  The share (0 to 1) by which the creature's aggro zone has grown at `now`. Worked out from the time since it last began
  to grow or shrink, so a creature nobody is near costs nothing.
  """
  @spec grown(map(), integer()) :: float()
  def grown(%{grown: %{share: share, at: at, ms: ms, up?: up?}}, now) do
    moved = max(now - at, 0) / ms
    if up?, do: min(share + moved, 1.0), else: max(share - moved, 0.0)
  end

  def grown(_c, _now), do: 0.0

  @doc "Ms between casts of the same eye (the client shows a cast for about 2.2 s)."
  @spec refresh_ms() :: non_neg_integer()
  def refresh_ms, do: @refresh_ms

  @doc "Ms between the eye's cast and the stance and the turn that go with it."
  @spec stance_delay_ms() :: non_neg_integer()
  def stance_delay_ms, do: setting(:stance_delay_ms, @stance_delay_ms)

  @doc "Ms with no player in the notice range before the creature is unaware again."
  @spec grace_ms() :: non_neg_integer()
  def grace_ms, do: @grace_ms

  @doc "The eye spells: `{blue, red}`."
  @spec eyes() :: {non_neg_integer(), non_neg_integer()}
  def eyes, do: {@blue_eye, @red_eye}

  @doc "Is the creature aware of anyone (between `tick/4`s)?"
  @spec aware?(map()) :: boolean()
  def aware?(c), do: Map.has_key?(c, :aware)

  @doc "The creatures that wait burrowed by the client's action sets: Creature2 id => name."
  @spec burrowed() :: %{non_neg_integer() => String.t()}
  def burrowed, do: @burrowed

  @doc """
  Does the creature wait burrowed: one of `burrowed/0`, or one that rests dug in (`BezgelorData.RestCycles`) and lies so
  now? A Shoveljaw that is up on its walk is not.
  """
  @spec burrowed?(map()) :: boolean()
  def burrowed?(%{entity: %{creature_id: id}} = c) do
    is_map_key(@burrowed, id) or (Map.get(c, :pose) == @dug_in and RestCycles.get(id) != nil)
  end

  @doc "Does the creature wait cloaked, under the stealth shimmer of its client action set?"
  @spec cloaked?(map()) :: boolean()
  def cloaked?(%{entity: %{creature_id: id}}) when is_integer(id) do
    case Store.get_creature_full(id) do
      {:ok, %{creature2ActionSetId: set}} -> set in @cloaked_sets
      _ -> false
    end
  end

  def cloaked?(_c), do: false

  @doc "The eye aura the creature shows, or nil (none, or it was hidden as it took notice)."
  @spec eye(map()) :: non_neg_integer() | nil
  def eye(%{aware: %{eye: eye}}), do: eye
  def eye(_c), do: nil

  @doc """
  Is `aura` an eye the creature no longer shows? An eye's cast lands a moment after `tick/4` asks for it: a fight that
  began in between has already taken the eye off (`drop/2`), and the eye is a warning before a fight, never shown in one.
  """
  @spec late_eye?(map(), map()) :: boolean()
  def late_eye?(c, %{spell4_id: spell4_id}) when spell4_id in [@blue_eye, @red_eye], do: eye(c) != spell4_id
  def late_eye?(_c, _aura), do: false

  @doc """
  One idle look of a creature. Returns the creature, the player to aggro on now (one its aggro zone has reached) or nil, the
  eye casts for the zone to run, and the eye auras to take off it.
  """
  @spec tick(map(), CreatureCombat.players(), vec3(), integer()) ::
          {map(), non_neg_integer() | nil, [cast()], [non_neg_integer()]}
  def tick(c, players, position, now) do
    # What it will have grown by a moment from now: a look that comes a little early acts then, not a second late.
    grown = if match?(%{grown: %{up?: true}}, c), do: grown(c, now + @early_ms), else: grown(c, now)

    {seen, c} =
      if eligible?(c),
        do: CreatureCombat.aware_scan_target(c, players, position, grown, now),
        else: {nil, c}

    step(c, Map.get(c, :aware), seen, now)
  end

  @doc """
  The creature that became aware at `since` shows it: the aware cue, a stop if it patrols or wanders, its combat stance
  and the turn to the player. Sent `stance_delay_ms/0` after the eye was cast. Nothing if it has lost interest or is
  fighting by now. It walks on when it is unaware again (`CreatureCombat.stand_still/2`).
  """
  @spec take_notice(map(), integer(), integer()) :: map()
  def take_notice(%{aware: %{since: since, target: target}} = c, since, now) do
    c = CreatureCombat.stand_still(c, now)
    CreatureCombat.aware_cue(c, target)
    CreatureCombat.combat_stance(c, true)
    face_if_still(c, target)
    c
  end

  def take_notice(c, _since, _now), do: c

  @doc """
  The creature is no longer aware (it left the idle states, or its player went): its eye and the stance
  it took go. Returns it and the eye aura to take off, if any, in a list. `stance?` false, for one that
  enters combat, leaves the stance (combat sets its own) and puts its aggro zone back to rest.
  """
  @spec drop(map(), boolean()) :: {map(), [non_neg_integer()]}
  def drop(c, stance? \\ true)

  def drop(%{aware: %{eye: eye}} = c, stance?) do
    if stance? do
      CreatureCombat.unaware_cue(c)
      CreatureCombat.combat_stance(c, false)
      CreatureCombat.face_ahead(c)
    end

    c = if stance?, do: c, else: Map.delete(c, :grown)
    {Map.delete(c, :aware), List.wrap(eye)}
  end

  def drop(c, stance?), do: {if(stance?, do: c, else: Map.delete(c, :grown)), []}

  @doc "Does the creature notice players as `NoticeCone` says, with the eye? One that does not attacks from its whole aggro reach."
  @spec eligible?(map()) :: boolean()
  # A creature with a script is its script's business (bosses, scenes); so is one that is not idle, and a staged
  # fighter sparring with its partner (Zone.Sparring). TEMPORARY: a script could want the eye; none asks for it yet.
  def eligible?(c),
    do: not Map.has_key?(c, :script_flags) and not Map.has_key?(c, :spar_partner) and match?(%{ai: %{state: s}} when s in [:idle, :patrol, :wandering], c)

  # Nobody, not aware: nothing, but that a zone that has shrunk to its rest is forgotten.
  defp step(c, nil, nil, now) do
    if Map.has_key?(c, :grown) and grown(c, now) == 0.0,
      do: {Map.delete(c, :grown), nil, [], []},
      else: {c, nil, [], []}
  end

  # Nobody left in its notice range: the zone shrinks; unaware once the grace is over.
  defp step(c, %{seen_at: seen_at}, nil, now) do
    c = shrink(c, now)

    if now - seen_at >= grace_ms() do
      {c, eyes} = drop(c)
      {c, nil, [], eyes}
    else
      {c, nil, [], []}
    end
  end

  # In its aggro zone: a fight at once, eye or no eye.
  defp step(c, _aware, {target, :aggro}, _now) do
    {c, eyes} = drop(c, false)
    {c, target, [], eyes}
  end

  # Someone comes into its notice range: aware.
  defp step(c, nil, {target, {:notice, share, ms}}, now) do
    # The zone hands it back to `take_notice/3` after this look's casts, so never before the eye.
    Process.send_after(self(), {:creature_notices, guid(c), now}, stance_delay_ms())

    c = grow(c, ms, now)
    eye = if burrowed?(c) or cloaked?(c), do: nil, else: colour(c, share, ms, now)
    casts = if eye, do: [eye_cast(c, eye)], else: []
    {Map.put(c, :aware, %{target: target, since: now, seen_at: now, eye: eye, cast_at: now}), nil, casts, []}
  end

  # Still someone there: the eye turns red when the zone is near them, blue again for one who has moved away, else it is
  # kept up. One eye at a time: the zone takes the old one off before it runs the cast of the new one. One that was
  # hidden as it took notice shows none until it is unaware again.
  defp step(c, %{} = aware, {target, {:notice, share, ms}}, now) do
    if target != aware.target, do: face_if_still(c, target)
    aware = %{aware | target: target, seen_at: now}
    c = grow(c, ms, now)
    eye = if aware.eye, do: colour(c, share, ms, now)

    cond do
      eye != aware.eye ->
        {Map.put(c, :aware, %{aware | eye: eye, cast_at: now}), nil, [eye_cast(c, eye)], [aware.eye]}

      eye != nil and due?(now - aware.cast_at, refresh_ms()) ->
        {Map.put(c, :aware, %{aware | cast_at: now}), nil, [eye_cast(c, eye)], []}

      true ->
        {Map.put(c, :aware, aware), nil, [], []}
    end
  end

  # The zone grows (or shrinks) from where it is now. `ms` for its whole growth, as the player's level has it.
  defp grow(%{grown: %{up?: true, ms: ms}} = c, ms, _now), do: c
  defp grow(c, ms, now), do: Map.put(c, :grown, %{share: grown(c, now), at: now, ms: ms, up?: true})

  defp shrink(%{grown: %{up?: true, ms: ms}} = c, now),
    do: Map.put(c, :grown, %{share: grown(c, now), at: now, ms: ms / NoticeCone.shrink_rate(), up?: false})

  defp shrink(c, _now), do: c

  defp colour(c, share, ms, now), do: if((share - grown(c, now)) * ms <= red_lead_ms(), do: @red_eye, else: @blue_eye)

  defp guid(%{entity: %{guid: guid}}), do: guid

  defp due?(elapsed, after_ms), do: elapsed + @early_ms >= after_ms

  defp eye_cast(c, spell4_id),
    do: {c.entity.guid, %{spell4_id: spell4_id, target_id: c.entity.guid, user_initiated: false}}

  # It turns to look at the player, unless it still walks (the moment before `take_notice/3` stops it).
  defp face_if_still(c, target) do
    if CreatureCombat.standing?(c), do: CreatureCombat.face(c, target)
    :ok
  end

  # Tuning for a client test (`config :bezgelor_world, :creature_awareness, red_lead_ms: 2_000`).
  # The ranges' and the growth's settings are in `NoticeCone`.
  defp setting(key, default),
    do: :bezgelor_world |> Application.get_env(:creature_awareness, []) |> Keyword.get(key, default)
end
