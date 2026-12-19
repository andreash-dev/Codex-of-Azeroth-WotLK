-- Options panel offline check: builds Esc > Interface > AddOns > Codex of Azeroth with stub option
-- templates, clicks every control and checks that the journal, loot alert, map pins, set preview,
-- minimap button and key binding follow. Runs once with Blizzard's look and once with fake ElvUI.
-- Usage: lua5.1 options_test.lua <AddOnsDir> [elvui]
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
local root, withElvUI = arg[1], arg[2] == "elvui"
local fails = 0
local function check(cond, what) io.stdout:write(cond and "ok   " or "FAIL ", what, "\n"); if not cond then fails = fails + 1 end end

local Fake = getmetatable(UIParent)
function Fake:SetScale(s) self._scale = s end
function Fake:GetScale() return self._scale or 1 end
function Fake:GetEffectiveScale() return self._scale or 1 end
function Fake:GetAlpha() return self._alpha or 1 end
function Fake:GetCenter() return 600, 400 end
function Fake:SetValue(v) self._value = v; local f = self._scripts.OnValueChanged; if f then f(self, v) end end
function Fake:GetValue() return self._value end
function Fake:SetSize(w, h) self._width, self._height = w, h end

-- Named child regions the option templates create.
local createFrame = CreateFrame
function CreateFrame(kind, name, parent, template)
  local f = createFrame(kind, name, parent, template)
  if name and template == "OptionsCheckButtonTemplate" then FakeNew("FontString", name .. "Text") end
  if name and template == "OptionsSliderTemplate" then
    for _, part in ipairs({ "Text", "Low", "High" }) do FakeNew("FontString", name .. part) end
  end
  if name and template == "UIDropDownMenuTemplate" then FakeNew("Button", name .. "Button") end
  return f
end
function IsMouseButtonDown() return false end
function MouseIsOver() return false end
SOUNDS, CHAT = {}, {}
function PlaySoundFile(path) SOUNDS[#SOUNDS + 1] = path end
function PlaySound() end
print = function(...) CHAT[#CHAT + 1] = table.concat({ ... }, " ") end
function GetAddOnMetadata() return "0.17.0" end
CATEGORIES, OPENED = {}, {}
function InterfaceOptions_AddCategory(panel) CATEGORIES[#CATEGORIES + 1] = panel end
function InterfaceOptionsFrame_OpenToCategory(panel) OPENED[#OPENED + 1] = panel end
InterfaceOptionsFrame = FakeNew("Frame", "InterfaceOptionsFrame")
-- Dropdowns: the initializer is kept so the test can pick entries.
function UIDropDownMenu_SetWidth() end
function UIDropDownMenu_Initialize(frame, init) frame._init = init end
function UIDropDownMenu_CreateInfo() return {} end
local menuEntries
function UIDropDownMenu_AddButton(info) menuEntries[#menuEntries + 1] = info end
function UIDropDownMenu_SetText(frame, text) frame._text = text end
function UIDropDownMenu_EnableDropDown(frame) frame._disabled = false end
function UIDropDownMenu_DisableDropDown(frame) frame._disabled = true end
local function Entries(dropdown) menuEntries = {}; dropdown._init(); return menuEntries end
-- Key bindings.
BINDINGS = {}
function GetBindingKey(command)
  local keys = {}
  for key, c in pairs(BINDINGS) do if c == command then keys[#keys + 1] = key end end
  table.sort(keys)
  return keys[1], keys[2]
end
function SetBinding(key, command) BINDINGS[key] = command end
SAVED_BINDINGS = 0
function SaveBindings() SAVED_BINDINGS = SAVED_BINDINGS + 1 end
function GetCurrentBindingSet() return 2 end
function GetBindingText(key) return key end
function InCombatLockdown() return false end
SHIFT = false
function IsShiftKeyDown() return SHIFT end
function IsAltKeyDown() return false end
function IsControlKeyDown() return false end
-- Minimap.
Minimap = FakeNew("Frame", "Minimap"); Minimap._width, Minimap._height = 140, 140
SHAPE = nil
function GetMinimapShape() return SHAPE end
function GetCursorPosition() return 600, 500 end  -- straight above the minimap's center (600, 400)

-- Fake ElvUI: records which skin functions ran.
SKINNED = {}
if withElvUI then
  function Fake:SetTemplate() self._template = true end
  local skins = {}
  for _, name in ipairs({ "HandleButton", "HandleCloseButton", "HandleScrollBar", "HandleCheckBox",
    "HandleSliderFrame", "HandleDropDownBox", "HandleEditBox", "HandleButtonHighlight" }) do
    skins[name] = function(_, frame) SKINNED[name] = (SKINNED[name] or 0) + 1 end
  end
  ElvUI = { { GetModule = function(_, name) if name == "Skins" then return skins end end, media = { normFont = "font" },
    Media = { Textures = {} }, private = { skins = { blizzard = { enable = true } } } } }
end

CodexOfAzerothDB = {}
local journal = LoadAddOns(root)
Fire("PLAYER_LOGIN"); Fire("PLAYER_ENTERING_WORLD")

check(#CATEGORIES == 3, "three option pages registered")
local main, loot, map = CATEGORIES[1], CATEGORIES[2], CATEGORIES[3]
check(main.name == "Codex of Azeroth" and not main.parent, "main page is Codex of Azeroth")
check(loot.parent == "Codex of Azeroth" and map.parent == "Codex of Azeroth", "sub-pages sit under it")
if withElvUI then
  check((SKINNED.HandleCheckBox or 0) >= 7 and (SKINNED.HandleSliderFrame or 0) == 3
    and (SKINNED.HandleDropDownBox or 0) == 3, "ElvUI skins the option controls")
end

local function Find(panel, label)
  for _, c in ipairs(panel.controls) do
    local text = (c.text and c.text._text) or (c.title and c.title._text) or c._text or ""
    if text:find(label, 1, true) then return c end
  end
  error("no control " .. label)
end
local function Toggle(panel, label) local c = Find(panel, label); c._checked = not c._checked; c:Click(); return c end
local function Pick(dropdown, value)
  for _, e in ipairs(Entries(dropdown)) do if e.value == value then e.func(); return end end
  error("no entry " .. tostring(value))
end
main._scripts.OnShow(main)

-- Main page.
local mmButton = _G.CodexOfAzerothMinimapButton
check(mmButton and mmButton._shown, "minimap button shown by default")
check(mmButton._point and math.abs(mmButton._point[4] + 65.5) < 1, "minimap button placed at the default angle")
journal.Open()
local W = journal.ui.window
Find(main, "Scale"):SetValue(1.2)
check(W._scale == 1.2 and journal.Setting("windowScale") == 1.2, "scale slider scales the window")
Find(main, "Opacity"):SetValue(.5)
check(W._alpha == .5, "opacity slider fades the window")
W._point = nil
journal.ui.SaveWindowPosition()
check(type(journal.Setting("windowPosition")) == "table", "dragging saves the position")
journal.ApplySettings("windowPosition")
check(W._point and W._point[3] == "BOTTOMLEFT", "saved position is used")
journal.ResetWindowPosition()
check(W._point and W._point[3] == "CENTER" and journal.Setting("windowPosition") == nil, "reset position centers the window")
check(not pcall(Find, main, "ElvUI"), "no ElvUI look option")
-- First tab.
local tabs = Find(main, "Open each boss on")
local icc
for _, inst in ipairs(journal.instances) do if inst.name == "Icecrown Citadel" then icc = inst end end
journal.Open(icc, icc.encounters[1])
Pick(tabs, "tactics")
check(tabs._text == "Tactics", "dropdown shows Tactics")
journal.ui.SelectEncounter(icc.encounters[2])
check(journal.ui.tacticsOpen == true and W.tacticsPanel._shown, "bosses open on Tactics")
Pick(tabs, "loot")
journal.ui.SelectEncounter(icc.encounters[3])
check(not journal.ui.tacticsOpen and not W.tacticsPanel._shown, "bosses open on Loot")
Pick(tabs, "last")
W.tacticsTab:Click()
journal.ui.SelectEncounter(icc.encounters[4])
check(journal.ui.tacticsOpen == true, "last used tab is kept")
W.lootTab:Click()

-- Minimap button.
Toggle(main, "minimap")
check(not mmButton._shown and journal.Setting("minimapButton") == false, "minimap option hides the button")
SlashCmdList.CODEXOFAZEROTH("minimap on")
check(mmButton._shown, "/codex minimap on shows it again")
mmButton._scripts.OnDragStart(mmButton); mmButton._scripts.OnUpdate(mmButton, .1); mmButton._scripts.OnDragStop(mmButton)
check(math.abs(journal.Setting("minimapAngle") - 90) < .01 and math.abs(mmButton._point[5] - 80) < .01
  and math.abs(mmButton._point[4]) < .01, "dragging moves it to the cursor's angle")
SHAPE = "SQUARE"; journal.SetSetting("minimapAngle", 45)
-- Square minimap: the button sits just inside the edge (half width 70 - 7 = 63), on the corner at 45 degrees.
check(math.abs(mmButton._point[4] - 63) < .01 and math.abs(mmButton._point[5] - 63) < .01, "square minimap: button on the corner")
local clicks = {}
local toggle, openOptions = journal.Toggle, journal.OpenOptions
journal.Toggle = function() clicks[#clicks + 1] = "toggle" end
mmButton._scripts.OnClick(mmButton, "LeftButton")
journal.Toggle = toggle
check(clicks[1] == "toggle", "left-click toggles the journal")
OPENED = {}
mmButton._scripts.OnClick(mmButton, "RightButton")
check(OPENED[1] == nil, "plain right-click does nothing")
SHIFT = true
mmButton._scripts.OnClick(mmButton, "RightButton")
SHIFT = false
check(OPENED[1] == main, "Shift-right-click opens the options")

-- Key binding.
local bind = Find(main, "Not bound")
bind:Click()
check(bind._text == "Press a key...", "binding button waits for a key")
SHIFT = true
bind._scripts.OnKeyDown(bind, "LSHIFT")
bind._scripts.OnKeyDown(bind, "J")
SHIFT = false
check(BINDINGS["SHIFT-J"] == "CODEXOFAZEROTH_TOGGLE" and bind._text == "SHIFT-J" and SAVED_BINDINGS == 1, "Shift-J bound and saved")
bind:Click(); bind._scripts.OnKeyDown(bind, "K")
check(BINDINGS["SHIFT-J"] == nil and BINDINGS.K == "CODEXOFAZEROTH_TOGGLE", "a new key replaces the old one")
bind:Click(); bind._scripts.OnKeyDown(bind, "ESCAPE")
check(BINDINGS.K and bind._text == "K", "Esc cancels")
bind._scripts.OnClick(bind, "RightButton")
check(next(BINDINGS) == nil and bind._text == "Not bound", "right-click clears the binding")

-- Dropdown buttons toggle: a second click closes the menu, also when the press closed it first.
local menuFrame = journal.ui.window.characterMenu
local widgets = journal.widgets
widgets.OpenDropdown({ { text = "a" } }, menuFrame, UIParent)
check(UIDROPDOWNMENU_OPEN_MENU == menuFrame and DropDownList1._shown, "dropdown opens")
widgets.OpenDropdown({ { text = "a" } }, menuFrame, UIParent)
check(not DropDownList1._shown, "second click on the button closes it")
widgets.OpenDropdown({ { text = "a" } }, menuFrame, UIParent)
check(DropDownList1._shown, "third click opens it again")
CloseDropDownMenus(); DropDownList1._scripts.OnHide(DropDownList1)
widgets.OpenDropdown({ { text = "a" } }, menuFrame, UIParent)
check(not DropDownList1._shown, "click whose press already closed the menu leaves it closed")
NOW = NOW + 1
widgets.OpenDropdown({ { text = "a" } }, menuFrame, UIParent)
check(DropDownList1._shown, "a later click opens it")
CloseDropDownMenus()

-- /codex config and help.
OPENED = {}
W._shown = true
SlashCmdList.CODEXOFAZEROTH("config")
check(OPENED[1] == main and not W._shown, "/codex config opens the options and closes the journal")
CHAT = {}
SlashCmdList.CODEXOFAZEROTH("help")
check(#CHAT >= 7 and table.concat(CHAT, "\n"):find("/codex config", 1, true), "/codex help lists the commands")

-- Favorite loot page.
local alert = journal.favoriteLoot
CodexOfAzerothDB.characters = CodexOfAzerothDB.characters or {}
local me = journal.CurrentCharacter()
me.favorites = { [50274] = true }
local link = "|Hitem:50274:0|h[Orb]|h"
CHAT, SOUNDS = {}, {}
NOW = NOW + 5; alert.Announce(link, "dropped", true)
check(#CHAT == 1 and SOUNDS[1] == "Sound\\Interface\\LevelUp.wav", "default: chat line and level-up sound")
local soundDrop = Find(loot, "Sound")
Pick(soundDrop, "Sound\\Interface\\RaidWarning.wav")
check(SOUNDS[#SOUNDS] == "Sound\\Interface\\RaidWarning.wav" and soundDrop._text == "Raid warning", "picking a sound plays it")
Toggle(loot, "chat")
CHAT, SOUNDS = {}, {}
NOW = NOW + 5; alert.Announce(link, "dropped", true)
check(#CHAT == 0 and SOUNDS[1] == "Sound\\Interface\\RaidWarning.wav", "chat off: no line, chosen sound plays")
Toggle(loot, "Play a sound")
check(soundDrop._disabled, "sound off greys out the sound list")
SOUNDS = {}
NOW = NOW + 5; alert.Announce(link, "dropped", true)
check(#SOUNDS == 0, "sound off: silent")
Toggle(loot, "Glow")
check(Find(loot, "chat")._disabled and alert.Settings().enabled == false, "alert off greys out the rest")
loot.default()
local s = alert.Settings()
check(s.enabled and s.sound and s.chat and s.soundFile == "Sound\\Interface\\LevelUp.wav", "Defaults restores the alert")
SlashCmdList.CODEXOFAZEROTH("sound off")
loot._scripts.OnShow(loot)
check(not Find(loot, "Play a sound")._checked, "/codex sound off shows in the panel")
SlashCmdList.CODEXOFAZEROTH("sound on")

-- Map page.
WorldMapFrame._shown = true
local inst = icc
MAP.name, MAP.area, MAP.level, MAP.levels = inst.map, inst.area or 0, 1, 2
local function MapState()
  Fire("WORLD_MAP_UPDATE")
  local layer
  for _, f in ipairs(rawget(WorldMapDetailFrame, "_children") or {}) do layer = f end
  local pins, size, button = 0, nil, false
  for _, f in ipairs(layer and rawget(layer, "_children") or {}) do
    if f._shown and rawget(f, "encounters") then pins = pins + 1; size = f._width end
    if f._kind == "Button" and f._text == "Codex" then button = f._shown end
  end
  return pins, size, button
end
local pins, size, button = MapState()
check(pins > 0 and size == 21 and button, "pins and Codex button by default")
Find(map, "Pin size"):SetValue(28)
pins, size = MapState()
check(size == 28, "pin size slider resizes pins")
Toggle(map, "boss pins")
pins, size, button = MapState()
check(pins == 0 and button and Find(map, "Pin size").title._color == "0.50,0.50,0.50", "pins off: no pins, size greyed")
Toggle(map, "Codex button")
pins, size, button = MapState()
check(not button, "Codex button can be hidden")
map.default()
pins, size, button = MapState()
check(pins > 0 and size == 21 and button, "Defaults restores the map")
WorldMapFrame._shown = false

-- Set preview.
local ui = journal.ui
local outfit = { name = "Test set", items = { { id = 50274, inventorySlot = 1 } } }
local previewFrame = function() return _G.CodexOfAzerothSetPreview end
ui.ShowSetPreview(outfit)
check(previewFrame() and previewFrame()._shown, "hover shows the preview by default")
Pick(Find(map, "Show the preview"), "click")
check(not previewFrame()._shown, "changing the mode closes the preview")
ui.ShowSetPreview(outfit)
check(not previewFrame()._shown, "click mode: hover shows nothing")
ui.ShowSetPreview(outfit, true)
check(previewFrame()._shown, "click mode: clicking a set name shows it")
Toggle(map, "Preview gear")
check(not previewFrame()._shown and Find(map, "Show the preview")._disabled, "preview off: closed, mode greyed")
ui.ShowSetPreview(outfit, true)
check(not previewFrame()._shown, "preview off: nothing shows")

-- Main Defaults.
main.default()
check(journal.Setting("windowScale") == 1 and W._scale == 1 and journal.Setting("firstTab") == "last"
  and mmButton._shown, "Defaults restores the main page")
check(next(CodexOfAzerothDB.settings) == nil or CodexOfAzerothDB.settings.mapPins == nil, "settings table cleaned")

io.stdout:write(fails == 0 and "ALL OK\n" or (fails .. " FAILED\n"))
for _, line in ipairs(CHAT) do io.stdout:write("  chat: ", line, "\n") end
os.exit(fails == 0 and 0 or 1)
