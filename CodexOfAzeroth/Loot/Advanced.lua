local _, journal = ...

-- Advanced search: options for its dropdowns and the search itself. The item types come from the
-- addon's own item profiles, so items the client has not cached yet are found too.

-- Item types for the Type dropdown. Each type knows how to recognise an item profile.
local function ArmorOf(subclass)
    return function(kind, sub, slot) return kind == 4 and sub == subclass and slot ~= 16 end
end
local function WeaponOf(...)
    local subclasses = { ... }
    return function(kind, sub)
        if kind ~= 2 then return false end
        for _, wanted in ipairs(subclasses) do
            if sub == wanted then return true end
        end
        return false
    end
end
local itemTypeTests = {
    cloth = ArmorOf(1), leather = ArmorOf(2), mail = ArmorOf(3), plate = ArmorOf(4),
    weapon = function(kind) return kind == 2 end,
    axe = WeaponOf(0, 1), mace = WeaponOf(4, 5), sword = WeaponOf(7, 8), dagger = WeaponOf(15),
    fist = WeaponOf(13), polearm = WeaponOf(6), staff = WeaponOf(10), bow = WeaponOf(2),
    gun = WeaponOf(3), crossbow = WeaponOf(18), wand = WeaponOf(19), thrown = WeaponOf(16),
    shield = function(kind, sub) return kind == 4 and sub == 6 end,
    held = function(_, _, slot) return slot == 23 end,
    libram = function(kind, sub) return kind == 4 and sub == 7 end,
    idol = function(kind, sub) return kind == 4 and sub == 8 end,
    totem = function(kind, sub) return kind == 4 and sub == 9 end,
    sigil = function(kind, sub) return kind == 4 and sub == 10 end,
}
local itemTypeLabels = {
    cloth = "Cloth", leather = "Leather", mail = "Mail", plate = "Plate", weapon = "Any weapon",
    axe = "Axe", mace = "Mace", sword = "Sword", dagger = "Dagger", fist = "Fist Weapon",
    polearm = "Polearm", staff = "Staff", bow = "Bow", gun = "Gun", crossbow = "Crossbow",
    wand = "Wand", thrown = "Thrown", shield = "Shield", held = "Held In Off-hand",
    libram = "Libram", idol = "Idol", totem = "Totem", sigil = "Sigil",
}

-- One entry per equipment slot, grouped like the character sheet. types lists the Type
-- choices that make sense for the slot, as { group title, type, type, ... } lists.
local armorTypeGroup = { "Armor", "cloth", "leather", "mail", "plate" }
local oneHandGroup = { "Weapons", "axe", "mace", "sword", "dagger", "fist" }
journal.advancedSlots = {
    { group = "Armor", label = "Head", key = "head", slots = { 1 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Shoulder", key = "shoulder", slots = { 3 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Chest", key = "chest", slots = { 5, 20 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Wrist", key = "wrist", slots = { 9 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Hands", key = "hands", slots = { 10 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Waist", key = "waist", slots = { 6 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Legs", key = "legs", slots = { 7 }, types = { armorTypeGroup } },
    { group = "Armor", label = "Feet", key = "feet", slots = { 8 }, types = { armorTypeGroup } },
    { group = "Accessories", label = "Back", key = "back", slots = { 16 } },
    { group = "Accessories", label = "Neck", key = "neck", slots = { 2 } },
    { group = "Accessories", label = "Ring", key = "ring", slots = { 11 } },
    { group = "Accessories", label = "Trinket", key = "trinket", slots = { 12 } },
    { group = "Weapons", label = "One-Hand", key = "onehand", slots = { 13 }, types = { oneHandGroup } },
    { group = "Weapons", label = "Main Hand", key = "mainhand", slots = { 13, 21 }, types = { oneHandGroup } },
    { group = "Weapons", label = "Off Hand", key = "offhand", slots = { 13, 14, 22, 23 },
        types = { { "Off-hand", "shield", "held" }, oneHandGroup } },
    { group = "Weapons", label = "Two-Hand", key = "twohand", slots = { 17 },
        types = { { "Weapons", "axe", "mace", "sword", "polearm", "staff" } } },
    { group = "Weapons", label = "Ranged", key = "ranged", slots = { 15, 25, 26 },
        types = { { "Weapons", "bow", "gun", "crossbow", "wand", "thrown" } } },
    { group = "Other", label = "Relic", key = "relic", slots = { 28 },
        types = { { "Relics", "libram", "idol", "totem", "sigil" } } },
    { group = "Other", label = "Shirt", key = "shirt", slots = { 4 } },
    { group = "Other", label = "Tabard", key = "tabard", slots = { 19 } },
}
local slotByKey = {}
for _, slot in ipairs(journal.advancedSlots) do slotByKey[slot.key] = slot end
-- Without a slot every type can be picked; "Any weapon" only makes sense there.
local anySlotTypes = {
    armorTypeGroup,
    { "Weapons", "weapon", "axe", "mace", "sword", "dagger", "fist", "polearm", "staff",
        "bow", "gun", "crossbow", "wand", "thrown" },
    { "Off-hand", "shield", "held" },
    { "Relics", "libram", "idol", "totem", "sigil" },
}

-- Dropdown options for Slot, with group titles.
function journal.AdvancedSlotOptions()
    local options, group = { { label = "Any slot" } }, nil
    for _, slot in ipairs(journal.advancedSlots) do
        if slot.group ~= group then
            group = slot.group
            options[#options + 1] = { label = group, isTitle = true }
        end
        options[#options + 1] = { label = slot.label, value = slot.key }
    end
    return options
end

-- Dropdown options for Type given the chosen slot; nil when the slot has no type choice.
function journal.AdvancedTypeOptions(slotKey)
    local groups
    if slotKey then
        groups = slotByKey[slotKey] and slotByKey[slotKey].types
        if not groups then return end
    else
        groups = anySlotTypes
    end
    local options = { { label = "Any type" } }
    for _, group in ipairs(groups) do
        options[#options + 1] = { label = group[1], isTitle = true }
        for index = 2, #group do
            options[#options + 1] = { label = itemTypeLabels[group[index]], value = group[index] }
        end
    end
    return options
end

-- True when the type can be picked for the slot, so a slot change can drop a type that no longer fits.
function journal.AdvancedTypeFits(slotKey, typeKey)
    local options = typeKey and journal.AdvancedTypeOptions(slotKey)
    if not options then return false end
    for _, option in ipairs(options) do
        if option.value == typeKey then return true end
    end
    return false
end

journal.advancedQualities = {
    { label = "Any quality" },
    { label = "|cff1eff00Uncommon|r +", value = 2 },
    { label = "|cff0070ddRare|r +", value = 3 },
    { label = "|cffa335eeEpic|r +", value = 4 },
    { label = "|cffff8000Legendary|r", value = 5 },
}
journal.advancedSorts = {
    { label = "Source" },
    { label = "Name", value = "name" },
    { label = "Required level", value = "level" },
    { label = "Quality", value = "quality" },
    { label = "Item level", value = "itemLevel" },
}

local function Contains(list, value)
    for _, entry in ipairs(list) do
        if entry == value then return true end
    end
end

local function ItemQuality(item)
    if item.quality then return item.quality end
    if item.id > 0 and GetItemInfo then return select(3, GetItemInfo(item.id)) end
end

-- item is the index's item summary (id, quality, inventorySlot, requiredLevel).
local function MatchesFilters(filters, instance, name, item, nameWords)
    if filters.category and journal.Category(instance) ~= filters.category then return false end
    if filters.section and journal.Section(instance) ~= filters.section then return false end
    for _, word in ipairs(nameWords) do
        if not name:find(word, 1, true) then return false end
    end
    local level = item.requiredLevel or 0
    if filters.minLevel and level < filters.minLevel then return false end
    if filters.maxLevel and level > filters.maxLevel then return false end
    if filters.quality then
        local quality = ItemQuality(item)
        if quality and quality < filters.quality then return false end
    end
    local slotFilter = filters.slot and slotByKey[filters.slot]
    local typeTest = filters.type and itemTypeTests[filters.type]
    if not (slotFilter or typeTest) then return true end

    local profile = journal.ItemProfile(item.id)
    if not profile then return false end
    local kind, subclass, slot = profile[1], profile[2], profile[3]
    if slot == 0 then return false end
    if slotFilter and not Contains(slotFilter.slots, slot) then return false end
    if typeTest and not typeTest(kind, subclass, slot) then return false end
    return true
end

-- Sort keys per index position: name, required level, quality and item level (best first).
local sortKeys = {
    name = function(data, Summary, n) return data.names[n] end,
    level = function(data, Summary, n) return Summary(n).requiredLevel or 0 end,
    quality = function(data, Summary, n) return -(ItemQuality(Summary(n)) or 0) end,
    itemLevel = function(data, Summary, n) return -(journal.ItemLevel(Summary(n).id) or 0) end,
}

-- filters: category, section, slot, type, quality, minLevel, maxLevel, name, sort.
-- acceptsItem(summary) works as in journal.SearchLoot. Returns the index positions of every
-- match in order, and Entry(position), which builds a result entry only when it is needed.
function journal.AdvancedMatches(filters, acceptsItem)
    local nameWords = {}
    for word in (filters.name or ""):lower():gmatch("%S+") do nameWords[#nameWords + 1] = word end
    local data, Entry, Summary = journal.SearchIndex()
    local names, sourceOf = data.names, data.sourceOf
    local matches = {}
    for n = 1, #data.items do
        local item = Summary(n)
        if MatchesFilters(filters, sourceOf[n].place.instance, names[n], item, nameWords)
            and (not acceptsItem or acceptsItem(item)) then
            matches[#matches + 1] = n
        end
    end
    local sortKey = sortKeys[filters.sort]
    if sortKey then
        -- Ties keep the source order, so equal items stay grouped by instance.
        local keys = {}
        for _, n in ipairs(matches) do keys[n] = sortKey(data, Summary, n) end
        table.sort(matches, function(a, b)
            if keys[a] ~= keys[b] then return keys[a] < keys[b] end
            return a < b
        end)
    end
    return matches, Entry
end

-- Up to limit result entries and the full count.
function journal.AdvancedSearch(filters, limit, acceptsItem)
    local matches, Entry = journal.AdvancedMatches(filters, acceptsItem)
    local results = {}
    for position = 1, math.min(limit, #matches) do results[position] = Entry(matches[position]) end
    return results, #matches
end
