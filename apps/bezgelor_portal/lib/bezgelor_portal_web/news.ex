defmodule BezgelorPortalWeb.News do
  @moduledoc """
  The news posts shown on `/news` and, newest three, on the home page.

  One list, so the two pages cannot disagree. Add a post at the top (newest
  first); a paragraph is a list of text parts, with `{:code, text}` for
  inline code and `{:link, path, text}` for a link.
  """

  @posts [
    %{
      id: "levels-16-to-30",
      date: ~D[2026-11-10],
      category: "Development",
      tone: :orange,
      title: "Levels 16 to 30 now play end to end",
      paragraphs: [
        [
          "Automated test characters have now levelled from 15 to 30 for all six classes in both factions: twelve of twelve lanes reached levels 20, 25 and 30. They take the quests a player would and fight in the gear the game gives them."
        ],
        [
          "The class abilities and AMPs for levels 16 to 30 are built and tested, and seven instances play through with a group of five characters over the wire, with their level gates tested: Stormtalon's Lair, Infestation, Ruins of Kel Voreth, War of the Wilds, Evil from the Ether, Rage Logic and the Siege of Tempest Refuge."
        ],
        [
          "The Instance testing page lists what each instance's tests cover and what is left."
        ]
      ],
      link: {"/community/docs/instance-testing", "Read the Instance testing page →"}
    },
    %{
      id: "every-route-reaches-level-15",
      date: ~D[2026-10-27],
      category: "Development",
      tone: :orange,
      title: "Every class and faction now reaches level 15",
      paragraphs: [
        [
          "Automated test characters have now played all six classes through both the Exile and the Dominion starting routes to level 15: twelve routes, and a confirming run for each. They take the quests a player would, fight with the gear the game gives them, and are held to the same rules, so a pass means the route can be played, not that it is easy."
        ],
        [
          "Release 1.0 is not called yet. The Testing status page lists what has and has not been tested, platform by platform, and what is left."
        ]
      ],
      link: {"/community/docs/testing-status", "Read the Testing status page →"}
    },
    %{
      id: "quests-you-could-not-finish",
      date: ~D[2026-10-27],
      category: "Fixes",
      tone: :magenta,
      title: "Quests you could not finish, and combat fixes",
      paragraphs: [
        [
          "These now work: They're Back! and The New Plague, Learning to Shop, Unlikely Heroes (the Roll Call Sheet now counts each recruit), the Augmentation Chamber step of Making Contact, the fight with Pyrius Octavian in The Face of Justice for Dominion players, and the transport portals of the Fragment Zero and Steady Traveler expeditions."
        ],
        [
          "In combat, a cone attack such as a Stalker's Shred now hits an enemy standing against you, creatures strike only players who can be seen, and ground-targeted spells and missiles land where and when they should. The game also tells you why a quest cannot be accepted or handed in, and ",
          {:code, "/c why quest"},
          " explains a quest step by step."
        ]
      ],
      link: {"/community/docs/engineering-notes", "Engineering notes, with dated results →"}
    },
    %{
      id: "fixes-without-restarts",
      date: ~D[2026-10-27],
      category: "Announcement",
      tone: :cyan,
      title: "Fixes without kicking you out of the game",
      paragraphs: [
        [
          "Most fixes now reach a running server while everyone stays connected: the server loads the changed code in place, and players keep their characters, zones and creatures exactly as they were. A change that touches game data, the database, settings or the structure of the running server still needs a short restart, and we say which is which."
        ]
      ],
      link: {"/community/docs/why-elixir", "How it works, in Why Elixir & OTP →"}
    },
    %{
      id: "four-adventures-and-world-bosses",
      date: ~D[2026-10-13],
      category: "Content",
      tone: :magenta,
      title: "Four adventures and nine world bosses",
      paragraphs: [
        [
          "Crimelords of Whitevale, the Hycrest Insurrection, the Malgrave Trail and the Siege of Tempest Refuge are now playable, with their votes, branches, bosses and medals. Eight world bosses (Metal Maw, Metal Maw Prime, Scorchwing, Dreamspore, Gargantua, Grendelus, King Honeygrave and Mechathorn) have their documented mechanics, alongside Kraggar."
        ],
        [
          "Where no source survives, timings and numbers are our best estimate and are labelled as such. If you remember how a fight went, we would love to hear from you."
        ]
      ],
      link: {"/community/docs/instance-testing", "Every instance and boss, and how complete it is →"}
    },
    %{
      id: "the-workshop",
      date: ~D[2026-10-13],
      category: "Announcement",
      tone: :cyan,
      title: "The Workshop: how Bezgelor is built and tested",
      paragraphs: [
        [
          "The new Workshop section shows what we know, what we guessed, and how we check it. The fidelity map rates every system and zone on one scale, from playable to checked against retail evidence, and says what each needs next. The WildStar delta lists every place we differ from the original game, and the test reports are published in full."
        ]
      ],
      link: {"/community/docs/fidelity-map", "Read the fidelity map →"}
    },
    %{
      id: "where-things-stand",
      date: ~D[2026-10-13],
      category: "Development",
      tone: :orange,
      title: "Where things stand",
      paragraphs: [
        [
          "Automated test characters of all six classes play the Exile route through Algoroc and Celestion towards level 15, and that is the part of the game we have tested most. Dungeons from Stormtalon's Lair to Ultimate Protogames, the Genetic Archives and Datascape raids, expeditions, battlegrounds and the Slaughterdome arena are built to the levels shown in the Workshop."
        ],
        [
          "Not yet tested: the Dominion starting areas, zones beyond level 15, and class abilities from level 16 to 50. Vendor stock and drop tables are still largely our own design. Found something wrong in game? Type ",
          {:code, "/c bug"},
          " in chat to report it (",
          {:link, "/help/reporting-bugs", "how it works"},
          ")."
        ]
      ],
      link: {"/community/docs", "Visit the Workshop →"}
    },
    %{
      id: "welcome",
      date: ~D[2025-12-12],
      category: "Announcement",
      tone: :cyan,
      title: "Welcome to Bezgelor!",
      paragraphs: [
        [
          "The Bezgelor website and portal are live. Bezgelor is a community server that grows out of WildStar's surviving data and players' memories: as close to the original as the evidence allows, labelled where it differs, and built to be played together."
        ]
      ],
      link: nil
    }
  ]

  @doc "Every post, newest first."
  def all, do: Enum.sort_by(@posts, & &1.date, {:desc, Date})

  @doc "The newest `n` posts."
  def latest(n), do: Enum.take(all(), n)

  @doc "A date as the pages show it, for example `October 13, 2026`."
  def date_label(%Date{} = date), do: Calendar.strftime(date, "%B %-d, %Y")
end
