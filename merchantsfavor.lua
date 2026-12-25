MerchantsFavor = {
  buttonText = "Merchant's Favor",
  headerText = "THE MERCHANT",
  pages = {
    {
      label = "Overview",
      blocks = {
        {
          type = "banner",
          text = "HOW IT WORKS",
        },
        {
          type = "text",
          text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
        },
        {
          type = "text",
          text = "|cFF33FFFFMerchant's Favor|r is a currency you earn by filling Waylaid Crates and handing them in at your faction's crafting camp. You spend it there on recipes, a mount, a pet, a tabard and titles. It is per character, so every character has to earn its own.",
        },
        {
          type = "label",
          text = "Where the camps are",
        },
        {
          type = "cards",
          cols = 2,
          cards = {
            {
              title = "|cFFFF0000[H]|r |cFF33FF99[The Barrens]|r",
              note = "Just outside the west gate of the Crossroads",
              noIcon = true,
            },
            {
              title = "|cFF66B2FF[A]|r |cFF33FF99[Redridge Mountains]|r",
              note = "Three Corners, on the west edge of the zone",
              noIcon = true,
            },
          },
        },
        {
          type = "label",
          text = "Camp reputation (raised with Craftsman's Writs)",
        },
        {
          type = "cards",
          cols = 2,
          cards = {
            {
              title = "|cFFFF0000[H]|r Durotar Supply and Logistics",
              noIcon = true,
            },
            {
              title = "|cFF66B2FF[A]|r Azeroth Commerce Authority",
              noIcon = true,
            },
          },
        },
        {
          type = "banner",
          text = "EARNING MERCHANT'S FAVOR",
        },
        {
          type = "cards",
          cols = 1,
          cards = {
            {
              title = "1. Find a Waylaid Crate",
              req = "|cFFFFFFFF[Waylaid Crates]|r drop in the open world and in dungeons, and are sold on the Auction House. Each one asks for one kind of material.",
              noIcon = true,
            },
            {
              title = "2. Fill it",
              req = "Right-click the crate and fill it with ONE of the bundles it lists. It becomes a Sealed crate, which binds to you. (See the Crates tab.)",
              noIcon = true,
            },
            {
              title = "3. Hand it in",
              req = "Hand the Sealed crate to the NPC below for Merchant's Favor and some silver.",
              chips = {
                { color = "FF0000", name = "Dokimi", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Marcy Baker", loc = "Three Corners, Redridge Mountains" },
              },
              noIcon = true,
            },
          },
        },
        {
          type = "text",
          text = "The first time you fill a crate or start a writ you also get a |cFFFFFFFF[Shipping Label]|r. It starts a quest to your camp that rewards 2,000 reputation and 50 Merchant's Favor.",
        },
        {
          type = "text",
          text = "That quest leads into two more one-time quests at your camp: |cFFFFFFFF[You're Hired!]|r (fill 3 more crates) gives 3,000 reputation, 25 Merchant's Favor and a Sealed Journeyman's Writ; then |cFFFFFFFF[Special Deliveries]|r (complete 3 Craftsman's Writs) gives 4,000 reputation, 30 Merchant's Favor and a writ of your choice, and reaches Honored.",
        },
        {
          type = "text",
          text = "Crate level requirements: Apprentice and Journeyman 10, Expert 20, Artisan 35.",
        },
        {
          type = "text",
          text = "NOTE: Sealed crates give no reputation.\nNOTE: A white-quality Waylaid Crate gives exactly half the Merchant's Favor of a green one (Apprentice 2.5, Journeyman 5, Expert 7.5).\nNOTE: Crates also pay a little silver (white crate / green crate): Apprentice 2s 50c / 5s, Journeyman 5s / 10s, Expert 7s 50c / 15s. Artisan crates pay no silver.",
        },
      },
    },
    {
      label = "Crates",
      pills = {
        {
          label = "Apprentice",
          blocks = {
            {
              type = "label",
              text = "APPRENTICE CRATES - what each accepts (Merchant's Favor reward)",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFF33FFFFTextiles|r",
                  req = "Reward: 5 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "40 Linen Cloth" },
                    { color = "FFFFFF", name = "20 Light Leather" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFOre|r",
                  req = "Reward: 5 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Copper Ore" },
                    { color = "FFFFFF", name = "20 Tin Ore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFHerbs|r",
                  req = "Reward: 5 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Peacebloom" },
                    { color = "FFFFFF", name = "20 Silverleaf" },
                    { color = "FFFFFF", name = "10 Earthroot" },
                    { color = "FFFFFF", name = "10 Mageroyal" },
                    { color = "FFFFFF", name = "10 Briarthorn" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFCuriosities|r",
                  req = "Reward: 5 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Strange Dust" },
                    { color = "FFFFFF", name = "4 Greater Magic Essence" },
                    { color = "FFFFFF", name = "6 Small Glimmering Shard" },
                    { color = "FFFFFF", name = "2 Large Glimmering Shard" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFFabrics|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "2 Cured Light Hide" },
                    { color = "FFFFFF", name = "20 Bolt of Linen Cloth" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFIngots|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Copper Bar" },
                    { color = "FFFFFF", name = "20 Tin Bar" },
                    { color = "FFFFFF", name = "10 Bronze Bar" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFParts|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "16 Handful of Copper Bolts" },
                    { color = "FFFFFF", name = "16 Copper Tube" },
                    { color = "FFFFFF", name = "4 Copper Modulator" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Journeyman",
          blocks = {
            {
              type = "label",
              text = "JOURNEYMAN CRATES",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFF33FFFFTextiles|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "40 Wool Cloth" },
                    { color = "FFFFFF", name = "40 Silk Cloth" },
                    { color = "FFFFFF", name = "20 Medium Leather" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFOre|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Silver Ore" },
                    { color = "FFFFFF", name = "20 Iron Ore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFHerbs|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Stranglekelp" },
                    { color = "FFFFFF", name = "10 Bruiseweed" },
                    { color = "FFFFFF", name = "10 Wild Steelbloom" },
                    { color = "FFFFFF", name = "10 Grave Moss" },
                    { color = "FFFFFF", name = "10 Kingsblood" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFCuriosities|r",
                  req = "Reward: 10 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Soul Dust" },
                    { color = "FFFFFF", name = "4 Greater Astral Essence" },
                    { color = "FFFFFF", name = "6 Small Glowing Shard" },
                    { color = "FFFFFF", name = "2 Large Glowing Shard" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFFabrics|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "6 Bolt of Woolen Cloth" },
                    { color = "FFFFFF", name = "10 Bolt of Silk Cloth" },
                    { color = "FFFFFF", name = "2 Cured Medium Hide" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFIngots|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Silver Bar" },
                    { color = "FFFFFF", name = "20 Iron Bar" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFParts|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "8 Bronze Tube" },
                    { color = "FFFFFF", name = "7 Whirring Bronze Gizmo" },
                    { color = "FFFFFF", name = "4 Bronze Framework" },
                    { color = "FFFFFF", name = "45 Gold Power Core" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Expert",
          blocks = {
            {
              type = "label",
              text = "EXPERT CRATES",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFF33FFFFTextiles|r",
                  req = "Reward: 15 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "40 Mageweave Cloth" },
                    { color = "FFFFFF", name = "20 Heavy Leather" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFOre|r",
                  req = "Reward: 15 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Gold Ore" },
                    { color = "FFFFFF", name = "20 Mithril Ore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFEarthly Herbs|r",
                  req = "Reward: 15 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Liferoot" },
                    { color = "FFFFFF", name = "10 Fadeleaf" },
                    { color = "FFFFFF", name = "10 Goldthorn" },
                    { color = "FFFFFF", name = "10 Khadgar's Whisker" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFFlowering Herbs|r",
                  req = "Reward: 15 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Wintersbite" },
                    { color = "FFFFFF", name = "10 Firebloom" },
                    { color = "FFFFFF", name = "20 Purple Lotus" },
                    { color = "FFFFFF", name = "10 Arthas' Tears" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFCuriosities|r",
                  req = "Reward: 15 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Vision Dust" },
                    { color = "FFFFFF", name = "4 Greater Mystic Essence" },
                    { color = "FFFFFF", name = "6 Small Radiant Shard" },
                    { color = "FFFFFF", name = "2 Large Radiant Shard" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFFabrics|r",
                  req = "Reward: 30 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "8 Bolt of Mageweave" },
                    { color = "FFFFFF", name = "2 Cured Heavy Hide" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFIngots|r",
                  req = "Reward: 30 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Mithril Bar" },
                    { color = "FFFFFF", name = "15 Steel Bar" },
                    { color = "FFFFFF", name = "10 Gold Bar" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFParts|r",
                  req = "Reward: 30 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "8 Iron Strut" },
                    { color = "FFFFFF", name = "5 Mithril Tube" },
                    { color = "FFFFFF", name = "12 Unstable Trigger" },
                    { color = "FFFFFF", name = "5 Mithril Casing" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Artisan",
          blocks = {
            {
              type = "label",
              text = "ARTISAN CRATES",
            },
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFF33FFFFTextiles|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "40 Runecloth" },
                    { color = "FFFFFF", name = "20 Thick Leather" },
                    { color = "FFFFFF", name = "20 Rugged Leather" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFOre|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Truesilver Ore" },
                    { color = "FFFFFF", name = "20 Thorium Ore" },
                    { color = "FFFFFF", name = "20 Dark Iron Ore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFEarthly Herbs|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "10 Golden Sansam" },
                    { color = "FFFFFF", name = "20 Sungrass" },
                    { color = "FFFFFF", name = "10 Blindweed" },
                    { color = "FFFFFF", name = "10 Ghost Mushroom" },
                    { color = "FFFFFF", name = "10 Gromsblood" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFFlowering Herbs|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Dreamfoil" },
                    { color = "FFFFFF", name = "20 Mountain Silversage" },
                    { color = "FFFFFF", name = "20 Plaguebloom" },
                    { color = "FFFFFF", name = "20 Icecap" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFCuriosities|r",
                  req = "Reward: 20 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "20 Dream Dust" },
                    { color = "FFFFFF", name = "4 Greater Nether Essence" },
                    { color = "FFFFFF", name = "6 Small Brilliant Shard" },
                    { color = "FFFFFF", name = "2 Large Brilliant Shard" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFFabrics|r",
                  req = "Reward: 40 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "8 Bolt of Runecloth" },
                    { color = "FFFFFF", name = "2 Cured Thick Hide" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFIngots|r",
                  req = "Reward: 40 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "2 Dark Iron Bar" },
                    { color = "FFFFFF", name = "10 Truesilver Bar" },
                    { color = "FFFFFF", name = "20 Thorium Bar" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF33FFFFParts|r",
                  req = "Reward: 40 Merchant's Favor",
                  note = "Fill with ONE of:",
                  chips = {
                    { color = "FFFFFF", name = "5 Thorium Widget" },
                    { color = "FFFFFF", name = "5 Truesilver Transformer" },
                    { color = "FFFFFF", name = "2 Thorium Tube" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
      },
    },
    {
      label = "Reputation",
      blocks = {
        {
          type = "banner",
          text = "EARNING REPUTATION",
        },
        {
          type = "text",
          text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
        },
        {
          type = "text",
          text = "Reputation comes from |cFFFFFFFF[Craftsman's Writ]|r quests. Writs give no Merchant's Favor. After Honored you get more reputation from writs and from Forged Delivery Receipts. If you complete all 150 writs in the game you reach Exalted with writs alone. If you don't want to do all of them, each Forged Delivery Receipt gives 50 reputation for 15 Merchant's Favor.",
        },
        {
          type = "cards",
          cols = 3,
          cards = {
            {
              title = "Journeyman writ",
              req = "Level 10",
              note = "|cFF33FFFF175|r reputation, up to 1g",
              noIcon = true,
            },
            {
              title = "Expert writ",
              req = "Level 20",
              note = "|cFF33FFFF225|r reputation, up to 2g 50s",
              noIcon = true,
            },
            {
              title = "Artisan writ",
              req = "Level 35",
              note = "|cFF33FFFF300|r reputation, up to 6g",
              noIcon = true,
            },
          },
        },
        {
          type = "text",
          text = "Sealed Journeyman's, Expert's and Artisan's Writs drop in the open world and in dungeons, each holding a random writ of that rank. Writs are also sold on the Auction House.\n1. Right-click the writ to start its quest.\n2. Craft the requested item or buy it on the Auction House. No profession is needed.\n3. Deliver it to the customer shown on your map for reputation and a Coin Pouch.",
        },
        {
          type = "text",
          text = "NOTE: You can do each writ only once, and the game doesn't clearly show which ones you've already done.",
        },
        {
          type = "banner",
          text = "WRITS TO BUY",
        },
      },
      pills = {
        {
          label = "Alchemy",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "text",
              text = "Opened writs on the Auction House are better than Sealed ones, because you know which writ and item you get. These writs use cheap materials, so there should always be enough. You can just buy the item on the Auction House, but if you have Alchemy you can make them yourself. Most recipes come from your trainer.",
            },
            {
              type = "chips",
              label = "|cFFFFFFFF[Recipe: Shadow Protection Potion]|r is sold by:",
              chips = {
                { color = "FF0000", name = "Christoph Jeffcoat", loc = "Tarren Mill" },
                { color = "66B2FF", name = "Harklan Moongrove", loc = "Ashenvale" },
              },
            },
            {
              type = "chips",
              label = "|cFFFFFFFF[Recipe: Free Action Potion]|r is sold by:",
              chips = {
                { color = "FF0000", name = "Kor'geld", loc = "Orgrimmar" },
                { color = "66B2FF", name = "Soolie Berryfizz", loc = "Ironforge" },
              },
            },
            {
              type = "label",
              text = "Writ - Item - Hand in to / Zone",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Elixir of Wisdom]|r",
                  req = "Item: Elixir of Wisdom",
                  chips = {
                    { color = "FFD700", name = "Muggol Breezebeard", loc = "Arathi Highlands" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Lesser Mana Potion]|r",
                  req = "Item: Lesser Mana Potion",
                  chips = {
                    { color = "FFD700", name = "Ash'alari", loc = "Ashenvale" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Shadow Protection Potion]|r",
                  req = "Item: Shadow Protection Potion",
                  chips = {
                    { color = "FFD700", name = "Kzixx", loc = "Duskwood" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Free Action Potion]|r",
                  req = "Item: Free Action Potion",
                  chips = {
                    { color = "FFD700", name = "Webbed Mudsnout Gnoll", loc = "Hillsbrad Foothills" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Lesser Troll's Blood Elixir]|r",
                  req = "Item: Lesser Troll's Blood Elixir",
                  chips = {
                    { color = "FFD700", name = "Short John Mithril", loc = "Stranglethorn Vale" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Elixir of Defense]|r",
                  req = "Item: Elixir of Defense",
                  chips = {
                    { color = "FFD700", name = "Rizzle Brassbolts", loc = "Thousand Needles" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Draught of Water Breathing]|r",
                  req = "Item: Draught of Water Breathing",
                  chips = {
                    { color = "FFD700", name = "Kixxle", loc = "Wetlands" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Blacksmithing",
          blocks = {
            {
              type = "label",
              text = "Writ - Item - Hand in to / Zone",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Pearl-Handled Dagger]|r",
                  req = "Item: Pearl-handled Dagger",
                  chips = {
                    { color = "FFD700", name = "Alan Sneeks", loc = "Alterac Mountains" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Golden Rod]|r",
                  req = "Item: Golden Rod",
                  chips = {
                    { color = "FFD700", name = "Muggol Breezebeard", loc = "Arathi Highlands" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Silver Skeleton Key]|r",
                  req = "Item: Silver Skeleton Key",
                  chips = {
                    { color = "FFD700", name = "Battered Trunk", loc = "Duskwood" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Heavy Bronze Mace]|r",
                  req = "Item: Heavy Bronze Mace",
                  chips = {
                    { color = "FFD700", name = "Gorgrash", loc = "Hillsbrad Foothills" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Rough Bronze Leggings]|r",
                  req = "Item: Rough Bronze Leggings",
                  chips = {
                    { color = "FFD700", name = "Ziz Fizziks", loc = "Stonetalon Mountains" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Big Bronze Knife]|r",
                  req = "Item: Big Bronze Knife",
                  chips = {
                    { color = "FFD700", name = "\"Plucky\" Johnson", loc = "Thousand Needles" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Engineering",
          blocks = {
            {
              type = "chips",
              label = "|cFFFFFFFF[Schematic: Gnomish Universal Remote]|r is sold by:",
              chips = {
                { color = "FFD700", name = "Jinky Twizzlefixxit", loc = "Mirage Raceway, Thousand Needles" },
                { color = "66B2FF", name = "Gearcutter Cogspinner", loc = "Ironforge" },
              },
            },
            {
              type = "label",
              text = "Writ - Item - Hand in to / Zone",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Ornate Spyglass]|r",
                  req = "Item: Ornate Spyglass",
                  chips = {
                    { color = "FFD700", name = "Alan Sneeks", loc = "Alterac Mountains" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Explosive Sheep]|r",
                  req = "Item: Explosive Sheep",
                  chips = {
                    { color = "FFD700", name = "Alyce", loc = "Arathi Highlands" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Practice Lock]|r",
                  req = "Item: Practice Lock",
                  chips = {
                    { color = "FFD700", name = "Gorgrash", loc = "Hillsbrad Foothills" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Gnomish Universal Remote]|r",
                  req = "Item: Gnomish Universal Remote",
                  chips = {
                    { color = "FFD700", name = "Scooty", loc = "Stranglethorn Vale" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Big Bronze Bomb]|r",
                  req = "Item: Big Bronze Bomb",
                  chips = {
                    { color = "FFD700", name = "Razzeric", loc = "Thousand Needles" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Crafted Solid Shot]|r",
                  req = "Item: Crafted Solid Shot",
                  chips = {
                    { color = "FFD700", name = "Kixxle", loc = "Wetlands" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Leatherworking",
          blocks = {
            {
              type = "chips",
              label = "|cFFFFFFFF[Pattern: Heavy Leather Ball]|r is sold by:",
              chips = {
                { color = "FF0000", name = "Tamar", loc = "Orgrimmar" },
                { color = "66B2FF", name = "Bombus Finespindle", loc = "Ironforge" },
              },
            },
            {
              type = "label",
              text = "Writ - Item - Hand in to / Zone",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Heavy Leather Ball]|r",
                  req = "Item: Heavy Leather Ball",
                  chips = {
                    { color = "FFD700", name = "Sos'mol", loc = "Alterac Mountains" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Heavy Quiver]|r",
                  req = "Item: Heavy Quiver",
                  chips = {
                    { color = "FFD700", name = "Ziz Fizziks", loc = "Stonetalon Mountains" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Tailoring",
          blocks = {
            {
              type = "chips",
              label = "|cFFFFFFFF[Pattern: Blue Overalls]|r is sold by:",
              chips = {
                { color = "FF0000", name = "Borya", loc = "Orgrimmar" },
                { color = "66B2FF", name = "Alexandra Bolero", loc = "Stormwind" },
              },
            },
            {
              type = "chips",
              label = "|cFFFFFFFF[Pattern: Greater Adept's Robe]|r is sold by:",
              chips = {
                { color = "FF0000", name = "Millie Gregorian", loc = "Undercity" },
                { color = "66B2FF", name = "Elynna", loc = "Darnassus" },
              },
            },
            {
              type = "label",
              text = "Writ - Item - Hand in to / Zone",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Lesser Wizard's Robe]|r",
                  req = "Item: Lesser Wizard's Robe",
                  chips = {
                    { color = "FFD700", name = "Alan Sneeks", loc = "Alterac Mountains" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Blue Overalls]|r",
                  req = "Item: Blue Overalls",
                  chips = {
                    { color = "FFD700", name = "Alyce", loc = "Arathi Highlands" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Azure Silk Hood]|r",
                  req = "Item: Azure Silk Hood",
                  chips = {
                    { color = "FFD700", name = "Cowardly Peon", loc = "Ashenvale" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Small Silk Pack]|r",
                  req = "Item: Small Silk Pack",
                  chips = {
                    { color = "FFD700", name = "Kzixx", loc = "Duskwood" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Craftsman's Writ: Greater Adept's Robe]|r",
                  req = "Item: Greater Adept's Robe",
                  chips = {
                    { color = "FFD700", name = "Magus Tirth", loc = "Thousand Needles" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Crate Returns",
          blocks = {
            {
              type = "label",
              text = "CRATE RETURNS (from Friendly)",
            },
            {
              type = "text",
              text = "You can buy a |cFFFFFFFF[Forged Delivery Receipt]|r at your camp and use it on an empty Waylaid Crate. At Friendly you unlock the Uncertified Scribe in your camp. Both sell the same two items:",
            },
            {
              type = "chips",
              chips = {
                { color = "FF0000", name = "Kurvelk Shadowhoof", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Dianne Softstep", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Forged Delivery Receipt]|r",
                  req = "15 Merchant's Favor, Friendly",
                  note = "Turns an empty Waylaid Crate into 50 reputation.",
                },
                {
                  title = "|cFFFFFFFF[Forger's Quill]|r",
                  req = "15 Merchant's Favor, Honored",
                  note = "Turns a Craftsman's Writ into a random writ of the same rank. Use it on a writ you've already done.",
                },
              },
            },
            {
              type = "text",
              text = "1. Buy a |cFFFFFFFF[Forged Delivery Receipt]|r from the Uncertified Scribe.\n2. Buy a Waylaid Crate on the Auction House. The receipt works on any of them, so buy the cheapest one.\n3. Use the receipt on the crate, and hand the |cFFFFFFFF[Notarized Shipping Container]|r you get to the same NPC who takes your Sealed crates.",
            },
          },
        },
      },
    },
    {
      label = "Recipes",
      blocks = {
        {
          type = "banner",
          text = "RECIPES BY PROFESSION",
        },
        {
          type = "text",
          text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
        },
        {
          type = "text",
          text = "Costs are in Merchant's Favor. The number in brackets is the profession skill needed.\nNOTE: The armor and weapons you craft from these recipes bind on pickup, so you can only make them for yourself.",
        },
      },
      pills = {
        {
          label = "Alchemy",
          blocks = {
            {
              type = "label",
              text = "ALCHEMY - 28 recipes",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Apothecary Durelle", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Nina Surefire", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70045 Favor|r, no reputation",
                  noIcon = true,
                  note = "Elixir of Lesser Spirit [65], Lesser Mageblood Elixir [75], Elixir of Lesser Intellect [95], Lesser Cleric's Elixir [95], Lesser Arcane Elixir [120], Mender's Potion [130], Spellblasting Potion [135], Frenzy Potion [140]",
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700120 Favor|r, Friendly",
                  noIcon = true,
                  note = "Elixir of Greater Spirit [165], Greater Mageblood Elixir [175], Greater Cleric's Elixir [195], Elixir of Greater Fortitude [200], Dragonfire Potion [245]",
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700180 Favor|r, Honored",
                  noIcon = true,
                  note = "Elixir of the Phalanx [250], Caustic Smog Potion [265], Potion of Venomous Blood [275], Elixir of Cunning [275], Elixir of Ferocity [275], Elixir of Sages [275], Elixir of the Whale [275], Major Mender's Potion [280], Potion of Elemental Purging [280], Elixir of the Owl [280], Major Spellblasting Potion [285], Elixir of Nature Power [285], Elixir of Wicked Regeneration [285]",
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700240 Favor|r, Honored",
                  noIcon = true,
                  note = "Major Frenzy Potion [290], Elixir of the Grizzly [300]",
                },
              },
            },
          },
        },
        {
          label = "Blacksmithing",
          blocks = {
            {
              type = "label",
              text = "BLACKSMITHING - 61 recipes",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Gor'mak", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Stondry Darkhammer", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "text",
              text = "Five armor sets, each with the same 11 pieces and prices: Guard's / Sentinel's, Veteran's / Officer's, Acolyte's / Prefect's, Protector's / Warder's, Crusader's / Justicar's.",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70030 Favor|r, no reputation",
                  note = "Chain Belt [45], Gloves [80], Boots [85], Silvered Chain Helm [95], Silvered Chain Shirt [110], Silvered Chain Leggings [125]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gauntlet [175], Pauldrons [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Wristguards [225], Sabatons [240], Waistguard [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "Also, all Honored:\nThorium Cestus [250] and Thorium Greatmace [250], 90 Favor\nLegionite Glaive [300] and Enriched Thorium Breastplate, Helm and Leggings [300], 120 Favor",
            },
          },
        },
        {
          label = "Cooking",
          blocks = {
            {
              type = "label",
              text = "COOKING - 6 recipes, all smoothies that give Spirit",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Aza'bek", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Kalsey Sanden", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70030 Favor|r, no reputation",
                  note = "Venomous Smoothie [25], Slimy Smoothie [100], Mrrggl Smrrthle [125]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Calcified Smoothie [180], Spicy Smoothie [200]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Wicked Smoothie [250]",
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Enchanting",
          blocks = {
            {
              type = "label",
              text = "ENCHANTING - 39 recipes",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Beneris", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Alynsia", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70045 Favor|r, no reputation [140]",
                  note = "Enchant Weapon - Insight, Recovery and Revelation; Glimmering Staff, Soulstaff, Orb of Mystic Insight, Orb of Souls",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700120 Favor|r, Friendly",
                  note = "Enchant Necklace - Agility, Deflection, Healing Power, Spell Power and Strength [210]; Enchant Chest - Absorption [220]; Dreamstaff, Radiant Staff, Truesilver Conduit, Twisting Essence Jar [220]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700180 Favor|r, Honored",
                  note = "Brilliant Wand [275]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700240 Favor|r, Honored [300]",
                  note = "Enchant 2H Weapon - Mighty Healing Power, Mighty Spell Power and Spellblasting; Enchant Bracer - Greater Spellpower, Superior Deflection and Superior Intellect; Enchant Cloak - Agility; Enchant Gloves - Arcane Power, Holy Power, Natural Power and Superior Strength; Enchant Off-Hand - Wisdom",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "NOTE: |cFF33FFFF[Note 1]|r Class relic vendors (Notes tab)",
            },
          },
        },
        {
          label = "Engineering",
          blocks = {
            {
              type = "label",
              text = "ENGINEERING - 26 recipes",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Fizzlefuse", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Fritz Fizzle", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70045 Favor|r, no reputation",
                  note = "SAF-T Dynamite [25], SAF-T Tabs [25], SAF-T Copper Bomb [55], Satchel of Copper Bombs [85], EZ-Thro Wrap [100], EZ-Thro Copper Bomb XL [130], No Slip SAF-T Padding [145]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700180 Favor|r, Friendly",
                  note = "Satchel of Bronze Bombs [165], Clanking Cord [175], Gizmo Girdle [175], Whimsical Waistwrap [175], SAF-T Bell [175], EZ-Thro Fireproof Fuse [190], Bent, Dented, Floppy and Stuckbutton Goggles [200]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700270 Favor|r, Honored",
                  note = "Emergency Field Cloak [225], Compact Critter Carrier [225], Satchel of Iron Bombs [230], SAF-T Disposable Parachute [250], Satchel of Dark Iron Bombs [285]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700360 Favor|r, Honored [300]",
                  note = "Gnomish Poultryizer, Stealthman 52, Ultralight Goblin Glider, Ultrasafe Rechargeable Battery",
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Leatherworking",
          blocks = {
            {
              type = "label",
              text = "LEATHERWORKING - 81 recipes",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Pawani", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Daniel Stitchsong", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "text",
              text = "All six sets share the same base pieces:",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70030 Favor|r, no reputation",
                  note = "Belt [60], Gloves [75], Boots [85], Hood [100], Tunic [110], Legs [125]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "|cFF33FFFFMelee DPS|r - Brawler's, upgrading to a choice of Prowler's or Skulker's (all Leather):",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gloves [175], Shoulders [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Bracers [225], Boots [235], Waistguard [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "|cFF33FFFFTank|r - Defender's, upgrading to Warden's (Leather only, no alternative):",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gloves [175], Shoulders [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Bracers [225], Boots [235], Waistguard [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "|cFF33FFFFHunter|r - Trapper's, upgrading to Stalker's (Gloves stay Leather; Shoulders, Bracers, Sabatons and Belt switch to Mail):",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gloves [175], Shoulders [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Bracers [225], Sabatons [235], Belt [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "|cFF33FFFFEnhancement|r - Totemic, upgrading to Skirmisher's (same Leather-to-Mail switch as Hunter):",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gloves [175], Shoulders [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Bracers [225], Sabatons [235], Belt [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "|cFF33FFFFCaster|r - Stormrider's, upgrading to Skycaller's (Gloves Leather only; Shoulders, Bracers, Boots/Sabatons and Waistguard/Belt each come in BOTH a Leather and a Mail version):",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gloves [175], Shoulders (Leather or Mail) [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Bracers (Leather or Mail) [225], Boots or Sabatons [235], Waistguard or Belt [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "|cFF33FFFFHealer|r - Wisdom's, upgrading to Mender's (same Leather-or-Mail choice as Caster):",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Gloves [175], Shoulders (Leather or Mail) [210]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Bracers (Leather or Mail) [225], Boots or Sabatons [235], Waistguard or Belt [250]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "Armor kits:\nForceful Thick Armor Kit [185], 60 Favor, Friendly\nMystic Rugged Armor Kit [235], 90 Favor, Honored",
            },
          },
        },
        {
          label = "Tailoring",
          blocks = {
            {
              type = "label",
              text = "TAILORING - 67 recipes",
            },
            {
              type = "chips",
              label = "Recipe vendors",
              chips = {
                { color = "FF0000", name = "Jim'bek", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Mivin Shadowweave", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "text",
              text = "Six cloth sets: Flame (Fire), Silky (Frost), Pearly (Arcane), Shadow, Shining (Holy), Pristine (Healer).",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70030 Favor|r, no reputation",
                  note = "Boots [60], Gloves [75], Sash [85], Circlet [100], Gown [110], Leggings [125]",
                  noIcon = true,
                },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70060 Favor|r, Friendly",
                  note = "Handwraps [165], Shoulders [195], Cuffs [205], Waistcord [215]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "NOTE: Pristine (Healer) has no Handwraps piece; its 60 Favor tier is only Shoulders, Cuffs and Waistcord.",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD70090 Favor|r, Honored",
                  note = "Sandals [235]",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "Bags, 60 Favor, Friendly:\nMageweave Reagent Bag [190], Runecloth Reagent Bag [215]",
            },
          },
        },
        {
          label = "Mount, Pet, Tabard",
          blocks = {
            {
              type = "label",
              text = "MOUNT, PET, TABARD AND TITLES",
            },
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFFFFF[Reins of the Pack Kodo]|r",
                  req = "6,000 Favor. Exalted, level 60, Journeyman Riding.",
                  chips = {
                    { color = "FF0000", name = "Okamache", loc = "Crossroads, The Barrens" },
                    { color = "66B2FF", name = "Huey Sunnydale", loc = "Three Corners, Redridge Mountains" },
                  },
                },
              },
            },
            {
              type = "chips",
              label = "Sold by:",
              chips = {
                { color = "FF0000", name = "Gishah", loc = "Crossroads, The Barrens" },
                { color = "66B2FF", name = "Tamelyn Aldridge", loc = "Three Corners, Redridge Mountains" },
              },
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Packmule Treat]|r",
                  req = "1,500 Favor, Revered",
                  note = "Pet",
                },
                {
                  title = "|cFFFFFFFF[Advertising License Application]|r",
                  req = "1,200 Favor, Honored",
                  note = "Starts a quest for a Tradeskill Sign toy (Orcish for Horde, Dwarven for Alliance).",
                },
                {
                  title = "|cFFFFFFFF[Durotar Supply and Logistics Tabard]|r (|cFFFF0000[H]|r)",
                  req = "200 Favor, Exalted",
                },
                {
                  title = "|cFFFFFFFF[Azeroth Commerce Authority Tabard]|r (|cFF66B2FF[A]|r)",
                  req = "200 Favor, Exalted",
                },
              },
            },
            {
              type = "label",
              text = "Profession Certifications",
            },
            {
              type = "text",
              text = "1,000 Favor each, from that profession's recipe vendor. Available for Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking and Tailoring. Each needs 300 skill, unlocks the profession's title account-wide, and a character needs 300 skill in that profession to display it.",
            },
          },
        },
      },
    },
  },
  notes = {
    "------------------------------------------------------------------------------------------------",
    "|cFF33FFFFNote 1|r - Class relic tiers",
    "------------------------------------------------------------------------------------------------",
    "The vendors also sell class relics (idols, totems and librams) in three tiers:",
    "      45 Favor, no reputation [130]: Mystic Mushroom (Idol), Polished Driftwood Icon",
    "            (Totem), Tenets of the Silver Hand (Libram)",
    "      120 Favor, Friendly [210]: Libram of Invocation, Talons of Wrath (Idol), Totem of",
    "            Ancestral Protection",
    "      240 Favor, Honored [300]: Idol of the Dream, Libram of Holy Alacrity, Totem of",
    "            Thunder",
  },
}
