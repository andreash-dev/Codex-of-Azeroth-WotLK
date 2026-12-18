local _, journal = ...

-- Search index over every item of every encounter and vendor list.
--
-- The index keeps only what searching and filtering need, in flat arrays (one slot per item and
-- difficulty): the item ID with its quality, its lowercase name and where it is listed. The full item
-- (price, drop chance, tooltip lines) is rebuilt with LootModes only for the results that are
-- shown, which keeps the index a small fraction of the size of the item tables themselves.
--
-- An entry handed to the UI is
--   { instance, encounter, encounterName, modeIndex, modeLabel, favoriteSource, source, item, name }

local index
local costItemSources = {}

-- Item ID and quality share one number to keep the index small. Quality 15 means unknown.
local function PackItem(id, quality)
    return id * 16 + (quality or 15)
end

local function UnpackItem(packed)
    local quality = packed % 16
    return (packed - quality) / 16, quality ~= 15 and quality or nil
end
journal.UnpackIndexItem = UnpackItem

local function BuildIndex()
    local built = {
        faction = journal.SelectedCharacter().faction,
        -- Per item and difficulty: items[n] = PackItem(id, quality), names[n] and sourceOf[n],
        -- which is shared by the items of one encounter and difficulty.
        items = {}, names = {}, sourceOf = {},
    }
    local items, names, sourceOf = built.items, built.names, built.sourceOf
    for _, instance in ipairs(journal.instances) do
        for _, encounter in ipairs(instance.encounters) do
            local place = {
                instance = instance, encounter = encounter,
                encounterName = journal.EncounterName(encounter),
                favoriteSource = journal.FavoriteSource(instance, encounter),
            }
            -- Group the rows by difficulty first, so the index lists items the way the
            -- difficulty tabs do: every 10 Normal item, then every 25 Normal item, and so on.
            local rowsByMode = {}
            local labels = journal.ForEachLootRow(instance, encounter, function(modeIndex, row)
                local rows = rowsByMode[modeIndex] or {}
                rowsByMode[modeIndex] = rows
                rows[#rows + 1] = row
            end)
            for modeIndex = 1, #labels do
                local rows = rowsByMode[modeIndex]
                if rows then
                    local source = { place = place, modeIndex = modeIndex, modeLabel = labels[modeIndex] }
                    for _, row in ipairs(rows) do
                        local quality, name = journal.RowName(row)
                        local n = #items + 1
                        items[n], names[n], sourceOf[n] = PackItem(row[2], quality), name:lower(), source
                    end
                end
            end
        end
    end
    return built
end

-- Builds the index on first use and again when the selected character's faction changes,
-- since faction-specific lists hold different items. Needs every data addon.
local function Index()
    journal.LoadVendorData()
    local faction = journal.SelectedCharacter().faction
    if not index or index.faction ~= faction then
        index = BuildIndex()
        costItemSources = {}
    end
    return index
end

-- Turns index positions into entries. Items of the same encounter share one LootModes call, and
-- the same position gives the same entry table for the life of the reader.
local function EntryReader(data)
    local modesByPlace, entries = {}, {}
    return function(n)
        local entry = entries[n]
        if entry then return entry end
        local source = data.sourceOf[n]
        local place = source.place
        local modes = modesByPlace[place]
        if not modes then
            modes = journal.LootModes(place.instance, place.encounter)
            modesByPlace[place] = modes
        end
        local id, item = UnpackItem(data.items[n]), nil
        for _, candidate in ipairs(modes[source.modeIndex].items) do
            if candidate.id == id then item = candidate; break end
        end
        entry = {
            instance = place.instance, encounter = place.encounter, encounterName = place.encounterName,
            favoriteSource = place.favoriteSource, modeIndex = source.modeIndex, modeLabel = source.modeLabel,
            source = journal.SourceName(place.instance, place.encounterName, source.modeLabel),
            item = item, name = data.names[n],
        }
        entries[n] = entry
        return entry
    end
end

-- What filters of the loot list (acceptsItem) get while searching: the item fields they may read.
local summary = {}
local function ItemSummary(data, n)
    local id, quality = UnpackItem(data.items[n])
    local profile = journal.ItemProfile(id)
    summary.id = id
    summary.quality = quality
    summary.inventorySlot = profile and profile[3]
    summary.requiredLevel = profile and profile[6]
    return summary
end

-- Exposed to the other Loot files (favorites, advanced search) that walk the index.
function journal.SearchIndex()
    local data = Index()
    return data, EntryReader(data), function(n) return ItemSummary(data, n) end
end

-- Plain search: by name text or exact item ID. acceptsItem(summary) can reject items; it sees
-- id, quality, inventorySlot and requiredLevel. Returns up to limit entries and the full count.
function journal.SearchLoot(text, limit, acceptsItem)
    local query = text:match("^%s*(.-)%s*$"):lower()
    local itemID = query:match("^%d+$") and tonumber(query)
    if not itemID and #query < 2 then return {}, 0 end
    local data = Index()
    local Entry = EntryReader(data)
    local items, names = data.items, data.names
    local results, count = {}, 0
    for n = 1, #items do
        local matches = (itemID and UnpackItem(items[n]) == itemID) or (not itemID and names[n]:find(query, 1, true))
        if matches and (not acceptsItem or acceptsItem(ItemSummary(data, n))) then
            count = count + 1
            if count <= limit then results[count] = Entry(n) end
        end
    end
    return results, count
end

local shortModes = {
    ["10 Normal"] = "10N", ["25 Normal"] = "25N", ["10 Heroic"] = "10H", ["25 Heroic"] = "25H",
}

-- Where an exchange item such as a Mark of Sanctification or a tier token comes from, one line per
-- instance or vendor list: "Icecrown Citadel: Deathbringer Saurfang, ... (25N, 10H, 25H)".
function journal.CostItemSources(itemID)
    local data = Index()
    local cached = costItemSources[itemID]
    if cached then return cached end
    local places, order = {}, {}
    for n = 1, #data.items do
        if UnpackItem(data.items[n]) == itemID then
            local source = data.sourceOf[n]
            local instance, encounterName = source.place.instance, source.place.encounterName
            local key = instance.vendor and (instance.name .. " vendor") or instance.name
            local place = places[key]
            if not place then
                place = { name = key, encounters = {}, seenEncounters = {}, modes = {}, seenModes = {}, vendor = instance.vendor }
                places[key] = place
                order[#order + 1] = place
            end
            if not place.seenEncounters[encounterName] then
                place.seenEncounters[encounterName] = true
                place.encounters[#place.encounters + 1] = encounterName
            end
            local mode = shortModes[source.modeLabel] or source.modeLabel
            if not instance.vendor and not place.seenModes[mode] then
                place.seenModes[mode] = true
                place.modes[#place.modes + 1] = mode
            end
        end
    end
    local lines = {}
    for _, place in ipairs(order) do
        local encounters = #place.encounters > 5 and (#place.encounters .. " bosses") or table.concat(place.encounters, ", ")
        local line = place.name .. ": " .. encounters
        if place.vendor then
            line = place.name .. " (" .. encounters .. ")"
        elseif #place.modes > 0 then
            line = line .. " (" .. table.concat(place.modes, ", ") .. ")"
        end
        lines[#lines + 1] = line
    end
    costItemSources[itemID] = lines
    return lines
end
