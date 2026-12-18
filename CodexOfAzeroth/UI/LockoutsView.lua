local _, journal = ...

-- Lockouts panel: the selected character's saved raids and dungeons with live countdowns.
local ui, widgets = journal.ui, journal.widgets
local Label = widgets.Label

ui.lockoutsOpen = false
ui.nextLockoutReset = nil -- earliest reset of the selected character, set by RenderInstances

-- Difficulty, time left and reset time of one lockout, for list and instance tooltips.
function ui.AddLockoutTooltip(entry)
    local saved = entry.saved
    local mode = entry.label .. (saved.extended and " (Extended)" or "")
    GameTooltip:AddDoubleLine(mode, journal.LockoutTime(saved.resetAt), 1, 1, 1, 1, .82, 0)
    GameTooltip:AddLine("Resets " .. date("%x %H:%M", saved.resetAt), .72, .72, .72)
end

local function UpdateCountdown(row)
    row.countdown:SetText(journal.LockoutTime(row.lockout.saved.resetAt))
end

local function BuildLockoutRow(row)
    row.difficulty = Label(row, "GameFontHighlightSmall")
    row.difficulty:SetPoint("LEFT", 384, 0)
    row.difficulty:SetWidth(150)
    row.progress = Label(row, "GameFontHighlightSmall")
    row.progress:SetPoint("LEFT", 550, 0)
    row.countdown = Label(row, "GameFontHighlightSmall")
    row.countdown:SetPoint("RIGHT", -9, 0)
    row.countdown:SetTextColor(unpack(widgets.gold))
    row.group = Label(row, "GameFontNormal")
    row.group:SetPoint("BOTTOMLEFT", row, "TOPLEFT", 8, 4)
end

local function EmptyText(entries, updatedAt, character)
    if #entries > 0 then return "" end
    if updatedAt then return "No active lockouts." end
    if character == journal.CurrentCharacter() then return "Waiting for lockout data." end
    return "Log in on this character to record lockouts."
end

function ui.RenderLockouts()
    local window = ui.window
    local entries, updatedAt = journal.Lockouts()
    local character = journal.SelectedCharacter()
    local raidCount = 0
    for _, entry in ipairs(entries) do
        if entry.saved.raid then raidCount = raidCount + 1 end
    end
    local status = ("%s  ·  %d raids  ·  %d dungeons"):format(character.name, raidCount, #entries - raidCount)
    window.lockoutStatus:SetText(status)
    window.lockoutEmpty:SetText(EmptyText(entries, updatedAt, character))
    widgets.DrawRows(window.lockouts, entries, 29, function(row, entry, index)
        if not row.difficulty then BuildLockoutRow(row) end
        row.lockout = entry
        local saved = entry.saved
        row.label:SetPoint("RIGHT", row, "LEFT", 369, 0)
        row.label:SetText(saved.name)
        row.difficulty:SetText(entry.label .. (saved.extended and "  ·  Extended" or ""))
        row.progress:SetText(saved.total and saved.total > 0 and saved.defeated
            and ("%d / %d"):format(saved.defeated, saved.total) or "—")
        UpdateCountdown(row)
        row:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(saved.name)
            ui.AddLockoutTooltip(entry)
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", widgets.HideTooltip)
        row:SetScript("OnClick", entry.instance and function()
            ui.CloseOverlay()
            ui.SelectInstance(entry.instance, nil, entry.mode)
        end or nil)
        local previous = entries[index - 1]
        if not previous or previous.saved.raid ~= saved.raid then
            row.group:SetText(saved.raid and "Raids" or "Dungeons")
            row.group:Show()
            return 20
        end
        row.group:Hide()
    end)
end

function ui.ToggleLockouts()
    local window = ui.window
    local show = not ui.lockoutsOpen
    ui.CloseOverlay()
    if not show then return end
    ui.lockoutsOpen = true
    widgets.Highlight(window.lockoutsTab, true)
    window.lockouts.scroll:SetVerticalScroll(0)
    ui.RenderLockouts()
    window.lockoutPanel:Show()
    journal.RequestLockouts()
end

-- Called by Loot\Lockouts.lua when new lockout data arrives, and when a lockout expires.
function journal.OnLockoutsChanged()
    local window = ui.window
    if not window or not window:IsShown() or not ui.selectedInstance then return end
    ui.RenderInstances()
    if ui.lockoutsOpen then ui.RenderLockouts() end
    if ui.favoritesOpen then ui.RenderFavorites() end
end

-- Once a second: refresh when a lockout expires, and tick the countdowns while the panel is open.
local function StartCountdown()
    local window = ui.window
    local elapsed = 0
    window:SetScript("OnUpdate", function(_, delta)
        if not ui.nextLockoutReset then return end
        elapsed = elapsed + delta
        if elapsed < 1 then return end
        elapsed = 0
        if time() >= ui.nextLockoutReset then
            journal.OnLockoutsChanged()
        elseif ui.lockoutsOpen then
            for _, row in ipairs(window.lockouts.rows) do
                if row:IsShown() then UpdateCountdown(row) end
            end
        end
    end)
end

function ui.BuildLockouts(skins)
    local window = ui.window
    local panel = ui.Overlay(skins)
    window.lockoutPanel = panel
    window.lockoutStatus = Label(panel, "GameFontNormal", "")
    window.lockoutStatus:SetPoint("TOPLEFT", 18, -16)
    window.lockoutEmpty = Label(panel, "GameFontHighlightSmall", "")
    window.lockoutEmpty:SetPoint("TOPLEFT", 18, -77)
    for _, column in ipairs({
        { "Instance", 18 }, { "Difficulty", 394 }, { "Bosses", 560 }, { "Resets in", 758 },
    }) do
        local label = Label(panel, "GameFontHighlightSmall", column[1])
        label:SetPoint("TOPLEFT", column[2], -42)
        label:SetTextColor(.70, .70, .70)
    end
    window.lockouts = widgets.Scroller(panel, "Lockouts", 10, -60, 806, 368)
    StartCountdown()
end
