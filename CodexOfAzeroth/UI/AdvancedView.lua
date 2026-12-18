local _, journal = ...

-- Advanced search panel: dropdowns for category, source, slot, type and quality, a name filter,
-- a required level range, sorting and the shared "Usable gear only" box.
local ui, widgets = journal.ui, journal.widgets
local Label, Button = widgets.Label, widgets.Button

ui.advancedOpen = false
-- Filters survive closing the panel, so opening a result and coming back keeps them.
ui.advanced = {}
local advanced = ui.advanced
local resultLimit = 500

local function OptionLabel(options, value)
    for _, option in ipairs(options) do
        if not option.isTitle and option.value == value then return option.label end
    end
    return options[1].label
end

local function CategoryOptions()
    local options = { { label = "All categories" } }
    for _, group in ipairs(ui.categoryGroups) do
        options[#options + 1] = { label = group.title, isTitle = true }
        for _, name in ipairs(group) do
            if #ui.Sections(name) > 0 then options[#options + 1] = { label = name, value = name } end
        end
    end
    return options
end

local function SectionOptions()
    local options = { { label = "All sources" } }
    if advanced.category then
        for _, name in ipairs(ui.Sections(advanced.category)) do options[#options + 1] = { label = name, value = name } end
    end
    return options
end

local noTypeOptions = { { label = "Any type" } }

local dropdowns = {
    { key = "category", title = "Category", x = 10, width = 130, options = CategoryOptions },
    { key = "section", title = "Source", x = 148, width = 116, options = SectionOptions },
    { key = "slot", title = "Slot", x = 272, width = 124, options = journal.AdvancedSlotOptions() },
    -- The Type list follows the slot: armor types for Head, weapon types for Two-Hand, and so on.
    { key = "type", title = "Type", x = 404, width = 140,
        options = function() return journal.AdvancedTypeOptions(advanced.slot) or noTypeOptions end },
    { key = "quality", title = "Quality", x = 552, width = 112, options = journal.advancedQualities },
}

local function Options(dropdown)
    return type(dropdown.options) == "function" and dropdown.options() or dropdown.options
end

local function TypeChoiceExists()
    return journal.AdvancedTypeOptions(advanced.slot) ~= nil
end

local function UpdateLabels()
    for _, dropdown in ipairs(dropdowns) do
        dropdown.button.label:SetText(OptionLabel(Options(dropdown), advanced[dropdown.key]))
        local usable = dropdown.key ~= "type" or TypeChoiceExists()
        if usable then dropdown.button:Enable() else dropdown.button:Disable() end
        if dropdown.hint then dropdown.hint:EnableMouse(not usable) end
        local shade = usable and 1 or .5
        dropdown.button.label:SetTextColor(shade, shade, shade)
    end
    ui.window.advancedSort.label:SetText(OptionLabel(journal.advancedSorts, advanced.sort))
end

function ui.RenderAdvanced()
    local window = ui.window
    local results, count = journal.AdvancedSearch(advanced, resultLimit, ui.LootFilter())
    local status
    if count == 0 then
        status = "No items match these filters."
    elseif count > #results then
        status = ("Showing %d of %d results. Add filters to narrow it down."):format(#results, count)
    else
        status = ("%d %s"):format(count, count == 1 and "result" or "results")
    end
    window.advancedStatus:SetText(status)
    GameTooltip:Hide()
    widgets.DrawRows(window.advancedResults, results, ui.lootRowHeight, function(row, entry)
        ui.SetSourceRow(row, entry, entry.source)
        row.openResult = function()
            ui.CloseOverlay()
            ui.JumpToEntry(entry)
        end
    end)
end

local function Refresh()
    UpdateLabels()
    ui.window.advancedResults.scroll:SetVerticalScroll(0)
    ui.RenderAdvanced()
end

function ui.ToggleAdvanced()
    local show = not ui.advancedOpen
    ui.CloseOverlay()
    if not show then return end
    -- The category list and the search cover every category.
    journal.LoadVendorData()
    if not advanced.started then
        advanced.started = true
        advanced.category = ui.category
    end
    ui.advancedOpen = true
    widgets.Highlight(ui.window.advancedButton, true)
    ui.window.advancedPanel:Show()
    Refresh()
end

local function FilterBox(panel, name, width, numeric)
    local box = widgets.EditBox(panel, name, function(self)
        self:SetSize(width, 23)
        self:SetTextInsets(6, 6, 0, 0)
        self:SetMaxLetters(numeric and 2 or 60)
        if numeric then self:SetNumeric(true) end
    end)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    return box
end

local function FieldTitle(panel, text, x, y)
    local label = Label(panel, "GameFontNormalSmall", text)
    label:SetPoint("TOPLEFT", x, y)
    return label
end

local function PickOption(dropdown, value)
    advanced[dropdown.key] = value
    if dropdown.key == "category" then advanced.section = nil end
    -- Keep the type when it still fits the new slot, such as Plate from Head to Legs.
    if dropdown.key == "slot" and not journal.AdvancedTypeFits(value, advanced.type) then
        advanced.type = nil
    end
    Refresh()
end

-- Disabled buttons get no OnEnter, so the Type hint sits on a frame above the button.
local function TypeHint(panel, button)
    local hint = CreateFrame("Frame", nil, panel)
    hint:SetAllPoints(button)
    hint:SetFrameLevel(button:GetFrameLevel() + 2)
    widgets.SetTooltip(hint, "Type", "Cloth, leather, mail and plate for armor slots, weapon types for weapon slots. "
        .. "Back, Neck, Ring, Trinket, Shirt and Tabard have no types.")
    hint:EnableMouse(false)
    return hint
end

local function BuildDropdowns(panel)
    for _, dropdown in ipairs(dropdowns) do
        local top = -10
        FieldTitle(panel, dropdown.title, dropdown.x + 2, top)
        local button = Button(panel, "", dropdown.width, 23, function(self)
            local menu = widgets.MenuFromOptions(Options(dropdown), advanced[dropdown.key], function(value)
                PickOption(dropdown, value)
            end)
            widgets.OpenDropdown(menu, ui.window.advancedMenu, self)
        end)
        widgets.DropdownArrow(button)
        button:SetPoint("TOPLEFT", dropdown.x, top - 15)
        if dropdown.key == "type" then dropdown.hint = TypeHint(panel, button) end
        dropdown.button = button
    end
end

local function BuildNameAndLevel(panel)
    local window = ui.window
    FieldTitle(panel, "Name contains", 12, -56)
    window.advancedName = FilterBox(panel, "AdvancedName", 214, false)
    window.advancedName:SetPoint("TOPLEFT", 14, -71)
    window.advancedName:SetScript("OnTextChanged", function(self)
        local text = self:GetText():match("^%s*(.-)%s*$")
        advanced.name = text ~= "" and text or nil
        if ui.advancedOpen then ui.RenderAdvanced() end
    end)

    FieldTitle(panel, "Required level", 244, -56)
    window.advancedMinLevel = FilterBox(panel, "AdvancedMinLevel", 38, true)
    window.advancedMinLevel:SetPoint("TOPLEFT", 248, -71)
    local to = Label(panel, "GameFontHighlightSmall", "to")
    to:SetPoint("LEFT", window.advancedMinLevel, "RIGHT", 6, 0)
    window.advancedMaxLevel = FilterBox(panel, "AdvancedMaxLevel", 38, true)
    window.advancedMaxLevel:SetPoint("LEFT", to, "RIGHT", 8, 0)
    for _, field in ipairs({ { window.advancedMinLevel, "minLevel" }, { window.advancedMaxLevel, "maxLevel" } }) do
        field[1]:SetScript("OnTextChanged", function(self)
            advanced[field[2]] = tonumber(self:GetText())
            if ui.advancedOpen then ui.RenderAdvanced() end
        end)
    end
end

-- Clears every filter and goes back to the category selected in the journal.
local function ResetFilters()
    local window = ui.window
    for key in pairs(advanced) do advanced[key] = nil end
    advanced.started, advanced.category = true, ui.category
    window.advancedName:SetText("")
    window.advancedMinLevel:SetText("")
    window.advancedMaxLevel:SetText("")
    Refresh()
end

function ui.BuildAdvanced(skins)
    local window = ui.window
    local panel = ui.Overlay(skins)
    window.advancedPanel = panel
    BuildDropdowns(panel)
    BuildNameAndLevel(panel)

    FieldTitle(panel, "Sort by", 362, -56)
    window.advancedSort = Button(panel, "", 128, 23, function(self)
        local menu = widgets.MenuFromOptions(journal.advancedSorts, advanced.sort, function(value)
            advanced.sort = value
            Refresh()
        end)
        widgets.OpenDropdown(menu, window.advancedMenu, self)
    end)
    widgets.DropdownArrow(window.advancedSort)
    window.advancedSort:SetPoint("TOPLEFT", 360, -71)

    window.advancedGearFilter = ui.GearFilter(panel, "AdvancedGearFilter", skins)
    window.advancedGearFilter:SetPoint("TOPLEFT", 504, -70)

    local reset = Button(panel, "Reset", 70, 23, ResetFilters)
    reset:SetPoint("TOPLEFT", 640, -71)
    widgets.SetTooltip(reset, "Reset filters",
        "Clears every filter and goes back to the category selected in the journal.")

    window.advancedStatus = Label(panel, "GameFontHighlightSmall")
    window.advancedStatus:SetPoint("TOPLEFT", 12, -106)
    window.advancedResults = widgets.Scroller(panel, "AdvancedResults", 10, -124, 806, 303, true)
end
