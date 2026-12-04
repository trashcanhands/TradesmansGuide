SilkFarming = {
  buttonText = "Silk Farming",
  headerText = "SILK CLOTH FARMING",

  sections = {
    {
      title = "Best Spots: Level |cFF33FFFF31-40|r Mobs  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
      description = [[Enemy levels: |cFF33FFFF31-40|r
Drop rate by mob level: |cFF33FFFF21-25|r 5%, |cFF33FFFF26-30|r 24%, |cFF33FFFF31-40|r 29%, |cFF33FFFF41-45|r 10%.
Mobs below level |cFF33FFFF26|r rarely drop Silk Cloth, with some exceptions. Levels |cFF33FFFF31-40|r all drop
it equally often, so the lower ones are just as good and die faster.
Riverglades and Stranglethorn Vale are about equally good without competition. The Arathi
Highlands cave is also good, but the trolls outside it are more spread out. Many spots are
quest areas, so move to the next one if yours is crowded.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFF33FF99Riverglades|r - gnoll camp in the western part of the zone
      |cFF33FF99Redridge Scouts|r, |cFF33FF99Redridge Mystics|r, |cFF33FF99Redridge Trappers|r and
      |cFF33FF99Redridge Brutes|r.
      Mob level: |cFF33FFFF35-38|r

|cFF33FF99Stranglethorn Vale|r - ruins northwest of Grom'gol Base Camp
      |cFF33FF99Bloodscalp Scouts|r, |cFF33FF99Bloodscalp Mystics|r and a few other trolls. The
      |cFF33FF99Bloodscalp Headhunters|r and |cFF33FF99Bloodscalp Berserkers|r at the back are 2 levels higher.
      Very good without competition, but many players often quest there.
      Mob level: |cFF33FFFF34-35|r, |cFF33FFFF36-37|r at the back

|cFF33FF99Arathi Highlands|r - Witherbark Village
      Outside the cave: |cFF33FF99Witherbark Axe Throwers|r and |cFF33FF99Witherbark Witch Doctors|r, often
      busy with players questing. Inside: |cFF33FF99Witherbark Headhunters|r and
      |cFF33FF99Witherbark Shadow Hunters|r, many more mobs and usually fewer players. The cave is
      dangerous, so don't go in unless you're at least the same level as the mobs.
      Mob level: |cFF33FFFF32-35|r, |cFF33FFFF34-36|r in the cave

|cFF33FF99Alterac Mountains|r - northern part of the Ruins of Alterac
      |cFF33FF99Crushridge Ogres|r and |cFF33FF99Crushridge Brutes|r. You can easily pull them one by one.
      Mob level: |cFF33FFFF34-36|r]],
      materials = {
        { name = "Silk Cloth" },
      },
      zones = {
        {name = "Riverglades", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\Riverglades", aspect = 1.4993}},
        {name = "Stranglethorn Vale", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\StranglethornVale", aspect = 1.4993}},
        {name = "Arathi Highlands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\ArathiHighlands", aspect = 1.4993}},
        {name = "Alterac Mountains", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\AlteracMountains", aspect = 1.4993}},
      }
    },
    {
      title = "Low Level Spots: Level |cFF33FFFF26-30|r Mobs  |cFF1EFF00VERIFIED: wow-professions.com Forever guide|r",
      description = [[Enemy levels: |cFF33FFFF26-30|r
The Hillsbrad Foothills gnolls are the best here if their Sling Mud debuff doesn't bother
you. Otherwise, the mine is great for Horde and the Wetlands orcs are best for Alliance.
Thousand Needles is also good, but often full of players completing quests.
------------------------------------------------------------------------------------------------
ZONE OPTIONS:
|cFF33FF99Hillsbrad Foothills|r - [1] Nethander Stead, east of Southshore
      |cFF33FF99Mudsnout Gnolls|r and |cFF33FF99Mudsnout Shamans|r. No quests send players here, and the small
      camp hyperspawns. Their Sling Mud lowers your melee and ranged hit chance by 50%.
      Mob level: |cFF33FFFF26-28|r

|cFFFF0000[H]|r |cFF33FF99Hillsbrad Foothills|r - [2] Azurelode Mine
      |cFF33FF99Hillsbrad Miners|r and |cFF33FF99Hillsbrad Foremen|r. Only Horde players can attack them.
      Mob level: |cFF33FFFF26-28|r

|cFF33FF99Wetlands|r - the big orc camp in the middle of the zone
      |cFF33FF99Dragonmaw Raiders|r, |cFF33FF99Dragonmaw Bonewarders|r and |cFF33FF99Dragonmaw Swamprunners|r. Packed
      closely together, so you rarely wait for respawns.
      Mob level: |cFF33FFFF26-28|r

|cFF33FF99Thousand Needles|r - north of Freewind Post
      |cFF33FF99Galak Scouts|r, |cFF33FF99Galak Wranglers|r and |cFF33FF99Galak Windchasers|r. In the cave there,
      |cFF33FF99Galak Maulers|r, |cFF33FF99Galak Stormers|r and |cFF33FF99Galak Marauders|r are 2 levels higher, but there
      are usually fewer players, so circle the cave if your level allows.
      Mob level: |cFF33FFFF24-26|r, |cFF33FFFF26-28|r in the cave]],
      materials = {
        { name = "Silk Cloth" },
      },
      zones = {
        {name = "Hillsbrad Foothills", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\HillsbradFoothills", aspect = 1.4993}},
        {name = "Wetlands", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\Wetlands", aspect = 1.4993}},
        {name = "Thousand Needles", map = {path = "Interface\\AddOns\\TradeGuide\\Maps\\SilkFarming\\ThousandNeedles", aspect = 1.4993}},
      }
    },
  }
}
