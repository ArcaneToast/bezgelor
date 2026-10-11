defmodule BezgelorDb.PetCustomisations do
  @moduledoc """
  Pet flair and customisation (NexusForever `PetCustomisationManager` models):
  the PetFlair ids a character has unlocked, and each pet's name and the four
  flair slots it wears (`type` 0 ScanBot, 1 GroundMount, 2 HoverBoard; `object_id`
  the scanbot profile, mount or board). Flair ids are packed 16 bits to a slot in
  `flair_id_mask`; `pack/1` and `unpack/1` convert.
  """

  import Bitwise
  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{CharacterPetCustomisation, CharacterPetFlair}

  @slots 4

  @doc "Flair slots per pet."
  def slots, do: @slots

  @doc "The PetFlair ids a character has unlocked, ascending."
  @spec flairs(integer()) :: [integer()]
  def flairs(character_id) do
    CharacterPetFlair
    |> where([f], f.character_id == ^character_id)
    |> order_by([f], f.pet_flair_id)
    |> select([f], f.pet_flair_id)
    |> Repo.all()
  end

  @doc "Unlock a flair. `:already` when the character had it."
  @spec unlock_flair(integer(), integer()) :: :ok | :already
  def unlock_flair(character_id, pet_flair_id) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    {count, _} =
      Repo.insert_all(
        CharacterPetFlair,
        [%{character_id: character_id, pet_flair_id: pet_flair_id, inserted_at: now}],
        on_conflict: :nothing,
        conflict_target: [:character_id, :pet_flair_id]
      )

    if count == 1, do: :ok, else: :already
  end

  @doc "Take a flair away (admin)."
  @spec remove_flair(integer(), integer()) :: non_neg_integer()
  def remove_flair(character_id, pet_flair_id) do
    {n, _} =
      CharacterPetFlair
      |> where([f], f.character_id == ^character_id and f.pet_flair_id == ^pet_flair_id)
      |> Repo.delete_all()

    n
  end

  @doc "All customisations of a character: `%{type, object_id, name, flairs: [id, id, id, id]}`."
  @spec customisations(integer()) :: [map()]
  def customisations(character_id) do
    CharacterPetCustomisation
    |> where([c], c.character_id == ^character_id)
    |> order_by([c], [c.type, c.object_id])
    |> Repo.all()
    |> Enum.map(&to_map/1)
  end

  @doc "One customisation, or nil."
  @spec customisation(integer(), integer(), integer()) :: map() | nil
  def customisation(character_id, type, object_id) do
    case Repo.get_by(CharacterPetCustomisation, character_id: character_id, type: type, object_id: object_id) do
      nil -> nil
      row -> to_map(row)
    end
  end

  @doc "Set a pet's name (creates the customisation)."
  @spec rename(integer(), integer(), integer(), String.t()) :: map()
  def rename(character_id, type, object_id, name) do
    upsert(character_id, type, object_id, name: name)
  end

  @doc "Put a flair (0: none) in a flair slot (creates the customisation)."
  @spec set_flair(integer(), integer(), integer(), non_neg_integer(), non_neg_integer()) :: map()
  def set_flair(character_id, type, object_id, slot, flair_id) when slot in 0..3//1 do
    current = customisation(character_id, type, object_id)
    flairs = if current, do: current.flairs, else: List.duplicate(0, @slots)
    upsert(character_id, type, object_id, flairs: List.replace_at(flairs, slot, flair_id))
  end

  @doc "Remove a pet's customisation (admin)."
  @spec delete_customisation(integer(), integer(), integer()) :: non_neg_integer()
  def delete_customisation(character_id, type, object_id) do
    {n, _} =
      CharacterPetCustomisation
      |> where([c], c.character_id == ^character_id and c.type == ^type and c.object_id == ^object_id)
      |> Repo.delete_all()

    n
  end

  @doc "Four flair ids into the stored mask (16 bits each, slot 0 lowest)."
  @spec pack([non_neg_integer()]) :: non_neg_integer()
  def pack(flairs) do
    flairs
    |> Enum.with_index()
    |> Enum.reduce(0, fn {id, i}, acc -> acc ||| id <<< (16 * i) end)
  end

  @doc "The stored mask into four flair ids."
  @spec unpack(non_neg_integer()) :: [non_neg_integer()]
  def unpack(mask), do: for(i <- 0..(@slots - 1), do: mask >>> (16 * i) &&& 0xFFFF)

  defp upsert(character_id, type, object_id, changes) do
    current = customisation(character_id, type, object_id)
    name = Keyword.get(changes, :name, if(current, do: current.name, else: ""))
    flairs = Keyword.get(changes, :flairs, if(current, do: current.flairs, else: List.duplicate(0, @slots)))
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    Repo.insert_all(
      CharacterPetCustomisation,
      [
        %{
          character_id: character_id,
          type: type,
          object_id: object_id,
          name: name,
          flair_id_mask: pack(flairs),
          inserted_at: now,
          updated_at: now
        }
      ],
      on_conflict: {:replace, [:name, :flair_id_mask, :updated_at]},
      conflict_target: [:character_id, :type, :object_id]
    )

    customisation(character_id, type, object_id)
  end

  defp to_map(%CharacterPetCustomisation{} = row) do
    %{type: row.type, object_id: row.object_id, name: row.name, flairs: unpack(row.flair_id_mask)}
  end
end
