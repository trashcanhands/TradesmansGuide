Camping = {
  buttonText = "Camping",
  headerText = "THE CAMPER",
  pages = {
    {
      label = "Overview",
      blocks = {
        {
          type = "banner",
          text = "PREFACE",
        },
        {
          type = "text",
          text = "Camping is a shared mechanic, not a separate profession or skill. Any player can place a campfire, and everyone nearby can each add one camp item from their own professions.",
        },
        {
          type = "text",
          text = "Sit near a lit campfire for about a minute to start a countdown. You then get the |cFF33FFFFCamp Benefits|r buff, combining the effects of every camp item at that fire, for one hour.",
        },
        {
          type = "text",
          text = "Each player can place only one camp item; placing one puts all of your camp items on a one-hour cooldown. Camp buffs are weaker versions of class buffs and do not stack with them.",
        },
        {
          type = "text",
          text = "Campfire capacity (how many camp items can be active at once): Basic |cFF33FFFF3|r, Journeyman |cFF33FFFF5|r, Expert |cFF33FFFF10|r.",
        },
        {
          type = "text",
          text = "The intro quests |cFFFFD700[! The Great Outdoors]|r and |cFFFFD700[! Camping 101]|r in the starting zones are optional; camp buffs work without them. A campfire placed by a quest-giver NPC always grants Camp Tent rested experience.",
        },
        {
          type = "banner",
          text = "CAMPFIRE KITS",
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
              title = "|cFF1EFF00[Basic Campfire Kit]|r",
              req = "Learn 1, Use 1, Capacity 3",
              note = "Made from: 1 |cFFFFFFFF[Simple Wood]|r + 1 |cFFFFFFFF[Flint and Tinder]|r (tool, not consumed)\nSource: comes with Cooking from any Cooking trainer\nCrafts in stacks; you can hand spares to other players\nNOTE: Both are sold by trade and general goods vendors in most towns.\nNOTE: |cFF33FFFF[Note 1]|r Why Flint and Tinder is a tool (Notes tab)",
            },
            {
              title = "|cFF1EFF00[Journeyman Campfire Kit]|r",
              req = "Learn 90, Use 90, Capacity 5",
              note = "Made from: 1 |cFFFFFFFF[Star Wood]|r\nRequires |cFF1EFF00[Blueprint: Journeyman Campfire]|r, dropped by:",
              chips = {
                { color = "FFD700", name = "Lord Serpentis", loc = "Wailing Caverns" },
              },
            },
            {
              title = "|cFF1EFF00[Expert Campfire Kit]|r",
              req = "Learn 200, Use 220, Capacity 10",
              note = "Made from: 1 |cFFFFFFFF[Thick Logs]|r\nRequires |cFF1EFF00[Blueprint: Expert Campfire]|r, dropped by:",
              chips = {
                { color = "FFD700", name = "Slavecrusher Grox", loc = "Krol'dok Stronghold" },
              },
            },
          },
        },
        {
          type = "text",
          text = "NOTE: |cFF33FFFF[Note 2]|r Expert kit level (Notes tab)",
        },
      },
    },
    {
      label = "Camp Items",
      blocks = {
        {
          type = "text",
          text = "Each profession has camp items at skill 20, ~140 and 300 (Leatherworking's tier-2 item is skill 125; Cooking only has 140 and 300, since its tier-1 item is the campfire itself). Each tier replaces the one before it but also grants the tier-1 item's effect. Tier 1 comes from the profession trainer or the Camping 101 quest; tiers 2 and 3 require a Blueprint.",
        },
        {
          type = "text",
          text = "NOTE: |cFF33FFFF[Note 3]|r Tier 3 camp items (Notes tab)",
        },
      },
      pills = {
        {
          label = "Alchemy",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Mana Well]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Peacebloom]|r, 1 |cFF9D9D9D[Empty Vial]|r",
                  note = "mana regeneration buff (does not stack with Blessing of Wisdom)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Fermenter]|r",
                  subrange = "140",
                  req = "Materials: 1 |cFF9D9D9D[Leaded Vial]|r, 1 |cFFFFFFFF[Kingsblood]|r, 1 |cFFFFFFFF[Swiftthistle]|r",
                  note = "crafting station; enables some Alchemy recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Rath'mael", loc = "Ruins of Lordaeron" },
                  },
                },
                {
                  title = "|cFF1EFF00[Alchemy Laboratory]|r",
                  subrange = "300",
                  req = "Materials: 1 |cFF1EFF00[Lich's Index Finger]|r, 1 |cFF9D9D9D[Crystal Vial]|r, 2 |cFFFFFFFF[Dreamfoil]|r",
                  note = "crafting station; enables some Alchemy recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Ras Frostwhisper", loc = "Scholomance" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Blacksmithing",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Sharpening Wheel]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Rough Stone]|r, 1 |cFFFFFFFF[Copper Bar]|r",
                  note = "Strength buff (does not stack with Strength of Earth Totem)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Anvil]|r",
                  subrange = "140",
                  req = "Materials: 5 |cFFFFFFFF[Bronze Bar]|r, 2 |cFFFFFFFF[Coarse Grinding Stone]|r, 2 |cFFFFFFFF[Medium Leather]|r",
                  note = "a usable anvil\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Gilnid", loc = "The Deadmines" },
                  },
                },
                {
                  title = "|cFF1EFF00[Master Forge]|r",
                  subrange = "300",
                  req = "Materials: 1 |cFF1EFF00[Golem Heart]|r, 5 |cFFFFFFFF[Thorium Bar]|r, 2 |cFFFFFFFF[Rugged Leather]|r",
                  note = "crafting station; enables many Blacksmithing recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Golem Lord Argelmach", loc = "Blackrock Depths" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Enchanting",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Enchanted Lute]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Simple Wood]|r, 1 |cFFFFFFFF[Strange Dust]|r",
                  note = "Armor, all stats and resistances buff (does not stack with Mark of the Wild)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Arcane Salvager]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Vision Dust]|r, 1 |cFFFFFFFF[Lesser Nether Essence]|r",
                  note = "improves disenchanting results\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Shade of the Archmage", loc = "City of Dalaran" },
                  },
                },
                {
                  title = "|cFF1EFF00[Arcane Forge]|r",
                  subrange = "300",
                  req = "Materials: 1 |cFF1EFF00[Maker's Spark]|r, 2 |cFFFFFFFF[Large Brilliant Shard]|r, 4 |cFFFFFFFF[Greater Eternal Essence]|r",
                  note = "crafting station; enables some Enchanting recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Nanaya", loc = "Shaper's Terrace, Un'Goro Crater" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Engineering",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Reagent Bot]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Handful of Copper Bolts]|r, 1 |cFFFFFFFF[Copper Tube]|r",
                  note = "summons a vendor selling class reagents and profession supplies for everyone at the camp\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Repair Bot]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Whirring Bronze Gizmo]|r, 1 |cFFFFFFFF[Bronze Tube]|r, 1 |cFFFFFFFF[Heavy Leather]|r",
                  note = "repairs gear for everyone at the camp\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Sneed", loc = "The Deadmines" },
                  },
                },
                {
                  title = "|cFF1EFF00[Anarchist's Workbench]|r",
                  subrange = "300",
                  req = "Materials: 1 |cFF1EFF00[Essence of Anarchy]|r, 2 |cFFFFFFFF[Thorium Widget]|r",
                  note = "crafting station; enables some Engineering recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Ezra Grimm", loc = "Stratholme" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Leatherworking",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Camp Tent]|r",
                  subrange = "20",
                  req = "Materials: 5 |cFFFFFFFF[Light Leather]|r",
                  note = "rested experience up to 5% of a level, once per hour (blocked by a debuff until the hour passes)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Tanning Rack]|r",
                  subrange = "125",
                  req = "Materials: 5 |cFFFFFFFF[Medium Leather]|r, 3 |cFF9D9D9D[Fine Thread]|r, 2 |cFFFFFFFF[Simple Wood]|r",
                  note = "crafting station; enables many Leatherworking recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Razorclaw the Butcher", loc = "Shadowfang Keep" },
                  },
                },
                {
                  title = "|cFF1EFF00[Sewing Machine]|r",
                  subrange = "300",
                  req = "Materials: 1 |cFF1EFF00[Undeath Engine]|r, 5 |cFFFFFFFF[Rugged Leather]|r, 1 |cFF9D9D9D[Rune Thread]|r",
                  note = "crafting station; enables many Leatherworking recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Vectus", loc = "Scholomance" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Tailoring",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Faction Banner]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Bolt of Linen Cloth]|r, 1 |cFF9D9D9D[Coarse Thread]|r",
                  note = "spirit buff for your own faction (does not stack with Divine Spirit); Horde and Alliance have separate banners\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Spinning Wheel]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Simple Wood]|r, 5 |cFFFFFFFF[Bolt of Silk Cloth]|r, 3 |cFF9D9D9D[Fine Thread]|r",
                  note = "crafting station; enables many Tailoring recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Unstable Sentinel", loc = "City of Dalaran" },
                  },
                },
                {
                  title = "|cFF1EFF00[Loom]|r",
                  subrange = "300",
                  req = "Materials: 1 |cFF1EFF00[Bottled Screams]|r, 4 |cFFFFFFFF[Bolt of Runecloth]|r, 4 |cFFFFFFFF[Simple Wood]|r",
                  note = "crafting station; enables many Tailoring recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Baroness Anastari", loc = "Stratholme" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Herbalism",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Incense Candle]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Peacebloom]|r, 1 |cFFFFFFFF[Silverleaf]|r",
                  note = "Intellect buff (does not stack with Arcane Intellect)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Greenhouse]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Simple Wood]|r, 1 |cFFFFFFFF[Arthas' Tears]|r, 1 |cFFFFFFFF[Purple Lotus]|r",
                  note = "grows herbs from seeds you plant\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Shadetooth", loc = "Excavation Site: Wetlands" },
                  },
                },
                {
                  title = "|cFF1EFF00[Seed Hybridizer]|r",
                  subrange = "300",
                  req = "Materials: 4 |cFFFFFFFF[Mountain Silversage]|r, 1 |cFF9D9D9D[Crystal Vial]|r, 2 |cFFFFFFFF[Runecloth]|r",
                  note = "multiplies seeds, or combines them into rarer ones\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Tendris Warpwood", loc = "Dire Maul" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Mining",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Lodestone]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Rough Stone]|r, 1 |cFFFFFFFF[Copper Bar]|r",
                  note = "melee Attack Power buff (does not stack with Blessing of Might)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Rock Garden]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Heavy Stone]|r, 1 |cFFFFFFFF[Iron Ore]|r, 1 |cFF00FF00[Silver Bar]|r",
                  note = "a common mining node that grows over time\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Relic Guardian", loc = "Excavation Site: Wetlands" },
                  },
                },
                {
                  title = "|cFF1EFF00[Molten Foundry]|r",
                  subrange = "300",
                  req = "Materials: 5 |cFFFFFFFF[Thorium Bar]|r, 2 |cFFFFFFFF[Dense Stone]|r, 1 |cFF00FF00[Truesilver Bar]|r",
                  note = "crafting station; required to smelt Heavy Thorium\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Ambassador Flamelash", loc = "Blackrock Depths" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Skinning",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Camp Chair]|r",
                  subrange = "20",
                  req = "Materials: 3 |cFFFFFFFF[Light Leather]|r, 2 |cFFFFFFFF[Simple Wood]|r",
                  note = "+2% critical strike chance (does not stack with Moonkin Aura)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Field Guide]|r",
                  subrange = "140",
                  req = "Materials: 3 |cFFFFFFFF[Medium Leather]|r, 2 |cFFFFFFFF[Slimy Murloc Scale]|r, 1 |cFF9D9D9D[Fine Thread]|r",
                  note = "a book anyone can read to learn Track Beasts\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Lady Anacondra", loc = "Wailing Caverns" },
                  },
                },
                {
                  title = "|cFF1EFF00[Trapper's Workbench]|r",
                  subrange = "300",
                  req = "Materials: 2 |cFFFFFFFF[Simple Wood]|r, 4 |cFFFFFFFF[Heavy Leather]|r, 1 |cFFFFFFFF[Iron Bar]|r",
                  note = "a workbench holding one trap\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "The Beast", loc = "Upper Blackrock Spire" },
                    { color = "FFD700", name = "Houndmaster Loksey", loc = "Scarlet Monastery" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Cooking",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Cookie's Feast]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Mystery Meat]|r, 1 |cFFFFFFFF[Heavy Kodo Meat]|r, 1 |cFF9D9D9D[Soothing Spices]|r",
                  note = "Stamina food for everyone at the camp\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Cookie", loc = "The Deadmines" },
                  },
                },
                {
                  title = "|cFF1EFF00[Iron Oven]|r",
                  subrange = "300",
                  req = "Materials: 10 |cFFFFFFFF[Simple Flour]|r, 5 |cFF9D9D9D[Refreshing Spring Water]|r, 4 |cFF9D9D9D[Soothing Spices]|r",
                  note = "crafting station; enables the most advanced Cooking recipes\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Quartermaster Zigris", loc = "Lower Blackrock Spire" },
                  },
                },
              },
            },
          },
        },
        {
          label = "First Aid",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[First Aid Kit]|r",
                  subrange = "20",
                  req = "Materials: 3 |cFFFFFFFF[Linen Bandage]|r, 1 |cFF9D9D9D[Refreshing Spring Water]|r",
                  note = "Stamina buff (does not stack with Power Word: Fortitude)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Toxin Study]|r",
                  subrange = "140",
                  req = "Materials: 1 |cFFFFFFFF[Anti-Venom]|r, 2 |cFFFFFFFF[Mageweave Bandage]|r, 2 |cFFFFFFFF[Simple Wood]|r",
                  note = "lets you craft healing potions and anti-venoms\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Commander Springvale", loc = "Shadowfang Keep" },
                  },
                },
                {
                  title = "|cFF1EFF00[Plague Doctor's Laboratory]|r",
                  subrange = "300",
                  req = "Materials: 2 |cFFFFFFFF[Simple Wood]|r, 2 |cFFFFFFFF[Strong Anti-Venom]|r, 5 |cFFFFFFFF[Heavy Runecloth Bandage]|r",
                  note = "lets you craft healing potions and poultices\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Doctor Theolen Krastinov", loc = "Scholomance" },
                  },
                },
              },
            },
          },
        },
        {
          label = "Fishing",
          blocks = {
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Fish Bowl]|r",
                  subrange = "20",
                  req = "Materials: 1 |cFFFFFFFF[Raw Brilliant Smallfish]|r, 1 |cFF9D9D9D[Empty Vial]|r",
                  note = "+8% all stats buff (does not stack with Blessing of Kings)\nSource: trainer or the Camping 101 quest",
                },
                {
                  title = "|cFF1EFF00[Fishing Rack]|r",
                  subrange = "140",
                  req = "Materials: 2 |cFFFFFFFF[Simple Wood]|r, 1 |cFF9D9D9D[Crystal Vial]|r, 2 |cFFFFFFFF[Raw Mithril Head Trout]|r",
                  note = "uncommon fish and Fishing lures for one hour\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Gelihast", loc = "Blackfathom Deeps" },
                  },
                },
                {
                  title = "|cFF1EFF00[Fishing Hut]|r",
                  subrange = "300",
                  req = "Materials: 5 |cFFFFFFFF[Simple Wood]|r, 2 |cFFFFFFFF[Bolt of Runecloth]|r, 1 |cFFFFFFFF[Seasonal Fish Steaks]|r",
                  note = "rare fish and Fishing lures for one hour\nBlueprint dropped by:",
                  chips = {
                    { color = "FFD700", name = "Jammal'an the Prophet", loc = "Sunken Temple" },
                  },
                },
              },
            },
          },
        },
      },
    },
    {
      label = "Stations",
      blocks = {
        {
          type = "banner",
          text = "CRAFTING STATIONS",
        },
        {
          type = "text",
          text = "Many higher-level recipes need a nearby station; wow-professions.com notes that none have been found in the open world, so for now they only exist at camps. Anyone at a camp with the station can use it. To place one: reach the required skill, obtain and learn the station's Blueprint, craft the station, place a campfire, then use the station from your bags next to it.",
        },
        {
          type = "cards",
          cols = 2,
          cards = {
            {
              title = "|cFF1EFF00[Fermenter]|r",
              req = "Alchemy, skill 140",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Rath'mael", loc = "Ruins of Lordaeron" },
              },
            },
            {
              title = "|cFF1EFF00[Alchemy Laboratory]|r",
              req = "Alchemy, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Ras Frostwhisper", loc = "Scholomance" },
              },
            },
            {
              title = "|cFF1EFF00[Master Forge]|r",
              req = "Blacksmithing, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Golem Lord Argelmach", loc = "Blackrock Depths" },
              },
            },
            {
              title = "|cFF1EFF00[Arcane Forge]|r",
              req = "Enchanting, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Nanaya", loc = "Shaper's Terrace, Un'Goro Crater" },
              },
            },
            {
              title = "|cFF1EFF00[Anarchist's Workbench]|r",
              req = "Engineering, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Ezra Grimm", loc = "Stratholme" },
              },
            },
            {
              title = "|cFF1EFF00[Tanning Rack]|r",
              req = "Leatherworking, skill 125",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Razorclaw the Butcher", loc = "Shadowfang Keep" },
              },
            },
            {
              title = "|cFF1EFF00[Sewing Machine]|r",
              req = "Leatherworking, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Vectus", loc = "Scholomance" },
              },
            },
            {
              title = "|cFF1EFF00[Spinning Wheel]|r",
              req = "Tailoring, skill 140",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Unstable Sentinel", loc = "City of Dalaran" },
              },
            },
            {
              title = "|cFF1EFF00[Loom]|r",
              req = "Tailoring, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Baroness Anastari", loc = "Stratholme" },
              },
            },
            {
              title = "|cFF1EFF00[Molten Foundry]|r",
              req = "Mining, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Ambassador Flamelash", loc = "Blackrock Depths" },
              },
            },
            {
              title = "|cFF1EFF00[Iron Oven]|r",
              req = "Cooking, skill 300",
              note = "Blueprint dropped by:",
              chips = {
                { color = "FFD700", name = "Quartermaster Zigris", loc = "Lower Blackrock Spire" },
              },
            },
          },
        },
      },
    },
  },
  notes = {
    "------------------------------------------------------------------------------------------------",
    "|cFF33FFFFNote 1|r - Why Flint and Tinder is a tool",
    "------------------------------------------------------------------------------------------------",
    "Flint and Tinder is a required Tools: item for crafting the kit (Simple Wood is the Reagents:",
    "item) - you can't craft it without one in your inventory, but it's not consumed. Matthew",
    "confirmed this directly 2026-12-06 via an in-game tooltip screenshot after this item's name",
    "flip-flopped between fetches (and one earlier same-day commit mistakenly changed it to Flint",
    "and Steel); this is now settled and should not be changed again without a fresh explicit",
    "confirmation from him.",
    "------------------------------------------------------------------------------------------------",
    "|cFF33FFFFNote 2|r - Expert kit level",
    "------------------------------------------------------------------------------------------------",
    "The Expert kit learns at a lower level than it can be used, which wow-professions.com flags as",
    "possibly a bug rather than intended.",
    "------------------------------------------------------------------------------------------------",
    "|cFF33FFFFNote 3|r - Tier 3 camp items",
    "------------------------------------------------------------------------------------------------",
    "wow-professions.com hasn't confirmed whether a tier 3 item also grants the tier 2 item's",
    "effect (e.g. whether a Master Forge also functions as an Anvil).",
  },
}
