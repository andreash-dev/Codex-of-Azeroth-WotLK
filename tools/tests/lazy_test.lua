-- Checks when the LoadOnDemand data addons load: not at login, not for map pins, loot on open,
-- vendors only for the category menu, search, favorites or advanced search.
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
CodexOfAzerothDB = { characters = { ["Tester - Realm"] = { name = "Tester", realm = "Realm", importedFavorites = true,
  favorites = { [50274] = { ["Wrath/Icecrown Citadel/ICCLordMarrowgar"] = true }, [40395] = { ["Emblems/Wrath/Emblem of Frost/x"] = true } } } } }
local journal = LoadAddOns(arg[1])
Fire("PLAYER_LOGIN"); Fire("PLAYER_ENTERING_WORLD"); Fire("UPDATE_INSTANCE_INFO")
local function check(label) print(label, table.concat(LOADS, ",")) end
check("login:")
WorldMapFrame._shown = true
MAP.name, MAP.area, MAP.level = "IcecrownCitadel", 604, 1
Fire("WORLD_MAP_UPDATE")
local n = 0
local layer = rawget(WorldMapDetailFrame, "_children")[1]
for _, f in ipairs(rawget(layer, "_children")) do if f._shown and rawget(f, "encounters") then n = n + 1; f._scripts.OnEnter(f) end end
print("pins shown", n, TOOLTIP[1])
check("map pins:")
WorldMapFrame._shown = false
SlashCmdList.CODEXOFAZEROTH()
check("open:")
local W = NAMED.CodexOfAzerothFrame
for i, r in ipairs(W.instances.rows) do if r._shown then r:Click() end end
check("browse wrath:")
W.categorySelector:Click()
check("category menu:")
