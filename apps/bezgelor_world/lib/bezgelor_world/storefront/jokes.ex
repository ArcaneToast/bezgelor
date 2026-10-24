defmodule BezgelorWorld.Storefront.Jokes do
  @moduledoc """
  The joke "Play to Win" section of the store, for the **testing server only**
  (docs/design/designed-values.md, "Joke store (testing only)").

  A top-level category of offers whose names, flavour text and prices are jokes. Each is a
  normal offer: bought through `BezgelorWorld.Storefront.purchase/2`, priced by
  `Storefront.Pricing.joke/1` (staff can override it on the portal like any other offer), and it
  grants one real, harmless AccountItem that the existing grant path already handles (a dye bag,
  a title, a toy, tokens). The flavour text ends with "Includes: <the real thing>.", so nobody is
  misled about what they get. Nothing here adds a game effect.

  The client takes the names as literal strings (`ServerStoreCategories` and `ServerStoreOffers`
  write them as wide strings; the store window shows them as sent), so these names need no client
  text.

  ## The switch

      config :bezgelor_world, :storefront_jokes, true    # STOREFRONT_JOKES=1; default false

  The section exists only when the switch is on **and** the node is not production: the
  instance label `production` (`BezgelorCore.Realm.label/0`), or no label in a release build
  (a release without `INSTANCE_NAME` is production, docs/design/instances.md). There the switch
  is refused with one warning and the section stays off.

  ## Ids

  Offer (and offer group) ids `900_001..900_999` are reserved for jokes; the real offers carry
  their AccountItem id, at most 32,767 (the wire's 15-bit AccountItem field). The category is
  900 (a purchase sends its category in 14 bits, so it must stay below 16,384).
  """

  alias BezgelorCore.Realm
  alias BezgelorData.Store
  alias BezgelorWorld.Storefront.{Catalog, Pricing}

  require Logger

  @category_id 900
  @ids 900_001..900_999

  # {offer id, Pricing key, name, flavour text, the AccountItem it grants}
  @offers [
    {900_001, :unfair_advantage, "Unfair Advantage",
     "An advantage so unfair it is mostly a colour. Over absolutely nobody.", 212},
    {900_002, :never_die, "Never Die",
     "Immortality, legally distinct. You will still die, but people will talk about it.", 178},
    {900_003, :raid_as_one, "Raid as One",
     "Why wait for nineteen friends? Throw snowballs at the ones you no longer need.", 2785},
    {900_004, :pay_to_skip, "Pay to Skip",
     "Skip the boring parts. Of this description. Also skip being called what you are called.",
     31},
    {900_005, :bigger_numbers, "Bigger Numbers",
     "Every number on your screen, but bigger. Numbers not included. Bigness not guaranteed.",
     903},
    {900_006, :loot_magnet, "Loot Magnet",
     "Attracts loot, lint and the attention of every Lopp in the zone.", 433},
    {900_007, :instant_gratification, "Instant Gratification",
     "Gratification, delivered at the speed of a postal Lopp with a limp.", 2186},
    {900_008, :whale_pass, "Whale Pass",
     "For our most valued, most aquatic customers. Comes with a title that says it all.", 875},
    {900_009, :win_button, "Win Button",
     "Press to win. Button sold separately. Winning sold never.", 2818},
    {900_010, :cooldown_remover, "Cooldown Remover",
     "Removes the cooldown on walking to the bank. For three whole minutes.", 207},
    {900_011, :premium_oxygen, "Premium Oxygen",
     "Breathe like a champion. Each breath billed separately.", 249},
    {900_012, :skill_issue_fix, "Skill Issue Fix",
     "Fixes skill issues. Results range from none to none at all.", 432}
  ]

  @warned {__MODULE__, :warned}

  @doc "The reserved range of joke offer ids."
  @spec ids() :: Range.t()
  def ids, do: @ids

  @doc "The joke category's id."
  @spec category_id() :: pos_integer()
  def category_id, do: @category_id

  @doc """
  Is the joke section on? The switch (`config :bezgelor_world, :storefront_jokes`) and an
  instance that is not production. A switch refused on production logs one warning.
  """
  @spec enabled?() :: boolean()
  def enabled?, do: switch_on?() and allowed_here?()

  @doc "At boot: one line saying the joke section is on, or the warning that it was refused."
  @spec announce() :: :ok
  def announce do
    if switch_on?() and allowed_here?(),
      do: Logger.info("[Store] the joke \"Play to Win\" section is on (storefront_jokes)")

    :ok
  end

  defp switch_on?,
    do: Application.get_env(:bezgelor_world, :storefront_jokes, false) in [true, "true", "1"]

  defp allowed_here? do
    env = Application.get_env(:bezgelor_world, :config_env, :prod)

    if allowed_instance?(env, Realm.label()) do
      true
    else
      warn_once()
      false
    end
  end

  @doc """
  May this instance show jokes (or run the tester coin grant)? Not production: the label
  `production`, or no label in a release build. A development or test node without a label may.
  """
  @spec allowed_instance?(atom(), String.t() | nil) :: boolean()
  def allowed_instance?(_env, "production"), do: false
  def allowed_instance?(:prod, nil), do: false
  def allowed_instance?(_env, _label), do: true

  @doc "May this node run the testing-only tools (`allowed_instance?/2` for this node)?"
  @spec testing_instance?() :: boolean()
  def testing_instance?,
    do: allowed_instance?(Application.get_env(:bezgelor_world, :config_env, :prod), Realm.label())

  defp warn_once do
    unless :persistent_term.get(@warned, false) do
      :persistent_term.put(@warned, true)

      Logger.warning(
        "[Store] storefront_jokes is on, but this is a production instance (#{Realm.label() || "no label"}): " <>
          "the joke store stays off"
      )
    end
  end

  @doc "The joke category, at position `index` among the top-level categories."
  @spec category(pos_integer()) :: map()
  def category(index) do
    %{
      id: @category_id,
      parent_id: 0,
      name: "Play to Win",
      description:
        "Ludicrously priced shortcuts to greatness. A joke of the testing server: none of it is real power.",
      index: index
    }
  end

  @doc """
  The joke offers, in the catalog's offer shape (`Storefront.Catalog.offer()`) with kind `:joke`
  and a `:variant_description` (the purchase window's text). An offer whose AccountItem the
  loaded tables don't have is left out.
  """
  @spec offers() :: [map()]
  def offers do
    for {id, key, name, flavour, grant} <- @offers,
        {:ok, entry} <- [Store.get_account_item(grant)],
        real = Catalog.grant_name(entry),
        real != "" do
      premium = Pricing.joke(key)
      description = "#{flavour} Includes: #{real}."

      %{
        id: id,
        account_item_id: grant,
        name: name,
        description: description,
        variant_description: description,
        kind: :joke,
        category_id: @category_id,
        quality: nil,
        premium_price: premium,
        alternative_price: Pricing.joke_alternative(premium),
        display_info_id: 0,
        display_flags: 0,
        items: [%{account_item_id: grant, amount: 1}]
      }
    end
  end

  @doc "One joke offer by id, or nil."
  @spec offer(integer()) :: map() | nil
  def offer(id) when is_integer(id) and id >= @ids.first and id <= @ids.last,
    do: Enum.find(offers(), &(&1.id == id))

  def offer(_id), do: nil
end
