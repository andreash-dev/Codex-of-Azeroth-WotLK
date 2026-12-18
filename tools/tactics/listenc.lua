dofile("/mnt/project-files/tools/tests/stubs.lua")
local journal = LoadAddOns("/tmp/ao/")
if journal.LoadLootData then journal.LoadLootData() end
for _, inst in ipairs(journal.instances) do
  if not inst.vendor and (inst.expansion == "Classic" or inst.expansion == "Burning Crusade") then
    io.write("## ", inst.expansion, " | ", inst.name, " | raid=", tostring(inst.raid), "\n")
    for _, e in ipairs(inst.encounters) do
      local ok, n = pcall(journal.EncounterName, e)
      io.write("  ", journal.EncounterID(e), " = ", tostring(n), journal.TacticsFor and journal.TacticsFor(e) and " [HAS]" or "", "\n")
    end
  end
end
