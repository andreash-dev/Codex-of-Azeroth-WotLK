local _, journal = ...

-- The search box in the header and the panel it fills, which also shows Favorites.
local ui, widgets = journal.ui, journal.widgets
local Label, Highlight, DrawRows = widgets.Label, widgets.Highlight, widgets.DrawRows

ui.favoritesOpen = false
local searchLimit = 150

-- Opens the boss or vendor list that a result comes from and scrolls to the item.
function ui.JumpToEntry(entry)
    ui.SelectInstance(entry.instance, entry.encounter, entry.modeIndex)
    local list = ui.window.items
    for index, item in ipairs(ui.visibleLoot) do
        if item.id == entry.item.id then
            local scroll = list.scroll
            local row = list.rows[index]
            local offset = row and row.rowOffset or (index - 1) * ui.lootRowHeight
            if row and row.lootGroup and row.lootGroup:IsShown() then offset = offset - 20 end
            scroll:SetVerticalScroll(math.max(0, math.min(offset, scroll:GetVerticalScrollRange())))
            break
        end
    end
end

-- Heading above the first favorite of each boss or vendor list.
local function FavoriteGroup(entry)
    if entry.unassigned then return "Older favorites" end
    local instance = entry.instance
    if instance and instance.vendor then
        return instance.expansion .. ": " .. instance.name .. " / " .. entry.encounterName
    end
    return instance and (instance.name .. " / " .. entry.encounterName)
end

local ShowLootSources

-- An old favorite whose item drops in several places: list them so the player stars one.
local function ChooseFavoriteSource(entry)
    local query = tostring(entry.item.id)
    ui.window.searchBox:SetText(query)
    local sources = journal.SearchLoot(query, searchLimit)
    ShowLootSources(sources, "Click the star beside the loot source you want to keep.")
end

-- Fills the search panel with search results or favorites.
ShowLootSources = function(results, status)
    local window = ui.window
    local favoritesOpen = ui.favoritesOpen
    Highlight(window.favoritesTab, favoritesOpen)
    if favoritesOpen then
        window.searchGearFilter:Hide()
        window.searchSlotFilter:Hide()
    else
        window.searchGearFilter:Show()
        window.searchSlotFilter:Show()
    end
    window.searchStatus:SetText(status)
    window.searchPanel:Show()
    GameTooltip:Hide()
    DrawRows(window.searchResults, results, ui.lootRowHeight, function(row, entry, index)
        -- Favorites show the difficulty (and whether it is saved) under a heading per boss.
        local saved = favoritesOpen and ui.savedModes[entry.instance]
        local modeLabel = saved and saved[entry.modeIndex] and (entry.modeLabel .. "  ·  |cffffd200Saved|r") or entry.modeLabel
        ui.SetSourceRow(row, entry, entry.unassigned and "Choose loot source" or (favoritesOpen and modeLabel or entry.source))
        if entry.unassigned then row.rate:SetText("") end
        row.openResult = function()
            ui.CloseOverlay()
            if entry.unassigned then
                ChooseFavoriteSource(entry)
            else
                ui.JumpToEntry(entry)
            end
        end

        local previous = results[index - 1]
        if favoritesOpen and (not previous or previous.instance ~= entry.instance or previous.encounter ~= entry.encounter) then
            widgets.RowHeading(row, "favoriteGroup", FavoriteGroup(entry), 4, 3)
            return 23
        end
        widgets.RowHeading(row, "favoriteGroup", nil)
    end)
end

function ui.RenderSearch(box)
    local window = ui.window
    local query = box:GetText():match("^%s*(.-)%s*$")
    if query == "" then
        box.placeholder:Show()
        if not ui.favoritesOpen then window.searchPanel:Hide() end
        return
    end
    ui.favoritesOpen = false
    ui.lockoutsOpen = false
    Highlight(window.lockoutsTab, false)
    window.lockoutPanel:Hide()
    ui.advancedOpen = false
    Highlight(window.advancedButton, false)
    window.advancedPanel:Hide()
    box.placeholder:Hide()

    local results, count = journal.SearchLoot(query, searchLimit, ui.LootFilter())
    local status
    if #query < 2 and not query:match("^%d+$") then
        status = "Type at least two letters or enter an item ID."
    elseif count == 0 then
        status = "No matching items."
    elseif count > #results then
        status = ("Showing %d of %d loot sources. Refine your search to see more."):format(#results, count)
    else
        status = ("%d %s"):format(count, count == 1 and "loot source" or "loot sources")
    end
    window.searchResults.scroll:SetVerticalScroll(0)
    ShowLootSources(results, status)
end

function ui.RenderFavorites()
    local results = journal.FavoriteLoot()
    local status = #results == 0 and "Click the star beside an item to add it to Favorites."
        or ("Favorites (%d %s)"):format(#results, #results == 1 and "loot source" or "loot sources")
    ShowLootSources(results, status)
    local scroll = ui.window.searchResults.scroll
    if scroll:GetVerticalScroll() > scroll:GetVerticalScrollRange() then
        scroll:SetVerticalScroll(scroll:GetVerticalScrollRange())
    end
end

function ui.ToggleFavorites()
    local showFavorites = not ui.favoritesOpen
    ui.CloseOverlay()
    if not showFavorites then return end
    ui.favoritesOpen = true
    ui.window.searchResults.scroll:SetVerticalScroll(0)
    ui.RenderFavorites()
end

-- The search box between the category dropdown and the Advanced button, and its panel.
function ui.BuildSearch(header, skins, categorySelector, advancedButton)
    local window = ui.window
    local box = widgets.EditBox(header, "ItemSearch", function(self)
        self:SetPoint("LEFT", categorySelector, "RIGHT", ui.headerGroupGap, 0)
        self:SetPoint("RIGHT", advancedButton, "LEFT", -ui.headerTabGap, 0)
        self:SetHeight(ui.headerControlHeight)
        self:SetTextInsets(8, 8, 0, 0)
        self:SetMaxLetters(80)
    end)
    box.placeholder = Label(box, "GameFontHighlightSmall", "Search items")
    box.placeholder:SetPoint("LEFT", 8, 0)
    box.placeholder:SetTextColor(.65, .65, .65)
    window.searchBox = box

    local panel = ui.Overlay(skins)
    window.searchPanel = panel
    window.searchStatus = Label(panel, "GameFontHighlightSmall")
    window.searchStatus:SetPoint("TOPLEFT", 10, -15)
    window.searchGearFilter = ui.GearFilter(panel, "SearchGearFilter", skins)
    window.searchGearFilter:SetPoint("TOPLEFT", 631, -8)
    window.searchSlotFilter = ui.SlotFilter(panel)
    window.searchSlotFilter:SetPoint("TOPLEFT", 515, -9)
    window.searchResults = widgets.Scroller(panel, "SearchResults", 10, -38, 806, 389)

    box:SetScript("OnTextChanged", ui.RenderSearch)
    box:SetScript("OnEscapePressed", ui.CloseOverlay)
    box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
end
