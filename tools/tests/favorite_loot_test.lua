-- Favorite loot alert offline check: loads Core, Characters, Widgets and FavoriteLoot, fakes
-- Blizzard's and ElvUI's loot and roll frames, and checks which rows glow, sounds and chat lines.
-- Usage: lua5.1 favorite_loot_test.lua <CoreDir> <CodexOfAzeroth dir with Loot/Characters.lua and UI/Widgets.lua>
dofile((arg[0]:match("^(.*)[/\\]") or ".") .. "/stubs.lua")
local core, extra = arg[1], arg[2] or arg[1]
local fails = 0
local function check(cond, what) io.stdout:write(cond and "ok   " or "FAIL ", what, "\n"); if not cond then fails = fails + 1 end end

function hooksecurefunc(a, b, c)
  local t, name, fn = _G, a, b
  if type(a) == "table" then t, name, fn = a, b, c end
  local old = t[name]
  t[name] = function(...) local r = { old(...) }; fn(...); return unpack(r) end
end
local Fake = getmetatable(UIParent)
-- Texture-only methods FavoriteLoot uses that stubs.lua lacks.
SOUNDS, CHAT = {}, {}
function PlaySoundFile(path, channel) SOUNDS[#SOUNDS + 1] = path .. "|" .. tostring(channel) end
print = (function(p) return function(...) CHAT[#CHAT + 1] = table.concat({ ... }, " ") end end)(print)
local out = function(s) io.stdout:write(s, "\n") end
function GetNumLootItems() return #LOOT end
function GetLootSlotLink(i) return LOOT[i] end
ROLLS = {}
function GetLootRollItemLink(id) return ROLLS[id] end
NUM_GROUP_LOOT_FRAMES = 4

-- Blizzard frames.
for i = 1, 4 do local b = FakeNew("Button", "LootButton" .. i); b._width = 37 end
function LootFrame_UpdateButton(index)
  local b = _G["LootButton" .. index]
  if LOOT[index] or index <= #LOOT then b.slot = index; b._shown = true else b._shown = false end
end
for i = 1, 4 do
  local f = FakeNew("Frame", "GroupLootFrame" .. i); f._shown = false
  FakeNew("Button", "GroupLootFrame" .. i .. "IconFrame")._width = 34
end
-- ElvUI.
local misc = { RollBars = {} }
function misc:LOOT_OPENED() end
function misc:START_LOOT_ROLL(_, rollID)
  local f = FakeNew("Frame"); f.rollID = rollID; f.itemButton = FakeNew("Button"); f.itemButton.link = ROLLS[rollID]
  self.RollBars[#self.RollBars + 1] = f
end
ElvUI = { { GetModule = function(_, name) if name == "Misc" then return misc end end, media = { normTex = "tex" } } }
ElvLootFrame = FakeNew("Frame", "ElvLootFrame"); ElvLootFrame.slots = {}
for i = 1, 3 do
  local s = FakeNew("Button"); s._id = i; s.iconFrame = FakeNew("Frame"); s.GetID = function(self) return self._id end
  ElvLootFrame.slots[i] = s
end

CodexOfAzerothDB = { characters = { ["Tester - Realm"] = { name = "Tester", realm = "Realm", importedFavorites = true,
  favorites = { [50000] = { ["ICC:Lich King"] = true }, [40000] = true, [30000] = {} } } } }
local journal = {}
for _, f in ipairs({ core .. "Core.lua", extra .. "Loot/Characters.lua", extra .. "UI/Widgets.lua", core .. "UI/FavoriteLoot.lua" }) do
  assert(loadfile(f))("CodexOfAzeroth", journal)
end
Fire("PLAYER_LOGIN")
local alert = journal.favoriteLoot
local function link(id) return "|cffa335ee|Hitem:" .. id .. ":0:0:0:0:0:0:0:80|h[Item " .. id .. "]|h|r" end
local function glowing(f) local g = rawget(f, "codexFavoriteGlow"); return g and g._shown or false end

check(alert.IsFavorite(50000) and alert.IsFavorite(40000) and not alert.IsFavorite(30000) and not alert.IsFavorite(1), "favorite lookup (table, legacy true, empty table, missing)")

-- Loot window with a favorite in slot 2.
LOOT = { link(1), link(50000), nil }
LOOT[3] = link(2)
Fire("LOOT_OPENED")
for i = 1, 4 do LootFrame_UpdateButton(i) end
misc:LOOT_OPENED()
check(not glowing(LootButton1) and glowing(LootButton2) and not glowing(LootButton3), "Blizzard loot window glows slot 2 only")
check(not glowing(ElvLootFrame.slots[1]) and glowing(ElvLootFrame.slots[2]) and not glowing(ElvLootFrame.slots[3]), "ElvUI loot window glows slot 2 only")
check(#SOUNDS == 1 and SOUNDS[1]:match("LevelUp"), "one sound for the loot window")
check(#CHAT == 1 and CHAT[1]:match("Favorite dropped") and CHAT[1]:match("Item 50000"), "chat line: " .. tostring(CHAT[1]))

-- Animate a few frames; nothing should error.
local g = rawget(LootButton2, "codexFavoriteGlow")
for _ = 1, 50 do g._scripts.OnUpdate(g, 0.05) end
check(g.time > 2.4, "animation runs")

-- Roll on the same item right after: glow but no second alert. Roll on another favorite: alert.
ROLLS[7] = link(50000); ROLLS[8] = link(40000); ROLLS[9] = link(3)
Fire("START_LOOT_ROLL", 7, 60)
misc:START_LOOT_ROLL("START_LOOT_ROLL", 7, 60)
check(glowing(misc.RollBars[1]) and #CHAT == 1, "ElvUI roll glows, no repeat alert for the same item")
NOW = NOW + 5
Fire("START_LOOT_ROLL", 8, 60)
GroupLootFrame1.rollID = 8; GroupLootFrame1._shown = true; GroupLootFrame1._scripts.OnShow(GroupLootFrame1)
check(glowing(GroupLootFrame1) and #CHAT == 2 and CHAT[2]:match("is up for roll") and #SOUNDS == 2, "Blizzard roll glows and alerts")
Fire("START_LOOT_ROLL", 9, 60)
GroupLootFrame2.rollID = 9; GroupLootFrame2._shown = true; GroupLootFrame2._scripts.OnShow(GroupLootFrame2)
check(not glowing(GroupLootFrame2) and #CHAT == 2, "non-favorite roll: no glow, no alert")
-- A reused frame loses its glow when hidden and when showing a non-favorite.
GroupLootFrame1._shown = false; GroupLootFrame1._scripts.OnHide(GroupLootFrame1)
check(not glowing(GroupLootFrame1), "glow hides with its frame")

-- Settings and slash commands.
SlashCmdList.CODEXOFAZEROTH("sound off")
check(CodexOfAzerothDB.favoriteLoot.sound == false and CHAT[#CHAT]:match("sound .*off"), "/codex sound off")
NOW = NOW + 100
LOOT = { link(40000) }; Fire("LOOT_OPENED")
check(#SOUNDS == 2 and CHAT[#CHAT]:match("Item 40000"), "no sound when sound is off, chat line still")
SlashCmdList.CODEXOFAZEROTH("alert off")
NOW = NOW + 100
local before = #CHAT
Fire("LOOT_OPENED"); LootFrame_UpdateButton(1)
check(#CHAT == before and not glowing(LootButton1), "/codex alert off stops glow and alert")
SlashCmdList.CODEXOFAZEROTH("ALERT ON"); SlashCmdList.CODEXOFAZEROTH("sound")
check(CodexOfAzerothDB.favoriteLoot.enabled and CodexOfAzerothDB.favoriteLoot.sound, "/codex alert on and /codex sound toggle")

-- Preview, with and without ElvUI templates.
UIParent.SetTemplate = function() end
Fake.SetTemplate = function() end
Fake.FontTemplate = function() end
SlashCmdList.CODEXOFAZEROTH("test")
local p = NAMED.CodexOfAzerothFavoritePreview
check(p and p._shown and glowing(p.lootRows[2]) and glowing(p.roll) and not glowing(p.lootRows[1]), "preview shows two glowing rows")
check(CHAT[#CHAT]:match("preview") and #SOUNDS == 3, "preview plays sound and prints")
SlashCmdList.CODEXOFAZEROTH("test")
local opened = false
journal.Toggle = function() opened = true end
SlashCmdList.CODEXOFAZEROTH("")
check(opened, "/codex still opens the journal")
SlashCmdList.CODEXOFAZEROTH("bogus")
local helpHasTest = false
for _, line in ipairs(CHAT) do if line:match("/codex test") then helpHasTest = true end end
check(helpHasTest, "unknown command prints help")
out(fails == 0 and "ALL OK" or (fails .. " FAILED"))
for _, l in ipairs(CHAT) do out("  chat: " .. l) end
