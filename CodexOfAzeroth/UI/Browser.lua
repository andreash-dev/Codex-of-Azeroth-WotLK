local _, journal = ...

-- The main page of the journal: category tabs, the instance list, the encounter list and the
-- selected encounter's loot with its difficulty buttons, portrait and filters.
local ui, widgets = journal.ui, journal.widgets
local Label, Button, Highlight, DrawRows = widgets.Label, widgets.Button, widgets.Highlight, widgets.DrawRows

-- Selection and filters. They live on ui so the other UI files can read them.
ui.category = "Wrath"         -- category dropdown: an expansion or a vendor category
ui.section = "Dungeons"       -- tab of the category: Dungeons/Raids, or Classic/TBC/Wrath for vendors
ui.selectedInstance = nil
ui.selectedEncounter = nil
ui.lootModes = nil            -- journal.LootModes of the selected encounter
ui.selectedMode = nil         -- index into lootModes
ui.preferredMode = nil        -- difficulty to keep when moving between encounters
ui.visibleLoot = {}           -- items of the selected mode that pass the filters
ui.usableOnly = false
ui.selectedSlot = nil
ui.savedModes = {}            -- savedModes[instance][modeIndex] = true for the selected character

local portraitFrameSize = 80
local portraitTop = 53

-- Dropdown order: the instance journals first, then the vendor categories.
ui.categoryGroups = {
    { title = "Instances", "Classic", "Burning Crusade", "Wrath" },
    { title = "Vendors", "Emblems", "PvP", "Reputation" },
    { title = "Professions", "Crafting" },
    { title = "Collections", "Sets" },
}

-- The tabs of a category, in catalog order. Empty for a category whose data is not loaded.
function ui.Sections(category)
    local sections, seen = {}, {}
    for _, instance in ipairs(journal.instances) do
        local name = journal.Section(instance)
        if journal.Category(instance) == category and not seen[name] then
            seen[name] = true
            sections[#sections + 1] = name
        end
    end
    return sections
end

-- The loot filter for the slot and "Usable gear only" choices, or nil when neither is set.
function ui.LootFilter()
    local usable = ui.usableOnly and journal.UsableGearFilter(ui.selectedSlot)
    local slot = ui.selectedSlot
    if not slot then return usable end
    return function(item)
        return journal.MatchesLootSlot(item, slot) and (not usable or usable(item))
    end
end

function ui.RenderLoot()
    local window = ui.window
    local lootModes = ui.lootModes
    local mode = lootModes and lootModes[ui.selectedMode]
    local visibleLoot = mode and mode.items or {}
    local acceptsItem = ui.LootFilter()
    if mode and acceptsItem then
        visibleLoot = {}
        for _, item in ipairs(mode.items) do
            if acceptsItem(item) then visibleLoot[#visibleLoot + 1] = item end
        end
    end
    ui.visibleLoot = visibleLoot
    window.status:SetText((not mode and "Select an encounter.") or
        (#mode.items == 0 and "No loot table for this difficulty.") or
        (#visibleLoot == 0 and "No items match the selected filters.") or "")
    for index, button in ipairs(window.modes) do
        local option = lootModes and lootModes[index]
        if option and #option.items > 0 and not ui.selectedInstance.vendor then
            button.label:SetText(option.label)
            Highlight(button, index == ui.selectedMode)
            button:Show()
        else
            button:Hide()
        end
    end
    local favoriteSource = ui.selectedEncounter and journal.FavoriteSource(ui.selectedInstance, ui.selectedEncounter)
    -- Sets in the list, from all items of the mode so that filters do not break a set up.
    local outfitOf = mode and journal.HasOutfits(ui.selectedInstance) and journal.OutfitsOf(mode.items, journal.EncounterName(ui.selectedEncounter)) or {}
    -- Vendor lists keep AtlasLoot's section headers, such as set names or vendor locations.
    local function StartsGroup(item, index)
        local previous = visibleLoot[index - 1]
        return item.group and item.group ~= "" and (not previous or previous.group ~= item.group)
    end
    DrawRows(window.items, visibleLoot, ui.lootRowHeight, function(row, item, index)
        ui.SetLootRow(row, item, favoriteSource)
        row.outfit = outfitOf[item]
        if StartsGroup(item, index) then
            widgets.RowHeading(row, "lootGroup", item.group, 4, 3)
            ui.SetHeadingPreview(row, "lootGroup", outfitOf[item])
        else
            widgets.RowHeading(row, "lootGroup", nil)
            ui.SetHeadingPreview(row, "lootGroup", nil)
        end
    end, function(item, index)
        return StartsGroup(item, index) and 20 or 0
    end)
end

-- Boss portrait, or the menu icon of a vendor list; the difficulty buttons make room for it.
local function UpdatePortrait(encounter)
    local window = ui.window
    local portraits = journal.portraits
    local portrait = portraits and portraits[journal.EncounterID(encounter)]
    if type(portrait) == "table" then
        portrait = portrait[journal.SelectedCharacter().faction == "Horde" and 2 or 1]
    end

    local visible = false
    local icon = not portrait and ui.selectedInstance.vendor
        and (type(encounter) == "table" and encounter.icon or ui.selectedInstance.icon)
    window.portrait:ClearAllPoints()
    if icon then
        -- Vendor entries have no boss portrait, so show AtlasLoot's menu icon instead.
        visible = window.portrait:SetTexture("Interface\\Icons\\" .. icon)
        window.portrait:SetTexCoord(.08, .92, .08, .92)
        window.portrait:SetSize(portraitFrameSize - 16, portraitFrameSize - 16)
        window.portrait:SetPoint("CENTER", window.portraitFrame, "CENTER")
    elseif portrait then
        window.portrait:SetPoint("BOTTOM", window.portraitFrame, "BOTTOM", 0, 1)
        local path = portrait
        if not portrait:find("\\", 1, true) then
            path = "Interface\\AddOns\\" .. journal.addonName .. "\\Portraits\\" .. portrait .. ".tga"
        end
        visible = window.portrait:SetTexture(path)
    end

    if visible and icon then
        window.portraitFrame:Show()
    elseif visible then
        local bounds = journal.portraitBounds and journal.portraitBounds[portrait]
        local left, top, right, bottom = 0, 0, 128, 128
        if bounds then left, top, right, bottom = unpack(bounds) end
        local width, height = right - left, bottom - top
        local scale = (portraitFrameSize - 2) / math.max(width, height)
        window.portrait:SetTexCoord(left / 128, right / 128, top / 128, bottom / 128)
        window.portrait:SetSize(width * scale, height * scale)
        window.portraitFrame:Show()
    else
        window.portraitFrame:Hide()
    end
    window.heading:SetWidth(visible and 234 or 329)

    local compactModes = visible and ui.lootModes and #ui.lootModes > 2
    local buttonWidth = compactModes and 56 or 74
    local buttonGap = compactModes and 4 or 6
    for index, button in ipairs(window.modes) do
        button:SetWidth(buttonWidth)
        button:ClearAllPoints()
        button:SetPoint("TOPLEFT", 515 + (index - 1) * (buttonWidth + buttonGap), -91)
    end
end

function ui.SelectEncounter(encounter)
    local window = ui.window
    ui.selectedEncounter = encounter
    local lootModes = journal.LootModes(ui.selectedInstance, encounter)
    ui.lootModes = lootModes
    -- Keep the chosen difficulty when this encounter has loot for it, else the first with loot.
    local selectedMode = ui.preferredMode or 1
    if lootModes and (not lootModes[selectedMode] or #lootModes[selectedMode].items == 0) then
        for index, mode in ipairs(lootModes) do
            if #mode.items > 0 then selectedMode = index; break end
        end
    end
    ui.selectedMode = selectedMode
    window.heading:SetText(journal.EncounterName(encounter))
    UpdatePortrait(encounter)
    for index, entry in ipairs(ui.selectedInstance.encounters) do
        Highlight(window.encounters.rows[index], entry == encounter)
    end
    window.items.scroll:SetVerticalScroll(0)
    window.tactics.scroll:SetVerticalScroll(0)
    -- Options: open every encounter on Loot or on Tactics, or keep the side tab last used.
    local firstTab = journal.Setting("firstTab")
    if firstTab == "loot" then
        ui.tacticsOpen = false
    elseif firstTab == "tactics" then
        ui.tacticsOpen = true
    end
    ui.RenderLoot()
    ui.UpdateTactics()
end

-- Instance list ------------------------------------------------------------------------------

local function ShowInstanceMapTooltip(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Open instance map")
    GameTooltip:AddLine(self.instance.name, 1, 1, 1)
    GameTooltip:Show()
end

local function OpenInstanceMap(self)
    GameTooltip:Hide()
    if journal.OpenInstanceMap(self.instance) then
        journal.Open(self.instance)
    else
        ui.RenderInstances()
    end
end

local function SetInstanceRow(row, instance, saved)
    local hasMap = journal.HasInstanceMap(instance)
    if hasMap and not row.mapButton then
        local button = CreateFrame("Button", nil, row)
        button:SetSize(16, 16)
        button:SetPoint("RIGHT", -5, 0)
        button:SetNormalTexture("Interface\\Icons\\INV_Misc_Map_01")
        button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")
        button:SetScript("OnEnter", ShowInstanceMapTooltip)
        button:SetScript("OnLeave", widgets.HideTooltip)
        button:SetScript("OnClick", OpenInstanceMap)
        row.mapButton = button
    end
    if row.mapButton then
        row.mapButton.instance = instance
        if hasMap then row.mapButton:Show() else row.mapButton:Hide() end
    end
    if not row.savedLabel then
        row.savedLabel = Label(row, "GameFontHighlightSmall", "Saved")
        row.savedLabel:SetTextColor(unpack(widgets.gold))
    end
    local mapSpace = hasMap and 21 or 0
    row.savedLabel:SetPoint("RIGHT", -7 - mapSpace, 0)
    row.label:SetText(instance.name)
    row.label:SetPoint("RIGHT", (saved and -48 or -5) - mapSpace, 0)
    Highlight(row, instance == ui.selectedInstance)
    row:SetScript("OnClick", function() journal.Open(instance) end)
    if saved then
        row.savedLabel:Show()
        row:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(instance.name)
            for _, entry in ipairs(saved) do ui.AddLockoutTooltip(entry) end
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", widgets.HideTooltip)
    else
        row.savedLabel:Hide()
        row:SetScript("OnEnter", nil)
        row:SetScript("OnLeave", nil)
    end
end

-- Lockouts of the selected character by instance, and the next reset for the countdown.
local function CollectLockouts()
    local byInstance, savedModes, nextReset = {}, {}, nil
    for _, entry in ipairs(journal.Lockouts()) do
        local resetAt = entry.saved.resetAt
        if not nextReset or resetAt < nextReset then nextReset = resetAt end
        local instance = entry.instance
        if instance then
            local saved = byInstance[instance] or {}
            saved[#saved + 1] = entry
            byInstance[instance] = saved
            if entry.mode then
                savedModes[instance] = savedModes[instance] or {}
                savedModes[instance][entry.mode] = true
            end
        end
    end
    return byInstance, savedModes, nextReset
end

local function RenderSectionTabs()
    local window = ui.window
    local previous
    local sections = ui.Sections(ui.category)
    for index, button in ipairs(window.sections) do
        local name = sections[index]
        if name then
            button.section = name
            button.label:SetText(name)
            button:SetWidth(math.max(56, math.ceil(button.label:GetStringWidth()) + 26))
            button:ClearAllPoints()
            if previous then
                button:SetPoint("LEFT", previous, "RIGHT", 6, 0)
            else
                button:SetPoint("TOPLEFT", 15, -60)
            end
            Highlight(button, name == ui.section)
            button:Show()
            previous = button
        else
            button:Hide()
        end
    end
end

function ui.RenderInstances()
    local window = ui.window
    local byInstance
    byInstance, ui.savedModes, ui.nextLockoutReset = CollectLockouts()
    local entries = {}
    for _, instance in ipairs(journal.instances) do
        if journal.Category(instance) == ui.category and journal.Section(instance) == ui.section then
            entries[#entries + 1] = instance
        end
    end
    window.categorySelector.label:SetText(ui.category)
    RenderSectionTabs()
    DrawRows(window.instances, entries, 26, function(row, instance)
        SetInstanceRow(row, instance, byInstance[instance])
    end)
end

-- Stars the encounters of the selected instance that hold a favorite.
function ui.UpdateEncounterFavorites()
    local window = ui.window
    local starred = journal.FavoriteEncounters(ui.selectedInstance)
    for index, encounter in ipairs(ui.selectedInstance.encounters) do
        local row = window.encounters.rows[index]
        local marker = row.favoriteMarker
        if starred[encounter] then
            if not marker then
                marker = row:CreateTexture(nil, "ARTWORK")
                marker:SetTexture(widgets.favoriteStar)
                marker:SetSize(14, 14)
                marker:SetPoint("RIGHT", -6, 0)
                row.favoriteMarker = marker
            end
            marker:Show()
        elseif marker then
            marker:Hide()
        end
        row.label:SetPoint("RIGHT", starred[encounter] and -24 or -5, 0)
    end
end

-- A thin line with a title above an encounter that starts a new part of the list, such as the PvP
-- sets of an emblem vendor. Returns the extra space the row needs.
local function SetEncounterDivider(row, title)
    widgets.RowHeading(row, "divider", title, 5, 4)
    if title and not row.dividerLine then
        local line = row:CreateTexture(nil, "ARTWORK")
        line:SetTexture(1, .82, 0, .35)
        line:SetHeight(1)
        line:SetPoint("BOTTOMLEFT", row, "TOPLEFT", 5, 21)
        line:SetPoint("BOTTOMRIGHT", row, "TOPRIGHT", -5, 21)
        row.dividerLine = line
    end
    if row.dividerLine then
        if title then row.dividerLine:Show() else row.dividerLine:Hide() end
    end
    return title and 28 or 0
end

-- Shows an instance and one of its encounters (the first by default). automaticMode picks the
-- difficulty, such as the one of the instance the player is in.
function ui.SelectInstance(instance, encounter, automaticMode)
    local window = ui.window
    local sameInstance = instance == ui.selectedInstance
    ui.preferredMode = automaticMode or (sameInstance and ui.preferredMode) or 1
    local nextCategory, nextSection = journal.Category(instance), journal.Section(instance)
    local categoryChanged = ui.section ~= nextSection or ui.category ~= nextCategory
    ui.selectedInstance = instance
    ui.section = nextSection
    ui.category = nextCategory
    ui.RenderInstances()
    if categoryChanged then window.instances.scroll:SetVerticalScroll(0) end
    window.instanceName:SetText(instance.name)
    DrawRows(window.encounters, instance.encounters, 29, function(row, entry)
        row.label:SetText(journal.EncounterName(entry))
        row:SetScript("OnClick", function() ui.SelectEncounter(entry) end)
        -- A vendor entry that is one set, such as a crafted set, previews it on hover.
        if journal.HasOutfits(instance) then
            row:SetScript("OnEnter", function()
                ui.ShowSetPreview(journal.EncounterOutfit(instance, entry))
            end)
            row:SetScript("OnLeave", function() ui.HideSetPreview() end)
        else
            row:SetScript("OnEnter", nil)
            row:SetScript("OnLeave", nil)
        end
        return SetEncounterDivider(row, type(entry) == "table" and entry.divider)
    end)
    ui.UpdateEncounterFavorites()
    if not sameInstance then window.encounters.scroll:SetVerticalScroll(0) end
    ui.SelectEncounter(encounter or instance.encounters[1])
end

-- Opens the first instance of a category, on the same tab when the category has it, such as
-- Raids when moving between expansions.
function ui.OpenCategory(targetSection, targetCategory)
    local fallback
    for _, instance in ipairs(journal.instances) do
        if journal.Category(instance) == targetCategory then
            fallback = fallback or instance
            if journal.Section(instance) == targetSection then
                fallback = instance
                break
            end
        end
    end
    if fallback then
        journal.Open(fallback)
        ui.window.instances.scroll:SetVerticalScroll(0)
    end
end

-- Filters ------------------------------------------------------------------------------------
-- The loot list, the search panel and advanced search each have a "Usable gear only" box; they
-- share one setting. The slot filter is shared by the loot list and the search panel.

local gearFilterBorder = { .55, .50, .43 }

local function StyleGearFilter(box, hovered)
    if box.gearBackdrop then
        local border = (hovered or box:GetChecked()) and widgets.stockAccent or gearFilterBorder
        box.gearBackdrop:SetBackdropBorderColor(unpack(border))
    end
end

function ui.RefreshLootFilters()
    local window = ui.window
    GameTooltip:Hide()
    window.items.scroll:SetVerticalScroll(0)
    ui.RenderLoot()
    if window.searchPanel:IsShown() then ui.RenderSearch(window.searchBox) end
    if ui.advancedOpen then ui.RenderAdvanced() end
end

local function ToggleGearFilter(box)
    local window = ui.window
    ui.usableOnly = not not box:GetChecked()
    for _, filter in ipairs({ window.gearFilter, window.searchGearFilter, window.advancedGearFilter }) do
        filter:SetChecked(ui.usableOnly)
        StyleGearFilter(filter, filter == box)
    end
    ui.RefreshLootFilters()
end

function ui.GearFilter(parent, name, skins)
    local box = CreateFrame("CheckButton", journal.addonName .. name, parent, "UICheckButtonTemplate")
    box:SetSize(25, 25)
    if skins and skins.HandleCheckBox and box.CreateBackdrop then
        skins:HandleCheckBox(box)
        box.gearBackdrop = box.backdrop
    end
    box:SetHitRectInsets(0, -97, 0, 0)
    box:SetChecked(ui.usableOnly)
    StyleGearFilter(box)
    box:SetScript("OnClick", ToggleGearFilter)
    box:SetScript("OnEnter", function(self)
        StyleGearFilter(self, true)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText("Usable gear only")
        GameTooltip:AddLine("Shows equipment and tokens that match the selected character's class, race and faction, at any level.", 1, 1, 1, true)
        GameTooltip:Show()
    end)
    box:SetScript("OnLeave", function(self)
        StyleGearFilter(self)
        GameTooltip:Hide()
    end)
    local label = Label(box, "GameFontHighlightSmall", "Usable gear only")
    label:SetPoint("LEFT", box, "RIGHT", 2, 0)
    return box
end

function ui.SlotFilter(parent)
    return Button(parent, "All slots", 106, 23, function(self)
        local window = ui.window
        local menu = {}
        for _, option in ipairs(journal.lootSlots) do
            menu[#menu + 1] = {
                text = option.label,
                checked = ui.selectedSlot == option.slot,
                func = function()
                    ui.selectedSlot = option.slot
                    window.slotFilter.label:SetText(option.label)
                    window.searchSlotFilter.label:SetText(option.label)
                    ui.RefreshLootFilters()
                end,
            }
        end
        widgets.OpenDropdown(menu, window.slotMenu, self)
    end)
end

-- Category dropdown in the header. Vendor categories are listed once their data is loaded,
-- which opening the dropdown does.
function ui.CategorySelector(parent)
    local selector = Button(parent, ui.category, 150, ui.headerControlHeight, function(self)
        journal.LoadVendorData()
        local menu = {}
        for _, group in ipairs(ui.categoryGroups) do
            local title = { text = group.title, isTitle = true, notCheckable = true }
            for _, name in ipairs(group) do
                if #ui.Sections(name) > 0 then
                    if title then menu[#menu + 1] = title; title = nil end
                    menu[#menu + 1] = {
                        text = name,
                        checked = name == ui.category,
                        func = function() ui.OpenCategory(ui.section, name) end,
                    }
                end
            end
        end
        widgets.OpenDropdown(menu, ui.window.categoryMenu, self)
    end)
    widgets.DropdownArrow(selector)
    widgets.SetTooltip(selector, "Loot category",
        "Switch between expansions and vendor rewards such as emblems and PvP.")
    return selector
end

-- Category tabs, encounter heading, portrait, filters, the three lists and the difficulty buttons.
function ui.BuildBrowser(skins)
    local window = ui.window
    -- Dungeons and Raids for the expansions; Wrath, TBC and Classic for the vendor categories.
    window.sections = {}
    for index = 1, 3 do
        local button = Button(window, "", 68, 24, function(self) ui.OpenCategory(self.section, ui.category) end)
        button:Hide()
        window.sections[index] = button
    end

    window.instanceName = Label(window, "GameFontNormal", "")
    window.instanceName:SetPoint("TOPLEFT", 253, -66)
    window.instanceName:SetWidth(234)
    window.heading = Label(window, "GameFontNormalLarge", "")
    window.heading:SetPoint("TOPLEFT", 515, -61)
    window.portraitFrame = CreateFrame("Frame", nil, window)
    window.portraitFrame:SetSize(portraitFrameSize, portraitFrameSize)
    window.portraitFrame:SetPoint("TOPRIGHT", -10, -portraitTop)
    window.portraitFrame:SetBackdrop(widgets.thinBorderBackdrop)
    window.portraitFrame:SetBackdropColor(.06, .06, .06, .92)
    window.portraitFrame:SetBackdropBorderColor(unpack(skins and widgets.stockAccent or widgets.gold))
    window.portraitFrame:Hide()
    window.portrait = window.portraitFrame:CreateTexture(nil, "ARTWORK")
    window.portrait:SetPoint("BOTTOM", window.portraitFrame, "BOTTOM", 0, 1)
    window.status = Label(window, "GameFontHighlightSmall", "")
    window.status:SetPoint("TOPLEFT", 515, -150)
    window.status:SetWidth(315)
    window.gearFilter = ui.GearFilter(window, "GearFilter", skins)
    window.gearFilter:SetPoint("TOPLEFT", 513, -117)
    window.slotFilter = ui.SlotFilter(window)
    window.slotFilter:SetPoint("TOPLEFT", 644, -118)

    window.instances = widgets.Scroller(window, "Instances", 15, -95, 212, 370)
    window.encounters = widgets.Scroller(window, "Encounters", 253, -95, 234, 370)
    window.items = widgets.Scroller(window, "Loot", 515, -146, 317, 319, true)
end

-- The Normal/Heroic or 10/25 Normal/Heroic buttons above the loot list.
function ui.BuildModeButtons()
    local window = ui.window
    window.modes = {}
    for index = 1, 4 do
        local button = Button(window, "", 74, 23, function()
            ui.preferredMode, ui.selectedMode = index, index
            window.items.scroll:SetVerticalScroll(0)
            ui.RenderLoot()
        end)
        window.modes[index] = button
    end
end
