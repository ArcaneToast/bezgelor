defmodule BezgelorProtocol.ClientOracle.ProgressionPacketsTest do
  @moduledoc """
  Achievement, title and reputation packets, checked against the client's own
  parser (accepted whole, rejected when cut short) and, for the client message,
  against the layout of the decompiled pack function (ClientTitleSet @ 0x14007a610).
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, PacketReader, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ClientTitleSet,
    ServerAchievementList,
    ServerAchievementUpdate,
    ServerPlayerCreate,
    ServerRealmFirstAchievement,
    ServerReputationUpdate,
    ServerTitleSet,
    ServerTitleUpdate,
    ServerTitles
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(opcode, module, packet) do
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(opcode, payload)
    assert {:error, _} = ClientOracle.accepts?(opcode, cut(payload))
    payload
  end

  @done ~U[2026-10-11 12:30:00Z]

  describe "achievements" do
    test "ServerAchievementInit with counters, checklists and a completed one" do
      check(:server_achievement_init, ServerAchievementList, %ServerAchievementList{
        achievements: [
          %{achievement_id: 1724, data0: 1, data1: 0, date_completed: @done},
          %{achievement_id: 3529, data0: 0b1011, data1: 0x8000_0000, date_completed: nil},
          %{achievement_id: 4999, data0: 0xFFFF_FFFF, data1: 0, date_completed: nil}
        ]
      })
    end

    test "ServerAchievementUpdate: progress, completion and deletion" do
      achievements = [
        %{achievement_id: 2127, data0: 7, data1: 0, date_completed: nil},
        %{achievement_id: 3382, data0: 10, data1: 0, date_completed: @done}
      ]

      check(:server_achievement_update, ServerAchievementUpdate, %ServerAchievementUpdate{
        achievements: achievements
      })

      check(:server_achievement_update, ServerAchievementUpdate, %ServerAchievementUpdate{
        deleted: true,
        achievements: tl(achievements)
      })
    end

    test "ServerAchievementUpdate keeps the Deleted flag and the entry fields in order" do
      payload =
        ClientOracle.encode(ServerAchievementUpdate, %ServerAchievementUpdate{
          deleted: true,
          achievements: [%{achievement_id: 321, data0: 5, data1: 6, date_completed: @done}]
        })

      reader = PacketReader.new(payload)
      assert {:ok, 1, reader} = PacketReader.read_bits(reader, 1)
      assert {:ok, 1, reader} = PacketReader.read_bits(reader, 32)
      assert {:ok, 321, reader} = PacketReader.read_bits(reader, 15)
      assert {:ok, 5, reader} = PacketReader.read_bits(reader, 32)
      assert {:ok, 6, reader} = PacketReader.read_bits(reader, 32)
      assert {:ok, filetime, _} = PacketReader.read_bits(reader, 64)
      assert filetime == ServerAchievementList.filetime(@done)
      # 2026-10-11 as a FILETIME (100 ns since 1601): the client shows the date from it
      assert filetime > 134_000_000_000_000_000
    end

    test "ServerRealmFirstAchievement" do
      check(:server_realm_first_achievement, ServerRealmFirstAchievement, %ServerRealmFirstAchievement{
        achievement_id: 5084,
        name: "Tester"
      })

      check(:server_realm_first_achievement, ServerRealmFirstAchievement, %ServerRealmFirstAchievement{
        achievement_id: 5085,
        guild?: true,
        name: String.duplicate("G", 130)
      })
    end
  end

  describe "titles" do
    test "ServerTitleSet" do
      check(:server_title_set, ServerTitleSet, %ServerTitleSet{guid: 0x2000_0001, title: 173})
      check(:server_title_set, ServerTitleSet, %ServerTitleSet{guid: 0x2000_0001, title: 0})
    end

    test "ServerTitleUpdate: gained, already owned, revoked" do
      for packet <- [
            %ServerTitleUpdate{title_id: 80},
            %ServerTitleUpdate{title_id: 80, already_owned: true},
            %ServerTitleUpdate{title_id: 80, revoked: true}
          ] do
        check(:server_title_update, ServerTitleUpdate, packet)
      end
    end

    test "ServerTitles, empty and with timed and revoked titles" do
      assert :ok =
               ClientOracle.accepts?(
                 :server_titles,
                 ClientOracle.encode(ServerTitles, %ServerTitles{})
               )

      check(:server_titles, ServerTitles, %ServerTitles{
        titles: [
          %{title_id: 1, revoked: false, time_remaining: 0},
          %{title_id: 216, revoked: true, time_remaining: 0},
          %{title_id: 400, revoked: false, time_remaining: 86_400}
        ]
      })
    end

    test "ClientTitleSet reads the 14-bit title id the client packs" do
      payload = PacketWriter.new() |> PacketWriter.write_bits(173, 14) |> PacketWriter.to_binary()
      assert {:ok, %ClientTitleSet{title_id: 173}, _} = ClientTitleSet.read(PacketReader.new(payload))

      cleared = PacketWriter.new() |> PacketWriter.write_bits(0, 14) |> PacketWriter.to_binary()
      assert {:ok, %ClientTitleSet{title_id: 0}, _} = ClientTitleSet.read(PacketReader.new(cleared))
      assert {:error, _} = ClientTitleSet.read(PacketReader.new(<<1>>))
    end
  end

  describe "reputation" do
    test "ServerReputationUpdate" do
      check(:server_reputation_update, ServerReputationUpdate, %ServerReputationUpdate{
        faction_id: 260,
        value: 150.0
      })

      check(:server_reputation_update, ServerReputationUpdate, %ServerReputationUpdate{
        faction_id: 1443,
        value: -25.5
      })
    end

    test "ServerPlayerCreate carries the reputation list" do
      character = %{
        class: 1,
        total_xp: 0,
        rest_bonus_xp: 0,
        active_spec: 0,
        faction_id: 167,
        active_costume_index: -1
      }

      packet =
        ServerPlayerCreate.from_character(character, [], %{}, [{260, 150.0}, {927, -20.0}, {1135, 0.0}])

      payload = check(:server_player_create, ServerPlayerCreate, packet)

      # more reputations make a longer packet
      bare = ClientOracle.encode(ServerPlayerCreate, ServerPlayerCreate.from_character(character))
      assert byte_size(payload) > byte_size(bare)
    end
  end
end
