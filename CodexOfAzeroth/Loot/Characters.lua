local _, journal = ...

-- Characters seen on this account, kept in CodexOfAzerothDB.characters["Name - Realm"].
-- Favorites, filters and lockouts follow the character selected in the journal; it starts as
-- the character that is logged in.
local currentCharacter, selectedCharacter

function journal.RegisterCharacter()
    local name = UnitName("player")
    local realm = GetRealmName()
    if not name or not realm then return end

    if type(CodexOfAzerothDB) ~= "table" then CodexOfAzerothDB = {} end
    if type(CodexOfAzerothDB.characters) ~= "table" then CodexOfAzerothDB.characters = {} end
    local characters = CodexOfAzerothDB.characters
    local key = name .. " - " .. realm
    local character = characters[key] or { name = name, realm = realm, favorites = {} }
    characters[key] = character

    character.class = select(2, UnitClass("player"))
    character.race = select(2, UnitRace("player"))
    character.faction = UnitFactionGroup("player")
    character.level = UnitLevel("player")
    currentCharacter = character
    selectedCharacter = selectedCharacter or character
end

function journal.SelectedCharacter()
    if not selectedCharacter then journal.RegisterCharacter() end
    return selectedCharacter
end

function journal.CurrentCharacter()
    if not currentCharacter then journal.RegisterCharacter() end
    return currentCharacter
end

function journal.SelectCharacter(character)
    selectedCharacter = character
end

-- The selected character's level: live for the logged-in character, as last seen for alts.
function journal.CharacterLevel()
    local character = journal.SelectedCharacter()
    if character == currentCharacter then return UnitLevel("player") end
    return character.level
end

-- "_H" or "_A", the suffix of faction-specific loot tables.
function journal.FactionSuffix()
    return journal.SelectedCharacter().faction == "Horde" and "_H" or "_A"
end

-- Every known character, the logged-in one first and the rest by name.
function journal.FavoritesCharacters()
    journal.SelectedCharacter()
    local characters = {}
    for _, character in pairs(CodexOfAzerothDB.characters) do
        characters[#characters + 1] = character
    end
    table.sort(characters, function(a, b)
        if a == currentCharacter then return b ~= currentCharacter end
        if b == currentCharacter then return false end
        if a.name == b.name then return a.realm < b.realm end
        return a.name < b.name
    end)
    return characters, currentCharacter
end
