# Costume packets (NexusForever layouts, bit-packed with no alignment; widths
# from the client's own pack and unpack functions, see
# docs/community/protocol/families/costumes.md and
# test/client_oracle/appearance_packets_test.exs). The Lua side is the Costumes
# addon (CostumesLib, Costume); see docs/research/2026-10-11-appearance.md.

defmodule BezgelorProtocol.Packets.World.ServerCostume do
  @moduledoc """
  ServerCostume (0x00D8): one saved costume, sent after it is saved. The same
  structure is an entry of ServerCostumeList. Layout (514 bits): `index` u32,
  `visibility_mask` u32 (bit n set: costume slot n is shown), `type` 2 bits
  (0 personal, 1 mannequin), seven Item2 ids (u32 each, in the order Chest, Legs,
  Head, Shoulder, Feet, Hands, Weapon) and seven packed dye values (u32 each).

  A costume is `%{index, visibility_mask, items: %{slot => %{item2_id, dye_data}}}`
  (`BezgelorDb.Costumes`).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct costume: nil, type: 0

  @impl true
  def opcode, do: :server_costume

  @impl true
  def write(%__MODULE__{costume: costume, type: type}, writer),
    do: {:ok, write_costume(writer, costume, type)}

  @doc false
  def write_costume(writer, costume, type \\ 0) do
    items = for slot <- 0..6, do: Map.get(costume.items, slot, %{})

    writer =
      writer
      |> PacketWriter.write_bits(costume.index, 32)
      |> PacketWriter.write_bits(costume.visibility_mask, 32)
      |> PacketWriter.write_bits(type, 2)

    writer = Enum.reduce(items, writer, &PacketWriter.write_bits(&2, Map.get(&1, :item2_id, 0), 32))
    Enum.reduce(items, writer, &PacketWriter.write_bits(&2, Map.get(&1, :dye_data, 0), 32))
  end
end

defmodule BezgelorProtocol.Packets.World.ServerCostumeList do
  @moduledoc "ServerCostumeList (0x00D9): the character's saved costumes (count u32, then the ServerCostume structure of each), at world entry."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerCostume

  defstruct costumes: []

  @impl true
  def opcode, do: :server_costume_list

  @impl true
  def write(%__MODULE__{costumes: costumes}, writer) do
    writer = PacketWriter.write_bits(writer, length(costumes), 32)
    {:ok, Enum.reduce(costumes, writer, &ServerCostume.write_costume(&2, &1))}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerCostumeSaveResult do
  @moduledoc """
  ServerCostumeSaveResult (0x0257): the answer to ClientCostumeSave. `index` u32,
  `type` 2 bits, `result` 4 bits (CostumeSaveResult: 0 Saved, 1 InvalidCostumeIndex,
  2 CostumeIndexNotUnlocked, 3 InvalidMannequinIndex, 4 UnknownMannequinError,
  5 ItemNotUnlocked, 6 InvalidItem, 7 UnusableItem, 8 InvalidDye, 9 DyeNotUnlocked,
  10 NotEnoughTokens, 11 InsufficientFunds, 12 UnknownError, 13 Saving).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @results %{
    saved: 0,
    invalid_costume_index: 1,
    costume_index_not_unlocked: 2,
    invalid_mannequin_index: 3,
    unknown_mannequin_error: 4,
    item_not_unlocked: 5,
    invalid_item: 6,
    unusable_item: 7,
    invalid_dye: 8,
    dye_not_unlocked: 9,
    not_enough_tokens: 10,
    insufficient_funds: 11,
    unknown_error: 12,
    saving: 13
  }

  defstruct index: 0, type: 0, result: :saved

  @impl true
  def opcode, do: :server_costume_save_result

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.index, 32)
     |> PacketWriter.write_bits(p.type, 2)
     |> PacketWriter.write_bits(value(p.result), 4)}
  end

  @doc "The wire value of a result atom (or an integer, unchanged)."
  def value(result) when is_atom(result), do: Map.fetch!(@results, result)
  def value(result) when is_integer(result), do: result
end

defmodule BezgelorProtocol.Packets.World.ServerCostumeItemUnlock do
  @moduledoc """
  ServerCostumeItemUnlock (0x0259): the answer to unlocking or forgetting a
  costume item. `item2_id` 18 bits, `result` u32 (CostumeUnlockResult: 0 UnlockSuccess,
  1 AlreadyKnown, 2 OutOfSpace, 3 UnknownFailure, 4 ForgetItemSuccess,
  5 ForgetItemFailed, 6 FailedPrerequisites, 7 InsufficientCredits, 8 ItemInUse,
  9 ItemNotKnown, 10 UnlockRequested, 11 ForgetRequested, 12 InvalidItem). The
  client fires CostumeUnlockResult for the unlock results and CostumeForgetResult
  for the forget ones.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @results %{
    unlock_success: 0,
    already_known: 1,
    out_of_space: 2,
    unknown_failure: 3,
    forget_item_success: 4,
    forget_item_failed: 5,
    failed_prerequisites: 6,
    insufficient_credits: 7,
    item_in_use: 8,
    item_not_known: 9,
    unlock_requested: 10,
    forget_requested: 11,
    invalid_item: 12
  }

  defstruct item2_id: 0, result: :unlock_success

  @impl true
  def opcode, do: :server_costume_item_unlock

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.item2_id, 18)
     |> PacketWriter.write_bits(value(p.result), 32)}
  end

  @doc "The wire value of a result atom (or an integer, unchanged)."
  def value(result) when is_atom(result), do: Map.fetch!(@results, result)
  def value(result) when is_integer(result), do: result
end

defmodule BezgelorProtocol.Packets.World.ServerCostumeItemUnlockMultiple do
  @moduledoc "ServerCostumeItemUnlockMultiple (0x0258): a CostumeUnlockResult for several items at once (result u32, count u32, Item2 ids u32 each)."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerCostumeItemUnlock

  defstruct result: :unlock_success, item2_ids: []

  @impl true
  def opcode, do: :server_costume_item_unlock_multiple

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(ServerCostumeItemUnlock.value(p.result), 32)
      |> PacketWriter.write_bits(length(p.item2_ids), 32)

    {:ok, Enum.reduce(p.item2_ids, writer, &PacketWriter.write_bits(&2, &1, 32))}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerCostumeItemList do
  @moduledoc "ServerCostumeItemList (0x025A): the Item2 ids the account has unlocked for its wardrobe (count u32, ids u32 each), at world entry."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct item2_ids: []

  @impl true
  def opcode, do: :server_costume_item_list

  @impl true
  def write(%__MODULE__{item2_ids: ids}, writer) do
    writer = PacketWriter.write_bits(writer, length(ids), 32)
    {:ok, Enum.reduce(ids, writer, &PacketWriter.write_bits(&2, &1, 32))}
  end
end

defmodule BezgelorProtocol.Packets.World.ClientCostume do
  @moduledoc """
  Readers for the client's costume messages (its pack functions;
  `docs/community/protocol/families/costumes.md`; bit-packed, no byte alignment).
  `read(opcode, payload)` returns `{:ok, map}`.

  | Opcode | Message | Fields |
  |---|---|---|
  | 0x0255 | ClientCostumeSave | index u32, type 2 bits, mannequin decor id u64, 7 parts (Item2 id 18 bits, three DyeColorRamp ids u32), visibility mask u32, use service token 1 bit |
  | 0x0256 | ClientCostumeSet | index u32 (signed: -1 takes the costume off) |
  | 0x038B | ClientCostumeItemForget | Item2 id 18 bits |
  | 0x090F | ClientCostumeItemUnlock | ItemLocation (location 9 bits, bag index u32) |
  """

  alias BezgelorProtocol.PacketReader

  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, payload), do: do_read(opcode, PacketReader.new(payload))

  defp do_read(:client_costume_save, r) do
    with {:ok, index, r} <- PacketReader.read_bits(r, 32),
         {:ok, type, r} <- PacketReader.read_bits(r, 2),
         {:ok, decor_id, r} <- PacketReader.read_bits(r, 64),
         {:ok, parts, r} <- read_parts(r, 7, []),
         {:ok, mask, r} <- PacketReader.read_bits(r, 32),
         {:ok, token, _r} <- PacketReader.read_bits(r, 1) do
      {:ok,
       %{
         index: signed32(index),
         type: type,
         mannequin_decor_id: decor_id,
         parts: parts,
         visibility_mask: mask,
         use_service_token: token == 1
       }}
    end
  end

  defp do_read(:client_costume_set, r) do
    with {:ok, index, _r} <- PacketReader.read_bits(r, 32), do: {:ok, %{index: signed32(index)}}
  end

  defp do_read(:client_costume_item_forget, r) do
    with {:ok, item2_id, _r} <- PacketReader.read_bits(r, 18), do: {:ok, %{item2_id: item2_id}}
  end

  defp do_read(:client_costume_item_unlock, r) do
    with {:ok, location, r} <- PacketReader.read_bits(r, 9),
         {:ok, bag_index, _r} <- PacketReader.read_bits(r, 32),
         do: {:ok, %{location: location, bag_index: bag_index}}
  end

  defp do_read(opcode, _r), do: {:error, {:unknown_costume_message, opcode}}

  defp read_parts(r, 0, acc), do: {:ok, Enum.reverse(acc), r}

  defp read_parts(r, n, acc) do
    with {:ok, item2_id, r} <- PacketReader.read_bits(r, 18),
         {:ok, d0, r} <- PacketReader.read_bits(r, 32),
         {:ok, d1, r} <- PacketReader.read_bits(r, 32),
         {:ok, d2, r} <- PacketReader.read_bits(r, 32) do
      read_parts(r, n - 1, [%{item2_id: item2_id, dye_ramp_ids: [d0, d1, d2]} | acc])
    end
  end

  defp signed32(v) when v >= 0x8000_0000, do: v - 0x1_0000_0000
  defp signed32(v), do: v
end
