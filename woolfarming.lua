WoolFarming = {
  buttonText = "Wool Farming",
  headerText = "WOOL CLOTH FARMING",

  sections = {
    {
      title = "Best Spots: Level |cFF33FFFF21-25|r Mobs  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
      description = [[Enemy levels: |cFF33FFFF21-25|r
Drop rate: Wool Cloth about once every 4 kills, only a little Linen Cloth. A level |cFF33FFFF21|r
mob drops it as often as a level |cFF33FFFF25|r one, so pick the lowest-level spot you can handle -
you'll kill faster and farm more cloth per hour.
For Alliance, the Duskwood skeletons are probably best if you pull them one at a time
(there are casters mixed in). If you can handle pulling several at once, the Wetlands
gnolls are likely better. For Horde, try the Barrens or Hillsbrad Foothills.
If you're not yet strong enough for these, use the Level |cFF33FFFF16-20|r spots below instead.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFFFF0000[H]|r |cFF33FF99The Barrens - Bael Modan|r
      Bael'dun Excavators, Bael'dun Foremen and others at the dig site. The ones up
      on the hill are higher level - if you're lower level, stick to the excavation
      site below.
      Mob level: |cFF33FFFF21-23|r, up to |cFF33FFFF25|r on the hill

|cFF66B2FF[A]|r |cFF33FF99Duskwood - Tranquil Gardens Cemetery|r
      Skeletons, best pulled one at a time since casters are mixed in among them.

|cFFFF0000[H]|r |cFF33FF99Hillsbrad Foothills|r
      [1] Syndicate at Durnholde Keep. [2] Humans at the Hillsbrad Fields (Horde
      only, level |cFF33FFFF22-26|r).
      Mob level: |cFF33FFFF20-22|r

|cFF33FF99Wetlands|r - the river northeast of Dun Algaz
      Mosshide gnolls. Good if you can handle pulling several mobs at once.
      Mob level: |cFF33FFFF20-22|r

|cFF33FF99Stonetalon Mountains|r - north of the Charred Vale
      Bloodfury harpies.
      Mob level: |cFF33FFFF23-25|r

|cFF33FF99Ashenvale|r - north of Astranaar
      Thistlefur camps at Thistlefur Village and the entrance of their cave (the
      cave entrance itself isn't marked on the in-game map).
      Mob level: |cFF33FFFF23-24|r]],
      materials = {
        { name = "Wool Cloth" },
      },
      zones = {
        {name = "The Barrens", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Barrens_Level21to25", aspect = 1.5}},
        {name = "Duskwood", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Duskwood", aspect = 1.5}},
        {name = "Hillsbrad Foothills", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\HillsbradFoothills", aspect = 1.5}},
        {name = "Wetlands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Wetlands", aspect = 1.5}},
        {name = "Stonetalon Mountains", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Stonetalon_Level21to25", aspect = 1.5}},
        {name = "Ashenvale", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Ashenvale", aspect = 1.5}},
      }
    },
    {
      title = "Low Level Spots: Level |cFF33FFFF16-20|r Mobs  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
      description = [[Enemy levels: |cFF33FFFF16-20|r
Drop rate: Wool Cloth about once every 5 kills - expect a lot of Linen Cloth too,
since these mobs drop it almost as often. There's no major difference between these
spots, so it's not worth traveling to another zone for one - just farm whichever is
closest. The numbers in each zone's notes below only mark where a spot is on the
map, they aren't ranked best to worst.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFFFF0000[H]|r |cFF33FF99The Barrens|r
      [1] Witchwing harpies in the hills northwest of the Crossroads - go deeper
      into the camp, the ones on the east side don't drop Wool Cloth.
      [2] Venture Co. mobs northeast of the Sludge Fen, up by the mine - the ones
      around the water don't drop Wool Cloth.
      Mob level: |cFF33FFFF16-18|r

|cFFFF0000[H]|r |cFF33FF99Stonetalon Mountains - Boulderslide Ravine|r
      The cave entrance.

|cFFFF0000[H]|r |cFF33FF99Silverpine Forest - Fenris Isle|r
      Rot Hide gnolls.
      Mob level: |cFF33FFFF16-19|r

|cFF66B2FF[A]|r |cFF33FF99Westfall|r
      [1] Riverpaw gnoll camp south of Sentinel Hill.
      [2] Defias on the hills south of Moonbrook.
      Mob level: |cFF33FFFF16-19|r / |cFF33FFFF16-18|r

|cFF66B2FF[A]|r |cFF33FF99Redridge Mountains|r
      [1] Two gnoll camps in the south and southwest.
      [2] Gnoll camp north of Lakeshire.
      Mob level: |cFF33FFFF14-17|r / |cFF33FFFF17-19|r

|cFF66B2FF[A]|r |cFF33FF99Loch Modan - Ironband's Excavation Site|r
      Troggs.
      Mob level: |cFF33FFFF17-20|r

|cFF66B2FF[A]|r |cFF33FF99Darkshore|r
      [1] Dark Strand cultists south of the Ruins of Mathystra.
      [2] Furbolgs northeast of Bashal'Aran.
      [3] Furbolgs and [4] Twilight cultists, both south of the Grove of the Ancients.
      Mob level: |cFF33FFFF16-17|r to |cFF33FFFF16-20|r]],
      materials = {
        { name = "Wool Cloth" },
        { name = "Linen Cloth" },
      },
      zones = {
        {name = "The Barrens", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Barrens_Level16to20", aspect = 1.5}},
        {name = "Stonetalon Mountains", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\StonetalonMountains", aspect = 1.5}},
        {name = "Silverpine Forest", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\SilverpineForest", aspect = 1.5}},
        {name = "Westfall", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Westfall", aspect = 1.5}},
        {name = "Redridge Mountains", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\RedridgeMountains", aspect = 1.5}},
        {name = "Loch Modan", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\LochModan", aspect = 1.5}},
        {name = "Darkshore", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\WoolFarming\\Darkshore", aspect = 1.5}},
      }
    },
  }
}
