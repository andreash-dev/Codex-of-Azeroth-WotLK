local addonName, journal = ...

-- The journal is split into this addon, which holds the code, the instance lists and the map pins,
-- and two LoadOnDemand addons that hold the large data tables. They are loaded the first time
-- the journal needs them, so a session that never opens the journal does not pay for them.
--   CodexOfAzeroth_Loot:    dungeon and raid loot, drop rates, item profiles and boss tactics
--   CodexOfAzeroth_Vendors: emblem, PvP, reputation, crafting and set rewards
-- Their files write into this addon's table through this global (see their Shared.lua).
CodexOfAzeroth = journal
journal.addonName = addonName
journal.title = "Codex of Azeroth"
-- Shared state of the journal window; filled in by the files under UI\.
journal.ui = {}

local lootAddon = addonName .. "_Loot"
local vendorAddon = addonName .. "_Vendors"
local failedAddons = {}

local function LoadDataAddon(name)
    if IsAddOnLoaded(name) then return true end
    local loaded, reason = LoadAddOn(name)
    if not loaded and reason == "DISABLED" then
        -- The data addons are part of the journal, so turn them back on rather than fail.
        EnableAddOn(name)
        loaded, reason = LoadAddOn(name)
    end
    if not loaded and not failedAddons[name] then
        failedAddons[name] = true
        local why = reason and (_G["ADDON_" .. reason] or reason) or "unknown reason"
        print(("|cffff6060Codex of Azeroth:|r could not load %s (%s). Make sure the %s folder is in "
            .. "Interface\\AddOns and enabled, then restart the game."):format(name, why, name))
    end
    return loaded and true or false
end

-- Instance loot, drop rates, item profiles, zone names and boss tactics.
function journal.LoadLootData()
    return LoadDataAddon(lootAddon)
end

-- Vendor, reputation, crafting and set rewards. They extend the loot tables, so loot data comes first.
function journal.LoadVendorData()
    return journal.LoadLootData() and LoadDataAddon(vendorAddon)
end

-- Settings ------------------------------------------------------------------------------------
-- Saved in CodexOfAzerothDB.settings; a key that was never changed reads its default. The
-- favorite loot alert keeps its own table, CodexOfAzerothDB.favoriteLoot (see UI\FavoriteLoot.lua).
journal.defaults = {
    windowScale = 1,          -- journal window scale
    windowAlpha = 1,          -- journal window opacity
    windowPosition = nil,     -- { x, y } of the window's center, from the screen's bottom left
    firstTab = "last",        -- which side tab an encounter opens on: "last", "loot" or "tactics"
    minimapButton = true,
    minimapAngle = 215,       -- degrees around the minimap, 0 = right, 90 = top
    mapPins = true,           -- boss pins on instance maps
    mapPinSize = 21,
    mapButton = true,         -- "Codex" button on instance maps
    setPreview = true,
    setPreviewMode = "hover", -- "hover", or "click" for set headings only
}

function journal.Settings()
    if type(CodexOfAzerothDB) ~= "table" then CodexOfAzerothDB = {} end
    local settings = CodexOfAzerothDB.settings
    if type(settings) ~= "table" then
        settings = {}
        CodexOfAzerothDB.settings = settings
    end
    settings.elvuiSkin = nil  -- removed option (0.17.0): the ElvUI look now simply follows ElvUI
    return settings
end

function journal.Setting(key)
    local value = journal.Settings()[key]
    if value == nil then return journal.defaults[key] end
    return value
end

-- Functions run with the changed key after a setting changes (nil: all of them may have changed).
journal.settingHandlers = {}

function journal.OnSettingChanged(handler)
    journal.settingHandlers[#journal.settingHandlers + 1] = handler
end

function journal.ApplySettings(key)
    for _, handler in ipairs(journal.settingHandlers) do handler(key) end
end

function journal.SetSetting(key, value)
    journal.Settings()[key] = value
    journal.ApplySettings(key)
end

-- Chat output ---------------------------------------------------------------------------------------
-- A line in chat after the addon's gold name.
function journal.Print(message)
    print("|cffffd100" .. journal.title .. ":|r " .. message)
end

-- "on" and "off" from a slash command, anything else flips current.
function journal.OnOff(value, current)
    if value == "on" then return true end
    if value == "off" then return false end
    return not current
end

-- Key binding (Bindings.xml) ---------------------------------------------------------------------
BINDING_HEADER_CODEXOFAZEROTH = "Codex of Azeroth"
BINDING_NAME_CODEXOFAZEROTH_TOGGLE = "Open or close the codex"

SLASH_CODEXOFAZEROTH1 = "/codex"
SLASH_CODEXOFAZEROTH2 = "/coa"
-- /codex (or /coa) opens the journal; other files add commands to journal.slashCommands (see UI\FavoriteLoot.lua
-- and UI\Options.lua).
journal.slashCommands = {}
SlashCmdList.CODEXOFAZEROTH = function(message)
    local command, rest = (message or ""):lower():match("^%s*(%S*)%s*(.-)%s*$")
    if not command or command == "" then return journal.Toggle() end
    local handler = journal.slashCommands[command]
    if handler then return handler(rest) end
    journal.PrintHelp()
end

function journal.PrintHelp()
    local function Line(command, text) print("  |cffffd100" .. command .. "|r  " .. text) end
    print("|cffffd100Codex of Azeroth|r commands:")
    Line("/codex or /coa", "open or close the codex")
    Line("/codex config", "open the options (Esc > Interface > AddOns > Codex of Azeroth)")
    Line("/codex test", "preview the favorite loot glow")
    Line("/codex alert on|off", "turn the favorite loot alert on or off")
    Line("/codex sound on|off", "turn the favorite loot sound on or off")
    Line("/codex minimap on|off", "show or hide the minimap button")
    Line("/codex help", "this list")
end
journal.slashCommands.help = journal.PrintHelp

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("UNIT_LEVEL")
events:SetScript("OnEvent", function(_, event, unit)
    if event == "PLAYER_LOGIN" or unit == "player" then journal.RegisterCharacter() end
end)
