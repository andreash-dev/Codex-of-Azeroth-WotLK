local _, journal = ...

-- Tactics view: replaces the loot list with a short strategy and the boss's abilities, drawn as
-- opaque cards inside a solid panel so the game world never shows through. Two side tabs on the
-- window's right edge switch between Loot and Tactics for bosses that have tactics data
-- (journal.tactics in CodexOfAzeroth_Loot\TacticsData.lua).
local ui, widgets = journal.ui, journal.widgets
local Label = widgets.Label

ui.tacticsOpen = false

function journal.TacticsFor(encounter)
    if not encounter or not journal.tactics then return end
    return journal.tactics[journal.EncounterID(encounter)]
end

local roleTexture = "Interface\\LFGFrame\\UI-LFG-ICON-PORTRAITROLES"

-- Ability tags. order: the order tags are drawn in after an ability's name.
-- Tag meanings follow the retail Encounter Journal's ability flags.
journal.tacticTags = {
    tank      = { order = 1, label = "Tank", texture = roleTexture, coords = { 0, 19, 22, 41 }, size = 64 },
    healer    = { order = 2, label = "Healer", texture = roleTexture, coords = { 20, 39, 1, 20 }, size = 64 },
    dps       = { order = 3, label = "Damage dealers", texture = roleTexture, coords = { 20, 39, 22, 41 }, size = 64 },
    deadly    = { order = 4, label = "Deadly", texture = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_8" },
    important = { order = 5, label = "Important", texture = "Interface\\DialogFrame\\DialogAlertIcon", coords = { 10, 54, 10, 54 }, size = 64 },
    interrupt = { order = 6, label = "Interruptible", texture = "Interface\\Icons\\Ability_Kick", coords = { 5, 59, 5, 59 }, size = 64 },
    heroic    = { order = 7, label = "Heroic only", text = "Heroic", color = "ff5a3c" },
    magic     = { order = 8, label = "Magic effect", text = "Magic", color = "3399ff" },
    curse     = { order = 9, label = "Curse effect", text = "Curse", color = "9933ff" },
    disease   = { order = 10, label = "Disease effect", text = "Disease", color = "cc8a00" },
    poison    = { order = 11, label = "Poison effect", text = "Poison", color = "00a000" },
    enrage    = { order = 12, label = "Enrage effect", text = "Enrage", color = "ff8c1a" },
}

-- Inline markup for one tag, sized for a line of small text.
function journal.TacticTagMarkup(key, size)
    local tag = journal.tacticTags[key]
    if not tag then return "" end
    size = size or 14
    if tag.texture then
        if tag.coords then
            local c = tag.coords
            return ("|T%s:%d:%d:0:0:%d:%d:%d:%d:%d:%d|t"):format(tag.texture, size, size,
                tag.size, tag.size, c[1], c[2], c[3], c[4])
        end
        return ("|T%s:%d:%d|t"):format(tag.texture, size, size)
    end
    return ("|cff%s%s|r"):format(tag.color, tag.text)
end

function journal.TacticTagsMarkup(tags)
    if not tags or #tags == 0 then return "" end
    local sorted = {}
    for _, key in ipairs(tags) do sorted[#sorted + 1] = key end
    table.sort(sorted, function(a, b)
        local ta, tb = journal.tacticTags[a], journal.tacticTags[b]
        return (ta and ta.order or 99) < (tb and tb.order or 99)
    end)
    local parts = {}
    for _, key in ipairs(sorted) do parts[#parts + 1] = journal.TacticTagMarkup(key) end
    return table.concat(parts, " ")
end

local legendTags = { "tank", "healer", "dps", "deadly", "important", "interrupt", "heroic" }
local palettes = {
    elv = { panel = { .06, .06, .06, 1 }, panelBorder = { 0, 0, 0 }, card = { .12, .12, .12, 1 },
        cardBorder = { .22, .22, .22 }, header = { .17, .17, .17, 1 } },
    plain = { panel = { .08, .06, .04, 1 }, panelBorder = { .45, .38, .25 }, card = { .15, .11, .07, 1 },
        cardBorder = { .36, .29, .18 }, header = { .23, .17, .10, 1 } },
}
local cardHeader = 26
local cardPadding = 7

local function TextHeight(text)
    return math.max(text:GetHeight() or 0, text:GetStringHeight() or 0)
end

-- Cards ----------------------------------------------------------------------------------------

local function ShowAbilityTooltip(card)
    local entry = card.entry
    if not entry then return end
    GameTooltip:SetOwner(card, "ANCHOR_LEFT")
    if entry.spell and GetSpellInfo(entry.spell) then
        GameTooltip:SetHyperlink("spell:" .. entry.spell)
    else
        GameTooltip:SetText(entry.name or "")
    end
    for _, key in ipairs(entry.tags or {}) do
        local tag = journal.tacticTags[key]
        if tag then
            GameTooltip:AddLine(journal.TacticTagMarkup(key) .. " " .. tag.label, 1, 1, 1)
        end
    end
    if entry.spell then
        GameTooltip:AddLine("Shift-click to link the spell in chat.", .6, .6, .6)
    end
    GameTooltip:Show()
end

local function LinkAbility(card)
    local spell = card.entry and card.entry.spell
    if spell and IsModifiedClick("CHATLINK") then
        local link = GetSpellLink(spell)
        if link then ChatEdit_InsertLink(link) end
    end
end

-- The list's card at index, created on first use.
local function TacticsCard(list, index)
    local card = list.cards[index]
    if card then return card end
    local colors = list.colors
    card = CreateFrame("Button", nil, list.body)
    card:SetWidth(list.width - 2)
    card:SetBackdrop(widgets.thinBorderBackdrop)
    card:SetBackdropColor(unpack(colors.card))
    card:SetBackdropBorderColor(unpack(colors.cardBorder))
    card.headerBar = card:CreateTexture(nil, "BORDER")
    card.headerBar:SetPoint("TOPLEFT", 1, -1)
    card.headerBar:SetPoint("TOPRIGHT", -1, -1)
    card.headerBar:SetHeight(cardHeader - 1)
    card.headerBar:SetTexture("Interface\\Buttons\\WHITE8X8")
    card.headerBar:SetVertexColor(unpack(colors.header))
    card.icon = card:CreateTexture(nil, "ARTWORK")
    card.icon:SetSize(18, 18)
    card.icon:SetPoint("TOPLEFT", 5, -4)
    card.icon:SetTexCoord(.08, .92, .08, .92)
    card.title = Label(card, "GameFontNormal")
    card.title:SetPoint("RIGHT", card, "RIGHT", -6, 0)
    card.text = Label(card, "GameFontHighlightSmall")
    card.text:SetJustifyV("TOP")
    card.text:SetPoint("TOPLEFT", cardPadding + 1, -(cardHeader + 5))
    card.text:SetWidth(list.width - 2 - 2 * cardPadding - 2)
    local hover = card:CreateTexture(nil, "HIGHLIGHT")
    hover:SetPoint("TOPLEFT", 1, -1)
    hover:SetPoint("BOTTOMRIGHT", -1, 1)
    hover:SetTexture("Interface\\Buttons\\WHITE8X8")
    hover:SetVertexColor(1, 1, 1, .05)
    card:SetScript("OnEnter", ShowAbilityTooltip)
    card:SetScript("OnLeave", widgets.HideTooltip)
    card:SetScript("OnClick", LinkAbility)
    list.cards[index] = card
    return card
end

-- Fills one card and returns its height. entry makes it an ability card with a tooltip.
local function SetCard(card, title, body, icon, entry)
    card.entry = entry
    if entry then card:EnableMouse(true) else card:EnableMouse(false) end
    card.title:ClearAllPoints()
    if icon then
        if not card.icon:SetTexture(icon) then
            card.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
        end
        card.icon:Show()
        card.title:SetPoint("LEFT", card.icon, "RIGHT", 6, 0)
    else
        card.icon:Hide()
        card.title:SetPoint("TOPLEFT", cardPadding + 1, -7)
    end
    card.title:SetPoint("RIGHT", card, "RIGHT", -6, 0)
    card.title:SetText(title)
    card.text:SetText(body or "")
    local height = cardHeader + 5 + TextHeight(card.text) + cardPadding + 2
    card:SetHeight(height)
    return height
end

local function SectionHeading(list, index)
    local heading = list.headings[index]
    if not heading then
        heading = Label(list.body, "GameFontNormal")
        heading:SetWidth(list.width - 4)
        list.headings[index] = heading
    end
    return heading
end

-- Overview, role notes, then the abilities under their headers.
local function RenderTactics()
    local list = ui.window.tactics
    local data = journal.TacticsFor(ui.selectedEncounter)
    for _, card in ipairs(list.cards) do card:Hide() end
    for _, heading in ipairs(list.headings) do heading:Hide() end
    if not data then return end

    local y, cards, headings = 0, 0, 0
    local function Card(...)
        cards = cards + 1
        local card = TacticsCard(list, cards)
        local height = SetCard(card, ...)
        card:ClearAllPoints()
        card:SetPoint("TOPLEFT", 0, -y)
        card:Show()
        y = y + height + 6
    end
    local function Heading(text)
        headings = headings + 1
        local heading = SectionHeading(list, headings)
        heading:SetText(text)
        heading:ClearAllPoints()
        heading:SetPoint("TOPLEFT", 3, -(y + 4))
        heading:Show()
        y = y + TextHeight(heading) + 10
    end

    Card("Overview", data.summary)
    local roles = {}
    for _, role in ipairs({ { "tank", "Tank" }, { "healer", "Healer" }, { "dps", "Damage" } }) do
        if data[role[1]] then
            roles[#roles + 1] = journal.TacticTagMarkup(role[1]) .. " |cffffd100" .. role[2] .. ":|r " .. data[role[1]]
        end
    end
    if #roles > 0 then Card("By role", table.concat(roles, "\n\n")) end

    local needsHeading = true
    for _, entry in ipairs(data.abilities or {}) do
        if entry.header then
            Heading(entry.header)
            needsHeading = false
        else
            if needsHeading then
                Heading("Abilities")
                needsHeading = false
            end
            local name, _, icon
            if entry.spell then name, _, icon = GetSpellInfo(entry.spell) end
            name = name or entry.name or ("Spell " .. tostring(entry.spell))
            icon = icon or ("Interface\\Icons\\" .. (entry.icon or "INV_Misc_QuestionMark"))
            local tags = journal.TacticTagsMarkup(entry.tags)
            Card(name .. (tags ~= "" and ("  " .. tags) or ""), entry.text, icon, entry)
        end
    end

    list.body:SetHeight(math.max(list.height, y + 4))
    list.scroll:UpdateScrollChildRect()
end

local function LegendText()
    local legend = {}
    for _, key in ipairs(legendTags) do
        legend[#legend + 1] = journal.TacticTagMarkup(key, 12) .. " " .. journal.tacticTags[key].label
    end
    return table.concat(legend, "    ")
end

-- Side tabs ------------------------------------------------------------------------------------

local function StyleSideTab(tab)
    local selected = tab.showsTactics == ui.tacticsOpen
    local color = selected and tab.selectedColor or { .35, .35, .35 }
    tab:SetBackdropBorderColor(color[1], color[2], color[3])
    tab.icon:SetDesaturated(not selected)
    tab.icon:SetAlpha(selected and 1 or .75)
end

-- Shows the side tabs when the encounter has tactics, and the tactics or the loot list.
function ui.UpdateTactics()
    local window = ui.window
    local instance = ui.selectedInstance
    local available = instance and not instance.vendor and journal.TacticsFor(ui.selectedEncounter)
    if not available then ui.tacticsOpen = false end
    for _, tab in ipairs({ window.lootTab, window.tacticsTab }) do
        if available then tab:Show() else tab:Hide() end
        StyleSideTab(tab)
    end
    for _, frame in ipairs({ window.items.scroll, window.status, window.gearFilter, window.slotFilter }) do
        if ui.tacticsOpen then frame:Hide() else frame:Show() end
    end
    if ui.tacticsOpen then
        window.tacticsPanel:Show()
        RenderTactics()
    else
        window.tacticsPanel:Hide()
    end
end

local function ShowTactics(open)
    if ui.tacticsOpen == open then return end
    ui.tacticsOpen = open
    ui.window.tactics.scroll:SetVerticalScroll(0)
    ui.UpdateTactics()
end

local function SideTab(icon, title, hint, showsTactics, skins)
    local tab = CreateFrame("Button", nil, ui.window)
    tab:SetSize(36, 36)
    tab:SetBackdrop(widgets.thinBorderBackdrop)
    tab:SetBackdropColor(.06, .06, .06, .92)
    tab.selectedColor = skins and widgets.stockAccent or widgets.gold
    tab.showsTactics = showsTactics
    tab.icon = tab:CreateTexture(nil, "ARTWORK")
    tab.icon:SetPoint("TOPLEFT", 3, -3)
    tab.icon:SetPoint("BOTTOMRIGHT", -3, 3)
    tab.icon:SetTexture(icon)
    tab.icon:SetTexCoord(.08, .92, .08, .92)
    local hover = tab:CreateTexture(nil, "HIGHLIGHT")
    hover:SetAllPoints(tab.icon)
    hover:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
    hover:SetBlendMode("ADD")
    tab:SetScript("OnClick", function() ShowTactics(showsTactics) end)
    tab:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(title)
        GameTooltip:AddLine(hint, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    tab:SetScript("OnLeave", widgets.HideTooltip)
    tab:Hide()
    return tab
end

-- Solid panel for the tactics view: scrolling cards above a fixed legend footer, plus the side tabs.
function ui.BuildTactics(skins)
    local window = ui.window
    local palette = skins and palettes.elv or palettes.plain
    local panel = CreateFrame("Frame", nil, window)
    panel:SetPoint("TOPLEFT", 510, -140)
    panel:SetSize(346, 336)
    panel:SetFrameLevel(window:GetFrameLevel() + 4)
    panel:EnableMouse(true)
    panel:SetBackdrop(widgets.thinBorderBackdrop)
    panel:SetBackdropColor(unpack(palette.panel))
    panel:SetBackdropBorderColor(unpack(palette.panelBorder))
    panel:Hide()
    window.tacticsPanel = panel
    local footer = panel:CreateTexture(nil, "BORDER")
    footer:SetPoint("BOTTOMLEFT", 1, 1)
    footer:SetPoint("BOTTOMRIGHT", -1, 1)
    footer:SetHeight(32)
    footer:SetTexture("Interface\\Buttons\\WHITE8X8")
    footer:SetVertexColor(unpack(palette.header))
    window.tacticsLegend = Label(panel, "GameFontHighlightSmall", "")
    window.tacticsLegend:SetPoint("BOTTOMLEFT", 8, 5)
    window.tacticsLegend:SetWidth(330)
    window.tacticsLegend:SetHeight(24)
    window.tacticsLegend:SetJustifyV("MIDDLE")
    window.tacticsLegend:SetTextColor(.78, .78, .78)
    window.tactics = widgets.Scroller(panel, "Tactics", 6, -6, 312, 290)
    window.tactics.cards, window.tactics.headings, window.tactics.colors = {}, {}, palette
    window.tacticsLegend:SetText(LegendText())

    window.lootTab = SideTab("Interface\\Icons\\INV_Misc_Bag_10_Blue", "Loot",
        "Items this boss drops.", false, skins)
    window.lootTab:SetPoint("TOPLEFT", window, "TOPRIGHT", -1, -150)
    window.tacticsTab = SideTab("Interface\\Icons\\INV_Misc_Book_09", "Tactics",
        "Short strategy and the boss's abilities, tagged by role. Hover an ability for the game's own spell tooltip.", true, skins)
    window.tacticsTab:SetPoint("TOPLEFT", window.lootTab, "BOTTOMLEFT", 0, -4)
end
