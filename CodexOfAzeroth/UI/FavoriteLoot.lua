local _, journal = ...

-- Favorite loot alert. When an item the logged-in character has starred in the journal shows up
-- in the loot window or in a Need/Greed roll, its row glows gold, a sound plays and a line is
-- printed in chat. Works with Blizzard's loot and roll frames and with ElvUI's.
--   /codex test           shows a preview of the glow, with the sound and the chat line
--   /codex alert on|off   turns the whole alert on or off
--   /codex sound on|off   turns only the sound on or off
local alert = {}
journal.favoriteLoot = alert

local GOLD_R, GOLD_G, GOLD_B = 1, .82, .25
local FLAT = "Interface\\ChatFrame\\ChatFrameBackground"
local STAR = journal.widgets.favoriteStar
local ICON_GLOW = "Interface\\Buttons\\UI-ActionButton-Border"
local SPARKLE = "Interface\\Cooldown\\star4"
local SOUND = "Sound\\Interface\\LevelUp.wav"
local CHAT_PREFIX = "|cffffd100" .. journal.title .. ":|r |T" .. STAR .. ":14|t "
-- The same item can show up in the loot window and then in a roll; alert once for both.
local REPEAT_DELAY = 30

local sin, cos, pi = math.sin, math.cos, math.pi

-- Saved in CodexOfAzerothDB.favoriteLoot = { enabled, sound, soundFile, chat }. The options
-- panel (UI\Options.lua) changes the same table.
function alert.Settings()
    if type(CodexOfAzerothDB) ~= "table" then CodexOfAzerothDB = {} end
    local settings = CodexOfAzerothDB.favoriteLoot
    if type(settings) ~= "table" then
        settings = {}
        CodexOfAzerothDB.favoriteLoot = settings
    end
    if settings.enabled == nil then settings.enabled = true end
    if settings.sound == nil then settings.sound = true end
    if settings.chat == nil then settings.chat = true end
    if type(settings.soundFile) ~= "string" or settings.soundFile == "" then settings.soundFile = SOUND end
    return settings
end

local function ItemID(link)
    return type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
end

-- Loot follows the character that is logged in, even while the journal shows an alt.
function alert.IsFavorite(itemID)
    if not itemID then return false end
    local character = journal.CurrentCharacter()
    local favorite = character and character.favorites and character.favorites[itemID]
    if favorite == true then return true end
    if type(favorite) == "table" then
        for _, enabled in pairs(favorite) do
            if enabled then return true end
        end
    end
    return false
end

local function ShouldGlow(link)
    return alert.Settings().enabled and alert.IsFavorite(ItemID(link))
end

----------------------------------------------------------------------------------------------------
-- The glow: soft gold light around the row, a gold outline, a light sweeping across the row,
-- a pulsing glow and a turning sparkle on the icon, and a star in the icon's corner.
----------------------------------------------------------------------------------------------------

-- In 3.3.5, Texture:SetAlpha resets a texture's gradient and color to plain white, so nothing
-- here changes a texture's alpha: the textures sit in small frames and those frames fade instead.
local function GoldTexture(parent, layer)
    local texture = parent:CreateTexture(nil, layer)
    texture:SetTexture(FLAT)
    texture:SetBlendMode("ADD")
    return texture
end

local function Gradient(texture, orientation, fromAlpha, toAlpha)
    texture:SetGradientAlpha(orientation, GOLD_R, GOLD_G, GOLD_B, fromAlpha, GOLD_R, GOLD_G, GOLD_B, toAlpha)
end

-- Turns a square texture around its center without Texture:SetRotation, which 3.3.5 lacks.
-- The coordinates are scaled so every corner stays inside the image.
local function Rotate(texture, angle)
    local c, s = cos(angle) * .7071, sin(angle) * .7071
    local function Corner(x, y) return .5 + x * c - y * s, .5 + x * s + y * c end
    local ulx, uly = Corner(-.5, -.5)
    local llx, lly = Corner(-.5, .5)
    local urx, ury = Corner(.5, -.5)
    local lrx, lry = Corner(.5, .5)
    texture:SetTexCoord(ulx, uly, llx, lly, urx, ury, lrx, lry)
end

local GLOW_SIZE = 6
local SHEEN_WIDTH = 18
local SHEEN_PERIOD = 2.4

local function AnimateGlow(glow, elapsed)
    local t = glow.time + elapsed
    glow.time = t

    glow.pulse:SetAlpha(.6 + .4 * sin(t * 4))
    glow.iconLayer:SetAlpha(.55 + .45 * sin(t * 4 + 1))

    local icon = glow.icon
    if icon then
        local size = math.max(icon:GetWidth(), 16)
        glow.iconGlow:SetSize(size * 1.65, size * 1.65)
        glow.sparkle:SetSize(size * .9, size * .9)
        Rotate(glow.sparkle, t * 1.5)
    end

    -- The sweep runs across the row and fades in and out at the ends.
    local travel = glow:GetWidth() - SHEEN_WIDTH * 2
    if travel > 0 then
        local progress = (t % SHEEN_PERIOD) / SHEEN_PERIOD
        local sheen = glow.sheen
        sheen:ClearAllPoints()
        sheen:SetPoint("TOPLEFT", glow, "TOPLEFT", travel * progress, 0)
        sheen:SetPoint("BOTTOMLEFT", glow, "BOTTOMLEFT", travel * progress, 0)
        sheen:SetAlpha(sin(progress * pi))
    end
end

local function CreateGlow(host)
    local glow = CreateFrame("Frame", nil, host)
    glow:SetFrameLevel(host:GetFrameLevel() + 6)
    glow:Hide()
    glow.time = 0

    -- Everything that pulses with the row.
    local pulse = CreateFrame("Frame", nil, glow)
    pulse:SetAllPoints(glow)
    glow.pulse = pulse

    -- Light fading outward from each side.
    local top = GoldTexture(pulse, "BACKGROUND")
    top:SetPoint("BOTTOMLEFT", pulse, "TOPLEFT")
    top:SetPoint("BOTTOMRIGHT", pulse, "TOPRIGHT")
    top:SetHeight(GLOW_SIZE)
    Gradient(top, "VERTICAL", .5, 0)
    local bottom = GoldTexture(pulse, "BACKGROUND")
    bottom:SetPoint("TOPLEFT", pulse, "BOTTOMLEFT")
    bottom:SetPoint("TOPRIGHT", pulse, "BOTTOMRIGHT")
    bottom:SetHeight(GLOW_SIZE)
    Gradient(bottom, "VERTICAL", 0, .5)
    local left = GoldTexture(pulse, "BACKGROUND")
    left:SetPoint("TOPRIGHT", pulse, "TOPLEFT")
    left:SetPoint("BOTTOMRIGHT", pulse, "BOTTOMLEFT")
    left:SetWidth(GLOW_SIZE)
    Gradient(left, "HORIZONTAL", 0, .5)
    local right = GoldTexture(pulse, "BACKGROUND")
    right:SetPoint("TOPLEFT", pulse, "TOPRIGHT")
    right:SetPoint("BOTTOMLEFT", pulse, "BOTTOMRIGHT")
    right:SetWidth(GLOW_SIZE)
    Gradient(right, "HORIZONTAL", .5, 0)

    -- Rounded corners joining the four sides. 3.3.5 has no radial gradient, so each corner is a
    -- stack of one-pixel rows that fade sideways, shorter and fainter the further out they sit.
    local function Corner(vertical, horizontal)
        local up, toRight = vertical == "TOP", horizontal == "RIGHT"
        local from = (up and "BOTTOM" or "TOP") .. (toRight and "LEFT" or "RIGHT")
        for row = 0, GLOW_SIZE - 1 do
            local distance = (row + .5) / GLOW_SIZE
            local alpha = .5 * (1 - distance)
            local length = GLOW_SIZE * math.sqrt(1 - distance * distance)
            local slice = GoldTexture(pulse, "BACKGROUND")
            slice:SetHeight(1)
            slice:SetWidth(math.max(length, 1))
            slice:SetPoint(from, pulse, vertical .. horizontal, 0, up and row or -row)
            if toRight then
                Gradient(slice, "HORIZONTAL", alpha, 0)
            else
                Gradient(slice, "HORIZONTAL", 0, alpha)
            end
        end
    end
    Corner("TOP", "LEFT")
    Corner("TOP", "RIGHT")
    Corner("BOTTOM", "LEFT")
    Corner("BOTTOM", "RIGHT")

    -- A warm wash over the row, strongest at the icon end.
    local wash = GoldTexture(pulse, "BORDER")
    wash:SetAllPoints(pulse)
    glow.wash = wash

    -- Thin gold outline.
    local function Line(point1, point2, horizontal)
        local line = pulse:CreateTexture(nil, "ARTWORK")
        line:SetTexture(GOLD_R, GOLD_G, GOLD_B, 1)
        line:SetPoint(point1)
        line:SetPoint(point2)
        if horizontal then line:SetHeight(1) else line:SetWidth(1) end
    end
    Line("TOPLEFT", "TOPRIGHT", true)
    Line("BOTTOMLEFT", "BOTTOMRIGHT", true)
    Line("TOPLEFT", "BOTTOMLEFT")
    Line("TOPRIGHT", "BOTTOMRIGHT")

    -- The sweeping light: two halves, brightening and then fading.
    local sheen = CreateFrame("Frame", nil, glow)
    sheen:SetWidth(SHEEN_WIDTH * 2)
    local sheenLeft = GoldTexture(sheen, "ARTWORK")
    sheenLeft:SetPoint("TOPLEFT")
    sheenLeft:SetPoint("BOTTOMLEFT")
    sheenLeft:SetWidth(SHEEN_WIDTH)
    Gradient(sheenLeft, "HORIZONTAL", 0, .3)
    local sheenRight = GoldTexture(sheen, "ARTWORK")
    sheenRight:SetPoint("TOPRIGHT")
    sheenRight:SetPoint("BOTTOMRIGHT")
    sheenRight:SetWidth(SHEEN_WIDTH)
    Gradient(sheenRight, "HORIZONTAL", .3, 0)
    glow.sheen = sheen

    -- The icon: a glowing frame and a turning sparkle that pulse, and a steady star.
    local iconLayer = CreateFrame("Frame", nil, glow)
    iconLayer:SetAllPoints(glow)
    iconLayer:SetFrameLevel(glow:GetFrameLevel() + 2)
    glow.iconLayer = iconLayer
    local iconGlow = iconLayer:CreateTexture(nil, "OVERLAY")
    iconGlow:SetTexture(ICON_GLOW)
    iconGlow:SetBlendMode("ADD")
    iconGlow:SetVertexColor(GOLD_R, GOLD_G, GOLD_B)
    glow.iconGlow = iconGlow
    local sparkle = iconLayer:CreateTexture(nil, "OVERLAY")
    sparkle:SetTexture(SPARKLE)
    sparkle:SetBlendMode("ADD")
    sparkle:SetVertexColor(1, .85, .4)
    glow.sparkle = sparkle
    local badge = CreateFrame("Frame", nil, glow)
    badge:SetAllPoints(glow)
    badge:SetFrameLevel(glow:GetFrameLevel() + 3)
    local star = badge:CreateTexture(nil, "OVERLAY")
    star:SetTexture(STAR)
    star:SetSize(14, 14)
    glow.star = star

    glow:SetScript("OnUpdate", AnimateGlow)
    return glow
end

-- Shows or hides the glow on a loot row. icon is the region with the item icon. options can
-- move the edges of the glowing area: left/right are the regions its sides line up with (the row
-- by default) and l, r, t, b are offsets in pixels.
function alert.SetGlow(host, icon, show, options)
    local glow = host.codexFavoriteGlow
    if not show then
        if glow then glow:Hide() end
        return
    end
    if not glow then
        glow = CreateGlow(host)
        host.codexFavoriteGlow = glow
        host:HookScript("OnHide", function() glow:Hide() end)
    end
    options = options or {}
    glow:ClearAllPoints()
    glow:SetPoint("TOPLEFT", options.left or host, "TOPLEFT", options.l or 0, options.t or 0)
    glow:SetPoint("BOTTOMRIGHT", options.right or host, "BOTTOMRIGHT", options.r or 0, options.b or 0)

    icon = icon or host
    glow.icon = icon
    glow.iconGlow:ClearAllPoints()
    glow.iconGlow:SetPoint("CENTER", icon, "CENTER")
    glow.sparkle:ClearAllPoints()
    glow.sparkle:SetPoint("CENTER", icon, "TOPRIGHT", -2, -2)
    glow.star:ClearAllPoints()
    glow.star:SetPoint("CENTER", icon, "TOPLEFT", 1, -1)
    -- The wash is brightest on the icon's side of the row.
    if options.iconRight then
        Gradient(glow.wash, "HORIZONTAL", .03, .16)
    else
        Gradient(glow.wash, "HORIZONTAL", .16, .03)
    end

    glow.time = 0
    AnimateGlow(glow, 0)
    glow:Show()
end

----------------------------------------------------------------------------------------------------
-- Sound and chat line.
----------------------------------------------------------------------------------------------------

local lastAlert = {}
local lastSound = 0

-- what: "dropped" or "is up for roll". force skips the check for an alert a moment ago.
function alert.Announce(link, what, force)
    local itemID = ItemID(link)
    local settings = alert.Settings()
    if not itemID or not settings.enabled then return end
    local now = GetTime()
    if not force and lastAlert[itemID] and now - lastAlert[itemID] < REPEAT_DELAY then return end
    lastAlert[itemID] = now

    if settings.sound and now - lastSound > 1 then
        lastSound = now
        PlaySoundFile(settings.soundFile, "Master")
    end
    if settings.chat then print(CHAT_PREFIX .. "Favorite " .. what .. ": " .. link) end
end

local events = CreateFrame("Frame")
events:RegisterEvent("LOOT_OPENED")
events:RegisterEvent("START_LOOT_ROLL")
events:SetScript("OnEvent", function(_, event, rollID)
    if event == "LOOT_OPENED" then
        for slot = 1, GetNumLootItems() do
            local link = GetLootSlotLink(slot)
            if ShouldGlow(link) then alert.Announce(link, "dropped") end
        end
    elseif event == "START_LOOT_ROLL" then
        local link = rollID and GetLootRollItemLink(rollID)
        if ShouldGlow(link) then alert.Announce(link, "is up for roll") end
    end
end)

----------------------------------------------------------------------------------------------------
-- Hooks on the loot and roll frames.
----------------------------------------------------------------------------------------------------

-- Blizzard's loot window: LootButton1-4, each showing loot slot button.slot.
local function HookBlizzardLoot()
    if type(LootFrame_UpdateButton) ~= "function" then return end
    hooksecurefunc("LootFrame_UpdateButton", function(index)
        local button = _G["LootButton" .. index]
        if not button then return end
        local show = button:IsShown() and button.slot and ShouldGlow(GetLootSlotLink(button.slot))
        alert.SetGlow(button, button, show, { r = 104, l = -2, t = 2, b = -2 })
    end)
end

-- Blizzard's roll frames: GroupLootFrame1-4, each showing roll frame.rollID.
local function HookBlizzardRolls()
    for index = 1, NUM_GROUP_LOOT_FRAMES or 4 do
        local frame = _G["GroupLootFrame" .. index]
        if frame then
            frame:HookScript("OnShow", function(self)
                local show = self:IsShown() and self.rollID and ShouldGlow(GetLootRollItemLink(self.rollID))
                alert.SetGlow(self, _G[self:GetName() .. "IconFrame"], show, { l = 9, r = -9, t = -9, b = 9 })
            end)
        end
    end
end

-- ElvUI's loot window (ElvLootFrame.slots) and roll bars (Misc.RollBars).
local function HookElvUI()
    local engine = type(ElvUI) == "table" and ElvUI[1]
    local misc = engine and engine.GetModule and engine:GetModule("Misc", true)
    if not misc then return end

    if misc.LOOT_OPENED then
        hooksecurefunc(misc, "LOOT_OPENED", function()
            local lootFrame = _G.ElvLootFrame
            if not lootFrame or not lootFrame.slots then return end
            for _, slot in pairs(lootFrame.slots) do
                local show = slot:IsShown() and GetNumLootItems() > 0 and ShouldGlow(GetLootSlotLink(slot:GetID()))
                alert.SetGlow(slot, slot.iconFrame, show, { l = -2, r = 2, t = 1, b = -1, iconRight = true })
            end
        end)
    end

    if misc.START_LOOT_ROLL then
        hooksecurefunc(misc, "START_LOOT_ROLL", function(self, _, rollID)
            for _, frame in ipairs(self.RollBars or {}) do
                if frame.rollID == rollID then
                    local button = frame.itemButton
                    alert.SetGlow(frame, button, frame:IsShown() and ShouldGlow(button and button.link),
                        { left = button, l = -2, t = 0, b = 0 })
                end
            end
        end)
    end
end

local hooks = CreateFrame("Frame")
hooks:RegisterEvent("PLAYER_LOGIN")
hooks:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()
    HookBlizzardLoot()
    HookBlizzardRolls()
    HookElvUI()
end)

----------------------------------------------------------------------------------------------------
-- Preview: /codex test shows a loot window and a roll as they look with a favorite in them.
----------------------------------------------------------------------------------------------------

local function ElvUIEngine()
    local engine = type(ElvUI) == "table" and ElvUI[1]
    if engine and engine.media and UIParent.SetTemplate then return engine end
end

-- The favorite to show: one of the logged-in character's favorites the client knows, if any.
local function PreviewFavorite()
    local character = journal.CurrentCharacter()
    for itemID in pairs(character and character.favorites or {}) do
        if type(itemID) == "number" then
            local name, link, quality, _, _, _, _, _, _, texture = GetItemInfo(itemID)
            if name then return name, link, quality, texture end
        end
    end
    return "Your favorite item", nil, 4, "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function QualityColor(quality)
    local color = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
    if color then return color.r, color.g, color.b end
    return 1, 1, 1
end

local function SetFont(text, engine, size)
    if engine and text.FontTemplate then
        text:FontTemplate(nil, size, "OUTLINE")
    else
        text:SetFontObject(GameFontNormal)
    end
end

local preview

local function BuildPreview()
    local engine = ElvUIEngine()
    local frame = CreateFrame("Frame", journal.addonName .. "FavoritePreview", UIParent)
    frame:SetSize(400, 275)
    frame:SetPoint("CENTER", 0, 120)
    frame:SetFrameStrata("DIALOG")
    frame:SetToplevel(true)
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    if engine then
        frame:SetTemplate("Transparent")
    else
        frame:SetBackdrop(journal.widgets.dialogBackdrop)
    end
    table.insert(UISpecialFrames, frame:GetName())

    local title = frame:CreateFontString(nil, "OVERLAY")
    SetFont(title, engine, 14)
    title:SetPoint("TOP", 0, -12)
    title:SetText("Favorite loot preview")
    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", 2, 2)
    if engine then
        local skins = engine:GetModule("Skins", true)
        if skins and skins.HandleCloseButton then skins:HandleCloseButton(close) end
    end
    local hint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hint:SetPoint("BOTTOM", 0, 12)
    hint:SetText("Options: /codex config")

    -- Loot window: three rows, the favorite in the middle.
    local lootLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    lootLabel:SetPoint("TOPLEFT", 24, -40)
    lootLabel:SetText("Loot window")
    local loot = CreateFrame("Frame", nil, frame)
    loot:SetPoint("TOPLEFT", lootLabel, "BOTTOMLEFT", 0, -6)
    loot:SetSize(220, 3 * 30 + 12)
    if engine then
        loot:SetTemplate("Transparent")
    else
        loot:SetBackdrop(journal.widgets.thinBorderBackdrop)
        loot:SetBackdropColor(0, 0, 0, .6)
        loot:SetBackdropBorderColor(.4, .4, .4)
    end
    frame.lootRows = {}
    for index = 1, 3 do
        local row = CreateFrame("Frame", nil, loot)
        row:SetPoint("TOPLEFT", 6, -6 - (index - 1) * 30)
        row:SetPoint("TOPRIGHT", -6, -6 - (index - 1) * 30)
        row:SetHeight(28)
        local iconFrame = CreateFrame("Frame", nil, row)
        iconFrame:SetSize(28, 28)
        if engine then
            iconFrame:SetPoint("RIGHT")
            iconFrame:SetTemplate("Default")
        else
            iconFrame:SetPoint("LEFT")
        end
        local icon = iconFrame:CreateTexture(nil, "ARTWORK")
        if engine then
            icon:SetPoint("TOPLEFT", 1, -1)
            icon:SetPoint("BOTTOMRIGHT", -1, 1)
            icon:SetTexCoord(.08, .92, .08, .92)
        else
            icon:SetAllPoints()
        end
        local name = row:CreateFontString(nil, "OVERLAY")
        SetFont(name, engine)
        name:SetJustifyH("LEFT")
        if engine then
            name:SetPoint("LEFT", 2, 0)
            name:SetPoint("RIGHT", iconFrame, "LEFT", -4, 0)
        else
            name:SetPoint("LEFT", iconFrame, "RIGHT", 6, 0)
            name:SetPoint("RIGHT", -2, 0)
        end
        row.iconFrame, row.icon, row.name = iconFrame, icon, name
        frame.lootRows[index] = row
    end

    -- Roll: a Need/Greed bar with a timer.
    local rollLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    rollLabel:SetPoint("TOPLEFT", loot, "BOTTOMLEFT", 0, -14)
    rollLabel:SetText("Need/Greed roll")
    local roll = CreateFrame("Frame", nil, frame)
    roll:SetPoint("TOPLEFT", rollLabel, "BOTTOMLEFT", 32, -6)
    roll:SetSize(320, 28)
    if engine then
        roll:SetTemplate("Default")
    else
        roll:SetBackdrop(journal.widgets.thinBorderBackdrop)
        roll:SetBackdropColor(0, 0, 0, .6)
        roll:SetBackdropBorderColor(.4, .4, .4)
    end
    local itemButton = CreateFrame("Frame", nil, roll)
    itemButton:SetSize(26, 26)
    itemButton:SetPoint("RIGHT", roll, "LEFT", -4, 0)
    if engine then itemButton:SetTemplate("Default") end
    local rollIcon = itemButton:CreateTexture(nil, "ARTWORK")
    rollIcon:SetPoint("TOPLEFT", 1, -1)
    rollIcon:SetPoint("BOTTOMRIGHT", -1, 1)
    rollIcon:SetTexCoord(.08, .92, .08, .92)
    local status = CreateFrame("StatusBar", nil, roll)
    status:SetPoint("TOPLEFT", 1, -1)
    status:SetPoint("BOTTOMRIGHT", -1, 1)
    status:SetFrameLevel(roll:GetFrameLevel())
    status:SetStatusBarTexture(engine and engine.media.normTex or "Interface\\TargetingFrame\\UI-StatusBar")
    status:SetMinMaxValues(0, 60)
    status:SetScript("OnUpdate", function(self, elapsed)
        local value = self:GetValue() - elapsed
        if value < 0 then value = 60 end
        self:SetValue(value)
    end)
    local buttons = {
        "Interface\\Buttons\\UI-GroupLoot-Dice-Up",
        "Interface\\Buttons\\UI-GroupLoot-Coin-Up",
        "Interface\\Buttons\\UI-GroupLoot-DE-Up",
        "Interface\\Buttons\\UI-GroupLoot-Pass-Up",
    }
    local previous
    for _, texturePath in ipairs(buttons) do
        local button = roll:CreateTexture(nil, "OVERLAY")
        button:SetTexture(texturePath)
        button:SetSize(24, 24)
        if previous then
            button:SetPoint("LEFT", previous, "RIGHT", 1, 0)
        else
            button:SetPoint("LEFT", 4, 0)
        end
        previous = button
    end
    local bind = roll:CreateFontString(nil, "OVERLAY")
    SetFont(bind, engine)
    bind:SetPoint("LEFT", previous, "RIGHT", 2, 0)
    bind:SetText("BoP")
    bind:SetTextColor(1, .3, .1)
    local rollName = roll:CreateFontString(nil, "OVERLAY")
    SetFont(rollName, engine)
    rollName:SetPoint("LEFT", bind, "RIGHT", 4, 0)
    rollName:SetPoint("RIGHT", -5, 0)
    rollName:SetJustifyH("LEFT")
    frame.roll, frame.rollIcon, frame.rollName, frame.rollStatus = roll, rollIcon, rollName, status
    frame.rollItem = itemButton
    return frame
end

local function FillLootRow(row, name, quality, texture)
    row.icon:SetTexture(texture)
    row.name:SetText(name)
    row.name:SetTextColor(QualityColor(quality))
end

function alert.ShowPreview()
    preview = preview or BuildPreview()
    local name, link, quality, texture = PreviewFavorite()
    local rows = preview.lootRows
    FillLootRow(rows[1], "12 Gold, 40 Silver", 1, "Interface\\Icons\\INV_Misc_Coin_02")
    FillLootRow(rows[2], name, quality, texture)
    FillLootRow(rows[3], "Frostweave Cloth", 1, GetItemIcon and GetItemIcon(33470) or "Interface\\Icons\\INV_Misc_QuestionMark")
    preview.rollIcon:SetTexture(texture)
    preview.rollName:SetText(name)
    preview.rollName:SetTextColor(QualityColor(quality))
    local r, g, b = QualityColor(quality)
    preview.rollStatus:SetStatusBarColor(r, g, b, .7)
    preview.rollStatus:SetValue(60)
    preview:Show()

    alert.SetGlow(rows[1], rows[1].iconFrame, false)
    alert.SetGlow(rows[3], rows[3].iconFrame, false)
    alert.SetGlow(rows[2], rows[2].iconFrame, true, { l = -2, r = 2, t = 1, b = -1, iconRight = ElvUIEngine() ~= nil })
    alert.SetGlow(preview.roll, preview.rollItem, true, { left = preview.rollItem, l = -2 })

    local settings = alert.Settings()
    if settings.sound then PlaySoundFile(settings.soundFile, "Master") end
    print(CHAT_PREFIX .. "Favorite dropped: " .. (link or name) .. " |cff888888(preview)|r")
    if not settings.enabled then
        print(CHAT_PREFIX .. "The alert is off. Turn it on with /codex alert on.")
    end
end

----------------------------------------------------------------------------------------------------
-- Slash commands.
----------------------------------------------------------------------------------------------------

local OnOff = journal.OnOff

local function Status()
    local settings = alert.Settings()
    print(CHAT_PREFIX .. "Favorite loot alert is " .. (settings.enabled and "|cff40ff40on|r" or "|cffff4040off|r")
        .. ", sound " .. (settings.sound and "|cff40ff40on|r" or "|cffff4040off|r") .. ".")
end

journal.slashCommands.test = alert.ShowPreview
journal.slashCommands.alert = function(value)
    local settings = alert.Settings()
    settings.enabled = OnOff(value, settings.enabled)
    Status()
end
journal.slashCommands.sound = function(value)
    local settings = alert.Settings()
    settings.sound = OnOff(value, settings.sound)
    Status()
end
