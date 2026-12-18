-- Loads AtlasLoot Enhanced data with WoW API stubs so it can be inspected offline.
local root = arg[1]
local passthrough = setmetatable({}, { __index = function(_, k) return k end, __newindex = function() end })
LibStub = setmetatable({}, { __call = function() return { GetLocale = function() return passthrough end, NewLocale = function() return passthrough end } end })
function LibStub:GetLibrary() return { NewLocale = function() return passthrough end, GetLocale = function() return passthrough end } end
function AtlasLoot_GetLocaleLibBabble() return passthrough end
LOCALIZED_CLASS_NAMES_MALE = { DRUID="Druid", HUNTER="Hunter", MAGE="Mage", PALADIN="Paladin", PRIEST="Priest",
  ROGUE="Rogue", SHAMAN="Shaman", WARLOCK="Warlock", WARRIOR="Warrior", DEATHKNIGHT="Death Knight" }
gsub = string.gsub
local spells = { [2259]="Alchemy",[2018]="Blacksmithing",[2550]="Cooking",[4036]="Engineering",[7411]="Enchanting",[3273]="First Aid",
  [2108]="Leatherworking",[9788]="Armorsmith",[9787]="Weaponsmith",[17041]="Master Axesmith",[17039]="Master Swordsmith",[17040]="Master Hammersmith",[20220]="Gnomish Engineering",[20221]="Goblin Engineering",[10656]="Dragonscale Leatherworking",[10658]="Elemental Leatherworking",[10660]="Tribal Leatherworking",[26798]="Mooncloth Tailoring",[26801]="Shadoweave Tailoring",[26797]="Spellfire Tailoring",[61177]="Minor Inscription Research",[61288]="Northrend Inscription Research",[63275]="Spell63275",[3908]="Tailoring",[25229]="Jewelcrafting",[45357]="Inscription",[2575]="Mining",[7620]="Fishing" }
function GetSpellInfo(id) return spells[id] or ("Spell"..id) end
function UnitFactionGroup() return FACTION or "Alliance" end
function GetLocale() return "enUS" end
local function run(path)
  local h = assert(io.open(root .. "/" .. path, "rb")); local src = h:read("*a"); h:close()
  src = src:gsub("^\239\187\191", "")
  local f = assert(loadstring(src, path)); f()
end
run("AtlasLoot/Locales/constants.en.lua")
AtlasLoot_Data = AtlasLoot_Data or {}
for _, p in ipairs({ "AtlasLoot_OriginalWoW/originalwow.lua", "AtlasLoot_BurningCrusade/burningcrusade.lua",
  "AtlasLoot_WrathoftheLichKing/wrathofthelichking.lua", "AtlasLoot/Menus/SetMenus.lua", "AtlasLoot/Menus/PvPMenus.lua",
  "AtlasLoot/Menus/RepMenus.lua", "AtlasLoot_Crafting/crafting.lua", "AtlasLoot/Menus/CraftingMenus.lua" }) do run(p) end
run("AtlasLoot/Core/TextParsing.lua")
