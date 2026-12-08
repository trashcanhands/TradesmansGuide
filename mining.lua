Mining = {
    buttonText = "Mining",
    headerText = "THE MINER",

    sections = {
        {
            title = "Levels: [1-65]  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Preface
------------------------------------------------------------------------------------------------
Buy a |cFFFFFFFFMining Pick|r from your trainer or a Mining Supplier (listed in the Trainers
section). It must be in your bags, but you do not need to equip it.
|cFFFFFFFF[Find Minerals]|r is learned with Mining but is off by default. Turn it on in the
Professions window and put it on your action bar. You can only track one thing at a
time, so not minerals and herbs together, and tracking turns off when you die.
With gold to spare you can skip to about 105 by smelting bought ore: see the Smelting
section.
------------------------------------------------------------------------------------------------
TRAIN: |cFF1EFF00[Apprentice Mining]|r (10c)
      |cFFFF0000[H]|r |cFF33FF99[Norzsh]|r / |cFF33FF99[The Den, Durotar]|r
      |cFFFF0000[H]|r |cFF33FF99[Vartha Rockmane]|r / |cFF33FF99[Camp Narache, Mulgore]|r
      |cFFFF0000[H]|r |cFF33FF99[Walter Mason]|r / |cFF33FF99[Deathknell, Tirisfal Glades]|r

      |cFF66B2FF[A]|r |cFF33FF99[Kelsey Fargo]|r / |cFF33FF99[Elwynn Forest]|r
      |cFF66B2FF[A]|r |cFF33FF99[Sally Swiftwrench]|r / |cFF33FF99[Dun Morogh]|r
      |cFF66B2FF[A]|r |cFF33FF99[Fanorran Stilloak]|r / |cFF33FF99[Aldrassil, Teldrassil]|r
NOTE: These junior trainers only teach up to skill 75.
Zephras Isle (Skyborne): there is no trainer in Thendal Village. Take the quest
|cFFFFD700[! Harvesting Windstones]|r and pick |cFFFFFFFF[Mining for Dummies]|r as the reward.
------------------------------------------------------------------------------------------------
TRAIN: |cFF1EFF00[Journeyman Mining]|r (Requires Mining 50; 5s; Raises Cap [75] > [150])
Learn it from a main trainer, not a junior trainer: see the Trainers section.
------------------------------------------------------------------------------------------------
Ore List:
|cFFFFFFFF[Copper Vein]|r
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFFFF0000[H]|r |cFF33FF99Durotar|r (recommended) - Do one or two laps, then smelt at Razor Hill. The cave
      with 5 Copper Veins has very fast respawns and a drop-down for quick returns.
|cFFFF0000[H]|r |cFF33FF99Mulgore|r - Loop around the edge of the zone; prefer the cave if you have no
      mount. Smelt at the Bael'dun Digsite forge north of the cave (the dwarves there
      are hostile).
|cFFFF0000[H]|r |cFF33FF99Tirisfal Glades|r - Do one lap, then smelt at Brill.

|cFF66B2FF[A]|r |cFF33FF99Elwynn Forest|r (recommended) - Loop the area; the cave is optional because
      respawns outside are fast. Smelt at Goldshire after a lap.
|cFF66B2FF[A]|r |cFF33FF99Dun Morogh|r - Two caves with very fast respawns can be farmed from inside.
      Smelt at Kharanos after a lap.
|cFF66B2FF[A]|r |cFF33FF99Teldrassil|r - There is no forge in the zone; the closest is at the Warrior's
      Terrace in Darnassus.

|cFFFFD700[N]|r |cFF33FF99Zephras Isle|r - Start at Thendal Village and mine around it; respawns are very
      fast. Smelt at Shen'dar Village after a lap.
------------------------------------------------------------------------------------------------]],
            materials = {
                { name = "Copper Ore" },
            },
            zones = {
                {name = "Durotar", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Durotar", aspect = 1.5}},
                {name = "Mulgore", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\MulgoreForge", aspect = 1.5}},
                {name = "Tirisfal Glades", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\TirisfalGlades", aspect = 1.5}},
                {name = "Elwynn Forest", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\ElwynnForest", aspect = 1.5}},
                {name = "Dun Morogh", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\DunMorogh", aspect = 1.5}},
                {name = "Teldrassil", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Teldrassil", aspect = 1.5}},
                {name = "Zephras Isle", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\ZephrasIsle", aspect = 1.5}}
            }
        },
        {
            title = "Levels: [65-125]  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Ore List:
|cFFFFFFFF[Tin Vein]|r (Mining 65)
|cFFFFFFFF[Silver Vein]|r (Mining 75)
|cFFFFFFFF[Incendicite Mineral Vein]|r (Wetlands cave)
------------------------------------------------------------------------------------------------
TRAIN: |cFF1EFF00[Expert Mining]|r (Requires Mining 125; 50s; Raises Cap [150] > [225])
Trainers: see the Trainers section.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
Respawns are fast, so mob levels matter: outlevel the mobs before farming a cave.
|cFF66B2FF[A]|r |cFF33FF99Wetlands|r - The best Alliance option by far if you can handle the cave. It is full
      of Tin and Incendicite veins with very fast respawns. Mobs are about level 20;
      outlevel them or they keep respawning on top of you.
|cFFFF0000[H]|r |cFF33FF99Silverpine Forest|r - The cave has 3 vein spawn points with about a 2-minute
      respawn. Mobs are level 21-22; outlevel them.
|cFF33FF99Westfall|r - Several Tin Veins in the cave respawn very fast; there are veins outside
      too, so once you clear the cave you can mine those next. Mobs are level 13-15, and in
      Forever they respawn much faster than normal - outlevel them by quite a few levels, or
      they will keep respawning right on top of you.
|cFFFF0000[H]|r |cFF33FF99Hillsbrad Foothills|r - Best if you prefer mining the normal way, but expect more
      competition since this is a popular area. The route loops around Tarren Mill, a Horde
      town; not clear how it works for Alliance, though you can probably avoid the guards.
      Only tested on a Horde character.
|cFF33FF99The Barrens|r - A straightforward route that is easy to follow. Popular, so expect
      competition. Mobs are level 22-26; outlevel them. Respawn rate is fast.
|cFF33FF99Ashenvale|r - No caves and few people, but the route may not support several miners
      at once. An Iron Deposit sometimes spawns in place of Tin; you cannot mine it yet.
|cFF33FF99Stonetalon Mountains|r - Follow the map.
------------------------------------------------------------------------------------------------]],
            materials = {
                { name = "Tin Ore", level = 65 },
                { name = "Silver Ore", level = 75 },
                { name = "Incendicite Ore" },
            },
            zones = {
                {name = "Wetlands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Wetlands", aspect = 1.5}},
                {name = "Silverpine Forest", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\SilverpineForest", aspect = 1.5}},
                {name = "Westfall", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Westfall", aspect = 1.5}},
                {name = "Hillsbrad Foothills", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\HillsbradFoothills", aspect = 1.5}},
                {name = "The Barrens", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\TheBarrens", aspect = 1.5}},
                {name = "Ashenvale", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Ashenvale", aspect = 1.5}},
                {name = "Stonetalon Mountains", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\StonetalonMountains", aspect = 1.5}}
            }
        },
        {
            title = "Levels: [125-175]  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Ore List:
|cFFFFFFFF[Iron Deposit]|r (Mining 125)
|cFFFFFFFF[Gold Vein]|r (Mining 155)
------------------------------------------------------------------------------------------------
SMELTING (optional):
Iron: buy about 20 Iron Ore and smelt until about 138. It rarely gives a point after that.
Gold: Smelt Gold is learned from the trainer at 155 and gives a point every time
until 170. About 25 Gold Ore takes you from 155 to around 177.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFF33FF99Riverglades|r - Recommended for higher-level characters or those with a mount; it's full
      of Iron Deposits. Follow the map.
|cFF33FF99Thousand Needles|r - The safest option for lower-level characters (around level 30).
|cFF33FF99Arathi Highlands|r - For higher-level characters or those with a mount. There are four
      caves: go to the end of each to see all the veins. Low-level players should skip
      all four caves, and low-level Alliance players should detour south of Hammerfall.
|cFF33FF99Desolace|r - Follow the map.
------------------------------------------------------------------------------------------------]],
            materials = {
                { name = "Iron Ore", level = 125 },
                { name = "Gold Ore", level = 155 },
            },
            zones = {
                {name = "Riverglades", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Riverglades", aspect = 1.5}},
                {name = "Thousand Needles", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\ThousandNeedles", aspect = 1.5}},
                {name = "Arathi Highlands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\ArathiHighlands", aspect = 1.5}},
                {name = "Desolace", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Desolace", aspect = 1.5}}
            }
        },
        {
            title = "Levels: [175-245]  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Ore List:
|cFFFFFFFF[Mithril Deposit]|r (Mining 175)
|cFFFFFFFF[Truesilver Deposit]|r (Mining 230)
------------------------------------------------------------------------------------------------
TRAIN: |cFF1EFF00[Artisan Mining]|r (Requires Mining 200; 5g; Raises Cap [225] > [300])
Trainers: see the Trainers section.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFF33FF99The Hinterlands|r - Lower-level players should skip the red route (elites around level
      62). Whether to skip the red-circled cave depends on your gear and class.
|cFF33FF99Tanaris|r - Below level 60, skip the four red-circled caves.
------------------------------------------------------------------------------------------------]],
            materials = {
                { name = "Mithril Ore", level = 175 },
                { name = "Truesilver Ore", level = 230 },
            },
            zones = {
                {name = "The Hinterlands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\TheHinterlands", aspect = 1.5}},
                {name = "Tanaris", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Tanaris", aspect = 1.5}}
            }
        },
        {
            title = "Levels: [245-275]  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Ore List:
|cFFFFFFFF[Small Thorium Vein]|r (Mining 245)
|cFFFFFFFF[Mithril Deposit]|r
|cFFFFFFFF[Truesilver Deposit]|r
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFF33FF99Un'Goro Crater|r - Two caves with 2-3 veins in total, both full of mobs: for level 60
      players with good gear, or Druids and Rogues in stealth. Lower-level players
      should skip the southern cave.
|cFF33FF99Blasted Lands|r - The Garrison Armory mine is hard to navigate, and Alliance players
      cannot mine inside it.
|cFF33FF99Felwood|r - The red-circled cave is small, has few mobs and usually holds 2 veins. Skip
      the other two Jaedenar caves, especially Shadow Hold, unless you have stealth.
------------------------------------------------------------------------------------------------]],
            materials = {
                { name = "Thorium Ore", level = 245 },
                { name = "Mithril Ore" },
                { name = "Truesilver Ore" },
            },
            zones = {
                {name = "Un'Goro Crater", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\UnGoroCrater", aspect = 1.5}},
                {name = "Blasted Lands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\BlastedLands", aspect = 1.5}},
                {name = "Felwood", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Felwood", aspect = 1.5}}
            }
        },
        {
            title = "Levels: [275-300]  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Ore List:
|cFFFFFFFF[Rich Thorium Vein]|r (Mining 275)
|cFFFFFFFF[Small Thorium Vein]|r
|cFFFFFFFF[Mithril Deposit]|r
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFF33FF99Un'Goro Crater|r - Nearly the same route as 245-275, now including Rich Thorium Veins.
|cFF33FF99Eastern Plaguelands|r - The red line is full of elites (around level 57-58). Skip it
      with weak gear unless you have stealth; experienced players can usually get through.
|cFF33FF99Winterspring|r - The cave is manageable for most classes, but the gorge has many
      elites and it is hard to farm without dying. The site advises most players
      against this zone. Hunters can use Feign Death to get through; other classes can
      first do the repeatable |cFFFFD700[! Shroud of the Winter Wilds]|r quest in Everlook.
|cFF33FF99Burning Steppes|r - The two red-circled caves are full of level 50 mobs; lower-level
      players may want to skip them.
------------------------------------------------------------------------------------------------]],
            materials = {
                { name = "Thorium Ore", level = 275 },
                { name = "Mithril Ore" },
            },
            zones = {
                {name = "Un'Goro Crater", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\UnGoroCraterRichThorium", aspect = 1.5}},
                {name = "Eastern Plaguelands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\EasternPlaguelands", aspect = 1.5}},
                {name = "Winterspring", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\Winterspring", aspect = 1.5}},
                {name = "Burning Steppes", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\Mining\\BurningSteppes", aspect = 1.5}}
            }
        },
        {
            title = "Smelting to 120 (optional)  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
With gold to spare, buy ore on the Auction House and smelt it to skip the first 120
skill points.
------------------------------------------------------------------------------------------------
[|cFF33FFFF1-65|r]    Buy about 140 |cFFFFFFFF[Copper Ore]|r and smelt 120-140 |cFFFFFFFF[Copper Bar]|r.
            Keep 70 Copper Bar for Bronze.
[|cFF33FFFF65-75|r]   Buy 70 |cFFFFFFFF[Tin Ore]|r and smelt 70 |cFFFFFFFF[Tin Bar]|r. Smelt Tin turns grey at 75.
[|cFF33FFFF75-105|r]  Smelt 70 |cFFFFFFFF[Bronze Bar]|r from your Copper and Tin Bars. You may need a
            few more; you end up around 100-110.
[|cFF33FFFF105-120|r] Smelt about 43 |cFFFFFFFF[Silver Bar]|r. Check the price of Silver Ore first.

Above 120 Silver gets expensive, so mine from there.
Smelt Tin, Smelt Bronze and Smelt Silver are learned from your trainer.
------------------------------------------------------------------------------------------------]]
        },
        {
            title = "Trainers  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Journeyman, Expert and Artisan trainers:
------------------------------------------------------------------------------------------------
      |cFFFF0000[H]|r |cFF33FF99[Makaru]|r / |cFF33FF99[Valley of Honor, Orgrimmar]|r
      |cFFFF0000[H]|r |cFF33FF99[Brek Stonehoof]|r / |cFF33FF99[Thunder Bluff]|r
      |cFFFF0000[H]|r |cFF33FF99[Brom Killian]|r / |cFF33FF99[War Quarter, Undercity]|r
      |cFFFF0000[H]|r |cFF33FF99[Krunn]|r / |cFF33FF99[Razor Hill, Durotar]|r
      |cFFFF0000[H]|r |cFF33FF99[Johan Focht]|r / |cFF33FF99[The Sepulcher, Silverpine Forest]|r

      |cFF66B2FF[A]|r |cFF33FF99[Gelman Stonehand]|r / |cFF33FF99[Dwarven District, Stormwind City]|r
      |cFF66B2FF[A]|r |cFF33FF99[Geofram Bouldertoe]|r / |cFF33FF99[The Great Forge, Ironforge]|r
      |cFF66B2FF[A]|r |cFF33FF99[Kurdram Stonehammer]|r / |cFF33FF99[Auberdine, Darkshore]|r
      |cFF66B2FF[A]|r |cFF33FF99[Yarr Hammerstone]|r / |cFF33FF99[Steelgrill's Depot, Dun Morogh]|r
      |cFF66B2FF[A]|r |cFF33FF99[Dank Drizzlecut]|r / |cFF33FF99[Gol'Bolar Quarry, Dun Morogh]|r
      |cFF66B2FF[A]|r |cFF33FF99[Matt Johnson]|r / |cFF33FF99[Darkshire, Duskwood]|r
      |cFF66B2FF[A]|r |cFF33FF99[Brock Stoneseeker]|r / |cFF33FF99[Thelsamar, Loch Modan]|r

      |cFFFFD700[N]|r |cFF33FF99[Grungle]|r / |cFF33FF99[Powderfuse Port, Riverglades]|r
      |cFFFFD700[N]|r |cFF33FF99[Pikkle]|r / |cFF33FF99[Gadgetzan, Tanaris]|r
      |cFFFFD700[N]|r |cFF33FF99[Halavuul Cragwind]|r / |cFF33FF99[Valanaar, Zephras Isle]|r
      |cFFFFD700[N]|r |cFF33FF99[Messana Crestwind]|r / |cFF33FF99[Shen'dar Village, Zephras Isle]|r
NOTE: Darnassus has no Mining trainer; the nearest is Kurdram Stonehammer in Auberdine.
------------------------------------------------------------------------------------------------
Training costs: Apprentice 10c, Journeyman 5s, Expert 50s,
Artisan 5g. No character level is required for any rank.
------------------------------------------------------------------------------------------------
Mining Pick vendors:
      |cFFFF0000[H]|r |cFF33FF99[Norzsh]|r / |cFF33FF99[Valley of Trials, Durotar]|r
      |cFFFF0000[H]|r |cFF33FF99[Flakk]|r / |cFF33FF99[Razor Hill, Durotar]|r
      |cFFFF0000[H]|r |cFF33FF99[Vartha Rockmane]|r / |cFF33FF99[Camp Narache, Mulgore]|r
      |cFFFF0000[H]|r |cFF33FF99[Wunna Darkmane]|r / |cFF33FF99[Bloodhoof Village, Mulgore]|r
      |cFFFF0000[H]|r |cFF33FF99[Walter Mason]|r / |cFF33FF99[Deathknell, Tirisfal Glades]|r
      |cFFFF0000[H]|r |cFF33FF99[Abigail Shiel]|r / |cFF33FF99[Brill, Tirisfal Glades]|r
      |cFFFF0000[H]|r |cFF33FF99[Gorina]|r / |cFF33FF99[Valley of Honor, Orgrimmar]|r
      |cFFFF0000[H]|r |cFF33FF99[Elizabeth Van Talen]|r / |cFF33FF99[Rogues' Quarter, Undercity]|r
      |cFFFF0000[H]|r |cFF33FF99[Kurm Stonehoof]|r / |cFF33FF99[Thunder Bluff]|r

      |cFF66B2FF[A]|r |cFF33FF99[Brother Danil]|r / |cFF33FF99[Northshire Valley, Elwynn Forest]|r
      |cFF66B2FF[A]|r |cFF33FF99[Tharynn Bouden]|r / |cFF33FF99[Goldshire, Elwynn Forest]|r
      |cFF66B2FF[A]|r |cFF33FF99[Thrawn Boltar]|r / |cFF33FF99[Kharanos, Dun Morogh]|r
      |cFF66B2FF[A]|r |cFF33FF99[Fanorran Stilloak]|r / |cFF33FF99[Aldrassil, Teldrassil]|r
      |cFF66B2FF[A]|r |cFF33FF99[Narret Shadowgrove]|r / |cFF33FF99[Dolanaar, Teldrassil]|r
      |cFF66B2FF[A]|r |cFF33FF99[Brooke Stonebraid]|r / |cFF33FF99[Dwarven District, Stormwind City]|r
      |cFF66B2FF[A]|r |cFF33FF99[Thurgrum Deepforge]|r / |cFF33FF99[The Great Forge, Ironforge]|r
      |cFF66B2FF[A]|r |cFF33FF99[Mythrin'dir]|r / |cFF33FF99[Darnassus]|r

      |cFFFFD700[N]|r |cFF33FF99[Uualia Suncrest]|r / |cFF33FF99[Thendal Village, Zephras Isle]|r
      |cFFFFD700[N]|r |cFF33FF99[Belandiel Farflight]|r / |cFF33FF99[Shen'dar Village, Zephras Isle]|r
------------------------------------------------------------------------------------------------
Skill bonuses:
|cFFFFFFFF[Enchant Gloves - Mining]|r +2 and |cFFFFFFFF[Enchant Gloves - Advanced Mining]|r +5, from an enchanter
|cFFFFFFFF[Goblin Mining Helmet]|r +5, made by Engineers; requires Engineering 205 to wear
|cFFFFFFFF[Miner's Cape]|r +2, drops from Miner Johnson in The Deadmines
|cFF66B2FF[A]|r only: |cFFFFFFFF[Twilight Mine Light]|r +4, reward from the quest |cFFFFD700[! A Miner Problem]|r in Riverglades
A +5 bonus lets you mine Iron Deposits at 120 instead of 125.
------------------------------------------------------------------------------------------------]]
        },
        {
            title = "Forever Additions  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
            description = [[------------------------------------------------------------------------------------------------
Ore now stacks to 20 (up from 10).
Every starting zone has a Junior Mining Trainer; they teach only up to skill 75 and
do not teach any smelting recipes.

New Ore:
|cFFFFFFFF[Heavy Thorium Ore]|r comes from |cFF1EFF00[Heavy Thorium Vein]|r, a rare spawn
in Mount Hyjal. It looks like a Rich Thorium Vein with green fel smoke around it.

Scarce Materials:
|cFFFFFFFF[Pyrite]|r (from Copper/Tin/Silver/Iron veins), |cFFFFFFFF[Bauxite]|r (from Mithril veins),
and |cFFFFFFFF[Pitchblende]|r (from Thorium/Truesilver veins and the Heavy Thorium Vein) - a chance to get one while mining
the listed veins, rather than being mined directly.

Pitchblende can also be mined directly from |cFF1EFF00[Dark Iron Deposit]|r nodes (not a
tracked leveling-route zone in this guide), found in Burning Steppes, Searing
Gorge, Alterac Valley, Arathi Basin, Blackrock Depths, Blackrock Spire, and
Molten Core.

New Bars:
Both smelting recipes are learned from any Mining trainer. The new bars are mainly used
in Blacksmithing, with some Engineering recipes too.
|cFFFFFFFF[Heavy Thorium Bar]|r: smelted from Heavy Thorium Ore at a Molten Foundry,
skill 300. The only known Molten Foundry is the Mining camp item.
|cFFFFFFFF[Azerothium Bar]|r: smelted from 2x Pitchblende and 1x Coal at a Forge, skill 275.
NOTE: Alchemists can transmute Heavy Thorium Bar into the existing Legionite Bar.

Other new spawns: Poor Copper Veins in the starting areas; Chunks of Amber
on Teldrassil, so Night Elves can mine at home. Both yield
Copper Ore but only grant skill points up to 20.

Camping items, placed next to a Campfire:
      |cFFFFFFFF[Lodestone]|r: skill 20, from the trainer. Melee Attack Power for you and
      players sitting nearby; does not stack with Blessing of Might
      |cFFFFFFFF[Rock Garden]|r: skill 140. Spawns a common mining node now and then and
      gives the Lodestone buff. Blueprint dropped by |cFF33FF99[Relic Guardian]|r /
      |cFF33FF99[Excavation Site, Wetlands]|r
      |cFFFFFFFF[Molten Foundry]|r: skill 300. Needed to smelt Heavy Thorium and gives the
      Lodestone buff. Blueprint dropped by |cFF33FF99[Ambassador Flamelash]|r /
      |cFF33FF99[Blackrock Depths]|r (also in camping.lua)
------------------------------------------------------------------------------------------------]]
        }
    }
}
