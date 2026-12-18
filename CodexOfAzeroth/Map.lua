local _, journal = ...

-- Map.lua is the last file of the .toc. If files added by an update are missing, the client was
-- only reloaded: World of Warcraft finds new addon files only after a full restart.
if not (journal.SkinControl and journal.mapPins and journal.instances and journal.Open and journal.OpenOptions) then
    print("|cffff6060Codex of Azeroth:|r the addon was updated with new files. Quit World of Warcraft "
        .. "completely and start it again; /reload is not enough.")
    return
end

-- Boss pins and a "Codex" button on the world map's instance maps. Pin positions, map area IDs
-- and floor quirks are in Data\MapPins.lua.

-- Size and visibility of the pins and of the Codex button come from the options.
local function PinSize()
    return journal.Setting("mapPinSize")
end
local layer, mapCanvas, journalButton, pinMenu
local pins = {}
local mapAvailability = {}
local mapTextureProbe
local openedColiseumArea

local function MapArea(instance)
    return instance.area or journal.instanceMapAreas[instance.map]
end

-- True when the client has artwork for the instance's map (the HD map patch adds most of them).
function journal.HasInstanceMap(instance)
    local area = MapArea(instance)
    if not area or not WorldMapFrame or not ShowUIPanel or not SetMapByID then return false end
    if mapAvailability[area] == nil then
        if not mapTextureProbe then
            mapTextureProbe = WorldMapFrame:CreateTexture()
            mapTextureProbe:Hide()
        end
        -- Use a central tile from either the terrain map or the first dungeon floor.
        local path = "Interface\\WorldMap\\" .. instance.map .. "\\" .. instance.map
        mapAvailability[area] = not not (mapTextureProbe:SetTexture(path .. "6")
            or mapTextureProbe:SetTexture(path .. "1_6"))
        mapTextureProbe:SetTexture(nil)
    end
    return mapAvailability[area]
end

local function ColiseumMapArea(area)
    if openedColiseumArea and GetCurrentMapDungeonLevel() ~= 2 then return openedColiseumArea end
    -- Mapster knows which instance was selected even when the map artwork is shared.
    local ace = LibStub and LibStub("AceAddon-3.0", true)
    local mapster = ace and ace:GetAddon("Mapster", true)
    local instanceMaps = mapster and mapster:GetModule("InstanceMaps", true)
    if instanceMaps and instanceMaps.mapCont and instanceMaps.mapZone then
        local selectedArea = instanceMaps:GetZoneData()
        if selectedArea == 542 or selectedArea == 543 then return selectedArea end
    end
    if GetCurrentMapDungeonLevel() == 2 then return 543 end
    local levels = GetNumDungeonMapLevels and GetNumDungeonMapLevels()
    if levels == 1 then return 542 end
    if levels and levels > 1 then return 543 end
    return area
end

-- The journal instance whose map the world map shows, if any.
function journal.MapInstance()
    if not WorldMapFrame or not WorldMapFrame:IsShown() then return end
    local map = GetMapInfo()
    local area = GetCurrentMapAreaID()
    if map == "TheArgentColiseum" then area = ColiseumMapArea(area) end
    for _, instance in ipairs(journal.instances) do
        if map == instance.map and (not instance.area or area == instance.area) then
            return instance
        end
    end
end

local function CurrentFloor()
    return GetCurrentMapDungeonLevel() or 0
end

local function CreatePin()
    local pin = CreateFrame("Button", nil, layer)
    pin:SetNormalTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_8")
    pin:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    pin:EnableMouse(true)
    pin:RegisterForClicks("LeftButtonUp")
    pin:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if #self.encounters == 1 then
            GameTooltip:SetText(journal.EncounterName(self.encounters[1]))
            GameTooltip:AddLine("Click to open loot", 1, 1, 1)
        else
            GameTooltip:SetText("Click to choose an encounter")
            for _, encounter in ipairs(self.encounters) do
                GameTooltip:AddLine(journal.EncounterName(encounter), 1, 1, 1)
            end
        end
        GameTooltip:Show()
    end)
    pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
    pin:SetScript("OnClick", function(self)
        GameTooltip:Hide()
        if #self.encounters == 1 then
            journal.Open(self.instance, self.encounters[1])
            return
        end
        local instance = self.instance
        local menu = {}
        for _, encounter in ipairs(self.encounters) do
            menu[#menu + 1] = {
                text = journal.EncounterName(encounter),
                notCheckable = true,
                func = function() journal.Open(instance, encounter) end,
            }
        end
        EasyMenu(menu, pinMenu, self, 0, 0, "MENU")
        if UIDROPDOWNMENU_OPEN_MENU == pinMenu and DropDownList1:IsShown() then
            DropDownList1:Raise()
        end
    end)
    return pin
end

local function AddPinPoint(groups, encounter, x, y)
    local pinSize = PinSize()
    for _, group in ipairs(groups) do
        if math.abs(group.x - x) < pinSize and math.abs(group.y - y) < pinSize then
            for _, entry in ipairs(group.encounters) do
                if entry == encounter then return end
            end
            group.encounters[#group.encounters + 1] = encounter
            return
        end
    end
    groups[#groups + 1] = { x = x, y = y, encounters = { encounter } }
end

-- Shows a skull pin for every boss on the current floor. Bosses that share a spot share a pin,
-- which opens a menu to pick one.
local function RefreshMap()
    if not layer then return end
    if UIDROPDOWNMENU_OPEN_MENU == pinMenu then CloseDropDownMenus() end
    local instance = journal.MapInstance()
    local floor = instance and CurrentFloor()
    journalButton:Hide()
    for _, pin in ipairs(pins) do pin:Hide() end
    if not instance then return end

    local mapInput = WorldMapButton or mapCanvas
    layer:SetFrameStrata(mapInput:GetFrameStrata())
    layer:SetFrameLevel(math.max(mapCanvas:GetFrameLevel(), mapInput:GetFrameLevel()) + 20)
    if journal.Setting("mapButton") then journalButton:Show() end
    if not journal.Setting("mapPins") then return end
    local key = instance.area or instance.map
    local maps = journal.mapPins[key]
    local defaults = maps and (maps[floor] or (floor == 0 and journal.levelZeroUsesFirstFloor[key] and maps[1]))
    if not defaults then return end
    local width, height = layer:GetSize()
    if width <= 0 or height <= 0 then return end
    local groups = {}
    -- Positions come only from mapPins; old saved positions in CodexOfAzerothDB are ignored.
    for _, encounter in ipairs(instance.encounters) do
        local locations = defaults[journal.EncounterID(encounter)]
        if locations then
            for _, location in ipairs(locations) do
                AddPinPoint(groups, encounter, location[1] * width, location[2] * height)
            end
        end
    end
    for index, group in ipairs(groups) do
        local pin = pins[index] or CreatePin()
        pins[index] = pin
        pin.instance, pin.encounters = instance, group.encounters
        local size = PinSize()
        pin:SetSize(size, size)
        pin:SetFrameLevel(layer:GetFrameLevel() + 2)
        pin:ClearAllPoints()
        pin:SetPoint("CENTER", layer, "TOPLEFT", group.x, -group.y)
        pin:Show()
    end
end

local function SelectMapArea(area)
    SetMapByID(area)
    -- The shared artwork can report the other Coliseum's area ID after SetMapByID.
    if (area == 542 or area == 543) and GetMapInfo() == "TheArgentColiseum" then
        openedColiseumArea = area
        if area == 542 and CurrentFloor() == 2 then SetDungeonMapLevel(1) end
    end
end

-- Opens the world map on the instance. Returns true when it shows the instance.
function journal.OpenInstanceMap(instance)
    if not journal.HasInstanceMap(instance) then return end
    local wasShown = WorldMapFrame:IsShown()
    local previousArea, previousFloor
    if wasShown then
        local previous = journal.MapInstance()
        if previous == instance then return true end
        previousArea = previous and MapArea(previous) or GetCurrentMapAreaID()
        previousFloor = CurrentFloor()
        -- Reset Mapster's dropdown selection before switching to a journal map.
        SetMapToCurrentZone()
    else
        ShowUIPanel(WorldMapFrame)
        if not WorldMapFrame:IsShown() then return end
        if journal.MapInstance() == instance then return true end
    end

    local area = MapArea(instance)
    SelectMapArea(area)
    if journal.MapInstance() == instance then
        RefreshMap()
        return true
    end

    -- A texture pack can include the artwork without registering its map area.
    mapAvailability[area] = false
    if not wasShown then
        HideUIPanel(WorldMapFrame)
    elseif previousArea and previousArea > 0 then
        SelectMapArea(previousArea)
        if previousFloor > 0 then SetDungeonMapLevel(previousFloor) end
        RefreshMap()
    end
end

local function BuildMapControls()
    if layer or not WorldMapFrame or not WorldMapDetailFrame then return end
    mapCanvas = WorldMapDetailFrame
    layer = CreateFrame("Frame", nil, mapCanvas)
    layer:SetAllPoints(mapCanvas)
    pinMenu = CreateFrame("Frame", "CodexOfAzerothMapPinMenu", UIParent, "UIDropDownMenuTemplate")

    journalButton = CreateFrame("Button", nil, layer, "UIPanelButtonTemplate")
    journalButton:SetSize(100, 22)
    journalButton:SetPoint("TOPRIGHT", -8, -8)
    journalButton:SetText("Codex")
    journal.SkinControl(journalButton)
    journalButton:SetScript("OnClick", function() journal.Open(journal.MapInstance()) end)
    journalButton:Hide()

    layer:SetScript("OnSizeChanged", RefreshMap)
    WorldMapFrame:HookScript("OnShow", RefreshMap)
    WorldMapFrame:HookScript("OnHide", function()
        openedColiseumArea = nil
        RefreshMap()
    end)
    local function ClearColiseumSelection()
        if not openedColiseumArea then return end
        openedColiseumArea = nil
        RefreshMap()
    end
    hooksecurefunc("SetMapByID", ClearColiseumSelection)
    hooksecurefunc("SetMapToCurrentZone", ClearColiseumSelection)
    hooksecurefunc("SetMapZoom", ClearColiseumSelection)
end

journal.OnSettingChanged(function(key)
    if key == nil or key == "mapPins" or key == "mapPinSize" or key == "mapButton" then RefreshMap() end
end)

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("WORLD_MAP_UPDATE")
events:SetScript("OnEvent", function()
    BuildMapControls()
    RefreshMap()
end)
