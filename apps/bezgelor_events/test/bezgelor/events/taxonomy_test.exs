defmodule Bezgelor.Events.TaxonomyTest do
  use ExUnit.Case, async: true

  alias Bezgelor.Events.Taxonomy

  test "every entry is well formed" do
    for e <- Taxonomy.all() do
      assert Regex.match?(~r/^[a-z_]+\.[a-z0-9_]+$/, e.type), "bad type #{e.type}"
      assert e.category in Taxonomy.categories()
      assert e.tier in [:event, :rollup, :debug]
      assert e.visibility in [:player, :admin]
      assert is_binary(e.doc) and e.doc != ""
      assert [:bezgelor, feature, event] = e.telemetry
      assert "#{feature}.#{event}" == e.type
      if e.tier == :rollup do
        assert %{kind: k, scopes: [_ | _], fields: f} = e.rollup
        assert k in [:counter, :gauge] and is_list(f)
      end
    end
  end

  test "covers the design's tier-1 classification" do
    categories = Taxonomy.all() |> Enum.filter(&(&1.tier == :event)) |> Enum.map(& &1.category) |> Enum.uniq()
    assert Enum.sort(categories) == Enum.sort(Taxonomy.categories())

    for type <- ~w(session.login session.logout session.world_entered session.zone_changed session.teleported
                   instance.entered character.created character.deleted character.level_up quest.accepted
                   quest.completed quest.abandoned achievement.completed title.granted reputation.changed
                   path.mission_completed combat.kill combat.death combat.resurrected duel.started duel.finished
                   encounter.phase currency.changed item.acquired item.removed friend.added group.joined mail.sent
                   chat.message social.mute public_event.finished challenge.completed loot.roll mount.unlocked
                   pet.summoned costume.saved dye.unlocked server.started zone.started script.error alert.raised
                   packet.unhandled admin.action) do
      assert Taxonomy.by_type(type), "missing #{type}"
    end
  end

  test "combat casts and damage are rollups, not tier-1 rows" do
    for type <- ~w(combat.cast combat.damage_dealt combat.damage_taken combat.healing) do
      assert Taxonomy.by_type(type).tier == :rollup
    end
  end

  test "staff-only types are hidden from the player view" do
    player = Taxonomy.player_types()
    refute "admin.action" in player
    refute "alert.raised" in player
    refute "social.mute" in player
    refute "session.login_failed" in player
    assert "quest.completed" in player
    assert "mail.sent" in player
  end

  test "subjects map to <subject>_id attributes" do
    assert %{subject: "quest", subject_key: :quest_id} = Taxonomy.fetch(:quest_completed)
    assert %{subject: nil, subject_key: nil} = Taxonomy.fetch(:session_login)
  end

  test "every literal emit in the umbrella names a taxonomy entry" do
    root = Path.expand("../../../..", __DIR__)

    unknown =
      for file <- Path.wildcard(Path.join(root, "apps/*/lib/**/*.ex")),
          [_, name] <- Regex.scan(~r/Events\.emit\(\s*:([a-z_0-9]+)/, File.read!(file)),
          Taxonomy.fetch(String.to_atom(name)) == nil,
          do: {Path.relative_to(file, root), name}

    assert unknown == []
  end
end
