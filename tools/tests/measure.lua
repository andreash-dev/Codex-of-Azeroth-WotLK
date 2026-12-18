-- Lua memory of the journal at each stage, old single addon or new split layout.
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
local function kb() collectgarbage("collect"); collectgarbage("collect"); return collectgarbage("count") end
local base = kb()
local journal = LoadAddOns(arg[1])
Fire("PLAYER_LOGIN")
local function show(label) print(("%-34s %7.1f MB"):format(label, (kb() - base) / 1024)) end
show("at login")
if journal.LoadLootData then journal.LoadLootData(); show("after opening (loot data)") end
if journal.LoadVendorData then journal.LoadVendorData(); show("after vendor data") end
journal.SearchLoot("deathbringer", 150)
show("after first search (index)")
journal.FavoriteLoot()
local r = journal.AdvancedSearch({ slot = "head", type = "plate" }, 500)
show("after favorites + advanced search")
