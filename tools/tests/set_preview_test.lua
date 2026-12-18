-- Set preview offline check: counts which vendor lists hold previewable sets, hovers set headings,
-- set pieces, single items and crafted-set encounter rows, and records what the model wears.
-- Usage: lua5.1 set_preview_test.lua <AddOnsDir>
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
local MODEL = { tries = {}, undress = 0 }
local baseCreate = CreateFrame
function CreateFrame(kind, ...)
  local f = baseCreate(kind, ...)
  if kind == "DressUpModel" then
    rawset(f, "Undress", function() MODEL.undress = MODEL.undress + 1; MODEL.tries = {} end)
    rawset(f, "TryOn", function(_, s) MODEL.tries[#MODEL.tries + 1] = s end)
    rawset(f, "SetUnit", function(_, u) MODEL.unit = u end)
  end
  return f
end
function GetCursorPosition() return 0, 0 end
CodexOfAzerothDB = { characters = {} }
local journal = LoadAddOns(arg[1])
Fire("PLAYER_LOGIN"); Fire("PLAYER_ENTERING_WORLD"); Fire("UPDATE_INSTANCE_INFO")
SlashCmdList.CODEXOFAZEROTH()
journal.LoadVendorData()
local ui = journal.ui
local preview = function() return NAMED.CodexOfAzerothSetPreview end
local function state()
  local p = preview()
  return ("shown=%s title=%s count=%s wears=%d undress=%d"):format(tostring(p and p._shown), p and p.title._text or "-", p and p.count._text or "-", #MODEL.tries, MODEL.undress)
end

-- 1. Outfits per category.
local stats = {}
for _, instance in ipairs(journal.instances) do
  if instance.vendor then
    local cat = journal.Category(instance)
    local s = stats[cat] or { lists = 0, headings = 0, outfits = 0, encounterSets = 0, encounters = 0, noSet = {} }
    stats[cat] = s
    for _, enc in ipairs(instance.encounters) do
      s.encounters = s.encounters + 1
      local modes = journal.LootModes(instance, enc)
      for _, mode in ipairs(modes) do
        if #mode.items > 0 then
          s.lists = s.lists + 1
          local setOf, groups, order = journal.OutfitsOf(mode.items, "x")
          for _, key in ipairs(order) do
            if key ~= "" then s.headings = s.headings + 1 end
            if setOf[groups[key].all[1]] then s.outfits = s.outfits + 1
            elseif key ~= "" and #s.noSet < 400 then s.noSet[#s.noSet + 1] = instance.name .. " / " .. key end
          end
        end
      end
      if journal.EncounterOutfit(instance, enc) then s.encounterSets = s.encounterSets + 1 end
    end
  end
end
for cat, s in pairs(stats) do
  print(("%s: encounters=%d lists=%d headings=%d outfits=%d encounterRowsThatAreSets=%d"):format(cat, s.encounters, s.lists, s.headings, s.outfits, s.encounterSets))
  if cat == "Sets" or cat == "Crafting" then
    for _, n in ipairs(s.noSet) do if cat == "Sets" or n:find("Set") then print("   not a set:", n) end end
  end
end

-- 2. Open Sets > Tier 10 > first class page and hover.
local function open(name)
  for _, instance in ipairs(journal.instances) do
    if instance.name == name then journal.Open(instance); return instance end
  end
end
local W = NAMED.CodexOfAzerothFrame
for _, name in ipairs({ "Tier 10 Sets", "Tier 1" }) do
  if open(name) then
    print("== " .. name .. " / " .. journal.EncounterName(ui.selectedEncounter))
    local hovered = 0
    for i, row in ipairs(W.items.rows) do
      if row._shown and row.lootGroupPreview and row.lootGroupPreview._shown and hovered < 3 then
        hovered = hovered + 1
        row.lootGroupPreview._scripts.OnEnter(row.lootGroupPreview)
        print("  heading hover", row.lootGroup._text, state(), table.concat(MODEL.tries, ","))
        row.lootGroupPreview._scripts.OnLeave(row.lootGroupPreview)
        print("  leave", state())
        row._scripts.OnEnter(row)
        print("  piece hover", row.label._text, state())
        row._scripts.OnLeave(row)
      end
    end
  end
end
-- Pin, then hover something else: pinned stays.
local pinRow
for _, row in ipairs(W.items.rows) do if row._shown and row.lootGroupPreview and row.lootGroupPreview._shown then pinRow = row; break end end
pinRow.lootGroupPreview._scripts.OnClick(pinRow.lootGroupPreview)
print("pinned", state(), "close shown", tostring(preview().closeButton._shown))
W.items.rows[3]._scripts.OnEnter(W.items.rows[3]); W.items.rows[3]._scripts.OnLeave(W.items.rows[3])
print("after other hover", state())
preview().closeButton:Click()
print("closed", state())

-- 3. Crafting: encounter rows that are sets.
for _, instance in ipairs(journal.instances) do
  if instance.name == "Blacksmithing - Plate" and journal.Section(instance) == "TBC" then
    journal.Open(instance)
    for i, row in ipairs(W.encounters.rows) do
      if row._shown and i <= 4 then
        row._scripts.OnEnter(row)
        print("  craft row", instance.name, row.label._text, state())
        row._scripts.OnLeave(row)
      end
    end
    break
  end
end
-- 4. A dungeon boss: item hover previews single wearable items, encounter rows have no preview.
open("Icecrown Citadel")
for i = 1, 4 do
  local row = W.items.rows[i]
  row._scripts.OnEnter(row); print("  icc item", row.label._text, state()); row._scripts.OnLeave(row)
end
print("encounter row OnEnter on dungeon", tostring(W.encounters.rows[1]._scripts.OnEnter))
-- Closing the journal hides the preview.
pinRow = nil
W:Hide()
print("unit", MODEL.unit)
