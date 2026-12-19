-- Long lists only build frames for the rows in view (Advanced search lists every match).
-- Usage: lua5.1 virtual_list_test.lua <AddOnsDir>
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
local root = arg[1]
CodexOfAzerothDB = {}
LoadAddOns(root)
Fire("PLAYER_LOGIN"); Fire("PLAYER_ENTERING_WORLD")
SlashCmdList.CODEXOFAZEROTH()
local W = NAMED.CodexOfAzerothFrame
local fails = 0
local function T(f) return f._text or "" end
local function Check(ok, what) if not ok then fails = fails + 1; print("FAIL " .. what) else print("ok   " .. what) end end

local function Shown(list)
  local rows = {}
  for _, row in ipairs(list.rows) do if row._shown then rows[#rows + 1] = row end end
  table.sort(rows, function(a, b) return a.entryIndex < b.entryIndex end)
  return rows
end
-- Every shown row sits at its entry's place and shows that entry, with no gaps in between.
local function Consistent(list)
  local rows = Shown(list)
  for i, row in ipairs(rows) do
    if row._point[3] ~= -list.offsets[row.entryIndex] then return false end
    if i > 1 and row.entryIndex ~= rows[i - 1].entryIndex + 1 then return false end
  end
  return #rows > 0
end

W.advancedButton:Click()
local list = W.advancedResults
Check(list.virtual and #list.entries > 3000, "advanced search lists every match (" .. #(list.entries or {}) .. ")")
Check(T(W.advancedStatus) == #list.entries .. " results", "status counts them all: " .. T(W.advancedStatus))
Check(#list.rows <= 12, "only the rows in view are built (" .. #list.rows .. " frames)")
Check(Consistent(list) and Shown(list)[1].entryIndex == 1, "rows at the top show the first entries")

local seen = {}
for top = 0, list.totalHeight, 101 do
  list.scroll:SetVerticalScroll(top)
  if not Consistent(list) then Check(false, "rows consistent at scroll " .. top) break end
  for _, row in ipairs(Shown(list)) do seen[row.entryIndex] = true end
end
local all = true
for i = 1, #list.entries do if not seen[i] then all = false end end
Check(all, "scrolling through the list shows every entry")
Check(#list.rows <= 12, "scrolling builds no extra rows (" .. #list.rows .. " frames)")

list.scroll:SetVerticalScroll(list.totalHeight)
local nameBox = NAMED.CodexOfAzerothAdvancedName
nameBox._text = "frostbrood"; nameBox._scripts.OnTextChanged(nameBox)
Check(#list.entries < 20 and Consistent(list), "a shorter list scrolled past its end still shows rows (" .. #list.entries .. ")")

-- Favorites keep their group headings: gaps come before the rows they head.
W.favoritesTab:Click()
local fav = W.searchResults
Check(fav.virtual, "favorites list is virtual")
print(fails == 0 and "all ok" or (fails .. " failed"))
