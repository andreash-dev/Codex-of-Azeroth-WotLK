local _, journal = ...

-- One item row, used by the loot list, search results, favorites and advanced search:
-- favorite star, icon, colored name, type line and the drop chance or price on the right.
-- Click opens a search result, shift-click links the item, ctrl-click tries it on. Hovering gear
-- also shows it, or its whole set, on the character (SetPreview.lua).
local ui, widgets = journal.ui, journal.widgets
local Label = widgets.Label

ui.lootRowHeight = 39
local nameOffset = 7
local nameLeft = 56

-- Item level for the type line: the addon's own table first, else the client's cache for gear
-- (not shirts, tabards or heirlooms).
local noItemLevelSlots = { INVTYPE_BODY = true, INVTYPE_TABARD = true }
function ui.GearItemLevel(item, cachedLevel, equipSlot, quality)
    local level = item.id > 0 and journal.ItemLevel(item.id)
    if level then return level end
    if cachedLevel and cachedLevel > 1 and equipSlot and equipSlot ~= "" and not noItemLevelSlots[equipSlot]
        and quality ~= 7 and journal.ItemProfile(item.id) == nil then
        return cachedLevel
    end
end

-- Item level color, from gray for old gear to red for the best (lowest item level of each step).
local itemLevelColors = {
    { 264, "ffff3030" }, -- red: ICC 25 heroic, Ruby Sanctum heroic
    { 251, "ffff6a1a" }, -- red-orange: ICC 10 heroic / 25, T10
    { 239, "ffff9a2e" }, -- orange: ToC 25, ICC 10, T9.5
    { 226, "ffa335ee" }, -- purple: Ulduar 25, ToC 10, T9
    { 213, "ff0070dd" }, -- blue: Naxx 25, Ulduar 10, T7.5/T8
    { 200, "ff1eff00" }, -- green: Naxx 10, heroic dungeons, T7
    { 180, "ffffffff" }, -- white: Wrath dungeons and quests
    { 0, "ff9d9d9d" },   -- gray: older gear
}
function ui.ItemLevelColor(level)
    for _, step in ipairs(itemLevelColors) do
        if level >= step[1] then return step[2] end
    end
end

-- Name, link, type line and icon. Called again on hover, when the client may have cached the item.
local function UpdateItem(row)
    local item = row.item
    local name, link, quality, itemLevel, minLevel, itemClass, itemSubclass, equipSlot, icon
    if item.id > 0 then
        name, link, quality, itemLevel, minLevel, itemClass, itemSubclass, _, equipSlot, icon = GetItemInfo(item.id)
    else
        -- Enchants have no item; link and show the recipe spell instead.
        link, icon = GetSpellLink(item.spell), GetSpellTexture(item.spell)
    end
    row.link = link
    row.label:SetText(name or item.name)
    local itemDetails = item.itemType or itemSubclass or itemClass or "Unknown type"
    itemLevel = ui.GearItemLevel(item, itemLevel, equipSlot, quality)
    if itemLevel then
        itemDetails = ("%s · |c%silvl %d|r"):format(itemDetails, ui.ItemLevelColor(itemLevel), itemLevel)
    end
    local requiredLevel = item.requiredLevel or minLevel
    if requiredLevel and requiredLevel > 0 then
        -- Red above the character's level, green near it, gray well below.
        local playerLevel = journal.CharacterLevel()
        local greenThreshold = playerLevel < 80 and playerLevel - 3 or playerLevel
        local levelColor = "ff9e9e9e"
        if requiredLevel > playerLevel then
            levelColor = "ffff6060"
        elseif requiredLevel >= greenThreshold then
            levelColor = "ff66df88"
        end
        itemDetails = ("%s · |c%sReq. %d|r"):format(itemDetails, levelColor, requiredLevel)
    end
    if item.requiredRating then
        itemDetails = ("%s · |cffff8040Rating %d|r"):format(itemDetails, item.requiredRating)
    end
    if item.source then itemDetails = ("%s · %s"):format(itemDetails, item.source) end
    row.itemType:SetText(itemDetails)
    local color = ITEM_QUALITY_COLORS[quality or item.quality or 1] or ITEM_QUALITY_COLORS[1]
    row.label:SetTextColor(color.r, color.g, color.b)
    local fallbackIcon = item.icon and ("Interface\\Icons\\" .. item.icon)
    row.icon:SetTexture(icon or (item.id > 0 and GetItemIcon(item.id)) or fallbackIcon or "Interface\\Icons\\INV_Misc_QuestionMark")
end

-- The dressing room is raised above the journal while it shows an item and put back on close.
local dressUpStrata, dressUpLevel

local function TryOn(link)
    if not link or not IsDressableItem(link) then return end

    -- The fullscreen map blocks ordinary left-panel requests in 3.3.5.
    if not DressUpFrame:IsShown() and WorldMapFrame and GetUIPanel("fullscreen") == WorldMapFrame then
        ShowUIPanel(DressUpFrame, true)
        if DressUpFrame:IsShown() then DressUpModel:SetUnit("player") end
    end
    DressUpItemLink(link)
    if not DressUpFrame:IsShown() then return end

    if not dressUpStrata then
        dressUpStrata, dressUpLevel = DressUpFrame:GetFrameStrata(), DressUpFrame:GetFrameLevel()
    end
    local window = ui.window
    DressUpFrame:SetFrameStrata(window:GetFrameStrata())
    DressUpFrame:SetFrameLevel(math.max(dressUpLevel, window:GetFrameLevel() + 1))
    DressUpFrame:Raise()
end

function ui.RestoreDressUpOnHide()
    DressUpFrame:HookScript("OnHide", function(self)
        if dressUpStrata then
            self:SetFrameStrata(dressUpStrata)
            self:SetFrameLevel(dressUpLevel)
            dressUpStrata, dressUpLevel = nil, nil
        end
    end)
end

function ui.UpdateFavoriteStar(row)
    local favorite = journal.IsFavorite(row.item.id, row.favoriteSource)
    row.favoriteButton.star:SetDesaturated(not favorite)
    row.favoriteButton.star:SetAlpha(favorite and 1 or .48)
end

-- "<item> from:" and where each exchange item drops.
local function AddCostItemSources(itemIDs, blankLineBefore)
    for _, itemID in ipairs(itemIDs or {}) do
        local sources = journal.CostItemSources(itemID)
        if #sources > 0 then
            if blankLineBefore then GameTooltip:AddLine(" ") end
            GameTooltip:AddLine((journal.costItemNames[itemID] or ("Item " .. itemID)) .. " from:", 1, 1, 1, true)
            for _, source in ipairs(sources) do GameTooltip:AddLine(source, .75, .75, .75, true) end
        end
    end
end

-- Recipes: where the recipe is learned or sold, and what its price items drop from.
local function AddRecipeLines(item)
    GameTooltip:AddLine(" ")
    if item.recipe then
        GameTooltip:AddLine("Learned from: " .. (GetItemInfo(item.recipe) or ("recipe item " .. item.recipe)), 1, 1, 1, true)
        for index, line in ipairs(item.recipeCostLines or {}) do
            GameTooltip:AddLine((index == 1 and "Recipe cost: " or "Or: ") .. line, 1, .82, 0, true)
        end
        for _, source in ipairs(journal.CostItemSources(item.recipe)) do
            GameTooltip:AddLine("Drops: " .. source, .75, .75, .75, true)
        end
    elseif item.learnedFrom then
        GameTooltip:AddLine("Learned from: " .. item.learnedFrom, 1, 1, 1, true)
    end
    AddCostItemSources(item.costItems, false)
end

-- Vendor items: every price option and where exchange items drop, or where the item comes from.
local function AddPriceLines(item)
    local costLines = item.costLines
    if item.source and not costLines then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Source: " .. item.source, 1, 1, 1, true)
    end
    if item.noVendorPrice then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("No vendor sells this on 3.3.5.", .7, .7, .7, true)
    elseif costLines then
        GameTooltip:AddLine(" ")
        for index, line in ipairs(costLines) do
            GameTooltip:AddLine((index == 1 and "Cost: " or "Or: ") .. line, 1, .82, 0, true)
        end
        AddCostItemSources(item.costItems, true)
    end
end

local function ShowItemTooltip(row)
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    local item = row.item
    if item.id > 0 then
        GameTooltip:SetHyperlink("item:" .. item.id)
    else
        GameTooltip:SetHyperlink("enchant:" .. item.spell)
    end
    UpdateItem(row)
    if item.spell then AddRecipeLines(item) end
    AddPriceLines(item)
    if row.favoriteSource then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(journal.IsFavorite(item.id, row.favoriteSource) and "Right-click: remove from Favorites"
            or "Right-click: add to Favorites", .5, .8, 1)
    end
    GameTooltip:Show()
end

-- Right-click adds the item to Favorites or removes it, the same as clicking its star.
local function ToggleRowFavorite(row)
    journal.ToggleFavorite(row.item.id, row.favoriteSource)
    ui.RefreshFavorites()
end

local function ClickItem(row, mouseButton)
    if mouseButton == "RightButton" then
        if row.item and row.favoriteSource then
            ToggleRowFavorite(row)
            -- Redraw the tooltip so its hint matches; in Favorites the row may now hold another item.
            if row:IsShown() and row.item and MouseIsOver(row) then row:GetScript("OnEnter")(row) end
        end
        return
    end
    if not row.link then UpdateItem(row) end
    if row.link and IsModifiedClick("CHATLINK") then
        if ChatEdit_InsertLink then
            ChatEdit_InsertLink(row.link)
        elseif ChatFrameEditBox and ChatFrameEditBox:IsShown() then
            ChatFrameEditBox:Insert(row.link)
        end
    elseif IsModifiedClick("DRESSUP") then
        GameTooltip:Hide()
        TryOn(row.link)
    elseif row.openResult and not IsModifiedClick("CHATLINK") then
        GameTooltip:Hide()
        row.openResult()
    end
end

local function FavoriteButton(row)
    local button = CreateFrame("Button", nil, row)
    button:SetSize(22, 26)
    button:SetPoint("LEFT", 2, 0)
    button.star = button:CreateTexture(nil, "ARTWORK")
    button.star:SetSize(15, 15)
    button.star:SetPoint("CENTER")
    button.star:SetTexture(widgets.favoriteStar)
    button:SetScript("OnClick", function() ToggleRowFavorite(row) end)
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        local favorite = journal.IsFavorite(row.item.id, row.favoriteSource)
        GameTooltip:SetText(favorite and "Remove from Favorites" or "Add to Favorites")
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", widgets.HideTooltip)
    return button
end

-- Adds the item parts to a list row the first time it shows an item.
local function BuildItemRow(row)
    row.favoriteButton = FavoriteButton(row)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(23, 23)
    row.icon:SetPoint("LEFT", 26, 0)
    row.rate = Label(row, "GameFontHighlightSmall")
    row.rate:SetJustifyH("RIGHT")
    row.rate:SetPoint("RIGHT", -8, 0)
    row.itemType = Label(row, "GameFontHighlightSmall")
    row.itemType:SetTextColor(.70, .70, .70)
    row.itemType:SetPoint("TOPLEFT", row.label, "BOTTOMLEFT", 0, 0)
    row.itemType:SetPoint("TOPRIGHT", row.label, "BOTTOMRIGHT", 0, 0)
    row:SetScript("OnEnter", function(self)
        ShowItemTooltip(self)
        ui.ShowSetPreview(ui.ItemPreview(self))
    end)
    row:SetScript("OnLeave", function()
        GameTooltip:Hide()
        ui.HideSetPreview()
    end)
    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    row:SetScript("OnClick", ClickItem)
end

-- Shows item in row. favoriteSource is the list the star saves the favorite for.
function ui.SetLootRow(row, item, favoriteSource)
    if not row.icon then BuildItemRow(row) end
    row.item = item
    row.outfit = nil  -- the set the item belongs to, set by the loot list
    row.favoriteSource = favoriteSource
    ui.UpdateFavoriteStar(row)
    local hasRange = item.dropChance and item.dropChance:find("–", 1, true)
    local rateWidth = item.costWidth or (hasRange and 105 or 54)
    row.rate:SetWidth(rateWidth)
    row.rate:SetText(item.dropChance or item.acquisition or "N/A")
    row.label:ClearAllPoints()
    row.label:SetPoint("LEFT", nameLeft, nameOffset)
    row.label:SetPoint("RIGHT", -(rateWidth + 16), nameOffset)
    UpdateItem(row)
end

-- A search, favorites or advanced result: an item row with its source between name and price.
function ui.SetSourceRow(row, entry, sourceText)
    ui.SetLootRow(row, entry.item, entry.favoriteSource)
    if not row.sourceLabel then
        row.sourceLabel = Label(row, "GameFontHighlightSmall")
        row.sourceLabel:SetTextColor(.75, .75, .75)
        row.sourceLabel:SetWidth(425)
    end
    row.sourceLabel:ClearAllPoints()
    row.sourceLabel:SetPoint("RIGHT", row.rate, "LEFT", -6, 0)
    row.label:ClearAllPoints()
    row.label:SetPoint("LEFT", nameLeft, nameOffset)
    row.label:SetPoint("RIGHT", row.sourceLabel, "LEFT", -10, nameOffset)
    row.sourceLabel:SetText(sourceText)
end
