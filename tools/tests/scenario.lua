-- Drives the journal UI offline through every category, instance, encounter, mode, search,
-- favorites, advanced search, lockouts, tactics and map pin, and prints what the UI shows.
-- Usage: lua5.1 scenario.lua <AddOnsDir> <part> [faction]
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
local root, part = arg[1], arg[2] or "all"
STUB_FACTION = arg[3] or "Horde"
CodexOfAzerothDB = { characters = { ["Alty - Realm"] = { name = "Alty", realm = "Realm", favorites = { [49623] = true }, class = "PALADIN", race = "Human", faction = "Alliance", level = 70, importedFavorites = true } } }
if arg[4] == "migrated" then
  CodexOfAzerothDB.characters["Tester - Realm"] = { name = "Tester", realm = "Realm", importedFavorites = true, favorites = {
    [50274] = { ["Wrath/Icecrown Citadel/ICCLordMarrowgar"] = true },
    [37728] = { ["Wrath/Utgarde Keep/UtgardeKeepKeleseth"] = true },
    [40395] = { ["Emblems/Wrath/Emblem of Frost/EmblemofFrost"] = true, ["Wrath/Naxxramas/Naxx80Patchwerk"] = true },
    [21479] = { ["Classic/Ruins of Ahn'Qiraj/AQ20Ayamiss"] = true },
  } }
end
local journal = LoadAddOns(root)
local out = {}
local function P(...) local t = {} for i = 1, select("#", ...) do t[#t + 1] = tostring((select(i, ...))) end out[#out + 1] = table.concat(t, " | ") end
local function shown(f) return f and f._shown end
local function T(f) return f and f._text or "" end
Fire("PLAYER_LOGIN"); Fire("PLAYER_ENTERING_WORLD"); Fire("UPDATE_INSTANCE_INFO")
P("loads before open", table.concat(LOADS, ","))

local function Tooltip(row)
  if row._scripts.OnEnter then row._scripts.OnEnter(row); P("    tip", table.concat(TOOLTIP, " ~ ")) end
end
local W
-- Rows in entry order. A virtual list only has rows for the entries in view, so it is scrolled to
-- each entry in turn and put back afterwards.
local function EachRow(list, fn)
  if not list.virtual then
    for i, row in ipairs(list.rows) do fn(i, row) end
    return
  end
  local saved = list.scroll:GetVerticalScroll()
  for i = 1, #(list.entries or {}) do
    list.scroll:SetVerticalScroll(list.starts[i])
    for _, row in ipairs(list.rows) do if row.entryIndex == i and shown(row) then fn(i, row) end end
  end
  list.scroll:SetVerticalScroll(saved)
end
local function DumpLootRows(list, withSource, tips)
  EachRow(list, function(i, row)
    if shown(row) then
      local g = (row.lootGroup and shown(row.lootGroup) and T(row.lootGroup)) or (row.favoriteGroup and shown(row.favoriteGroup) and T(row.favoriteGroup)) or ""
      P("  row", i, g, T(row.label), row.label._color, T(row.itemType), T(row.rate), withSource and row.sourceLabel and T(row.sourceLabel) or "", row.favoriteButton and tostring(row.favoriteButton.star._desat) or "", row.favoriteButton and tostring(row.favoriteButton.star._alpha) or "")
      if tips then Tooltip(row) end
    end
  end)
end
local function Dump(label, tips)
  W = NAMED.CodexOfAzerothFrame
  P("== " .. label)
  P("cat", T(W.categorySelector.label), "inst", T(W.instanceName), "head", T(W.heading), "status", T(W.status), "portrait", shown(W.portraitFrame), W.portrait._texture)
  local s = {}
  for _, b in ipairs(W.sections) do if shown(b) then s[#s + 1] = T(b.label) .. "/" .. tostring(b.label._color) end end
  P("sections", table.concat(s, ","))
  local m = {}
  for _, b in ipairs(W.modes) do if shown(b) then m[#m + 1] = T(b.label) .. "/" .. tostring(b.label._color) .. "/" .. tostring(b._width) end end
  P("modes", table.concat(m, ","))
  P("tabs", shown(W.lootTab), shown(W.tacticsTab), "tactics", shown(W.tacticsPanel), shown(W.items.scroll))
  for i, row in ipairs(W.instances.rows) do if shown(row) then P(" inst", i, T(row.label), row.label._color, row.savedLabel and shown(row.savedLabel), row.mapButton and shown(row.mapButton)) end end
  for i, row in ipairs(W.encounters.rows) do if shown(row) then P(" enc", i, T(row.label), row.label._color, row.favoriteMarker and shown(row.favoriteMarker)) end end
  if shown(W.tacticsPanel) then
    for i, c in ipairs(W.tactics.cards) do if shown(c) then P("  card", i, T(c.title), T(c.text)) ; if tips then c._scripts.OnEnter(c); P("    tip", table.concat(TOOLTIP, " ~ ")) end end end
    for i, h in ipairs(W.tactics.headings) do if shown(h) then P("  heading", i, T(h)) end end
    P("  legend", T(W.tacticsLegend))
  else
    DumpLootRows(W.items, false, tips)
  end
end
local function DumpOverlay(label)
  W = NAMED.CodexOfAzerothFrame
  P("== overlay " .. label, "search", shown(W.searchPanel), T(W.searchStatus), "adv", shown(W.advancedPanel), T(W.advancedStatus), "lock", shown(W.lockoutPanel))
  if shown(W.searchPanel) then DumpLootRows(W.searchResults, true, true) end
  if shown(W.advancedPanel) then DumpLootRows(W.advancedResults, true, false) end
  if shown(W.lockoutPanel) then
    P(" lockstatus", T(W.lockoutStatus), T(W.lockoutEmpty))
    for i, row in ipairs(W.lockouts.rows) do if shown(row) then P("  lock", i, T(row.label), T(row.difficulty), T(row.progress), T(row.countdown), shown(row.group) and T(row.group) or "") ; Tooltip(row) end end
  end
end
local function MenuItems() local items = {} for _, e in ipairs(LAST_MENU or {}) do if not e.isTitle then items[#items + 1] = e end end return items end

SlashCmdList.CODEXOFAZEROTH()
P("loads after open", table.concat(LOADS, ","))
W = NAMED.CodexOfAzerothFrame
Dump("opened")

if part == "browse" or part == "all" then
  W.categorySelector:Click()
  local cats = MenuItems()
  for ci = 1, #cats do
    W.categorySelector:Click()
    local e = MenuItems()[ci]
    P("category", e.text, e.checked)
    e.func()
    P("loads", table.concat(LOADS, ","))
    for si = 1, #W.sections do
      local b = W.sections[si]
      if shown(b) then
        b:Click()
        local n = 0
        for _, r in ipairs(W.instances.rows) do if shown(r) then n = n + 1 end end
        for ii = 1, n do
          W.instances.rows[ii]:Click()
          local en = 0
          for _, r in ipairs(W.encounters.rows) do if shown(r) then en = en + 1 end end
          for ei = 1, en do
            W.encounters.rows[ei]:Click()
            Dump(e.text .. "/" .. T(b.label) .. "/" .. ii .. "/" .. ei, true)
            for mi = 2, 4 do
              if shown(W.modes[mi]) then W.modes[mi]:Click(); Dump("mode " .. mi) end
            end
            if shown(W.tacticsTab) then W.tacticsTab:Click(); Dump("tactics", true); W.lootTab:Click(); Dump("back to loot") end
          end
        end
      end
    end
  end
end

local function Search(q)
  W.searchBox._text = q
  W.searchBox._scripts.OnTextChanged(W.searchBox)
  DumpOverlay("search " .. q)
end
if part == "search" or part == "all" then
  journal.Open(journal.instances[1])
  for _, q in ipairs({ "de", "deathbringer", "relentless gladiator's plate", "40395", "Titansteel", "x", "  shadowmourne ", "emblem", "pattern", "tier", "hand of", "50274", "49623" }) do Search(q) end
  -- Usable gear and slot filters.
  W.gearFilter._checked = true; W.gearFilter:Click(); Dump("usable on"); Search("plate")
  W.slotFilter:Click()
  for i, e in ipairs(MenuItems()) do
    if i <= 8 or i >= 14 then
      W.slotFilter:Click(); MenuItems()[i].func(); Dump("slot " .. i); Search("of the")
    end
  end
  W.slotFilter:Click(); MenuItems()[1].func()
  W.gearFilter._checked = false; W.gearFilter:Click()
  Search("")
end
if part == "favorites" or part == "all" then
  -- Favorites: legacy entries, starring items, character switch.
  W.favoritesTab:Click(); DumpOverlay("favorites")
  -- Pick the first source for the ambiguous legacy favorite.
  local first = W.searchResults.rows[1]
  for _, row in ipairs(W.searchResults.rows) do if shown(row) and T(row.sourceLabel) == "Choose loot source" then first = row break end end
  first:Click(); DumpOverlay("choose source")
  if shown(W.searchResults.rows[2]) then W.searchResults.rows[2].favoriteButton:Click(); DumpOverlay("after star") end
  W.favoritesTab:Click(); DumpOverlay("favorites 2")
  W.searchResults.rows[1]:Click(); Dump("jumped")
  for i = 1, 3 do if shown(W.items.rows[i]) then W.items.rows[i].favoriteButton:Click() end end
  Dump("starred")
  W.favoritesTab:Click(); DumpOverlay("favorites 3")
  W.lockoutsTab:Click(); DumpOverlay("lockouts")
  W.lockouts.rows[1]:Click(); Dump("from lockout")
  -- Character switch.
  local function Find(frame, text)
    for _, c in ipairs(rawget(frame, "_children") or {}) do
      if c._kind == "Button" and rawget(c, "label") and c.label._text == text then return c end
      local found = Find(c, text)
      if found then return found end
    end
  end
  local selector = Find(W, "Tester")
  selector:Click()
  local chars = MenuItems()
  P("characters", #chars, chars[1].text, chars[2] and chars[2].text)
  chars[2].func(); Dump("alt selected", true)
  W.favoritesTab:Click(); DumpOverlay("alt favorites")
  W.lockoutsTab:Click(); DumpOverlay("alt lockouts")
  Search("of the")
  selector:Click(); MenuItems()[1].func(); DumpOverlay("back to main")
  W.lockoutsTab:Click()
  NOW = NOW + 3600 * 3; W._scripts.OnUpdate(W, 2); DumpOverlay("lockouts later")
  W.lockoutsTab:Click()
end
if part == "advanced" or part == "all" then
  journal.Open(journal.instances[1])
  W.advancedButton:Click(); DumpOverlay("advanced default")
  local panel = W.advancedPanel
  -- Find the dropdown buttons: they are the Button frames whose labels show option names, in order.
  local function Pick(buttonIndex, optionIndex)
    local b = ADV_BUTTONS[buttonIndex]
    b:Click()
    local items = MenuItems()
    if items[optionIndex] then items[optionIndex].func(); return items[optionIndex].text end
  end
  local buttons, sortButton = {}, nil
  for _, f in ipairs(rawget(panel, "_children")) do
    local pt = f._point
    if f._kind == "Button" and pt and pt[1] == "TOPLEFT" and pt[3] == -25 then buttons[#buttons + 1] = f end
    if f._kind == "Button" and pt and pt[1] == "TOPLEFT" and pt[2] == 360 and pt[3] == -71 then sortButton = f end
  end
  table.sort(buttons, function(a, b) return a._point[2] < b._point[2] end)
  ADV_BUTTONS = buttons
  ADV_BUTTONS[6] = sortButton
  P("adv buttons", #buttons)
  local function Labels() local t = {} for i = 1, 6 do t[#t + 1] = T(ADV_BUTTONS[i].label) .. (ADV_BUTTONS[i]._disabled and "(off)" or "") end return table.concat(t, ",") end
  local function Count(i) ADV_BUTTONS[i]:Click(); return #MenuItems() end
  local cats = Count(1)
  for ci = 1, cats do
    P("cat pick", Pick(1, ci)); DumpOverlay("cat " .. ci .. " " .. Labels())
    local secs = Count(2)
    for si = 2, secs do P("sec pick", Pick(2, si)); DumpOverlay("sec " .. si .. " " .. Labels()) end
    Pick(2, 1)
  end
  Pick(1, 1)
  local slots = Count(3)
  for si = 1, slots do
    Pick(3, si)
    local types = ADV_BUTTONS[4]._disabled and 1 or Count(4)
    for ti = 1, types do
      if not ADV_BUTTONS[4]._disabled then Pick(4, ti) end
      for qi = 1, 5, 2 do Pick(5, qi); DumpOverlay("slot " .. si .. " type " .. ti .. " q " .. qi .. " " .. Labels()) end
    end
  end
  Pick(3, 1); Pick(4, 1); Pick(5, 1)
  for so = 1, 4 do Pick(6, so); DumpOverlay("sort " .. so .. " " .. Labels()) end
  local nameBox, minBox, maxBox = NAMED.CodexOfAzerothAdvancedName, NAMED.CodexOfAzerothAdvancedMinLevel, NAMED.CodexOfAzerothAdvancedMaxLevel
  nameBox._text = " frost "; nameBox._scripts.OnTextChanged(nameBox); DumpOverlay("name frost")
  minBox._text = "70"; minBox._scripts.OnTextChanged(minBox); maxBox._text = "79"; maxBox._scripts.OnTextChanged(maxBox); DumpOverlay("levels")
  Pick(6, 3); DumpOverlay("sort level")
  W.advancedGearFilter._checked = true; W.advancedGearFilter:Click(); DumpOverlay("usable adv")
  W.advancedButton:Click(); W.advancedButton:Click(); DumpOverlay("reopen keeps filters")
end
if part == "map" or part == "all" then
  WorldMapFrame._shown = true
  local maps = {}
  for _, inst in ipairs(journal.instances) do if inst.map then maps[#maps + 1] = inst end end
  for _, inst in ipairs(maps) do
    P("hasmap", inst.name, journal.HasInstanceMap(inst))
    for level = 0, 8 do
      MAP.name, MAP.area, MAP.level, MAP.levels = inst.map, inst.area or 0, level, 2
      Fire("WORLD_MAP_UPDATE")
      local pins = {}
      local layer
      for _, f in ipairs(rawget(WorldMapDetailFrame, "_children") or {}) do layer = f end
      for _, f in ipairs(layer and rawget(layer, "_children") or {}) do
        if f._shown and f._kind == "Button" and rawget(f, "encounters") then
          local names = {}
          for _, e in ipairs(f.encounters) do names[#names + 1] = journal.EncounterName(e) end
          pins[#pins + 1] = ("%.3f,%.3f %s"):format(f._point[4], f._point[5], table.concat(names, "+"))
          f._scripts.OnEnter(f); pins[#pins] = pins[#pins] .. " {" .. table.concat(TOOLTIP, "~") .. "}"
        end
      end
      if #pins > 0 then P("pins", inst.name, inst.area or "", level, table.concat(pins, " ; ")) end
    end
  end
  P("journal button", journal.MapInstance() and journal.MapInstance().name)
end
for _, line in ipairs(out) do print(line) end
