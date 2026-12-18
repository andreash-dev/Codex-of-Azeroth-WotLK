local _, journal = ...

-- Instance lockouts, saved per character in CodexOfAzerothDB.characters[...].lockouts.

-- Saved instance names that differ from the journal's names.
local instanceAliases = {
    ["Blackrock Spire"] = { "Lower Blackrock Spire", "Upper Blackrock Spire" },
    ["Hyjal Summit"] = { "The Battle for Mount Hyjal", "Mount Hyjal" },
    ["Magisters' Terrace"] = { "Magister's Terrace" },
    ["Old Hillsbrad Foothills"] = { "The Escape From Durnholde", "Escape from Durnholde Keep" },
    ["Sunken Temple"] = { "The Temple of Atal'Hakkar" },
    ["The Black Morass"] = { "Opening of the Dark Portal" },
    ["The Eye"] = { "Tempest Keep" },
    ["The Stockade"] = { "The Stockades" },
    ["The Obsidian Sanctum"] = { "Obsidian Sanctum" },
    ["The Ruby Sanctum"] = { "Ruby Sanctum" },
    ["Trial of the Champion"] = { "The Argent Coliseum" },
    ["Trial of the Crusader"] = { "Trial of the Grand Crusader", "The Argent Coliseum" },
}

-- The journal instance for a zone or saved instance name, in English or the client's language.
function journal.FindInstance(name, raid)
    if not name then return end
    local names = journal.zoneNames and journal.zoneNames[GetLocale()]
    local normalized = name:lower():gsub("^the ", "")
    local function Matches(zone)
        local localized = names and names[zone]
        return normalized == zone:lower():gsub("^the ", "")
            or (localized and normalized == localized:lower():gsub("^the ", ""))
    end
    for _, instance in ipairs(journal.instances) do
        if instance.raid == raid and Matches(instance.name) then return instance end
    end
    for _, instance in ipairs(journal.instances) do
        if instance.raid == raid and instanceAliases[instance.name] then
            for _, alias in ipairs(instanceAliases[instance.name]) do
                if Matches(alias) then return instance end
            end
        end
    end
end

local raidModes = { "10 Normal", "25 Normal", "10 Heroic", "25 Heroic" }
local dungeonModes = { "Normal", "Heroic" }
local lastRequest

function journal.RequestLockouts()
    if not RequestRaidInfo then return end
    local now = GetTime()
    if lastRequest and now - lastRequest < 3 then return end
    lastRequest = now
    RequestRaidInfo()
end

-- Records the logged-in character's lockouts; the journal shows them for any character.
local function SaveLockouts()
    local character = journal.CurrentCharacter()
    if not character or not GetNumSavedInstances or not GetSavedInstanceInfo then return end
    local now = time()
    local entries = {}
    for index = 1, GetNumSavedInstances() do
        local name, id, reset, difficulty, locked, extended, _, raid, size, label, total, defeated = GetSavedInstanceInfo(index)
        if name and reset and reset > 0 and (locked or extended) then
            entries[#entries + 1] = {
                name = name, id = id, resetAt = now + reset, raid = not not raid,
                difficulty = difficulty, size = size, label = label, extended = not not extended,
                total = total, defeated = defeated,
            }
        end
    end
    character.lockouts = entries
    character.lockoutsUpdatedAt = now
    if journal.OnLockoutsChanged then journal.OnLockoutsChanged() end
end

-- Active lockouts of the selected character, raids first, soonest reset first.
function journal.Lockouts()
    local character = journal.SelectedCharacter()
    local results = {}
    local now = time()
    for _, saved in ipairs(character.lockouts or {}) do
        if saved.resetAt > now then
            local instance = journal.FindInstance(saved.name, saved.raid)
            local modes = saved.raid and raidModes or dungeonModes
            local mode = modes[saved.difficulty] and saved.difficulty
            local label = saved.label ~= "" and saved.label or nil
            if instance and instance.raidSize then
                mode, label = 1, instance.raidSize .. " Player"
            elseif instance and instance.expansion == "Classic" then
                mode, label = 1, label or "Normal"
            else
                label = modes[saved.difficulty] or label
            end
            results[#results + 1] = { saved = saved, instance = instance, mode = mode, label = label or "—" }
        end
    end
    table.sort(results, function(a, b)
        if a.saved.raid ~= b.saved.raid then return a.saved.raid end
        if a.saved.resetAt ~= b.saved.resetAt then return a.saved.resetAt < b.saved.resetAt end
        if a.saved.name ~= b.saved.name then return a.saved.name < b.saved.name end
        return a.label < b.label
    end)
    return results, character.lockoutsUpdatedAt
end

-- "2d 5h", "3h 07m", "12m" or "40s" until resetAt.
function journal.LockoutTime(resetAt)
    local remaining = math.max(0, math.ceil(resetAt - time()))
    if remaining < 60 then return ("%ds"):format(remaining) end
    local minutes = math.ceil(remaining / 60)
    local hours = math.floor(minutes / 60)
    if hours >= 24 then return ("%dd %dh"):format(math.floor(hours / 24), hours % 24) end
    if hours > 0 then return ("%dh %02dm"):format(hours, minutes % 60) end
    return ("%dm"):format(minutes)
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_ENTERING_WORLD")
events:RegisterEvent("UPDATE_INSTANCE_INFO")
events:SetScript("OnEvent", function(_, event)
    if event == "UPDATE_INSTANCE_INFO" then
        SaveLockouts()
    else
        journal.RequestLockouts()
    end
end)
