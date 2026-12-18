-- usage: lua5.1 chk.lua file1.lua [file2.lua ...]   (keys from /tmp/enc.txt)
local keys, names = {}, {}
for line in io.lines("/tmp/enc.txt") do
  local k, n = line:match("^%s+(%S+) = (.*)$")
  if k then keys[k] = true; names[k] = n end
end
local tags = {} for t in ("tank healer dps deadly important interrupt heroic magic curse disease poison enrage"):gmatch("%S+") do tags[t]=true end
local j = { tactics = {} }
for i = 1, #arg do assert(loadfile(arg[i]))("CodexOfAzeroth_Loot", j) end
local n, spells = 0, {}
for k, d in pairs(j.tactics) do
  n = n + 1
  if not keys[k] then print("UNKNOWN KEY", k) end
  for _, f in ipairs({"summary","tank","healer","dps"}) do if type(d[f]) ~= "string" or #d[f] < 25 then print("THIN", k, f) end end
  if #d.abilities < 2 then print("FEW ABILITIES", k) end
  for _, a in ipairs(d.abilities) do
    if not a.header then
      for _, t in ipairs(a.tags) do if not tags[t] then print("BAD TAG", k, t) end end
      if not a.spell and not (a.name and a.icon) then print("NO SPELL/NAME", k) end
      if a.spell then spells[#spells+1] = a.spell .. " " .. k end
      if not a.text or #a.text < 12 then print("SHORT TEXT", k, a.spell) end
    end
  end
end
local f = io.open("/tmp/tools/spells.txt", "w") f:write(table.concat(spells, "\n"), "\n") f:close()
print("entries", n)
