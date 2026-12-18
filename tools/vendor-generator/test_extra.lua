-- Offline check of the Reputation and Sets categories. Usage: lua5.1 test_extra.lua <AddOnsDir> [Horde|Alliance]
-- Loads the addon from an AddOns folder (CodexOfAzeroth plus its _Loot and _Vendors data
-- addons) with the WoW API stubs in ../tests/stubs.lua.
local here = (arg[0]:match("^(.*)[/\\]") or ".") .. "/"
dofile(here .. "../tests/stubs.lua")
local journal = LoadAddOns(arg[1] .. "/")
journal.LoadVendorData()
local faction = arg[2] or "Horde"
journal.SelectedCharacter = function() return { faction = faction, favorites = {}, class = "DRUID", race = "Tauren", level = 80 } end
journal.CharacterLevel = function() return 80 end
local counts, noProfile, tabs = {}, {}, {}
for _, instance in ipairs(journal.instances) do
    local cat = instance.expansion
    if cat == "Reputation" or cat == "Sets" then
        tabs[cat] = tabs[cat] or {}
        if tabs[cat][#tabs[cat]] ~= instance.tab then tabs[cat][#tabs[cat] + 1] = instance.tab end
        for _, e in ipairs(instance.encounters) do
            local modes = journal.LootModes(instance, e)
            assert(#modes == 1 and #modes[1].items > 0, instance.name .. " / " .. journal.EncounterName(e) .. " empty")
            for _, it in ipairs(modes[1].items) do
                counts[cat] = (counts[cat] or 0) + 1
                assert(it.acquisition, it.name)
                if not journal.itemProfileByID[it.id] then noProfile[#noProfile + 1] = it.id end
            end
        end
    end
end
print(faction, "items: Reputation", counts.Reputation, "Sets", counts.Sets, "without profile", #noProfile)
for cat, t in pairs(tabs) do print(cat, "tabs", table.concat(t, ", ")) end
local function show(filters, limit)
    local results, total = journal.AdvancedSearch(filters, limit or 4)
    local parts = {}
    for k, v in pairs(filters) do parts[#parts + 1] = k .. "=" .. tostring(v) end
    print(("advanced %s -> %d"):format(table.concat(parts, " "), total))
    for _, r in ipairs(results) do print("   ", r.item.name, "|", r.source, "|", r.item.itemType, "|", r.item.source or "", "|", r.item.acquisition) end
    return total
end
assert(show({ category = "Sets", section = "Wrath", slot = "head", type = "leather", name = "lasherweave" }) == 9)
assert(show({ category = "Reputation", section = "Wrath", slot = "ring" }) > 0)
assert(show({ category = "Sets", section = "Classic", slot = "chest", type = "plate" }) > 0)
assert(show({ category = "Reputation", section = "TBC", slot = "trinket", quality = 4 }) >= 0)
show({ name = "stormrage cover" })
local results = journal.SearchLoot("Malfurion's Cover", 6)
for _, r in ipairs(results) do print("search", r.item.name, r.source, r.item.acquisition) end

-- Item level (0.19.0): static table, "Item level" sort (highest first), and the type line.
assert(journal.ItemLevel(40526) == 213, "Gown of the Spell-Weaver should be item level 213")
assert(journal.ItemLevel(42943) == nil, "heirlooms have no item level")
local byLevel = journal.AdvancedSearch({ slot = "chest", type = "cloth", sort = "itemLevel" }, 50)
local last = math.huge
for _, r in ipairs(byLevel) do
    local level = journal.ItemLevel(r.item.id) or 0
    if level > last then print("FAIL item level sort", r.item.name, level, last) end
    last = level
end
print("item level sort top", byLevel[1].item.name, journal.ItemLevel(byLevel[1].item.id))
local gear, withLevel = 0, 0
for id, index in pairs(journal.itemProfileByID) do
    local p = journal.itemProfiles[index]
    if (p[1] == 2 or p[1] == 4) and p[3] ~= 0 and p[3] ~= 4 and p[3] ~= 19 then
        gear = gear + 1
        if journal.ItemLevel(id) then withLevel = withLevel + 1 end
    end
end
print("gear with item level", withLevel, "of", gear)
if gear - withLevel > 100 then print("FAIL many gear items without item level") end
-- Item level colors (0.19.0): gray below 180, white 180, green 200, orange 245, red from 264.
local ui = journal.ui
for level, color in pairs({ [150] = "ff9d9d9d", [187] = "ffffffff", [200] = "ff1eff00", [213] = "ff0070dd",
    [232] = "ffa335ee", [245] = "ffff9a2e", [258] = "ffff6a1a", [277] = "ffff3030" }) do
    if ui.ItemLevelColor(level) ~= color then print("FAIL item level color", level, ui.ItemLevelColor(level)) end
end
