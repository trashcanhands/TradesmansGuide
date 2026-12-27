FishingCooking = {
  buttonText = "Fishing+Cooking",
  headerText = "THE ANGLER & COOK",
  pages = {
    {
      label = "Overview",
      blocks = {
        {
          type = "banner",
          text = "GEAR LIST",
        },
        {
          type = "cards",
          cols = 2,
          cards = {
            {
              title = "|cFFFFFFFF[Fishing Pole]|r",
              req = "Fishing Supply / Trade Supply vendor",
            },
            {
              title = "|cFFFFFFFF[Shiny Bauble]|r",
              req = "Fishing Supply / Trade Supply vendor; no skill requirement",
            },
            {
              title = "|cFFFFFFFF[Nightcrawlers]|r",
              req = "Fishing 50 to use; keep fish from escaping; buy more as you go",
            },
            {
              title = "|cFFFFFFFF[Bright Baubles]|r / |cFFFFFFFF[Aquadynamic Fish Attractor]|r",
              req = "Bright Baubles: Fishing 100 to use",
              note = "Buy any you see and keep them for later",
            },
          },
        },
        {
          type = "spacer",
          height = 4,
        },
        {
          type = "text",
          text = "NOTE: |cFF33FFFF[Note 1]|r About this page (Notes tab)",
        },
        {
          type = "text",
          text = "Leveling brackets are on the Leveling tab, trainers on the Trainers tab, and the recipe and book vendors on the Vendors tab.",
        },
      },
    },
    {
      label = "Leveling",
      pills = {
        {
          label = "Fishing 1-75",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "text",
              text = "Pick one starting route below. Mulgore (Horde) and Elwynn Forest (Alliance) are recommended since everything is close together. Learn Fishing, buy the recipe(s) plus a |cFFFFFFFF[Fishing Pole]|r and |cFFFFFFFF[Shiny Bauble]|r, equip the bauble, then fish until 75. Learn Journeyman Fishing at character level 10. Buy any |cFFFFFFFF[Aquadynamic Fish Attractor]|r you see and keep it.",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFF0000[Durotar]|r (Horde)",
                  req = "Learn Fishing: Lau'Tiki (coast south of Sen'jin Village)\nRecipe: Slitherskin Mackerel from Zansoa (Sen'jin Village)\nFishing spot: |cFF33FF99[Coast next to Lau'Tiki, south of Sen'jin Village]|r\nCatch to 75: ~70 Raw Slitherskin Mackerel",
                  chips = {
                    { color = "FF0000", name = "Lau'Tiki", loc = "Durotar" },
                    { color = "FF0000", name = "Zansoa", loc = "Sen'jin Village, Durotar" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFF0000[Mulgore (recommended)]|r (Horde)",
                  req = "Learn Fishing: Uthan Stillwater (Stonebull Lake)\nRecipes: Brilliant Smallfish and Longjaw Mud Snapper from Harn Longcast (Bloodhoof Village)\nFishing spot: |cFF33FF99[Stonebull Lake]|r\nCatch to 75: ~45 Brilliant Smallfish, ~30 Longjaw Mud Snapper",
                  chips = {
                    { color = "FF0000", name = "Uthan Stillwater", loc = "Stonebull Lake, Mulgore" },
                    { color = "FF0000", name = "Harn Longcast", loc = "Bloodhoof Village, Mulgore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFF0000[Tirisfal Glades]|r (Horde)",
                  req = "Learn Fishing: Clyde Kellen (Brightwater Lake)\nRecipe: Brilliant Smallfish from Martine Tramblay (Death's Watch Waystation, SE of Brill)\nFishing spot: |cFF33FF99[Brightwater Lake, east of Brill]|r\nCatch to 75: ~30 Brilliant Smallfish, ~20 Longjaw, some |cFFFFFFFF[Sickly Looking Fish]|r and junk",
                  chips = {
                    { color = "FF0000", name = "Clyde Kellen", loc = "Brightwater Lake, Tirisfal Glades" },
                    { color = "FF0000", name = "Martine Tramblay", loc = "Death's Watch Waystation, Tirisfal Glades" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFD700[Zephras Isle]|r (Both)",
                  req = "Learn Fishing: Fenn Fairweather / Baelann Swiftcurrent (Shen'dar Village / Valanaar)\nPole and bauble from Belandiel Farflight or Baelann Swiftcurrent\nFishing spot: |cFF33FF99[Any lake or river on Zephras Isle]|r\nCatch to 75: ~45 Brilliant Smallfish, ~30 Longjaw. Keep all fish.",
                  note = "NOTE: No recipe vendor on Zephras Isle. Horde buy Brilliant Smallfish from Sewa Mistrunner and Longjaw Mud Snapper from Naal Mistrunner, both in Thunder Bluff; Alliance buy both recipes from Tharynn Bouden in Goldshire, once you reach the mainland.",
                  chips = {
                    { color = "FFD700", name = "Fenn Fairweather", loc = "Shen'dar Village, Zephras Isle" },
                    { color = "FFD700", name = "Baelann Swiftcurrent", loc = "Valanaar, Zephras Isle" },
                    { color = "FFD700", name = "Belandiel Farflight", loc = "Shen'dar Village, Zephras Isle" },
                    { color = "FF0000", name = "Sewa Mistrunner", loc = "Thunder Bluff, Mulgore" },
                    { color = "FF0000", name = "Naal Mistrunner", loc = "Thunder Bluff, Mulgore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF66B2FF[Elwynn Forest (recommended)]|r (Alliance)",
                  req = "Learn Fishing: Lee Brown (Crystal Lake)\nRecipes: Brilliant Smallfish and Longjaw Mud Snapper from Tharynn Bouden (Goldshire)\nFishing spot: |cFF33FF99[Crystal Lake, east of Goldshire]|r\nCatch to 75: ~45 Brilliant Smallfish, ~30 Longjaw",
                  chips = {
                    { color = "66B2FF", name = "Lee Brown", loc = "Crystal Lake, Elwynn Forest" },
                    { color = "66B2FF", name = "Tharynn Bouden", loc = "Goldshire, Elwynn Forest" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF66B2FF[Dun Morogh]|r (Alliance)",
                  req = "Learn Fishing: Paxton Ganter (Iceflow Lake)\nRecipe: Brilliant Smallfish from Gretta Ganter (Iceflow Lake)\nFishing spot: |cFF33FF99[Iceflow Lake]|r\nCatch to 75: ~45 Brilliant Smallfish, ~30 Longjaw",
                  chips = {
                    { color = "66B2FF", name = "Paxton Ganter", loc = "Iceflow Lake, Dun Morogh" },
                    { color = "66B2FF", name = "Gretta Ganter", loc = "Iceflow Lake, Dun Morogh" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFF66B2FF[Teldrassil]|r (Alliance)",
                  req = "Learn Fishing: Astaia (Darnassus)\nRecipes from Nyoma; pole and bauble from Narret Shadowgrove (both Dolanaar; no Fishing trainer there)\nFishing spot: |cFF33FF99[Lake Al'Ameth, south of Dolanaar]|r\nCatch to 75: ~45 Brilliant Smallfish, ~30 Longjaw",
                  chips = {
                    { color = "66B2FF", name = "Astaia", loc = "Darnassus, Teldrassil" },
                    { color = "66B2FF", name = "Nyoma", loc = "Dolanaar, Teldrassil" },
                    { color = "66B2FF", name = "Narret Shadowgrove", loc = "Dolanaar, Teldrassil" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "NOTE: Every route's Fishing trainer also teaches Journeyman Fishing once you reach level 10.",
            },
          },
        },
        {
          label = "F 75-130 / C 1-100",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "banner",
              text = "FISHING",
            },
            {
              type = "text",
              text = "Fish in your nearest capital city until 130; nothing escapes from 75 onward. Expect ~20 Raw Brilliant Smallfish, ~60 Raw Longjaw Mud Snapper, ~30 Raw Bristle Whisker Catfish.",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFF0000[H]|r Thunder Bluff",
                  note = "Pond near the Auction House",
                  noIcon = true,
                },
                {
                  title = "|cFFFF0000[H]|r Undercity",
                  note = "Canals (a lot of junk, fewer fish)",
                  noIcon = true,
                },
                {
                  title = "|cFFFF0000[H]|r Orgrimmar",
                  note = "Pond in the Valley of Honor, by the Fishing trainer",
                  noIcon = true,
                },
                {
                  title = "|cFF66B2FF[A]|r Stormwind City",
                  note = "The canals",
                  noIcon = true,
                },
              },
            },
            {
              type = "label",
              text = "Recipes to buy",
            },
            {
              type = "text",
              text = "|cFFFFFFFF[Recipe: Bristle Whisker Catfish]|r (needed next bracket), and |cFFFFFFFF[Recipe: Longjaw Mud Snapper]|r if you don't have it yet.",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFF0000[H]|r Thunder Bluff",
                  note = "Naal Mistrunner sells both",
                  chips = {
                    { color = "FF0000", name = "Naal Mistrunner", loc = "Thunder Bluff, Mulgore" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFF0000[H]|r Undercity",
                  note = "Ronald Burch (Catfish), Lizbeth Cromwell (Longjaw)",
                  chips = {
                    { color = "FF0000", name = "Ronald Burch", loc = "Undercity, Tirisfal Glades" },
                    { color = "FF0000", name = "Lizbeth Cromwell", loc = "Undercity, Tirisfal Glades" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFF0000[H]|r Orgrimmar",
                  note = "No vendor; buy on the |cFFFFFF00[Auction House]|r or in Thunder Bluff",
                  noIcon = true,
                },
                {
                  title = "|cFF66B2FF[A]|r Stormwind",
                  note = "Catherine Leland (Catfish), Tharynn Bouden in Goldshire (Longjaw)",
                  chips = {
                    { color = "66B2FF", name = "Catherine Leland", loc = "Stormwind City, Elwynn Forest" },
                    { color = "66B2FF", name = "Tharynn Bouden", loc = "Goldshire, Elwynn Forest" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "banner",
              text = "COOKING",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "Cooking 1-50",
                  note = "Learn Cooking from Aska Mistrunner (Thunder Bluff), Eunice Burch (Undercity) or Zamja (Orgrimmar); Alliance from Stephen Ryback (Stormwind City). Learn |cFFFFFFFF[Recipe: Brilliant Smallfish]|r (or |cFFFFFFFF[Recipe: Slitherskin Mackerel]|r if that's what you caught) and cook all of it. Target: 50. Catch and cook a few more if you're short.",
                  chips = {
                    { color = "FF0000", name = "Aska Mistrunner", loc = "Thunder Bluff, Mulgore" },
                    { color = "FF0000", name = "Eunice Burch", loc = "Undercity, Tirisfal Glades" },
                    { color = "FF0000", name = "Zamja", loc = "Orgrimmar, Durotar" },
                    { color = "66B2FF", name = "Stephen Ryback", loc = "Stormwind City, Elwynn Forest" },
                  },
                  noIcon = true,
                },
                {
                  title = "Cooking 50-100",
                  note = "Learn Journeyman Cooking from the same trainer. Learn |cFFFFFFFF[Recipe: Longjaw Mud Snapper]|r and cook all your Longjaw. Target: above 100; you'll catch more later if short.\nBen Trias (Stormwind) sells 20 |cFFFFFFFF[Alterac Swiss]|r - buy them now; you'll need them for the Artisan Cooking quest.",
                  chips = {
                    { color = "66B2FF", name = "Ben Trias", loc = "Stormwind City, Elwynn Forest" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "F 130-205 / C 100-175",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "text",
              text = "NOTE: Needs Expert Fishing (character level 20, Fishing 125) first. Cooking has no trained rank here - you just need Cooking 125 to read the Expert Cookbook (see below).",
            },
            {
              type = "banner",
              text = "SHARED STEP",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "Shared step: |cFF33FF99[Booty Bay, Stranglethorn Vale]|r",
                  req = "1. Boat from Ratchet (The Barrens) to Booty Bay\n2. Buy and read |cFF1EFF00[Expert Fishing - The Bass and You]|r from Old Man Heming\n3. Buy |cFF1EFF00[Recipe: Mithril Head Trout]|r and |cFF1EFF00[Recipe: Filet of Redgill]|r from Kelsey Yance",
                  note = "Check the |cFFFFFF00[Auction House]|r first for all three - if prices are close, buy there and skip the vendor trip.",
                  chips = {
                    { color = "FFD700", name = "Old Man Heming", loc = "Booty Bay, Stranglethorn Vale" },
                    { color = "FFD700", name = "Kelsey Yance", loc = "Booty Bay, Stranglethorn Vale" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "banner",
              text = "FISHING ROUTE - PICK A VARIANT",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "Variant A - |cFF33FF99[Stonetalon Mountains]|r + |cFF33FF99[Desolace]|r",
                  req = "Fly Ratchet to Sun Rock Retreat; buy 7 |cFFFFFFFF[Nightcrawlers]|r from Kulwia (2 used by 150, keep 5 for Dustwallow Marsh). Fish open water with a Nightcrawler until Fishing 205: ~95 Raw Longjaw Mud Snapper, ~145 Raw Bristle Whisker Catfish.\nFly to Shadowprey Village; buy the |cFF1EFF00[Expert Cookbook]|r from Wulan (top floor, eastern-most building), and 20 |cFFFFFFFF[Alterac Swiss]|r from Innkeeper Sikewa - you'll need them for the Artisan Cooking quest.",
                  chips = {
                    { color = "FF0000", name = "Kulwia", loc = "Sun Rock Retreat, Stonetalon Mountains" },
                    { color = "FF0000", name = "Wulan", loc = "Shadowprey Village, Desolace" },
                    { color = "FF0000", name = "Innkeeper Sikewa", loc = "Shadowprey Village, Desolace" },
                  },
                  noIcon = true,
                },
                {
                  title = "Variant B - |cFF33FF99[Ashenvale]|r",
                  req = "Fly Ratchet to Astranaar, ride SE to Silverwind Refuge by Mystral Lake; buy the |cFF1EFF00[Expert Cookbook]|r and 7 |cFFFFFFFF[Nightcrawlers]|r from Shandrina (2 used by 150, keep 5 for Dustwallow Marsh). Fish open water in Mystral Lake until Fishing 205: ~95 Longjaw, ~145 Bristle Whisker Catfish.",
                  chips = {
                    { color = "66B2FF", name = "Shandrina", loc = "Silverwind Refuge, Ashenvale" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "banner",
              text = "COOKING",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "Cooking 100-175 (both variants)",
                  req = "Cook Longjaw Mud Snapper if still below 100. Read the |cFF1EFF00[Expert Cookbook]|r at Cooking 125 - without it you stop gaining skill past 150, which matters most if you go AFK while cooking. Learn |cFF1EFF00[Recipe: Bristle Whisker Catfish]|r and make as many as you can. Target: close to 175; you'll catch more later if short.",
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Artisan Fishing Quest",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "1. Nightcrawlers",
                  req = "If out of Nightcrawlers, buy 5 from Kilxx (Ratchet) or Helenia Olden (Dustwallow Marsh, Alliance)",
                  chips = {
                    { color = "FFD700", name = "Kilxx", loc = "Ratchet, The Barrens" },
                    { color = "66B2FF", name = "Helenia Olden", loc = "Dustwallow Marsh" },
                  },
                  noIcon = true,
                },
                {
                  title = "2. Fish in Dustwallow Marsh",
                  req = "Fish inland open water in |cFF33FF99[Dustwallow Marsh]|r until Fishing 225, with a Nightcrawler on your pole at all times (fish escape until 225); don't fish the ocean",
                  noIcon = true,
                },
                {
                  title = "3. Accept the quest",
                  req = "Accept |cFFFFD700[! Nat Pagle, Angler Extreme]|r from Nat Pagle at Tidefury Cove\nRequires character level 35, Fishing 225. Unlocks Artisan Fishing.",
                  chips = {
                    { color = "FFD700", name = "Nat Pagle", loc = "Tidefury Cove, Dustwallow Marsh" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "label",
              text = "4. Catch one quest fish in each of four zones",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Feralas Ahi]|r",
                  note = "Just west of the bridge (needs a lure - |cFFFFFFFF[Aquadynamic Fish Attractor]|r or |cFFFFFFFF[Bright Baubles]|r from Sheendra Tallgrass / Vivianna)",
                  chips = {
                    { color = "33FF99", name = "Verdantis River", loc = "Feralas" },
                    { color = "FF0000", name = "Sheendra Tallgrass", loc = "Camp Mojache, Feralas" },
                    { color = "66B2FF", name = "Vivianna", loc = "Feathermoon Stronghold, Feralas" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Misty Reed Mahi Mahi]|r",
                  note = "East coast of Swamp of Sorrows; small islands offshore keep clear of murlocs - confirm you're still in the Strand",
                  chips = {
                    { color = "33FF99", name = "Misty Reed Strand" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Sar'theris Striker]|r",
                  note = "Coast near Shadowprey Village; the tower on the northern coast also works (good for |cFF66B2FF[A]|r)",
                  chips = {
                    { color = "33FF99", name = "Desolace" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Savage Coast Blue Sailfin]|r",
                  note = "West coast (Savage Coast and Southern Savage Coast); move on if you only catch Raw Mithril Head Trout/Catfish (common near Grom'gol Base Camp)",
                  chips = {
                    { color = "33FF99", name = "Stranglethorn Vale" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "F 225-255 / C 175-225",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "banner",
              text = "FISHING",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "1. Keep fishing",
                  req = "After the Artisan Fishing quest, keep fishing |cFF33FF99[Dustwallow Marsh]|r until Fishing 255 (don't fish the ocean - you'll catch Raw Rockscale Cod instead of Raw Mithril Head Trout)",
                  noIcon = true,
                },
              },
            },
            {
              type = "banner",
              text = "COOKING",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "2. Cook",
                  req = "Cook at |cFF33FF99[Brackenwall Village]|r (|cFFFF0000[H]|r) or |cFF33FF99[Theramore Isle]|r (|cFF66B2FF[A]|r), or use a campfire if you have one",
                  noIcon = true,
                },
                {
                  title = "3. Catfish",
                  req = "Cook Bristle Whisker Catfish if Cooking is still below 175",
                  noIcon = true,
                },
                {
                  title = "4. Mithril Head Trout",
                  req = "Learn |cFF1EFF00[Recipe: Mithril Head Trout]|r and make as many as you can; stop at Cooking 225 and keep the remaining Raw Mithril Head Trout",
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Artisan Cooking Quest",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "text",
              text = "Requires character level 35 and Cooking 225.",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "1. |cFFFFD700[! Clamlette Surprise]|r",
                  req = "Fly to |cFF33FF99[Gadgetzan, Tanaris]|r; pick up |cFFFFD700[! Clamlette Surprise]|r from Dirge Quikcleave\nIf high-level and you don't see it, turn on low-level quests in your quest log options.\nReward: Artisan Cooking.",
                  chips = {
                    { color = "FFD700", name = "Dirge Quikcleave", loc = "Gadgetzan, Tanaris" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "label",
              text = "Gather",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Giant Egg]|r",
                  req = "12",
                  note = "Dropped by Rocs, Fire Rocs, or Searing Rocs in Tanaris",
                },
                {
                  title = "|cFFFFFFFF[Zesty Clam Meat]|r",
                  req = "10",
                  note = "From Big-mouth Clams, dropped by Steeljaw Snappers/Surf Gliders",
                },
                {
                  title = "|cFFFFFFFF[Alterac Swiss]|r",
                  req = "20",
                  note = "Bought earlier",
                },
              },
            },
          },
        },
        {
          label = "Fishing 255-300",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "label",
              text = "Fishing 255 - 300 in Feralas",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "1. Fly",
                  req = "Fly to |cFF33FF99[Camp Mojache]|r (|cFFFF0000[H]|r) or |cFF33FF99[Feathermoon Stronghold]|r (|cFF66B2FF[A]|r)",
                  noIcon = true,
                },
                {
                  title = "2. Buy Bright Baubles",
                  req = "Buy 12 |cFFFFFFFF[Bright Baubles]|r from Sheendra Tallgrass (|cFFFF0000[H]|r) or Vivianna (|cFF66B2FF[A]|r)",
                  chips = {
                    { color = "FF0000", name = "Sheendra Tallgrass", loc = "Camp Mojache, Feralas" },
                    { color = "66B2FF", name = "Vivianna", loc = "Feathermoon Stronghold, Feralas" },
                  },
                  noIcon = true,
                },
                {
                  title = "3. Fish",
                  req = "Fish the marked lake with a Bright Bauble until Fishing 300 (fresh bauble about every 10 minutes). Any other inland water in Feralas works |cFFFF8000except Jademir Lake|r.",
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Cooking 225-300",
          blocks = {
            {
              type = "text",
              text = "|cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "Cooking 225-250",
                  req = "Cook the remaining Raw Mithril Head Trout until 250.",
                  noIcon = true,
                },
                {
                  title = "Cooking 250-300",
                  req = "Learn |cFF1EFF00[Recipe: Filet of Redgill]|r and cook Raw Redgill until 300.",
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "NOTE: If you run out of Raw Redgill before 300, fish a bit more in Feralas.",
            },
          },
        },
      },
    },
    {
      label = "Trainers",
      pills = {
        {
          label = "Fishing",
          blocks = {
            {
              type = "banner",
              text = "Fishing: 1 - 75",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Apprentice Fishing]|r",
                  req = "Cost: 1s",
                  note = "Every route's Fishing trainer also teaches Journeyman Fishing once you reach level 10.",
                  noIcon = true,
                },
              },
            },
            {
              type = "chips",
              label = "Alliance trainers",
              chips = {
                { color = "66B2FF", name = "Lee Brown", loc = "Crystal Lake, Elwynn Forest" },
                { color = "66B2FF", name = "Paxton Ganter", loc = "Iceflow Lake, Dun Morogh" },
                { color = "66B2FF", name = "Androl Oakhand", loc = "Rut'theran Village, Teldrassil" },
                { color = "66B2FF", name = "Arnold Leland", loc = "Stormwind City, Elwynn Forest" },
                { color = "66B2FF", name = "Astaia", loc = "Darnassus, Teldrassil" },
                { color = "66B2FF", name = "Grimnur Stonebrand", loc = "Ironforge, Dun Morogh" },
                { color = "66B2FF", name = "Brannock", loc = "Feathermoon Stronghold, Feralas" },
                { color = "66B2FF", name = "Donald Rabonne", loc = "Southshore, Hillsbrad Foothills" },
                { color = "66B2FF", name = "Warg Deepwater", loc = "The Loch, Loch Modan" },
                { color = "66B2FF", name = "Matthew Hooper", loc = "Lake Everstill, Redridge Mountains" },
                { color = "66B2FF", name = "Harold Riggs", loc = "Menethil Harbor, Wetlands" },
              },
            },
            {
              type = "chips",
              label = "Horde trainers",
              chips = {
                { color = "FF0000", name = "Lau'Tiki", loc = "Durotar" },
                { color = "FF0000", name = "Uthan Stillwater", loc = "Stonebull Lake, Mulgore" },
                { color = "FF0000", name = "Clyde Kellen", loc = "Brightwater Lake, Tirisfal Glades" },
                { color = "FF0000", name = "Lumak", loc = "Orgrimmar, Durotar" },
                { color = "FF0000", name = "Armand Cromwell", loc = "Undercity, Tirisfal Glades" },
                { color = "FF0000", name = "Kah Mistrunner", loc = "Thunder Bluff, Mulgore" },
                { color = "FF0000", name = "Kil'Hiwana", loc = "Zoram'gar Outpost, Ashenvale" },
                { color = "FF0000", name = "Lui'Mala", loc = "Shadowprey Village, Desolace" },
                { color = "FF0000", name = "Katoom the Angler", loc = "Revantusk Village, The Hinterlands" },
              },
            },
            {
              type = "chips",
              label = "Neutral trainers",
              chips = {
                { color = "FFD700", name = "Baelann Swiftcurrent", loc = "Valanaar, Zephras Isle" },
                { color = "FFD700", name = "Fenn Fairweather", loc = "Shen'dar Village, Zephras Isle" },
                { color = "FFD700", name = "Krix", loc = "Powderfuse Port, Riverglades" },
                { color = "FFD700", name = "Myizz Luckycatch", loc = "Booty Bay, Stranglethorn Vale" },
              },
            },
            {
              type = "banner",
              text = "Fishing: 75 - 130",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Journeyman Fishing]|r",
                  req = "Requires Character Level 10; Raises Cap [75] > [150]. Also requires: Fishing 50, 5s. Any Fishing trainer teaches it.",
                  noIcon = true,
                },
              },
            },
            {
              type = "banner",
              text = "Fishing: 130 - 205",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Expert Fishing - The Bass and You]|r",
                  req = "Requires Character Level 20; Fishing 125; 1g; Raises Cap [150] > [225]",
                  chips = {
                    { color = "FFD700", name = "Old Man Heming", loc = "Booty Bay, Stranglethorn Vale" },
                  },
                },
              },
            },
            {
              type = "banner",
              text = "Artisan Fishing Quest",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFFFFD700[! Nat Pagle, Angler Extreme]|r",
                  req = "Requires Character Level 35, Fishing 225",
                  chips = {
                    { color = "FFD700", name = "Nat Pagle", loc = "Tidefury Cove, Dustwallow Marsh" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "Cooking",
          blocks = {
            {
              type = "banner",
              text = "Cooking: 1 - 100",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Apprentice Cook]|r",
                  req = "No level/skill requirement; Raises Cap [0] > [75]",
                  note = "SOURCE: wow-professions.com's Forever guide. Every trainer teaches both Apprentice and Journeyman Cooking.",
                  noIcon = true,
                },
              },
            },
            {
              type = "chips",
              label = "Horde cooking trainers",
              chips = {
                { color = "FF0000", name = "Zamja", loc = "Orgrimmar, Durotar" },
                { color = "FF0000", name = "Aska Mistrunner", loc = "Thunder Bluff, Mulgore" },
                { color = "FF0000", name = "Eunice Burch", loc = "Undercity, Tirisfal Glades" },
                { color = "FF0000", name = "Cook Torka", loc = "Razor Hill, Durotar" },
                { color = "FF0000", name = "Pyall Silentstride", loc = "Bloodhoof Village, Mulgore" },
                { color = "FF0000", name = "Gorg", loc = "Rog'mar, Riverglades" },
                { color = "FF0000", name = "Mudduk", loc = "Grom'gol Base Camp, Stranglethorn Vale" },
                { color = "FF0000", name = "Duhng", loc = "The Barrens" },
                { color = "FF0000", name = "William Pickman", loc = "Brill, Tirisfal Glades" },
              },
            },
            {
              type = "chips",
              label = "Alliance cooking trainers",
              chips = {
                { color = "66B2FF", name = "Alegorn", loc = "Darnassus, Teldrassil" },
                { color = "66B2FF", name = "Daryl Riknussun", loc = "Ironforge, Dun Morogh" },
                { color = "66B2FF", name = "Stephen Ryback", loc = "Stormwind City, Elwynn Forest" },
                { color = "66B2FF", name = "Katherine Lee", loc = "Dalaran, Alterac Mountains" },
                { color = "66B2FF", name = "Paige", loc = "Dalaran, Alterac Mountains" },
                { color = "66B2FF", name = "Cook Ghilm", loc = "Gol'Bolar Quarry, Dun Morogh" },
                { color = "66B2FF", name = "Gremlock Pilsnor", loc = "Kharanos, Dun Morogh" },
                { color = "66B2FF", name = "Tomas", loc = "Goldshire, Elwynn Forest" },
                { color = "66B2FF", name = "Crystal Boughman", loc = "Lakeshire, Redridge Mountains" },
                { color = "66B2FF", name = "Zarrin", loc = "Dolanaar, Teldrassil" },
              },
            },
            {
              type = "chips",
              label = "Neutral cooking trainers",
              chips = {
                { color = "FFD700", name = "Nyalah Brightfire", loc = "Valanaar, Zephras Isle" },
                { color = "FFD700", name = "Zerril Softbreeze", loc = "Shen'dar Village, Zephras Isle" },
              },
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Journeyman Cook]|r",
                  req = "Raises Cap [75] > [150]",
                  note = "Every Cooking trainer teaches it. Learn it at 50, before 75",
                  noIcon = true,
                },
              },
            },
            {
              type = "banner",
              text = "Cooking: 100 - 175",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Expert Cookbook]|r",
                  req = "Cooking 125; Raises Cap [150] > [225]",
                  chips = {
                    { color = "FF0000", name = "Wulan", loc = "Shadowprey Village, Desolace" },
                    { color = "66B2FF", name = "Shandrina", loc = "Silverwind Refuge, Ashenvale" },
                  },
                },
              },
            },
            {
              type = "banner",
              text = "Artisan Cooking Quest",
            },
            {
              type = "cards",
              cols = 1,
              cards = {
                {
                  title = "|cFF1EFF00[Artisan Cook]|r",
                  req = "Requires Character Level 35; Cooking 225; Raises Cap [225] > [300]",
                  chips = {
                    { color = "FFD700", name = "Dirge Quikcleave", loc = "Gadgetzan, Tanaris" },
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
      label = "Vendors",
      blocks = {
        {
          type = "cards",
          cols = 1,
          cards = {
            {
              chips = {
                { color = "FF0000", loc = "Sen'jin Village, Durotar", name = "Zansoa" },
                { color = "FF0000", loc = "Death's Watch Waystation, Tirisfal Glades", name = "Martine Tramblay" },
                { color = "66B2FF", loc = "Ironforge, Dun Morogh", name = "Tansy Puddlefizz" },
                { color = "66B2FF", loc = "Teldrassil", name = "Nessa Shadowsong" },
                { color = "66B2FF", loc = "Westfall", name = "Kriggon Talsone" },
              },
              title = "|cFFFFFFFF[Recipe: Slitherskin Mackerel]|r",
            },
            {
              title = "|cFFFFFFFF[Recipe: Brilliant Smallfish]|r",
              note = "Starting-zone recipe; pick whichever vendor matches your starting route. Zephras Isle has no local vendor.",
              chips = {
                { color = "FF0000", loc = "Bloodhoof Village, Mulgore", name = "Harn Longcast" },
                { color = "FF0000", loc = "Death's Watch Waystation, Tirisfal Glades", name = "Martine Tramblay" },
                { color = "FF0000", loc = "Thunder Bluff", name = "Sewa Mistrunner" },
                { color = "FF0000", loc = "Thunder Bluff", name = "Naal Mistrunner" },
                { color = "FF0000", loc = "Undercity", name = "Lizbeth Cromwell" },
                { color = "FF0000", loc = "Undercity", name = "Ronald Burch" },
                { color = "66B2FF", loc = "Goldshire, Elwynn Forest", name = "Tharynn Bouden" },
                { color = "66B2FF", loc = "Iceflow Lake, Dun Morogh", name = "Gretta Ganter" },
                { color = "66B2FF", loc = "Dolanaar, Teldrassil", name = "Nyoma" },
                { color = "66B2FF", loc = "Stormwind City", name = "Catherine Leland" },
                { color = "66B2FF", loc = "Loch Modan", name = "Khara Deepwater" },
              },
            },
            {
              title = "|cFFFFFFFF[Recipe: Longjaw Mud Snapper]|r",
              note = "Many vendors carry this, including starting-zone vendors and capitals.",
              chips = {
                { color = "FF0000", loc = "Bloodhoof Village, Mulgore", name = "Harn Longcast" },
                { color = "66B2FF", loc = "Goldshire, Elwynn Forest", name = "Tharynn Bouden" },
                { color = "66B2FF", loc = "Dolanaar, Teldrassil", name = "Nyoma" },
                { color = "FF0000", loc = "Thunder Bluff", name = "Naal Mistrunner" },
                { color = "FF0000", loc = "Undercity", name = "Lizbeth Cromwell" },
                { color = "FF0000", loc = "Silverpine Forest", name = "Killian Sanatha" },
                { color = "66B2FF", loc = "Ironforge, Dun Morogh", name = "Tansy Puddlefizz" },
                { color = "66B2FF", loc = "Loch Modan", name = "Khara Deepwater" },
              },
            },
            {
              title = "|cFFFFFFFF[Recipe: Bristle Whisker Catfish]|r",
              note = "No Orgrimmar vendor - buy on the Auction House or in Thunder Bluff instead.",
              chips = {
                { color = "FF0000", loc = "Thunder Bluff", name = "Naal Mistrunner" },
                { color = "FF0000", loc = "Undercity", name = "Ronald Burch" },
                { color = "66B2FF", loc = "Stormwind City", name = "Catherine Leland" },
                { color = "FF0000", loc = "Hillsbrad Foothills", name = "Derak Nightfall" },
                { color = "66B2FF", loc = "Hillsbrad Foothills", name = "Lindea Rabonne" },
                { color = "FFD700", loc = "Ratchet, The Barrens", name = "Kilxx" },
              },
            },
            {
              title = "|cFF1EFF00[Expert Fishing - The Bass and You]|r",
              req = "Cost: 1g",
              chips = {
                { color = "FFD700", loc = "Booty Bay, Stranglethorn Vale", name = "Old Man Heming" },
              },
            },
            {
              chips = {
                { color = "FFD700", loc = "Booty Bay, Stranglethorn Vale", name = "Kelsey Yance" },
                { color = "FF0000", loc = "Orgrimmar, Durotar", name = "Shankys" },
                { color = "FF0000", loc = "Undercity", name = "Lizbeth Cromwell" },
                { color = "FF0000", loc = "Ashenvale", name = "Wik'Tar" },
                { color = "FF0000", loc = "Shadowprey Village, Desolace", name = "Wulan" },
                { color = "66B2FF", loc = "Darkshore", name = "Heldan Galesong" },
                { color = "66B2FF", loc = "Hillsbrad Foothills", name = "Lindea Rabonne" },
                { color = "66B2FF", loc = "Ironforge, Dun Morogh", name = "Tansy Puddlefizz" },
                { color = "66B2FF", loc = "Wetlands", name = "Stuart Fleming" },
              },
              title = "|cFFFFFFFF[Recipe: Mithril Head Trout]|r",
            },
            {
              chips = {
                { color = "FFD700", loc = "Booty Bay, Stranglethorn Vale", name = "Kelsey Yance" },
              },
              title = "|cFFFFFFFF[Recipe: Filet of Redgill]|r",
            },
            {
              title = "|cFF1EFF00[Expert Cookbook]|r",
              note = "Only need one of these - whichever matches your 130-205 route variant.",
              chips = {
                { color = "FF0000", loc = "Shadowprey Village, Desolace", name = "Wulan" },
                { color = "66B2FF", loc = "Silverwind Refuge, Ashenvale", name = "Shandrina" },
              },
            },
          },
        },
      },
    },
  },
  notes = {
    "------------------------------------------------------------------------------------------------",
    "|cFF33FFFFNote 1|r - About this page",
    "------------------------------------------------------------------------------------------------",
    "This page follows wow-professions.com's combined Fishing + Cooking route: the efficient path",
    "for leveling both at once, catching fish and immediately cooking them as you go. It does not",
    "replace the standalone Fishing and Cooking pages, which cover each profession on its own if",
    "you are only leveling one of them.",
    "Catch and cook counts are the site's own approximations (about, should).",
  },
}
