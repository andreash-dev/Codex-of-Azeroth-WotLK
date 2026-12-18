local _, journal = ...

-- Favorites are saved per character as favorites[itemID] = { [favoriteSource] = true }, so the
-- same item can be starred for one boss and not another. Older saves hold favorites[itemID] = true.

function journal.IsFavorite(itemID, source)
    local favorite = journal.SelectedCharacter().favorites[itemID]
    if not source then return favorite == true end
    return type(favorite) == "table" and favorite[source] == true
end

function journal.ToggleFavorite(itemID, source)
    local favorites = journal.SelectedCharacter().favorites
    if not source then
        if favorites[itemID] == true then favorites[itemID] = nil end
        return
    end
    local favorite = type(favorites[itemID]) == "table" and favorites[itemID] or {}
    favorite[source] = not favorite[source] or nil
    favorites[itemID] = next(favorite) and favorite or nil
end

local function HasLegacyFavorites(favorites)
    for _, favorite in pairs(favorites) do
        if favorite == true then return true end
    end
    return false
end

-- Every favorite as a search entry, in source order. An old favorite whose item drops in more
-- than one place comes back once as { item, unassigned = true } so the player can pick the source.
function journal.FavoriteLoot()
    local favorites = journal.SelectedCharacter().favorites
    local results = {}
    if not next(favorites) then return results end
    local data, Entry = journal.SearchIndex()
    local items, sourceOf, Unpack = data.items, data.sourceOf, journal.UnpackIndexItem

    -- Older saves only recorded the item ID. Recover the source only when it is unique.
    local legacy, ambiguous = {}, {}
    for n = 1, #items do
        local id = Unpack(items[n])
        if favorites[id] == true then
            local first = legacy[id]
            if not first then
                legacy[id] = n
            elseif sourceOf[first].place.favoriteSource ~= sourceOf[n].place.favoriteSource then
                ambiguous[id] = true
            end
        end
    end
    for id, n in pairs(legacy) do
        if not ambiguous[id] then favorites[id] = { [sourceOf[n].place.favoriteSource] = true } end
    end

    for n = 1, #items do
        local id = Unpack(items[n])
        local favorite = favorites[id]
        if type(favorite) == "table" and favorite[sourceOf[n].place.favoriteSource] then
            results[#results + 1] = Entry(n)
        elseif ambiguous[id] and legacy[id] == n then
            results[#results + 1] = { item = Entry(n).item, unassigned = true }
        end
    end
    return results
end

-- The encounters of one instance that hold a favorite, as a set. Uses only that instance's loot,
-- so the journal can mark bosses without loading every vendor list for the search index.
function journal.FavoriteEncounters(instance)
    local starred = {}
    local favorites = journal.SelectedCharacter().favorites
    if not next(favorites) then return starred end
    if HasLegacyFavorites(favorites) then
        -- Old favorites need the whole index to find their source.
        for _, entry in ipairs(journal.FavoriteLoot()) do
            if entry.instance == instance then starred[entry.encounter] = true end
        end
        return starred
    end
    for _, encounter in ipairs(instance.encounters) do
        local source = journal.FavoriteSource(instance, encounter)
        journal.ForEachLootRow(instance, encounter, function(_, row)
            local favorite = favorites[row[2]]
            if type(favorite) == "table" and favorite[source] then starred[encounter] = true end
        end)
    end
    return starred
end
