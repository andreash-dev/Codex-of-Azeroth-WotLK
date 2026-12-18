local journal = {}
local f = assert(loadfile(arg[1])); f(nil, journal)
local out = {}
for id, p in pairs(journal.itemProfileByID) do
  local t = journal.itemProfiles[p]
  out[#out+1] = id .. " " .. table.concat(t, " ")
end
table.sort(out); print(table.concat(out, "\n"))
