Fishing = {
  buttonText = "Fishing",
  headerText = "THE ANGLER",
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
              req = "Fishing 50 to use; if fish keep escaping",
            },
            {
              title = "|cFFFFFFFF[Bright Baubles]|r",
              req = "Fishing 100 to use; needed from skill ~150 onward",
              note = "Dustwallow Marsh and other Expert Fishing zones, Feralas for the Artisan quest, and the 225-300 zones: Felwood, The Hinterlands, Tanaris, Un'Goro Crater, Western Plaguelands",
            },
          },
        },
        {
          type = "text",
          text = "Leveling brackets are on the Leveling tab, trainers on the Trainers tab, and the Expert Fishing book on the Vendors tab.",
        },
      },
    },
    {
      label = "Leveling",
      pills = {
        {
          label = "1 - 75",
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
                  title = "Gear up",
                  note = "Buy a |cFFFFFFFF[Fishing Pole]|r and |cFFFFFFFF[Shiny Baubles]|r from a vendor, equip the pole and apply the bauble.",
                  noIcon = true,
                },
                {
                  title = "Where to fish",
                  note = "Any starting zone. Capital cities do not count as starting zones.",
                  chips = {
                    { color = "33FF99", name = "Dun Morogh" },
                    { color = "33FF99", name = "Durotar" },
                    { color = "33FF99", name = "Elwynn Forest" },
                    { color = "33FF99", name = "Mulgore" },
                    { color = "33FF99", name = "Teldrassil" },
                    { color = "33FF99", name = "Tirisfal Glades" },
                    { color = "33FF99", name = "Zephras Isle" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "Apprentice Fishing trainers are listed on the Trainers tab.",
            },
          },
        },
        {
          label = "75 - 150",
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
                  title = "Where to fish",
                  note = "A capital city, or one of these zones:",
                  chips = {
                    { color = "33FF99", name = "The Barrens" },
                    { color = "33FF99", name = "Darkshore" },
                    { color = "33FF99", name = "Ironforge" },
                    { color = "33FF99", name = "Loch Modan" },
                    { color = "33FF99", name = "Silverpine Forest" },
                    { color = "33FF99", name = "Westfall" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "text",
              text = "Journeyman Fishing trainers are listed on the Trainers tab.",
            },
          },
        },
        {
          label = "150 - 225",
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
                  title = "|cFF1EFF00[Expert Fishing - The Bass and You]|r",
                  req = "Requires Character Level 20; Fishing 125; 1g; Raises Cap [150] > [225]",
                  note = "Buy a stack of Bright Baubles from Old Man Heming before leaving. Also sold on the Auction House.",
                  chips = {
                    { color = "FFD700", name = "Old Man Heming", loc = "Booty Bay, Stranglethorn Vale" },
                  },
                },
                {
                  title = "Where to fish",
                  note = "Dustwallow Marsh with Bright Baubles applied, recommended since the Artisan Fishing quest starts there. Other options:",
                  chips = {
                    { color = "33FF99", name = "Dustwallow Marsh" },
                    { color = "33FF99", name = "Alterac Mountains" },
                    { color = "33FF99", name = "Arathi Highlands" },
                    { color = "33FF99", name = "Desolace" },
                    { color = "33FF99", name = "Stranglethorn Vale" },
                    { color = "33FF99", name = "Swamp of Sorrows" },
                    { color = "33FF99", name = "Thousand Needles" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "225 Quest",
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
                  title = "|cFFFFD700[! Nat Pagle, Angler Extreme]|r",
                  req = "Requires Character Level 35, Fishing 225",
                  chips = {
                    { color = "FFD700", name = "Nat Pagle", loc = "Tidefury Cove, Dustwallow Marsh" },
                  },
                  noIcon = true,
                },
              },
            },
            {
              type = "label",
              text = "Catch one quest fish in each of four zones:",
            },
            {
              type = "cards",
              cols = 2,
              cards = {
                {
                  title = "|cFFFFFFFF[Feralas Ahi]|r",
                  note = "Just west of the bridge where the main road crosses it (use Bright Baubles or most will get away)",
                  chips = {
                    { color = "33FF99", name = "Verdantis River", loc = "Feralas" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Misty Reed Mahi Mahi]|r",
                  note = "East coast; fish from the small offshore islands to stay clear of murlocs",
                  chips = {
                    { color = "33FF99", name = "Misty Reed Strand", loc = "Swamp of Sorrows" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Sar'theris Striker]|r",
                  note = "Coast near Shadowprey Village; the tower on the northern coast also works (good for Alliance)",
                  chips = {
                    { color = "33FF99", name = "Desolace" },
                  },
                  noIcon = true,
                },
                {
                  title = "|cFFFFFFFF[Savage Coast Blue Sailfin]|r",
                  note = "West coast; move elsewhere if you only catch Raw Mithril Head Trout/Catfish (common near Grom'gol)",
                  chips = {
                    { color = "33FF99", name = "Savage Coast", loc = "Stranglethorn Vale" },
                  },
                  noIcon = true,
                },
              },
            },
          },
        },
        {
          label = "225 - 300",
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
                  title = "Where to fish",
                  note = "Use Bright Baubles in any of these zones:",
                  chips = {
                    { color = "33FF99", name = "Felwood" },
                    { color = "33FF99", name = "Feralas" },
                    { color = "33FF99", name = "The Hinterlands" },
                    { color = "33FF99", name = "Tanaris" },
                    { color = "33FF99", name = "Un'Goro Crater" },
                    { color = "33FF99", name = "Western Plaguelands" },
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
      label = "Trainers",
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
              note = "Every trainer also teaches Journeyman Fishing. Each starting zone, and several other zones, has its own trainer, usually next to the water.",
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
          text = "Fishing: 75 - 150",
        },
        {
          type = "cards",
          cols = 1,
          cards = {
            {
              title = "|cFF1EFF00[Journeyman Fishing]|r",
              req = "Requires Character Level 10; Raises Cap [75] > [150]. Also requires: Fishing 50, 5s",
              note = "Any Fishing trainer teaches this (listing capital cities since you've likely left your starting-zone trainer by now):",
              noIcon = true,
            },
          },
        },
        {
          type = "chips",
          chips = {
            { color = "66B2FF", name = "Darnassus" },
            { color = "66B2FF", name = "Ironforge" },
            { color = "66B2FF", name = "Stormwind City" },
            { color = "FF0000", name = "Orgrimmar" },
            { color = "FF0000", name = "Thunder Bluff" },
            { color = "FF0000", name = "Undercity" },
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
              note = "Also requires Character Level 20 and Fishing 125. Also sold on the Auction House.",
              chips = {
                { loc = "Booty Bay, Stranglethorn Vale", name = "Old Man Heming", color = "FFD700" },
              },
              req = "Cost: 1g",
              title = "|cFF1EFF00[Expert Fishing - The Bass and You]|r",
            },
          },
        },
      },
    },
  },
}
