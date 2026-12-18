-- Prints "id class subclass slot" for every item the journal has a profile for (loot and vendor data).
-- Usage: lua5.1 gearids.lua <AddOnsDir> > gearids.txt   (input for itemlevels.py)
local here = (arg[0]:match("^(.*)[/\\]") or ".") .. "/"
dofile(here .. "../tests/stubs.lua")
local journal = LoadAddOns(arg[1] .. "/")
journal.LoadVendorData()
local ids = {}
for id in pairs(journal.itemProfileByID) do ids[#ids + 1] = id end
table.sort(ids)
for _, id in ipairs(ids) do
    local p = journal.ItemProfile(id)
    print(id, p[1], p[2], p[3])
end
