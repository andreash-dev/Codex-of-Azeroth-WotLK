local _, journal = ...

-- Item facts come from the addon's own item profiles (journal.itemProfiles in the loot data), so
-- they work for items the client has not cached yet. A profile is
--   { class, subclass, inventory type, allowed classes mask, allowed races mask, required level, faction flags }
-- with the numbers of the 3.3.5 item_template.

function journal.ItemProfile(itemID)
    local profiles, byID = journal.itemProfiles, journal.itemProfileByID
    return profiles and byID and profiles[byID[itemID]]
end

-- Item level of a weapon or armor piece from the static table in the loot data (ItemLevels.lua),
-- so it shows for items the client has not cached yet. Nil for other items and heirlooms.
function journal.ItemLevel(itemID)
    local levels = journal.itemLevels
    return levels and levels[itemID]
end

local armorTypes = {
    "Cloth", "Leather", "Mail", "Plate",
    [6] = "Shield", [7] = "Libram", [8] = "Idol", [9] = "Totem", [10] = "Sigil",
}
local weaponTypes = {
    [0] = "Axe", "Two-Handed Axe", "Bow", "Gun", "Mace", "Two-Handed Mace",
    "Polearm", "Sword", "Two-Handed Sword", [10] = "Staff", [13] = "Fist Weapon",
    [14] = "Tool", [15] = "Dagger", [16] = "Thrown Weapon", [17] = "Spear",
    [18] = "Crossbow", [19] = "Wand", [20] = "Fishing Pole",
}
local itemTypesBySlot = {
    [2] = "Necklace", [4] = "Shirt", [11] = "Ring", [12] = "Trinket",
    [16] = "Cloak", [19] = "Tabard", [23] = "Off-Hand",
}
local itemTypes = {
    [0] = "Consumable", "Bag", "Weapon", "Gem", "Armor", "Reagent", "Ammo", "Trade Good",
    "Enhancement", "Recipe", "Currency", "Quiver", "Quest Item", "Key", "Permanent Item",
    "Miscellaneous", "Gear Token",
}
local miscTypes = { [2] = "Companion", [3] = "Holiday Item", [4] = "Currency", [5] = "Mount" }

-- The type shown under an item's name, such as "Plate", "Dagger" or "Mount".
function journal.ItemType(profile)
    if not profile then return end
    local kind, subclass, slot = unpack(profile, 1, 3)
    if kind == 2 then return weaponTypes[subclass] or itemTypes[kind] end
    if kind == 4 then return itemTypesBySlot[slot] or armorTypes[subclass] or itemTypes[kind] end
    if kind == 6 then return subclass == 2 and "Arrow" or subclass == 3 and "Bullet" or itemTypes[kind] end
    if kind == 11 and subclass == 3 then return "Ammo Pouch" end
    if kind == 15 then return miscTypes[subclass] or itemTypes[kind] end
    return itemTypes[kind]
end

-- Slot filter of the loot list and the search panel.
local mainHand, offHand = 21, 22
journal.lootSlots = {
    { label = "All slots" },
    { label = "Head", slot = 1 },
    { label = "Neck", slot = 2 },
    { label = "Shoulder", slot = 3 },
    { label = "Back", slot = 16 },
    { label = "Chest", slot = 5 },
    { label = "Wrist", slot = 9 },
    { label = "Hands", slot = 10 },
    { label = "Waist", slot = 6 },
    { label = "Legs", slot = 7 },
    { label = "Feet", slot = 8 },
    { label = "Ring", slot = 11 },
    { label = "Trinket", slot = 12 },
    { label = "Main Hand", slot = mainHand },
    { label = "Off Hand", slot = offHand },
    { label = "Ranged", slot = 15 },
    { label = "Relic", slot = 28 },
    { label = "Shirt", slot = 4 },
    { label = "Tabard", slot = 19 },
    { label = "Bag", slot = 18 },
    { label = "Ammo", slot = 24 },
}
-- Inventory types that also fit a slot of the filter.
local extraInventorySlots = {
    [5] = { [20] = true }, -- Robes use the chest slot.
    [mainHand] = { [13] = true, [17] = true },
    [offHand] = { [13] = true, [14] = true, [23] = true },
    [15] = { [25] = true, [26] = true },
    [18] = { [27] = true },
}

function journal.MatchesLootSlot(item, slot)
    local extra = extraInventorySlots[slot]
    return item.inventorySlot == slot or (extra and extra[item.inventorySlot])
end

-- What each class and race can use, for the "Usable gear only" filter.
local classBits = {
    WARRIOR = 1, PALADIN = 2, HUNTER = 4, ROGUE = 8, PRIEST = 16, DEATHKNIGHT = 32,
    SHAMAN = 64, MAGE = 128, WARLOCK = 256, DRUID = 1024,
}
local raceBits = {
    Human = 1, Orc = 2, Dwarf = 4, NightElf = 8, Scourge = 16,
    Tauren = 32, Gnome = 64, Troll = 128, BloodElf = 512, Draenei = 1024,
}
local armorProficiency = {
    WARRIOR = 4, PALADIN = 4, DEATHKNIGHT = 4, HUNTER = 3, SHAMAN = 3, ROGUE = 2, DRUID = 2,
}
local shieldClasses = { WARRIOR = true, PALADIN = true, SHAMAN = true }
local relicClasses = { [7] = "PALADIN", [8] = "DRUID", [9] = "SHAMAN", [10] = "DEATHKNIGHT" }
local weaponProficiency = {
    WARRIOR = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 17, 18 },
    PALADIN = { 0, 1, 4, 5, 6, 7, 8, 17 },
    HUNTER = { 0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 17, 18 },
    ROGUE = { 0, 2, 3, 4, 7, 13, 15, 16, 18 },
    PRIEST = { 4, 10, 15, 19 },
    DEATHKNIGHT = { 0, 1, 4, 5, 6, 7, 8, 17 },
    SHAMAN = { 0, 1, 4, 5, 10, 13, 15 },
    MAGE = { 7, 10, 15, 19 },
    WARLOCK = { 7, 10, 15, 19 },
    DRUID = { 4, 5, 6, 10, 13, 15, 17 },
}
local dualWieldClasses = { WARRIOR = true, HUNTER = true, ROGUE = true, DEATHKNIGHT = true, SHAMAN = true }

local function Allows(mask, flag)
    return not flag or math.floor(mask / flag) % 2 == 1
end

-- Returns a test for items the selected character can use, at any level. targetSlot is the slot
-- filter, so one-handers count as off-hand weapons only for classes that can dual wield.
function journal.UsableGearFilter(targetSlot)
    local character = journal.SelectedCharacter()
    local class, race, faction = character.class, character.race, character.faction
    local maxArmor = armorProficiency[class] or 1
    local weapons = { [14] = true, [20] = true }
    for _, weapon in ipairs(weaponProficiency[class] or {}) do weapons[weapon] = true end
    local classBit, raceBit = classBits[class], raceBits[race]

    return function(item)
        local profile = journal.ItemProfile(item.id)
        if not profile then return false end
        local kind, subclass, slot, classes, races, _, factionFlags = unpack(profile)
        if slot == 0 and kind ~= 16 then return false end
        if not Allows(classes, classBit) or not Allows(races, raceBit) then return false end
        if (factionFlags == 1 and faction ~= "Horde") or (factionFlags == 2 and faction ~= "Alliance") then return false end
        if kind == 2 then
            local needsDualWield = slot == offHand or (slot == 13 and targetSlot == offHand)
            return weapons[subclass] and (not needsDualWield or dualWieldClasses[class])
        end
        if kind == 6 or kind == 11 then
            return (subclass == 2 and weapons[2]) or (subclass == 3 and weapons[3])
        end
        if kind == 4 then
            if slot == 16 then return true end
            if subclass >= 1 and subclass <= 4 then return subclass <= maxArmor end
            if subclass == 6 then return shieldClasses[class] end
            if relicClasses[subclass] then return relicClasses[subclass] == class end
        end
        return true
    end
end
