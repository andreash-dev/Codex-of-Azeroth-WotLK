local _, journal = ...

-- Building blocks of the journal window: labels, buttons, scrolling lists and dropdowns, drawn
-- with ElvUI's skins when ElvUI is loaded and with Blizzard's look otherwise.
local widgets = {}
journal.widgets = widgets

widgets.dialogBackdrop = {
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 32, edgeSize = 24,
    insets = { left = 6, right = 6, top = 6, bottom = 6 },
}
widgets.rowBackdrop = { bgFile = "Interface\\Buttons\\WHITE8X8" }
widgets.thinBorderBackdrop = {
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\Buttons\\WHITE8X8",
    edgeSize = 1,
}
widgets.gold = { 1, .82, 0 }
-- Stock colors from ElvUI's general profile defaults.
widgets.stockAccent = { .99, .48, .17 }
widgets.stockBorder = { 0, 0, 0 }
widgets.stockBackdrop = { .10, .10, .10, 1 }
widgets.stockFade = { .06, .06, .06, .8 }
widgets.favoriteStar = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1"

local gold, stockAccent, stockBorder, stockBackdrop = widgets.gold, widgets.stockAccent, widgets.stockBorder, widgets.stockBackdrop

-- ElvUI's Skins module and media, or nil without ElvUI or with its Blizzard skins turned off.
function widgets.ElvUISkins()
    local engine = type(ElvUI) == "table" and ElvUI[1]
    if not engine or not engine.GetModule or not engine.media then return end
    local settings = engine.private and engine.private.skins
    if settings and settings.blizzard and settings.blizzard.enable == false then return end
    local skins = engine:GetModule("Skins", true)
    if skins and skins.HandleButton and skins.HandleCloseButton and skins.HandleScrollBar then
        return skins, engine.media, engine.Media
    end
end
local ElvUISkins = widgets.ElvUISkins

-- Skins a button like ElvUI's own. Returns true when ElvUI did the skinning.
function journal.SkinControl(button)
    local skins = ElvUISkins()
    if not skins or not button.SetTemplate then return end

    skins:HandleButton(button)
    button:SetBackdropColor(unpack(stockBackdrop))
    button:SetBackdropBorderColor(unpack(stockBorder))
    button:HookScript("OnEnter", function(self) self:SetBackdropBorderColor(unpack(stockAccent)) end)
    button:HookScript("OnLeave", function(self) self:SetBackdropBorderColor(unpack(stockBorder)) end)
    return true
end

function widgets.HideTooltip()
    GameTooltip:Hide()
end

-- A title and an optional wrapped line of help, shown on hover.
function widgets.SetTooltip(frame, title, text, anchor)
    frame:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, anchor or "ANCHOR_TOP")
        GameTooltip:SetText(title)
        if text then GameTooltip:AddLine(text, 1, 1, 1, true) end
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", widgets.HideTooltip)
end

function widgets.Label(parent, font, value)
    local label = parent:CreateFontString(nil, "OVERLAY", font)
    label:SetJustifyH("LEFT")
    label:SetText(value or "")
    local _, media = ElvUISkins()
    if media and media.normFont then
        local _, size, flags = label:GetFont()
        if size then label:SetFont(media.normFont, size, flags) end
    end
    return label
end
local Label = widgets.Label

-- A push button, or with listRow a flat row of a scrolling list.
function widgets.Button(parent, label, width, height, action, listRow)
    local template = not listRow and "UIPanelButtonTemplate" or nil
    local button = CreateFrame("Button", nil, parent, template)
    button:SetSize(width, height)
    if journal.SkinControl(button) then
        button.selectionColor = stockAccent
        if listRow then
            local skins = ElvUISkins()
            local hover = button:CreateTexture(nil, "HIGHLIGHT")
            if skins.HandleButtonHighlight then
                skins:HandleButtonHighlight(hover, stockAccent[1], stockAccent[2], stockAccent[3], .20)
            else
                hover:SetAllPoints(button)
                hover:SetTexture("Interface\\Buttons\\WHITE8X8")
                hover:SetVertexColor(stockAccent[1], stockAccent[2], stockAccent[3], .20)
            end
            button:SetHighlightTexture(hover, "BLEND")
        end
    else
        if listRow then
            button:SetBackdrop(widgets.rowBackdrop)
            button:SetBackdropColor(.16, .12, .07, .75)
            button:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        end
        button.selectionColor = gold
        button.useNativeSelection = true
    end

    button.label = Label(button, "GameFontHighlightSmall", label)
    if listRow then
        button.label:SetPoint("LEFT", 9, 0)
        button.label:SetPoint("RIGHT", -5, 0)
    else
        button.label:SetPoint("LEFT", 4, 0)
        button.label:SetPoint("RIGHT", -4, 0)
        button.label:SetJustifyH("CENTER")
    end
    button:SetScript("OnClick", action)
    return button
end

-- Marks a button or list row as the selected one.
function widgets.Highlight(button, selected)
    if selected then
        if button.useNativeSelection then button:LockHighlight() end
        button.label:SetTextColor(unpack(button.selectionColor, 1, 3))
    else
        if button.useNativeSelection then button:UnlockHighlight() end
        button.label:SetTextColor(1, 1, 1)
    end
end

-- A scrolling list: { scroll, body, rows, width, height }. name must be unique.
-- A virtual list (for long lists such as search results) only has frames for the rows in view
-- and refills them while scrolling; thousands of hidden rows made scrolling and moving the
-- window slow. Its rows can show any entry, so find a row by row.entryIndex, not by position.
function widgets.Scroller(parent, name, x, y, width, height, virtual)
    local scroll = CreateFrame("ScrollFrame", journal.addonName .. name, parent, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", x, y)
    scroll:SetSize(width, height)
    local skins = ElvUISkins()
    local scrollbar = _G[scroll:GetName() .. "ScrollBar"]
    if skins and scrollbar and scrollbar.CreateBackdrop then skins:HandleScrollBar(scrollbar) end
    local body = CreateFrame("Frame", nil, scroll)
    body:SetSize(width, height)
    scroll:SetScrollChild(body)
    local list = { scroll = scroll, body = body, rows = {}, width = width, height = height, virtual = virtual }
    if virtual then
        scroll:HookScript("OnVerticalScroll", function() widgets.LayoutVisibleRows(list) end)
    end
    return list
end

local function NewRow(list, height)
    local row = widgets.Button(list.body, "", list.width, height - 3, nil, true)
    list.rows[#list.rows + 1] = row
    return row
end

local function PlaceRow(row, offset)
    if row.rowOffset ~= offset then
        row:SetPoint("TOPLEFT", 0, -offset)
        row.rowOffset = offset
    end
end

-- The row under the mouse got another entry: show the tooltip and preview of the new one.
local function Rehover(frame)
    local leave, enter = frame:GetScript("OnLeave"), frame:GetScript("OnEnter")
    if leave then leave(frame) end
    if enter then enter(frame) end
end

-- Fills the rows of a virtual list that are in view, reusing rows that left the view. redraw is
-- set when the whole list was drawn anew, which (like before) leaves the tooltip hidden.
function widgets.LayoutVisibleRows(list, redraw)
    local entries, offsets, starts = list.entries, list.offsets, list.starts
    if not entries then return end
    local count, height = #entries, list.rowHeight
    -- Before Blizzard's scroll bar catches up with a shorter list, the old position can lie past
    -- its end.
    local top = math.min(list.scroll:GetVerticalScroll() or 0, math.max(0, list.totalHeight - list.height))
    local bottom = top + list.height
    -- First entry whose row reaches below the top edge, found by halving.
    local low, high = 1, count + 1
    while low < high do
        local middle = math.floor((low + high) / 2)
        if offsets[middle] + height > top then high = middle else low = middle + 1 end
    end
    local first, last = low, low - 1
    -- A row is in view while it, or the heading above it, starts above the bottom edge.
    while last < count and starts[last + 1] < bottom do last = last + 1 end

    local free, byIndex = {}, {}
    for _, row in ipairs(list.rows) do
        local index = row.entryIndex
        if index and index >= first and index <= last then
            byIndex[index] = row
        else
            row.entryIndex = nil
            free[#free + 1] = row
        end
    end
    local focus = not redraw and GetMouseFocus and GetMouseFocus()
    local rehover
    for index = first, last do
        if not byIndex[index] then
            local row = table.remove(free, 1) or NewRow(list, height)
            row.entryIndex = index
            list.setup(row, entries[index], index)
            PlaceRow(row, offsets[index])
            row:Show()
            if focus and (focus == row or focus:GetParent() == row) then rehover = focus end
        end
    end
    for _, row in ipairs(free) do row:Hide() end
    if rehover then Rehover(rehover) end
end

-- Scrolls a virtual list so that entry index (and its heading) is at the top.
function widgets.ScrollToEntry(list, index)
    local scroll = list.scroll
    local offset = list.starts and list.starts[index] or (index - 1) * (list.rowHeight or 0)
    scroll:SetVerticalScroll(math.max(0, math.min(offset, scroll:GetVerticalScrollRange())))
end

-- A virtual list lays out every entry up front (gap(entry, index) gives the space for a heading
-- above it) and builds rows only for the entries in view.
local function DrawVirtualRows(list, entries, height, setup, gap)
    local offsets, starts = {}, {}
    local offset = 0
    for index, entry in ipairs(entries) do
        starts[index] = offset
        offset = offset + (gap and gap(entry, index) or 0)
        offsets[index] = offset
        offset = offset + height
    end
    list.entries, list.offsets, list.starts = entries, offsets, starts
    list.rowHeight, list.setup, list.totalHeight = height, setup, offset
    list.body:SetHeight(math.max(list.height, offset))
    list.scroll:UpdateScrollChildRect()
    -- The entries changed, so every row gets filled again.
    for _, row in ipairs(list.rows) do row.entryIndex = nil end
    widgets.LayoutVisibleRows(list, true)
end

-- Shows one row per entry, reusing rows. setup(row, entry, index) fills a row and may return
-- extra space to leave above it, for a group heading. Virtual lists take that space from
-- gap(entry, index) instead, since they lay out rows before filling them.
function widgets.DrawRows(list, entries, height, setup, gap)
    if list.virtual then return DrawVirtualRows(list, entries, height, setup, gap) end
    local offset = 0
    for index, entry in ipairs(entries) do
        local row = list.rows[index]
        if not row then row = NewRow(list, height) end
        offset = offset + (setup(row, entry, index) or 0)
        PlaceRow(row, offset)
        offset = offset + height
        row:Show()
    end
    for index = #entries + 1, #list.rows do list.rows[index]:Hide() end
    list.body:SetHeight(math.max(list.height, offset))
    list.scroll:UpdateScrollChildRect()
end

-- A group heading drawn above a row, shown or hidden. Returns the space it needs, or nil.
function widgets.RowHeading(row, field, text, x, y)
    if not text then
        if row[field] then row[field]:Hide() end
        return
    end
    local heading = row[field]
    if not heading then
        heading = Label(row, "GameFontNormal")
        heading:SetPoint("BOTTOMLEFT", row, "TOPLEFT", x, y)
        heading:SetPoint("BOTTOMRIGHT", row, "TOPRIGHT", -x, y)
        row[field] = heading
    end
    heading:SetText(text)
    heading:Show()
end

-- Blizzard's dropdown list is shared by every addon, so the changes the journal makes to it (top
-- strata, solid background) last only while one of its menus is open.
local dropdownWatch, listStrata, listColor
local openMenu, closedMenu, closedAt  -- the journal menu that is open, and the one that last closed
local function RestoreDropdownList()
    if openMenu then
        closedMenu, closedAt = openMenu, GetTime()
        openMenu = nil
    end
    if dropdownWatch then dropdownWatch:Hide() end
    if listStrata then
        DropDownList1:SetFrameStrata(listStrata)
        listStrata = nil
    end
    local backdrop = _G.DropDownList1MenuBackdrop
    if listColor and backdrop then backdrop:SetBackdropColor(unpack(listColor)) end
    listColor = nil
end

-- Closes the menu as soon as a mouse button goes down outside it. Without this the list stays
-- open behind the journal until Blizzard's timer hides it a few seconds later.
local function WatchOutsideClicks(anchor)
    if not IsMouseButtonDown or not MouseIsOver then return end
    if not dropdownWatch then
        dropdownWatch = CreateFrame("Frame")
        dropdownWatch:SetScript("OnUpdate", function(self)
            if not DropDownList1:IsShown() then return RestoreDropdownList() end
            local down = IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton")
            if down and not MouseIsOver(DropDownList1) then
                CloseDropDownMenus()
                RestoreDropdownList()
            end
        end)
        DropDownList1:HookScript("OnHide", RestoreDropdownList)
    end
    dropdownWatch.anchor = anchor
    dropdownWatch:Show()
end

function widgets.OpenDropdown(menu, frame, anchor)
    -- Clicking the dropdown button again closes the menu. The press may already have closed it
    -- (as a click outside the list, or by Blizzard or ElvUI) just before this click arrives.
    if UIDROPDOWNMENU_OPEN_MENU == frame and DropDownList1:IsShown() then
        CloseDropDownMenus()
        return
    end
    if closedMenu == frame and closedAt and GetTime() - closedAt < .5 then
        closedMenu = nil
        return
    end
    EasyMenu(menu, frame, anchor, 0, 0, "MENU")
    if UIDROPDOWNMENU_OPEN_MENU ~= frame or not DropDownList1:IsShown() then return end
    openMenu = frame
    -- Above the journal window and everything in it (the window sits in FULLSCREEN_DIALOG).
    if not listStrata then listStrata = DropDownList1:GetFrameStrata() end
    DropDownList1:SetFrameStrata("TOOLTIP")
    DropDownList1:Raise()
    -- Blizzard's menu background is see-through; make it solid so rows behind don't show.
    local backdrop = _G.DropDownList1MenuBackdrop
    if backdrop and backdrop.GetBackdropColor and not ElvUISkins() then
        if not listColor then listColor = { backdrop:GetBackdropColor() } end
        backdrop:SetBackdropColor(.06, .06, .08, 1)
    end
    WatchOutsideClicks(anchor)
end

-- Dropdown menu entries from { label, value, isTitle } options; pick(value) runs on a click.
function widgets.MenuFromOptions(options, current, pick)
    local menu = {}
    for _, option in ipairs(options) do
        if option.isTitle then
            menu[#menu + 1] = { text = option.label, isTitle = true, notCheckable = true }
        else
            menu[#menu + 1] = {
                text = option.label,
                checked = option.value == current,
                func = function() pick(option.value) end,
            }
        end
    end
    return menu
end

-- Turns a button into a dropdown selector: label on the left, arrow on the right.
function widgets.DropdownArrow(button)
    button.label:ClearAllPoints()
    button.label:SetPoint("LEFT", 10, 0)
    button.label:SetPoint("RIGHT", -24, 0)
    button.label:SetJustifyH("LEFT")
    -- OVERLAY keeps the arrow above the button's own artwork.
    local arrow = button:CreateTexture(nil, "OVERLAY")
    local skins, _, media = ElvUISkins()
    local elvArrow = media and media.Textures and media.Textures.ArrowUp
    if elvArrow and not button.useNativeSelection then
        arrow:SetPoint("RIGHT", -7, 0)
        arrow:SetSize(16, 16)
        arrow:SetTexture(elvArrow)
        arrow:SetRotation(skins.ArrowRotation and skins.ArrowRotation.down or math.pi)
        arrow:SetVertexColor(1, .8, 0)
    else
        -- Blizzard's look: the gold arrow Blizzard's menus use for submenus, turned to point down.
        arrow:SetPoint("RIGHT", -8, -1)
        arrow:SetSize(14, 14)
        arrow:SetTexture("Interface\\ChatFrame\\ChatFrameExpandArrow")
        arrow:SetTexCoord(0, 1, 1, 1, 0, 0, 1, 0)
        arrow:SetVertexColor(1, .82, 0)
    end
end

-- An edit box, skinned by ElvUI when it is loaded. setup(box) sets size, insets and limits
-- before the skin is applied.
function widgets.EditBox(parent, name, setup)
    local box = CreateFrame("EditBox", journal.addonName .. name, parent, "InputBoxTemplate")
    setup(box)
    box:SetAutoFocus(false)
    local skins = ElvUISkins()
    if skins and skins.HandleEditBox and box.CreateBackdrop then
        skins:HandleEditBox(box)
        if box.backdrop then box.backdrop:SetAllPoints(box) end
    end
    return box
end
