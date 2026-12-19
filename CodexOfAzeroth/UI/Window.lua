local _, journal = ...

-- The journal window: header controls, the overlays that cover the main page (search and
-- favorites, advanced search, lockouts) and the public Open/Toggle/Hide functions.
local ui, widgets = journal.ui, journal.widgets
local Button, Highlight = widgets.Button, widgets.Highlight

ui.headerControlHeight = 24
ui.headerGroupGap = 16  -- between groups of header controls
ui.headerTabGap = 6     -- between controls of one group

-- Closes whatever overlay is open and goes back to the main page.
function ui.CloseOverlay()
    local window = ui.window
    local menu = UIDROPDOWNMENU_OPEN_MENU
    if menu and (menu == window.slotMenu or menu == window.characterMenu or menu == window.categoryMenu
        or menu == window.advancedMenu) then
        CloseDropDownMenus()
    end
    ui.advancedOpen = false
    Highlight(window.advancedButton, false)
    window.advancedPanel:Hide()
    window.advancedName:ClearFocus()
    window.advancedMinLevel:ClearFocus()
    window.advancedMaxLevel:ClearFocus()
    ui.favoritesOpen = false
    Highlight(window.favoritesTab, false)
    ui.lockoutsOpen = false
    Highlight(window.lockoutsTab, false)
    window.lockoutPanel:Hide()
    window.searchBox:ClearFocus()
    window.searchBox:SetText("")
    window.searchPanel:Hide()
    GameTooltip:Hide()
end

-- A panel over the main page with a Back button.
function ui.Overlay(skins)
    local window = ui.window
    local panel = CreateFrame("Frame", nil, window)
    panel:SetPoint("TOPLEFT", 7, -49)
    panel:SetPoint("BOTTOMRIGHT", -7, 7)
    panel:SetFrameLevel(window:GetFrameLevel() + 12)
    panel:EnableMouse(true)
    panel:SetBackdrop(widgets.rowBackdrop)
    if skins then
        panel:SetBackdropColor(unpack(widgets.stockBackdrop))
    else
        panel:SetBackdropColor(.10, .08, .06, 1)
    end
    panel:Hide()
    local back = Button(panel, "Back", 65, 23, ui.CloseOverlay)
    back:SetPoint("TOPRIGHT", -12, -8)
    return panel
end

-- Redraws every star after a favorite was added or removed.
function ui.RefreshFavorites()
    local window = ui.window
    GameTooltip:Hide()
    ui.UpdateEncounterFavorites()
    for _, row in ipairs(window.items.rows) do
        if row:IsShown() then ui.UpdateFavoriteStar(row) end
    end
    if ui.favoritesOpen then
        ui.RenderFavorites()
    elseif window.searchPanel:IsShown() or ui.advancedOpen then
        local list = ui.advancedOpen and window.advancedResults or window.searchResults
        for _, row in ipairs(list.rows) do
            if row:IsShown() then ui.UpdateFavoriteStar(row) end
        end
    end
end

-- Redraws the open page or overlay, such as after the selected character changed.
local function RefreshOpenOverlay(scrollToTop)
    local window = ui.window
    if ui.lockoutsOpen then
        if scrollToTop then window.lockouts.scroll:SetVerticalScroll(0) end
        ui.RenderLockouts()
    elseif ui.favoritesOpen then
        if scrollToTop then window.searchResults.scroll:SetVerticalScroll(0) end
        ui.RenderFavorites()
    elseif window.searchPanel:IsShown() then
        ui.RenderSearch(window.searchBox)
    elseif ui.advancedOpen then
        ui.RenderAdvanced()
    end
end

local function SelectCharacter(selector, character)
    journal.SelectCharacter(character)
    selector.label:SetText(character.name)
    ui.SelectInstance(ui.selectedInstance, ui.selectedEncounter, ui.selectedMode)
    RefreshOpenOverlay(true)
end

-- Character dropdown in the header: favorites, filters and lockouts follow the selected character.
local function CharacterSelector(parent)
    local selector = Button(parent, journal.SelectedCharacter().name, 132, ui.headerControlHeight, function(self)
        local characters, current = journal.FavoritesCharacters()
        local menu = {}
        for _, character in ipairs(characters) do
            local label = character.name
            if character.realm ~= current.realm then label = label .. " - " .. character.realm end
            if character == current then label = label .. " (you)" end
            menu[#menu + 1] = {
                text = label,
                checked = character == journal.SelectedCharacter(),
                func = function() SelectCharacter(self, character) end,
            }
        end
        widgets.OpenDropdown(menu, ui.window.characterMenu, self)
    end)
    widgets.DropdownArrow(selector)
    selector:SetScript("OnEnter", function(self)
        local character = journal.SelectedCharacter()
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(character.name .. " - " .. character.realm)
        GameTooltip:AddLine("Favorites, loot filters and lockouts follow the selected character.", 1, 1, 1, true)
        GameTooltip:AddLine("Log in on an alt to add it to the list.", .7, .7, .7, true)
        GameTooltip:Show()
    end)
    selector:SetScript("OnLeave", widgets.HideTooltip)
    return selector
end

local function DropdownMenuFrame(name)
    return CreateFrame("Frame", journal.addonName .. name, UIParent, "UIDropDownMenuTemplate")
end

-- Favorites and Lockouts tabs, category dropdown, search box, Advanced, character and close.
local function BuildHeader(skins)
    local window = ui.window
    local header = CreateFrame("Frame", nil, window)
    -- ElvUI's look: inset like the panels below it, so the window's see-through edge runs all
    -- the way round, across the top too. The header still ends where the panels start (-49).
    local inset = skins and header.SetTemplate and 7 or 1
    header:SetPoint("TOPLEFT", inset, -inset)
    header:SetPoint("TOPRIGHT", -inset, -inset)
    header:SetHeight(49 - inset)
    if skins and header.SetTemplate then
        header:SetTemplate(nil, nil, true)
        header:SetBackdropColor(unpack(widgets.stockBackdrop))
        header:SetBackdropBorderColor(unpack(widgets.stockBorder))
    end
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() window:StartMoving() end)
    header:SetScript("OnDragStop", function()
        window:StopMovingOrSizing()
        ui.SaveWindowPosition()
    end)

    window.favoritesTab = Button(header, "Favorites", 66, ui.headerControlHeight, ui.ToggleFavorites)
    window.favoritesTab:SetPoint("LEFT", 15 - inset, 0)
    window.lockoutsTab = Button(header, "Lockouts", 67, ui.headerControlHeight, ui.ToggleLockouts)
    window.lockoutsTab:SetPoint("LEFT", window.favoritesTab, "RIGHT", ui.headerTabGap, 0)

    window.categoryMenu = DropdownMenuFrame("CategoryMenu")
    window.categorySelector = ui.CategorySelector(header)
    window.categorySelector:SetPoint("LEFT", window.lockoutsTab, "RIGHT", ui.headerGroupGap, 0)
    local close = CreateFrame("Button", nil, header, "UIPanelCloseButton")
    close:SetPoint("RIGHT", -3, 0)
    close:SetFrameLevel(header:GetFrameLevel() + 1)
    if skins and close.StripTextures then skins:HandleCloseButton(close) end
    close:SetScript("OnClick", journal.Hide)

    -- Opens Esc > Interface > AddOns > Codex of Azeroth: just the gear icon, no button behind it.
    local options = CreateFrame("Button", nil, header)
    -- The same size as the close button's red square, and centered on the same line.
    options:SetSize(15, 15)
    options:SetPoint("CENTER", close, "CENTER", -24, 0)
    options:SetFrameLevel(close:GetFrameLevel())
    local gear = options:CreateTexture(nil, "ARTWORK")
    gear:SetAllPoints(options)
    gear:SetTexture("Interface\\Icons\\INV_Misc_Gear_01")
    gear:SetTexCoord(.08, .92, .08, .92)
    if skins and options.SetTemplate then
        -- ElvUI: the thin black border ElvUI draws around icons.
        options:SetTemplate("Default")
        gear:ClearAllPoints()
        gear:SetPoint("TOPLEFT", 1, -1)
        gear:SetPoint("BOTTOMRIGHT", -1, 1)
    end
    local hover = options:CreateTexture(nil, "HIGHLIGHT")
    hover:SetAllPoints(gear)
    hover:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
    hover:SetBlendMode("ADD")
    options:SetScript("OnMouseDown", function() gear:SetVertexColor(.7, .7, .7) end)
    options:SetScript("OnMouseUp", function() gear:SetVertexColor(1, 1, 1) end)
    options:SetScript("OnClick", journal.OpenOptions)
    widgets.SetTooltip(options, "Options", "Window, minimap button, key binding, loot alert, map pins and set preview.")
    window.optionsButton = options

    window.characterMenu = DropdownMenuFrame("CharacterMenu")
    local selector = CharacterSelector(header)
    selector:SetPoint("RIGHT", options, "LEFT", -6, 0)
    selector:SetFrameLevel(close:GetFrameLevel())
    window.slotMenu = DropdownMenuFrame("SlotMenu")
    window.advancedMenu = DropdownMenuFrame("AdvancedMenu")
    window.advancedButton = Button(header, "Advanced", 78, ui.headerControlHeight, ui.ToggleAdvanced)
    window.advancedButton:SetPoint("RIGHT", selector, "LEFT", -ui.headerGroupGap, 0)
    widgets.SetTooltip(window.advancedButton, "Advanced search",
        "Find items by expansion, armor type, slot, weapon type, quality and level.")
    return header
end

-- Saves where the window is, as its center in screen units, so a new scale keeps it in place.
function ui.SaveWindowPosition()
    local window = ui.window
    local x, y = window:GetCenter()
    if not x then return end
    local scale = window:GetEffectiveScale() / UIParent:GetEffectiveScale()
    journal.Settings().windowPosition = { x * scale, y * scale }
end

-- Scale, opacity and position from the options.
function ui.ApplyWindowSettings()
    local window = ui.window
    if not window then return end
    local scale = journal.Setting("windowScale")
    window:SetScale(scale)
    window:SetAlpha(journal.Setting("windowAlpha"))
    window:ClearAllPoints()
    local position = journal.Setting("windowPosition")
    if type(position) == "table" and position[1] and position[2] then
        window:SetPoint("CENTER", UIParent, "BOTTOMLEFT", position[1] / scale, position[2] / scale)
    else
        window:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end
end

-- Puts the window back in the middle of the screen.
function journal.ResetWindowPosition()
    journal.SetSetting("windowPosition", nil)
end

journal.OnSettingChanged(function(key)
    if key == nil or key == "windowScale" or key == "windowAlpha" or key == "windowPosition" then
        ui.ApplyWindowSettings()
    end
end)

local function BuildWindow()
    local window = CreateFrame("Frame", journal.addonName .. "Frame", UIParent)
    ui.window = window
    window:SetSize(866, 492)
    ui.ApplyWindowSettings()
    window:SetFrameStrata("FULLSCREEN_DIALOG")
    window:SetFrameLevel(30)
    window:SetToplevel(true)
    window:SetClampedToScreen(true)
    window:SetMovable(true)
    window:EnableMouse(true)
    local skins = widgets.ElvUISkins()
    if skins and window.SetTemplate then
        window:SetTemplate("Transparent", nil, true)
        window:SetBackdropColor(unpack(widgets.stockFade))
        window:SetBackdropBorderColor(unpack(widgets.stockBorder))
    else
        window:SetBackdrop(widgets.dialogBackdrop)
    end
    -- Escape closes the journal.
    table.insert(UISpecialFrames, window:GetName())

    local header = BuildHeader(skins)
    ui.BuildSearch(header, skins, window.categorySelector, window.advancedButton)
    ui.BuildAdvanced(skins)
    ui.BuildLockouts(skins)
    ui.BuildBrowser(skins)
    ui.BuildTactics(skins)
    ui.BuildModeButtons()

    -- Level colors and usable-gear results change with the character's level.
    window:RegisterEvent("UNIT_LEVEL")
    window:SetScript("OnEvent", function(self, _, unit)
        if unit == "player" and self:IsShown() then
            ui.RenderLoot()
            if ui.favoritesOpen then
                ui.RenderFavorites()
            elseif self.searchPanel:IsShown() then
                ui.RenderSearch(self.searchBox)
            elseif ui.advancedOpen then
                ui.RenderAdvanced()
            end
        end
    end)
    window:SetScript("OnHide", ui.CloseOverlay)
    ui.RestoreDressUpOnHide()
end

-- Difficulty index of the instance the player is in, for opening the journal on it.
local function InstanceMode(instance, difficulty, dynamicDifficulty, isDynamic)
    if instance.raidSize or instance.expansion == "Classic" then return 1 end
    if not instance.raid then
        if difficulty == 1 or difficulty == 2 then return difficulty end
        return
    end
    -- ICC and Ruby Sanctum can report raid size and Heroic mode separately.
    if isDynamic and dynamicDifficulty == 1 and (difficulty == 1 or difficulty == 2) then
        return difficulty + 2
    end
    if difficulty == 1 or difficulty == 2 or difficulty == 3 or difficulty == 4 then
        return difficulty
    end
end

local function CurrentInstance()
    local name, kind, difficulty, _, _, dynamicDifficulty, isDynamic = GetInstanceInfo()
    if kind ~= "party" and kind ~= "raid" then return end

    local instance = journal.FindInstance(name, kind == "raid")
    if instance then return instance, InstanceMode(instance, difficulty, dynamicDifficulty, isDynamic) end
end

-- Opens the journal on an instance and encounter. Without one it opens the instance the player
-- is in, the one shown on the world map, or the last one viewed.
function journal.Open(instance, encounter)
    if not journal.LoadLootData() then return end
    if not ui.window then BuildWindow() end
    local window = ui.window
    ui.CloseOverlay()
    local current, mode = CurrentInstance()
    local target = instance or current or journal.MapInstance() or ui.selectedInstance or journal.instances[1]
    local keepEncounter = target == ui.selectedInstance and ui.selectedEncounter
    ui.SelectInstance(target, encounter or keepEncounter, target == current and mode)
    window:Show()
    window:Raise()
    journal.RequestLockouts()
end

function journal.Toggle()
    if ui.window and ui.window:IsShown() then ui.window:Hide(); return end
    journal.Open()
end

function journal.Hide()
    if ui.window then ui.window:Hide() end
end
