local _, journal = ...

-- Encounters and their loot. An encounter in the catalogs is one of
--   "Key"                                    one AtlasLoot table
--   { "Key", "KeyHEROIC", ..., heroic = true } several tables; heroic marks the whole entry Heroic
--   { "Key", first = 1, last = 6 }           part of a combined table, cut at its headers
--   { "Key", faction = true }                Key_A/_H tables for each raid size and difficulty
--   { "Key", sides = true, title = ... }     vendor list with Key_A and Key_H versions
-- and may carry title, icon, unclassified (all loot in one list) and divider (a title above it in the list).

-- The AtlasLoot table keys of an encounter for the selected character's faction.
local function Keys(encounter)
    if type(encounter) == "string" then return { encounter } end
    if encounter.sides then return { encounter[1] .. journal.FactionSuffix() } end
    if not encounter.faction then return encounter end

    local faction = journal.FactionSuffix()
    local base = encounter[1]
    return {
        base .. faction,
        base .. "25Man" .. faction,
        base .. "HEROIC" .. faction,
        base .. "25ManHEROIC" .. faction,
    }
end

-- Stable ID of an encounter, used for favorites, portraits, tactics and map pins.
function journal.EncounterID(encounter)
    if type(encounter) ~= "table" then return encounter end
    if encounter.first then return encounter[1] .. ":" .. encounter.first end
    return encounter[1]
end

-- Reads the name the way the names table was generated: from the encounter's header row or
-- AtlasLoot's table name. Only needed for encounters missing from journal.encounterNames.
local function NameFromLootData(encounter)
    local lootTables, lootNames = journal.lootTables or {}, journal.lootNames or {}
    local keys = Keys(encounter)
    if type(encounter) == "table" and encounter.first then
        for _, row in ipairs(lootTables[keys[1]] or {}) do
            if row[1] == encounter.first and row[2] == 0 then
                return (row[3] or ""):gsub("^=q%d=", "")
            end
        end
    end
    for _, key in ipairs(keys) do
        local name = lootNames[key]
        if name then return name end
    end
    return keys[1]
end

function journal.EncounterName(encounter)
    if type(encounter) == "table" and encounter.title then return encounter.title end
    return journal.encounterNames[journal.EncounterID(encounter)] or NameFromLootData(encounter)
end

-- Category of an instance in the dropdown ("Wrath", "Emblems", ...) and its tab ("Raids", "Classic", ...).
function journal.Category(instance)
    return instance.expansion or "Wrath"
end

function journal.Section(instance)
    return instance.tab or (instance.raid and "Raids" or "Dungeons")
end

-- The key favorites are saved under: "Wrath/Icecrown Citadel/ICCLordMarrowgar", with the tab
-- after the category for vendor lists ("Emblems/Wrath/...").
function journal.FavoriteSource(instance, encounter)
    local category = (instance.expansion or "Wrath") .. (instance.tab and ("/" .. instance.tab) or "")
    return category .. "/" .. instance.name .. "/" .. journal.EncounterID(encounter)
end

-- Where an item comes from, as shown in search results and favorites.
function journal.SourceName(instance, encounterName, modeLabel)
    if instance.crafting then
        return ("%s Crafting: %s / %s"):format(instance.tab, instance.name, encounterName)
    elseif instance.vendor then
        return ("%s %s: %s / %s"):format(instance.tab, instance.expansion, instance.name, encounterName)
    end
    return instance.name .. " / " .. encounterName .. " (" .. modeLabel .. ")"
end

-- Loot rows ------------------------------------------------------------------------------------
-- Rows are { slot, itemID, "=q4=Name", chance or cost, ... }; itemID 0 is a header.
-- Instance tables put Heroic loot in the right column (slot 16 and up) of dungeon pages, and
-- "#j1#", "#j3#" or "#j27#" headers switch a column to Normal, Heroic or Heroic extras.

-- Quality and display name of a row.
function journal.RowName(row)
    local quality, name = (row[3] or ""):match("^=q(%d)=(.*)")
    return tonumber(quality), name or ("Item " .. row[2])
end

local function IsSingleLoot(instance, options)
    return options.unclassified or (instance.expansion == "Classic" and not instance.raidSize)
end

-- The difficulty tabs of an encounter (a new table each call).
local function ModeLabels(instance, encounter)
    if instance.vendor then return { "Vendor" } end
    local options = type(encounter) == "table" and encounter or {}
    if IsSingleLoot(instance, options) then return { "Loot" } end
    if instance.raidSize then return { instance.raidSize .. " Player" } end
    if instance.raid then return { "10 Normal", "25 Normal", "10 Heroic", "25 Heroic" } end
    return { "Normal", "Heroic" }
end

local function ForEachVendorRow(encounter, visit)
    local seen, group = {}, nil
    for _, key in ipairs(Keys(encounter)) do
        for _, row in ipairs(journal.lootTables[key] or {}) do
            local id = row[2]
            if id == 0 then
                group = row[3]
            elseif type(id) == "number" and not seen[id] then
                seen[id] = true
                visit(1, row, group)
            end
        end
    end
end

-- Returns true when the second dungeon tab holds "Heroic extras" rather than Heroic loot.
local function ForEachInstanceRow(instance, encounter, visit)
    local options = type(encounter) == "table" and encounter or {}
    local singleLoot = IsSingleLoot(instance, options)
    local seen, heroicExtras = {}, false
    for _, key in ipairs(Keys(encounter)) do
        local heroic = options.heroic or key:find("HEROIC", 1, true) ~= nil
        local size = key:find("25Man", 1, true) and 2 or 1
        local default
        if instance.raidSize or singleLoot then
            default = 1
        elseif instance.raid then
            default = size + (heroic and 2 or 0)
        else
            default = heroic and 2 or 1
        end
        local columns = { default, default }
        for _, row in ipairs(journal.lootTables[key] or {}) do
            local slot, id = row[1], row[2]
            if type(slot) == "number" and type(id) == "number"
                and (not options.first or (slot >= options.first and slot <= options.last)) then
                local column = slot >= 16 and 2 or 1
                if id == 0 and not instance.raid and not singleLoot then
                    local label = (row[3] or ""):match("#j(%d+)#")
                    if label == "1" then columns[column] = 1 end
                    if label == "3" or label == "27" then columns[column] = 2 end
                    if label == "27" then heroicExtras = true end
                elseif id > 0 then
                    local mode = columns[column]
                    seen[mode] = seen[mode] or {}
                    if not seen[mode][id] then
                        seen[mode][id] = true
                        visit(mode, row)
                    end
                end
            end
        end
    end
    return heroicExtras
end

-- Calls visit(modeIndex, row, group) for each item of the encounter in display order, once per
-- item and difficulty. Returns the difficulty labels. LootModes and the search index both read
-- the loot through this, so their item order always agrees.
function journal.ForEachLootRow(instance, encounter, visit)
    local labels = ModeLabels(instance, encounter)
    if instance.vendor then
        ForEachVendorRow(encounter, visit)
    elseif ForEachInstanceRow(instance, encounter, visit) then
        labels[2] = "Heroic extras"
    end
    return labels
end

-- Items -------------------------------------------------------------------------------------------

-- An instance drop. Its chance is AtlasLoot's, else an observed Wowhead rate, else AzerothCore's.
local function DropItem(mode, row)
    local id = row[2]
    local quality, name = journal.RowName(row)
    local wowheadRate = mode.wowheadRates and mode.wowheadRates[id]
    local observation = type(wowheadRate) == "table" and wowheadRate
    local rate = not observation and row[4]
    local observedRate = not rate and (observation and observation.rate or wowheadRate)
    local reference = mode.referenceRates and mode.referenceRates[id]
    local referenceDetails = type(reference) == "table" and reference or nil
    local referenceRate = referenceDetails and referenceDetails.chance or (type(reference) == "string" and reference)
    local profile = journal.ItemProfile(id)
    return {
        id = id, name = name, quality = quality,
        itemType = journal.ItemType(profile),
        inventorySlot = profile and profile[3],
        requiredLevel = profile and profile[6],
        icon = row[5],
        dropChance = rate and (rate .. "%") or (observedRate and (observedRate .. "%") or referenceRate or nil),
        dropSource = rate and "AtlasLoot" or (observedRate and "Wowhead Wrath Classic")
            or (referenceRate and "AzerothCore 3.3.5") or nil,
        sampleSize = observation and observation.sampleSize or nil,
        observedDrops = observation and observation.drops or nil,
        observationNote = observation and (observation.note or mode.wowheadRates.condition) or nil,
        condition = referenceDetails and referenceDetails.condition,
        acquisition = referenceDetails and referenceDetails.acquisition,
    }
end

-- A recipe row: { slot, created item (negative spell ID for enchants), name, "", spell, skill,
-- learned from, icon, recipe item, recipe cost }. It shows the required skill where others show a price.
local function RecipeItem(instance, row, item)
    item.spell = row[5]
    item.skill = row[6] and row[6] > 0 and row[6] or nil
    item.learnedFrom = row[7] ~= "" and row[7] or nil
    item.icon = row[8] ~= "" and row[8] or nil
    item.recipe = row[9] and row[9] > 0 and row[9] or nil
    local recipeCost, recipeCostLines, _, _, recipeCostItems = journal.FormatCost(row[10])
    item.recipeCost, item.recipeCostLines, item.costItems = recipeCost, recipeCostLines, recipeCostItems
    if item.id < 0 then item.itemType = "Enchant" end
    local icon = instance.icon and ("|TInterface\\Icons\\" .. instance.icon .. ":14:14:1:0|t") or ""
    item.acquisition = item.skill and (item.skill .. icon) or ""
    item.costWidth = 62
end

-- A vendor row: { slot, item, name, cost, "", source }. Sets and reputation rows can name where
-- the item drops or how it is earned instead of a price.
local function PricedItem(instance, row, item)
    item.cost, item.costLines, item.costWidth, item.requiredRating, item.costItems =
        journal.FormatCost(row[4], instance.expansion == "Emblems")
    item.acquisition = item.cost or "—"
    item.noVendorPrice = not item.cost and not instance.crafting
    if instance.crafting and not item.cost then item.acquisition = "" end
    item.icon = nil
    item.source = type(row[6]) == "string" and row[6] ~= "" and row[6] or nil
    if item.source and not item.cost then item.acquisition, item.noVendorPrice = "", false end
end

local function VendorItem(instance, mode, row, group)
    local item = DropItem(mode, row)
    item.dropChance, item.dropSource = nil, nil
    if type(row[5]) == "number" then
        RecipeItem(instance, row, item)
    else
        PricedItem(instance, row, item)
    end
    item.group = group
    return item
end

-- The loot of an encounter: one mode per difficulty tab, { label, items }.
function journal.LootModes(instance, encounter)
    local labels = ModeLabels(instance, encounter)
    local encounterID = journal.EncounterID(encounter)
    local encounterRates, referenceRates
    if not instance.vendor then
        encounterRates = journal.wowheadOutlandRates[encounterID]
            or journal.wowheadRaidRates[encounterID] or journal.wowheadDropRates[encounterID]
        if encounterRates and encounterRates.Alliance then
            encounterRates = encounterRates[journal.SelectedCharacter().faction]
        end
        local instanceReferences = journal.referenceLootRates and journal.referenceLootRates[instance.name]
        referenceRates = instanceReferences and instanceReferences[encounterID]
    end
    local modes = {}
    for index, label in ipairs(labels) do
        modes[index] = {
            label = label, items = {},
            wowheadRates = encounterRates and encounterRates[label],
            referenceRates = referenceRates and referenceRates[index],
        }
    end
    local finalLabels = journal.ForEachLootRow(instance, encounter, function(modeIndex, row, group)
        local mode = modes[modeIndex]
        local item = instance.vendor and VendorItem(instance, mode, row, group) or DropItem(mode, row)
        mode.items[#mode.items + 1] = item
    end)
    for index, mode in ipairs(modes) do mode.label = finalLabels[index] end
    return modes
end
