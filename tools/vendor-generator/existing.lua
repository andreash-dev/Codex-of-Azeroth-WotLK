-- Prints the item IDs that already have a profile and the loot table keys already used.
-- Usage: lua5.1 existing.lua <AddOnsDir> <ids out> <keys out> <cost names out>
local dir = arg[1]
local j = { instances = {} }
for _, f in ipairs({ "CodexOfAzeroth_Loot/LootData.lua", "CodexOfAzeroth_Vendors/Vendors.lua",
    "CodexOfAzeroth_Vendors/Crafting.lua" }) do
    assert(loadfile(dir .. "/" .. f))(nil, j)
end
local ids, keys = {}, {}
for id in pairs(j.itemProfileByID) do ids[#ids + 1] = id end
for k in pairs(j.lootTables) do keys[#keys + 1] = k end
table.sort(ids)
local h = io.open(arg[2], "w"); for _, id in ipairs(ids) do h:write(id, "\n") end; h:close()
h = io.open(arg[3], "w"); for _, k in ipairs(keys) do h:write(k, "\n") end; h:close()
local c = io.open(arg[4], "w"); for id, name in pairs(j.costItemNames or {}) do c:write(id, "\t", name, "\n") end; c:close()
