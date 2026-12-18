-- Reputation and Sets categories: which AtlasLoot menus become which journal tab, in AtlasLoot's menu order.
-- Reputation: every faction of the menu becomes one journal entry with its rewards grouped by reputation level.
-- Sets: every set menu becomes one journal entry, with one page per class (and spec) holding the whole set.
return {
    { category = "Reputation", tab = "Wrath", factions = "REPMENU_WOTLK" },
    { category = "Reputation", tab = "TBC", factions = "REPMENU_BURNINGCRUSADE" },
    { category = "Reputation", tab = "Classic", factions = "REPMENU_ORIGINALWOW" },
    { category = "Sets", tab = "Wrath", groups = {
        { "Tier 7/8 Sets", "T7T8SET" },
        { "Tier 9 Sets", "T9SET" },
        { "Tier 10 Sets", "T10SET" },
        { "PvP Sets", "LEVEL80PVPSETS" },
    } },
    { category = "Sets", tab = "TBC", groups = {
        { "Dungeon 3 Sets", "DS3SET" },
        { "Tier 4/5/6 Sets", "T456SET" },
        { "Arena Sets", "ARENASET" },
        { "PvP Reputation Sets", "PVP70RepSET" },
    } },
    { category = "Sets", tab = "Classic", groups = {
        { "Dungeon 1/2 Sets", "T0SET" },
        { "Tier 1/2/3 Sets", "T1T2T3SET" },
        { "PvP Sets", "PVPSET" },
    } },
}
