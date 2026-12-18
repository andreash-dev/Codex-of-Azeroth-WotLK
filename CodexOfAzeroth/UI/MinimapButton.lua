local _, journal = ...

-- Minimap button: left-click opens or closes the journal, Shift-right-click opens the options, and
-- dragging moves it around the minimap. Uses ShardKeeper's border, size and shape-aware placement.
-- Shown or hidden with the option or /codex minimap on|off.
local widgets = journal.widgets
local button

local ICON = "Interface\\AddOns\\" .. journal.addonName .. "\\Textures\\Minimap"

-- Quadrants follow LibDBIcon's GetMinimapShape convention.
local minimapShapes = {
    ROUND = {true, true, true, true},
    SQUARE = {false, false, false, false},
    ["CORNER-TOPLEFT"] = {true, false, false, false},
    ["CORNER-TOPRIGHT"] = {false, false, true, false},
    ["CORNER-BOTTOMLEFT"] = {false, true, false, false},
    ["CORNER-BOTTOMRIGHT"] = {false, false, false, true},
    ["SIDE-LEFT"] = {true, true, false, false},
    ["SIDE-RIGHT"] = {false, false, true, true},
    ["SIDE-TOP"] = {true, false, true, false},
    ["SIDE-BOTTOM"] = {false, true, false, true},
    ["TRICORNER-TOPLEFT"] = {true, true, true, false},
    ["TRICORNER-TOPRIGHT"] = {true, false, true, true},
    ["TRICORNER-BOTTOMLEFT"] = {true, true, false, true},
    ["TRICORNER-BOTTOMRIGHT"] = {false, true, true, true},
}

-- Places the button on the minimap's edge at angle degrees (0 = right, 90 = top).
local function Place(angle)
    local radians = math.rad(angle)
    local x, y = math.cos(radians), math.sin(radians)
    local width, height = Minimap:GetWidth(), Minimap:GetHeight()
    local halfWidth = width and width > 0 and width / 2 or 70
    local halfHeight = height and height > 0 and height / 2 or 70
    local rx, ry = halfWidth + 10, halfHeight + 10
    local quadrant = 1
    if x < 0 then quadrant = quadrant + 1 end
    if y > 0 then quadrant = quadrant + 2 end
    local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
    local rounded = minimapShapes[shape] or minimapShapes.ROUND
    if rounded[quadrant] then
        x, y = x * rx, y * ry
    else
        rx, ry = math.max(1, halfWidth - 7), math.max(1, halfHeight - 7)
        local distance = 1 / math.max(math.abs(x) / rx, math.abs(y) / ry)
        x, y = x * distance, y * distance
    end
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

local function CursorAngle()
    local centerX, centerY = Minimap:GetCenter()
    local scale = Minimap:GetEffectiveScale()
    local cursorX, cursorY = GetCursorPosition()
    return math.deg(math.atan2(cursorY / scale - centerY, cursorX / scale - centerX)) % 360
end

local function OnDragUpdate()
    local angle = CursorAngle()
    journal.Settings().minimapAngle = angle
    Place(angle)
end

local function Build()
    button = CreateFrame("Button", journal.addonName .. "MinimapButton", Minimap)
    button:SetFrameStrata("LOW")
    button:SetFrameLevel(8)
    button:SetToplevel(true)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:RegisterForDrag("LeftButton")
    button:SetMovable(true)

    button:SetSize(31, 31)
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")
    local icon = button:CreateTexture(nil, "ARTWORK")
    button.icon = icon
    icon:SetTexture(ICON)
    icon:SetSize(26, 26)
    icon:SetPoint("CENTER", button, "CENTER", 1.5, 0.5)
    icon:SetTexCoord(0, 1, 0, 1)
    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(54, 54)
    border:SetPoint("TOPLEFT")

    button:SetScript("OnClick", function(_, mouseButton)
        GameTooltip:Hide()
        if mouseButton == "RightButton" then
            if IsShiftKeyDown() then journal.OpenOptions() end
        else
            journal.Toggle()
        end
    end)
    button:SetScript("OnDragStart", function(self)
        GameTooltip:Hide()
        self:LockHighlight()
        self:SetScript("OnUpdate", OnDragUpdate)
    end)
    button:SetScript("OnDragStop", function(self)
        self:UnlockHighlight()
        self:SetScript("OnUpdate", nil)
    end)
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText(journal.title)
        GameTooltip:AddLine("Left-click: open or close the journal", 1, 1, 1)
        GameTooltip:AddLine("Shift-right-click: options", 1, 1, 1)
        GameTooltip:AddLine("Drag: move around the minimap", .7, .7, .7)
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", widgets.HideTooltip)
end

function journal.UpdateMinimapButton()
    if not Minimap then return end
    if not journal.Setting("minimapButton") then
        if button then button:Hide() end
        return
    end
    if not button then Build() end
    Place(journal.Setting("minimapAngle"))
    button:Show()
end

journal.OnSettingChanged(function(key)
    if key == nil or key == "minimapButton" or key == "minimapAngle" then journal.UpdateMinimapButton() end
end)

journal.slashCommands.minimap = function(value)
    local show = journal.OnOff(value, journal.Setting("minimapButton"))
    journal.SetSetting("minimapButton", show)
    journal.Print("minimap button " .. (show and "shown" or "hidden")
        .. ". Also in Esc > Interface > AddOns > " .. journal.title .. ".")
end

-- ElvUI changes the minimap's shape and size after it loads, so place the button once the world is up.
local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_ENTERING_WORLD")
events:SetScript("OnEvent", function()
    journal.UpdateMinimapButton()
end)
