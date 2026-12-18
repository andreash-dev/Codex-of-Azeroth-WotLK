-- Offline smoke test of the loot logic. Usage: lua5.1 test.lua <AddOnsDir> [Horde|Alliance]
-- Loads the addon from an AddOns folder (CodexOfAzeroth plus its _Loot and _Vendors data
-- addons) with the WoW API stubs in ../tests/stubs.lua.
local here = (arg[0]:match("^(.*)[/\\]") or ".") .. "/"
dofile(here .. "../tests/stubs.lua")
local journal = LoadAddOns(arg[1] .. "/")
journal.LoadVendorData()
local faction = arg[2] or "Horde"
journal.SelectedCharacter = function() return { faction = faction, favorites = {}, class = "WARRIOR", race = "Orc", level = 80 } end
journal.CharacterLevel = function() return 80 end
local n, vendors, items = 0, 0, 0
for _, instance in ipairs(journal.instances) do
    n = n + 1
    if instance.vendor then
        vendors = vendors + 1
        for _, e in ipairs(instance.encounters) do
            local modes = journal.LootModes(instance, e)
            assert(#modes == 1)
            assert(#modes[1].items > 0, instance.name .. " / " .. journal.EncounterName(e) .. " empty")
            items = items + #modes[1].items
        end
    end
end
print("instances", n, "vendor groups", vendors, "vendor items", items)
local frost = journal.vendorInstances[1]
local modes = journal.LootModes(frost, frost.encounters[2])
for i = 1, 3 do local it = modes[1].items[i]; print(it.name, it.group, it.acquisition, it.itemType, it.inventorySlot, it.costWidth) end
for _, line in ipairs(modes[1].items[1].costLines or {}) do print("  cost:", line) end
local pvp
for _, inst in ipairs(journal.instances) do if inst.name == "Relentless (Season 7)" then pvp = inst end end
local m = journal.LootModes(pvp, pvp.encounters[1])[1]
for i = 1, #m.items, 6 do local it = m.items[i]; print(it.name, "|", it.acquisition:gsub("\n", " \\n "), "|", table.concat(it.costLines or {}, " || ")) end
local tri = journal.vendorInstances[2]
print(journal.EncounterName(tri.encounters[3]), journal.LootModes(tri, tri.encounters[3])[1].items[1].name)
local results, count = journal.SearchLoot("relentless gladiator's plate", 5)
print("search", count) for _, r in ipairs(results) do print("  ", r.item.name, r.source, r.item.acquisition) end
local results, count = journal.SearchLoot("Deathbringer", 3)
print("search", count) for _, r in ipairs(results) do print("  ", r.item.name, r.source) end
local usable = journal.UsableGearFilter()
local ok, no = 0, 0
for _, it in ipairs(m.items) do if usable(it) then ok = ok + 1 else no = no + 1 end end
print("warrior usable in DK pvp set", ok, no)
print(journal.FavoriteSource(pvp, pvp.encounters[1]))
print(journal.FormatCost("10 #silver# 8 #faction#"), journal.FormatCost("13,5 #silver#"), journal.FormatCost(""), journal.FormatCost("15 #markthrallmarhhold#"))
local w
for _, inst in ipairs(journal.instances) do if inst.name == "Wrathful (Season 8)" then w = inst end end
for _, it in ipairs(journal.LootModes(w, w.encounters[1])[1].items) do print(it.name, it.acquisition, it.requiredRating) end
local f = journal.vendorInstances[1]
local sm = journal.LootModes(f, f.encounters[2])[1].items
print(sm[7].name, sm[7].acquisition, sm[7].costLines[1])
GetItemIcon = function() return "X" end
local count = 0
for _, inst in ipairs(journal.instances) do if inst.crafting then
  count = count + 1
  for _, e in ipairs(inst.encounters) do assert(#journal.LootModes(inst, e)[1].items > 0, inst.name .. "/" .. journal.EncounterName(e)) end
end end
print("crafting groups", count)
local alch = journal.craftingInstances[1]
for i, it in ipairs(journal.LootModes(alch, alch.encounters[1])[1].items) do if i <= 3 then print(it.id, it.name, it.acquisition, it.spell, it.learnedFrom, it.itemType) end end
local ench = journal.craftingInstances[3]
for i, it in ipairs(journal.LootModes(ench, ench.encounters[1])[1].items) do if i <= 2 then print(it.id, it.name, it.acquisition, it.recipe, it.recipeCost, it.costItems and it.costItems[1], it.itemType) end end
local r = journal.SearchLoot("Titansteel", 5) for _, e in ipairs(r) do print(e.source, e.item.acquisition) end
print(#journal.CostItemSources(34052))
