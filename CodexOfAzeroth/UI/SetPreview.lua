local _, journal = ...

-- Set preview: hovering a set shows the player's own character beside the journal, undressed and
-- wearing only the pieces of that set. It works on set headings in the loot list, on set pieces,
-- on single gear items and on encounter list entries that are one set (crafted sets).
-- Clicking a set heading pins the preview: drag it to turn the character, wheel to zoom.
local ui, widgets = journal.ui, journal.widgets

local previewWidth, previewHeight = 250, 380
local turnSpeed = .6      -- radians per second while the preview turns by itself
local defaultFacing = -.35

-- Inventory types that show on the character, by the slot they take. Robes take the chest slot.
local armorSlots = {
    [1] = 1, [3] = 3, [4] = 4, [5] = 5, [20] = 5, [6] = 6, [7] = 7, [8] = 8, [9] = 9, [10] = 10,
    [16] = 16, [19] = 19,
}
-- Weapons, shields, held items and ranged weapons also show; a set can hold more than one.
local weaponTypes = {
    [13] = true, [14] = true, [15] = true, [17] = true, [21] = true, [22] = true, [23] = true,
    [25] = true, [26] = true,
}

local function IsWearable(item)
    local slot = item.inventorySlot
    return item.id and item.id > 0 and slot and (armorSlots[slot] or weaponTypes[slot]) and true or false
end

-- True when items look like one outfit: two or more armor pieces and no armor slot twice.
-- Vendor lists grouped by vendor or location repeat slots, so they do not count as sets.
function journal.IsOutfit(items)
    local taken, armorPieces = {}, 0
    for _, item in ipairs(items) do
        local slot = item.inventorySlot and armorSlots[item.inventorySlot]
        if item.id and item.id > 0 and slot then
            if taken[slot] then return false end
            taken[slot] = true
            armorPieces = armorPieces + 1
        end
    end
    return armorPieces >= 2
end

-- The outfits in a loot list: items by section heading, or the whole list when it has none.
-- Returns setOf[item] = { name = heading, items = wearable items } for items in an outfit.
function journal.OutfitsOf(items, defaultName)
    local groups, order = {}, {}
    for _, item in ipairs(items or {}) do
        local key = item.group or ""
        if not groups[key] then
            groups[key] = { name = item.group ~= "" and item.group or defaultName, all = {} }
            order[#order + 1] = key
        end
        local all = groups[key].all
        all[#all + 1] = item
    end
    local setOf = {}
    for _, key in ipairs(order) do
        local group = groups[key]
        if journal.IsOutfit(group.all) then
            local wearable = {}
            for _, item in ipairs(group.all) do
                if IsWearable(item) then wearable[#wearable + 1] = item end
            end
            local outfit = { name = group.name, items = wearable }
            for _, item in ipairs(group.all) do setOf[item] = outfit end
        end
    end
    return setOf, groups, order
end

-- Categories whose section headings name sets. Reputation and emblem lists are grouped by
-- reputation level or vendor, so their headings are not sets even when the slots differ.
local outfitCategories = { Sets = true, PvP = true, Crafting = true }
function journal.HasOutfits(instance)
    return instance and instance.vendor and outfitCategories[journal.Category(instance)] or false
end

-- The one outfit of an encounter (a crafted set), or nil. Cached, since it runs on hover.
local encounterOutfits = setmetatable({}, { __mode = "k" })
function journal.EncounterOutfit(instance, encounter)
    if type(encounter) ~= "table" or not journal.HasOutfits(instance) then return nil end
    local cached = encounterOutfits[encounter]
    if cached ~= nil then return cached or nil end
    local outfit = false
    local modes = journal.LootModes(instance, encounter)
    local mode
    for _, candidate in ipairs(modes or {}) do
        if #candidate.items > 0 then mode = candidate; break end
    end
    if mode then
        local setOf, groups, order = journal.OutfitsOf(mode.items, journal.EncounterName(encounter))
        local only = #order == 1 and groups[order[1]]
        if only and setOf[only.all[1]] then outfit = setOf[only.all[1]] end
    end
    encounterOutfits[encounter] = outfit
    return outfit or nil
end

-- The panel ---------------------------------------------------------------------------------------

local preview  -- built the first time a preview shows
local shown    -- what the preview shows: { name, items }
local pinned = false

local function ItemString(item) return "item:" .. item.id end

-- Undresses the model and puts the items on. TryOn skips items the client has not seen yet, so
-- those are remembered in missing and put on later, once the server has sent them. Only those
-- are tried again: undressing and dressing again makes the helm and weapons flicker.
local missing = {}

local function Dress()
    local model = preview.model
    if not shown then return end
    if model.Undress then model:Undress() end
    missing = {}
    for _, item in ipairs(shown.items) do
        if not GetItemInfo(item.id) then missing[#missing + 1] = item end
        model:TryOn(ItemString(item))
    end
end

local function DressMissing()
    local model, stillMissing = preview.model, {}
    for _, item in ipairs(missing) do
        if GetItemInfo(item.id) then
            model:TryOn(ItemString(item))
        else
            stillMissing[#stillMissing + 1] = item
        end
    end
    missing = stillMissing
end

local function Place()
    local window = ui.window
    preview:ClearAllPoints()
    local left = window:GetLeft()
    if left and left >= previewWidth + 8 then
        preview:SetPoint("TOPRIGHT", window, "TOPLEFT", -4, 0)
    else
        preview:SetPoint("BOTTOMLEFT", window, "BOTTOMRIGHT", 4, 0)
    end
end

local function SetPinned(value)
    pinned = value
    preview:EnableMouse(pinned)
    preview:EnableMouseWheel(pinned)
    if pinned then
        preview.closeButton:Show()
        preview.hint:SetText("Drag to turn · Wheel to zoom")
    else
        preview.closeButton:Hide()
        preview.hint:SetText("Click the set name to keep this open")
    end
end

local function Build()
    local window = ui.window
    local frame = CreateFrame("Frame", journal.addonName .. "SetPreview", window)
    frame:SetSize(previewWidth, previewHeight)
    frame:SetFrameStrata(window:GetFrameStrata())
    frame:SetFrameLevel(window:GetFrameLevel() + 20)
    frame:SetClampedToScreen(true)
    local skins = widgets.ElvUISkins()
    if skins and frame.SetTemplate then
        frame:SetTemplate("Transparent", nil, true)
        frame:SetBackdropColor(unpack(widgets.stockBackdrop))
        frame:SetBackdropBorderColor(unpack(widgets.stockBorder))
    else
        frame:SetBackdrop(widgets.dialogBackdrop)
    end
    frame:Hide()

    frame.title = widgets.Label(frame, "GameFontNormal")
    frame.title:SetPoint("TOPLEFT", 10, -9)
    frame.title:SetPoint("TOPRIGHT", -28, -9)
    frame.title:SetJustifyH("CENTER")

    frame.count = widgets.Label(frame, "GameFontHighlightSmall")
    frame.count:SetPoint("TOP", frame.title, "BOTTOM", 0, -2)
    frame.count:SetTextColor(.70, .70, .70)

    frame.hint = widgets.Label(frame, "GameFontHighlightSmall")
    frame.hint:SetPoint("BOTTOMLEFT", 8, 8)
    frame.hint:SetPoint("BOTTOMRIGHT", -8, 8)
    frame.hint:SetJustifyH("CENTER")
    frame.hint:SetTextColor(.62, .62, .62)

    local model = CreateFrame("DressUpModel", nil, frame)
    model:SetPoint("TOPLEFT", 6, -42)
    model:SetPoint("BOTTOMRIGHT", -6, 24)
    frame.model = model

    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", 2, 2)
    close:SetScript("OnClick", function() ui.HideSetPreview(true) end)
    if skins then skins:HandleCloseButton(close) end
    frame.closeButton = close

    -- Turning by itself while hovered; dragging turns it by hand once pinned.
    local facing, zoom, dragX, sinceDress = defaultFacing, 0, nil, 0
    frame.Reset = function()
        facing, zoom, dragX, sinceDress = defaultFacing, 0, nil, 0
        model:SetPosition(0, 0, 0)
        model:SetFacing(facing)
    end
    frame:SetScript("OnUpdate", function(_, elapsed)
        if dragX then
            local x = GetCursorPosition()
            facing = facing + (x - dragX) / 80
            dragX = x
        elseif not pinned then
            facing = facing + elapsed * turnSpeed
        end
        model:SetFacing(facing)
        -- Put on items whose data arrived from the server after the preview opened.
        if #missing > 0 then
            sinceDress = sinceDress + elapsed
            if sinceDress > .25 then
                sinceDress = 0
                DressMissing()
            end
        end
    end)
    frame:SetScript("OnMouseDown", function() dragX = GetCursorPosition() end)
    frame:SetScript("OnMouseUp", function() dragX = nil end)
    -- Closing the journal also drops a pinned preview.
    frame:SetScript("OnHide", function()
        dragX, shown, pinned = nil, nil, false
    end)
    frame:SetScript("OnMouseWheel", function(_, delta)
        zoom = math.max(0, math.min(2.5, zoom + delta * .3))
        model:SetPosition(zoom, 0, 0)
    end)
    return frame
end

-- Shows the outfit or single item { name, items }. pin keeps the panel open after the mouse leaves.
function ui.ShowSetPreview(outfit, pin)
    if not outfit or #outfit.items == 0 then return end
    -- Options: the preview can be off, or shown only when a set heading is clicked.
    if not journal.Setting("setPreview") then return end
    if not pin and journal.Setting("setPreviewMode") == "click" then return end
    -- A pinned preview stays until it is closed or another set heading is clicked.
    if pinned and not pin and preview:IsShown() then return end
    preview = preview or Build()
    shown = outfit
    preview.title:SetText(outfit.name or "")
    local count = #outfit.items
    preview.count:SetText(count == 1 and "" or (count .. " pieces"))
    SetPinned(pin and true or false)
    Place()
    preview:Show()
    preview.model:SetUnit("player")
    preview.Reset()
    Dress()
end

journal.OnSettingChanged(function(key)
    if (key == nil or key == "setPreview" or key == "setPreviewMode") and preview then ui.HideSetPreview(true) end
end)

-- Hides a hover preview; force also closes a pinned one.
function ui.HideSetPreview(force)
    if not preview or (pinned and not force) then return end
    preview:Hide()
end

-- What hovering an item row previews: its outfit when it is part of one, else the item alone.
function ui.ItemPreview(row)
    local item = row.item
    if row.outfit then return row.outfit end
    if item and IsWearable(item) then
        return { name = row.label and row.label:GetText() or item.name, items = { item } }
    end
end

-- A set heading in the loot list: hovering previews the set, clicking pins the preview.
local function HeadingEnter(self)
    self.heading:SetTextColor(1, 1, 1)
    ui.ShowSetPreview(self.outfit)
end

local function HeadingLeave(self)
    self.heading:SetTextColor(unpack(widgets.gold))
    ui.HideSetPreview()
end

local function HeadingClick(self)
    ui.ShowSetPreview(self.outfit, true)
end

-- Makes the heading above row hoverable for outfit, or turns that off when outfit is nil.
function ui.SetHeadingPreview(row, field, outfit)
    local heading = row[field]
    local button = row[field .. "Preview"]
    if not outfit or not heading or not heading:IsShown() then
        if button then button:Hide() end
        return
    end
    if not button then
        button = CreateFrame("Button", nil, row)
        button:SetPoint("BOTTOMLEFT", heading, "BOTTOMLEFT", 0, -2)
        button:SetPoint("TOPRIGHT", heading, "TOPRIGHT", 0, 4)
        button:SetScript("OnEnter", HeadingEnter)
        button:SetScript("OnLeave", HeadingLeave)
        button:SetScript("OnClick", HeadingClick)
        button.heading = heading
        row[field .. "Preview"] = button
    end
    button.outfit = outfit
    heading:SetTextColor(unpack(widgets.gold))
    button:Show()
end
