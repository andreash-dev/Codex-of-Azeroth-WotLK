-- WoW API stubs detailed enough to drive the journal UI offline and read its state back.
EVENT_FRAMES = {}
NAMED = {}
local Fake = {}
Fake.__index = function(self, key)
  local method = rawget(Fake, key)
  if method then return method end
  if type(key) ~= "string" or not key:match("^%u") then return nil end
  return function() end
end
local function New(kind, name)
  local f = setmetatable({ _kind = kind, _scripts = {}, _shown = true, _text = "", _name = name, _events = {} }, Fake)
  if name then _G[name] = f; NAMED[name] = f end
  return f
end
FakeNew = New
function Fake:SetText(t) self._text = t end
function Fake:GetText() return self._text end
function Fake:SetFormattedText(fmt, ...) self._text = fmt:format(...) end
function Fake:Show() self._shown = true end
function Fake:Hide() self._shown = false end
function Fake:IsShown() return self._shown end
function Fake:IsVisible() return self._shown end
function Fake:SetChecked(v) self._checked = v and true or false end
function Fake:GetChecked() return self._checked and 1 or nil end
function Fake:SetScript(e, fn) self._scripts[e] = fn end
function Fake:GetScript(e) return self._scripts[e] end
function Fake:HookScript(e, fn)
  local old = self._scripts[e]
  self._scripts[e] = old and function(...) old(...); fn(...) end or fn
end
function Fake:RegisterEvent(e) self._events[e] = true; EVENT_FRAMES[#EVENT_FRAMES + 1] = self end
function Fake:CreateFontString(name) return New("FontString", name) end
function Fake:CreateTexture(name) return New("Texture", name) end
function Fake:SetTexture(t) self._texture = t; return t ~= nil and true or nil end
function Fake:GetStringWidth() return #(self._text or "") * 6 end
function Fake:GetStringHeight() return 12 end
function Fake:SetHeight(h) self._height = h end
function Fake:GetHeight() return self._height or 12 end
function Fake:SetWidth(w) self._width = w end
function Fake:GetWidth() return self._width or 100 end
function Fake:SetSize(w, h) self._width, self._height = w, h end
function Fake:GetSize() return self._width or 1002, self._height or 668 end
function Fake:GetVerticalScroll() return self._vscroll or 0 end
function Fake:SetVerticalScroll(v)
  self._vscroll = v
  local f = self._scripts.OnVerticalScroll
  if f then f(self, v) end
end
function Fake:GetVerticalScrollRange() return 5000 end
function Fake:SetFrameLevel(l) self._level = l end
function Fake:GetFrameLevel() return self._level or 1 end
function Fake:GetFrameStrata() return self._strata or "MEDIUM" end
function Fake:SetFrameStrata(s) self._strata = s end
function Fake:GetName() return self._name end
function Fake:GetFont() return "Fonts\\FRIZQT__.TTF", 12, "" end
function Fake:SetPoint(...) self._point = { ... } end
function Fake:ClearAllPoints() self._point = nil end
function Fake:Enable() self._disabled = false end
function Fake:Disable() self._disabled = true end
function Fake:SetTextColor(r, g, b) self._color = ("%.2f,%.2f,%.2f"):format(r or 0, g or 0, b or 0) end
function Fake:SetDesaturated(v) self._desat = v and true or false end
function Fake:SetAlpha(a) self._alpha = a end
function Fake:Click() local f = self._scripts.OnClick; if f then f(self, "LeftButton") end end

function CreateFrame(kind, name, parent, template)
  local f = New(kind, name)
  if parent then local c = rawget(parent, "_children") or {}; rawset(parent, "_children", c); table.insert(c, f) end
  return f
end
UIParent = New("Frame", "UIParent")
GameTooltip = New("GameTooltip", "GameTooltip")
TOOLTIP = {}
function GameTooltip:SetOwner() TOOLTIP = {} end
function GameTooltip:SetText(t) TOOLTIP[#TOOLTIP + 1] = "T:" .. tostring(t) end
function GameTooltip:AddLine(t) TOOLTIP[#TOOLTIP + 1] = "L:" .. tostring(t) end
function GameTooltip:AddDoubleLine(a, b) TOOLTIP[#TOOLTIP + 1] = "D:" .. tostring(a) .. "|" .. tostring(b) end
function GameTooltip:SetHyperlink(l) TOOLTIP[#TOOLTIP + 1] = "H:" .. tostring(l) end
DressUpFrame = New("Frame", "DressUpFrame"); DressUpFrame._shown = false
DressUpModel = New("Frame", "DressUpModel")
DropDownList1 = New("Frame", "DropDownList1")
WorldMapFrame = New("Frame", "WorldMapFrame"); WorldMapFrame._shown = false
WorldMapDetailFrame = New("Frame", "WorldMapDetailFrame"); WorldMapDetailFrame._width, WorldMapDetailFrame._height = 1002, 668
WorldMapButton = New("Frame", "WorldMapButton")
ITEM_QUALITY_COLORS = {}
for q = 0, 7 do ITEM_QUALITY_COLORS[q] = { r = q / 10, g = q / 10, b = q / 10 } end
UISpecialFrames = {}
SlashCmdList = {}
LAST_MENU = nil
-- Like Blizzard's: picking an entry closes the list, which stays the open menu's list until then.
DropDownList1._shown = false
function EasyMenu(menu, frame)
  for _, entry in ipairs(menu) do
    local func = entry.func
    if func and not entry.wrapped then
      entry.func = function(...) CloseDropDownMenus(); return func(...) end
      entry.wrapped = true
    end
  end
  LAST_MENU = menu; UIDROPDOWNMENU_OPEN_MENU = frame; DropDownList1._shown = true
end
function CloseDropDownMenus() UIDROPDOWNMENU_OPEN_MENU = nil; DropDownList1._shown = false end
function GetLocale() return "enUS" end
STUB_FACTION = "Horde"
function UnitFactionGroup() return STUB_FACTION end
function UnitName() return "Tester" end
function GetRealmName() return "Realm" end
function UnitClass() return "Warrior", "WARRIOR" end
function UnitRace() return "Orc", "Orc" end
STUB_LEVEL = 80
function UnitLevel() return STUB_LEVEL end
NOW = 1800000000
function time() return NOW end
function GetTime() return NOW end
date = function(fmt, t) return os.date("!" .. fmt:gsub("^!", ""), t) end
function hooksecurefunc() end
function GetItemInfo() return nil end
function GetItemIcon(id) return "icon" .. id end
function GetSpellLink(id) return "spell:" .. tostring(id) end
function GetSpellTexture(id) return "spelltex" .. tostring(id) end
function GetSpellInfo(id) if id then return "Spell" .. id, nil, "spellicon" .. id end end
function IsModifiedClick() return false end
function IsDressableItem() return true end
function ChatEdit_InsertLink() end
function GetUIPanel() end
function ShowUIPanel(f) f._shown = true end
function HideUIPanel(f) f._shown = false end
function GetInstanceInfo() return "Orgrimmar", "none", 1, "", 5, 0, false end
function RequestRaidInfo() end
SAVED = {
  { "Icecrown Citadel", 123, 3600 * 30, 2, true, false, nil, true, 25, "25 Player", 12, 4 },
  { "Utgarde Keep", 77, 3600 * 5, 2, true, false, nil, false, 5, "Heroic", 3, 3 },
  { "Karazhan", 55, 3600 * 50, 1, true, true, nil, true, 10, "10 Player", 0, 0 },
  { "Scholomance", 56, 3600 * 2, 1, true, false, nil, false, 5, "", 0, 0 },
}
function GetNumSavedInstances() return #SAVED end
function GetSavedInstanceInfo(i) return unpack(SAVED[i]) end
MAP = { name = nil, area = 0, level = 0, levels = 1 }
function GetMapInfo() return MAP.name end
function GetCurrentMapAreaID() return MAP.area end
function GetCurrentMapDungeonLevel() return MAP.level end
function GetNumDungeonMapLevels() return MAP.levels end
function SetMapByID(a) MAP.area = a end
function SetMapToCurrentZone() end
function SetDungeonMapLevel(l) MAP.level = l end
function SetMapZoom() end
STUB_LOADED = {}
STUB_ADDONS = {}
LOADS = {}
function LoadAddOn(name)
  if STUB_LOADED[name] then return 1 end
  local loader = STUB_ADDONS[name]
  if not loader then return nil, "MISSING" end
  LOADS[#LOADS + 1] = name
  STUB_LOADED[name] = true
  loader()
  return 1
end
function IsAddOnLoaded(name) return STUB_LOADED[name] and 1 or nil end
function EnableAddOn() end
function Fire(event, ...)
  for _, f in ipairs(EVENT_FRAMES) do
    if f._events[event] and f._scripts.OnEvent then f._scripts.OnEvent(f, event, ...) end
  end
end
function LoadToc(dir, tocName, ns)
  ns = ns or {}
  local name = tocName:gsub("%.toc$", "")
  for line in io.lines(dir .. tocName) do
    line = line:gsub("\r", "")
    if line ~= "" and not line:match("^#") then
      local chunk = assert(loadfile(dir .. line:gsub("\\", "/")))
      chunk(name, ns)
    end
  end
  return ns
end
-- Loads an AddOns folder layout: the main addon, plus LoadOnDemand addons registered for LoadAddOn.
function LoadAddOns(root)
  for _, extra in ipairs({ "CodexOfAzeroth_Loot", "CodexOfAzeroth_Vendors" }) do
    local f = io.open(root .. extra .. "/" .. extra .. ".toc")
    if f then f:close(); STUB_ADDONS[extra] = function() LoadToc(root .. extra .. "/", extra .. ".toc") end end
  end
  return LoadToc(root .. "CodexOfAzeroth/", "CodexOfAzeroth.toc")
end
