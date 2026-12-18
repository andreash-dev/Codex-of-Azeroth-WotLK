local _, journal = ...

-- Map file names follow the Project Reforged HD entries in LibMapData.
local instances = {
    { name = "Hellfire Ramparts", map = "HellfireRamparts", encounters = {
        "HCRampWatchkeeper", "HCRampOmor", { "HCRampVazruden", "HCRampVazrudenHEROIC" },
    } },
    { name = "The Blood Furnace", map = "TheBloodFurnace", encounters = {
        "HCFurnaceMaker", "HCFurnaceBroggok", { "HCFurnaceBreaker", heroic = true },
    } },
    { name = "The Shattered Halls", map = "TheShatteredHalls", encounters = {
        "HCHallsNethekurse", { "HCHallsPorung", heroic = true }, "HCHallsOmrogg", "HCHallsKargath",
        "HCHallsTrash",
    } },
    { name = "The Slave Pens", map = "TheSlavePens", encounters = {
        "CFRSlaveMennu", "CFRSlaveRokmar", { "CFRSlaveQuagmirran", heroic = true },
    } },
    { name = "The Underbog", map = "TheUnderbog", encounters = {
        "CFRUnderHungarfen", "CFRUnderGhazan", "CFRUnderSwamplord", { "CFRUnderStalker", "CFRUnderStalkerHEROIC" },
    } },
    { name = "The Steamvault", map = "TheSteamvault", encounters = {
        "CFRSteamThespia", "CFRSteamSteamrigger", "CFRSteamWarlord",
        "CFRSteamTrash",
    } },
    { name = "Mana-Tombs", map = "ManaTombs", encounters = {
        "AuchManaPandemonius", "AuchManaTavarok", { "AuchManaNexusPrince", "AuchManaNexusPrinceHEROIC" },
        { "AuchManaYor", heroic = true },
        { "AuchTrash", unclassified = true },
    } },
    { name = "Auchenai Crypts", map = "AuchenaiCrypts", encounters = {
        "AuchCryptsShirrak", "AuchCryptsExarch", { "AuchCryptsAvatar", heroic = true },
        { "AuchTrash", unclassified = true },
    } },
    { name = "Sethekk Halls", map = "SethekkHalls", encounters = {
        "AuchSethekkDarkweaver", { "AuchSethekkRavenGod", heroic = true }, "AuchSethekkTalonKing",
        { "AuchTrash", unclassified = true },
    } },
    { name = "Shadow Labyrinth", map = "ShadowLabyrinth", encounters = {
        "AuchShadowHellmaw", "AuchShadowBlackheart", "AuchShadowGrandmaster", "AuchShadowMurmur",
        { "AuchTrash", unclassified = true },
    } },
    { name = "Old Hillsbrad Foothills", map = "CoTHillsbradFoothills", encounters = {
        "CoTHillsbradDrake", "CoTHillsbradSkarloc", { "CoTHillsbradHunter", "CoTHillsbradHunterHEROIC" },
        { "CoTTrash", unclassified = true },
    } },
    { name = "The Black Morass", map = "CoTTheBlackMorass", encounters = {
        "CoTMorassDeja", "CoTMorassTemporus", "CoTMorassAeonus",
        { "CoTTrash", unclassified = true },
    } },
    { name = "The Mechanar", map = "TheMechanar", encounters = {
        "TKMechCacheoftheLegion", "TKMechCapacitus", "TKMechSepethrea", { "TKMechCalc", "TKMechCalcHEROIC" },
        { "TKTrash", unclassified = true },
    } },
    { name = "The Botanica", map = "TheBotanica", encounters = {
        "TKBotSarannis", "TKBotFreywinn", "TKBotThorngrin", "TKBotLaj", { "TKBotSplinter", "TKBotSplinterHEROIC" },
        { "TKTrash", unclassified = true },
    } },
    { name = "The Arcatraz", map = "TheArcatraz", encounters = {
        "TKArcUnbound", "TKArcDalliah", "TKArcScryer", "TKArcHarbinger",
        { "TKTrash", unclassified = true },
    } },
    { name = "Magisters' Terrace", map = "MagistersTerrace", encounters = {
        "SMTFireheart", "SMTVexallus", "SMTDelrissa", { "SMTKaelthas", "SMTKaelthasHEROIC" },
        "SMTTrash",
    } },
    { name = "Karazhan", map = "Karazhan", raidSize = 10, encounters = {
        "KaraNamed", "KaraAttumen", "KaraMoroes", "KaraMaiden", "KaraOperaEvent", "KaraCurator",
        "KaraIllhoof", "KaraAran", "KaraNetherspite", "KaraNightbane", "KaraChess", "KaraPrince",
        "KaraCharredBoneFragment", "KaraKeannaLog", "KaraTrash",
    } },
    { name = "Gruul's Lair", map = "GruulsLair", raidSize = 25, encounters = {
        "GruulsLairHighKingMaulgar", "GruulGruul",
    } },
    { name = "Magtheridon's Lair", map = "MagtheridonsLair", raidSize = 25, encounters = {
        "HCMagtheridon",
    } },
    { name = "Serpentshrine Cavern", map = "CoilfangReservoir", raidSize = 25, encounters = {
        "CFRSerpentHydross", "CFRSerpentLurker", "CFRSerpentLeotheras", "CFRSerpentKarathress",
        "CFRSerpentMorogrim", "CFRSerpentVashj",
        "CFRSerpentTrash",
    } },
    { name = "The Eye", map = "TempestKeep", raidSize = 25, encounters = {
        "TKEyeAlar", "TKEyeVoidReaver", "TKEyeSolarian", "TKEyeKaelthas",
        "TKEyeTrash",
    } },
    { name = "Hyjal Summit", map = "CoTMountHyjal", raidSize = 25, encounters = {
        "MountHyjalWinterchill", "MountHyjalAnetheron", "MountHyjalKazrogal", "MountHyjalAzgalor", "MountHyjalArchimonde",
        "MountHyjalTrash",
    } },
    { name = "Black Temple", map = "BlackTemple", raidSize = 25, encounters = {
        "BTNajentus", "BTSupremus", "BTAkama", "BTGorefiend", "BTBloodboil", "BTEssencofSouls",
        "BTShahraz", "BTCouncil", "BTIllidanStormrage",
        "BTTrash", "BTPatterns",
    } },
    { name = "Zul'Aman", map = "ZulAman", raidSize = 10, encounters = {
        "ZANalorakk", "ZAAkilZon", "ZAJanAlai", "ZAHalazzi", "ZAMalacrass", "ZAZuljin",
        "ZATimedChest", "ZATrash",
    } },
    { name = "Sunwell Plateau", map = "SunwellPlateau", raidSize = 25, encounters = {
        "SPKalecgos", "SPBrutallus", "SPFelmyst", "SPEredarTwins", "SPMuru", "SPKiljaeden",
        "SPTrash", "SPPatterns",
    } },
}

for _, instance in ipairs(instances) do
    instance.expansion = "Burning Crusade"
    instance.raid = instance.raidSize ~= nil
    table.insert(journal.instances, instance)
end
