local _, journal = ...

-- Options in Esc > Interface > AddOns > Codex of Azeroth: a main page (window, opening tab,
-- minimap button and key binding) and two sub-pages (favorite loot alert, map and set preview).
-- Built with Blizzard's own option templates, and skinned by ElvUI when ElvUI is loaded.
-- Every change applies at once and is saved; Defaults resets the page that is shown.
--   /codex config (also /codex options, /codex settings) opens the main page.
local widgets = journal.widgets
local alert = journal.favoriteLoot
local options = {}
journal.options = options

local BINDING = "CODEXOFAZEROTH_TOGGLE"
local TITLE = journal.title
local PANEL_WIDTH = 380

-- Sounds the favorite loot alert can play. All ship with the 3.3.5 client.
options.sounds = {
    { label = "Level up", value = "Sound\\Interface\\LevelUp.wav" },
    { label = "Raid warning", value = "Sound\\Interface\\RaidWarning.wav" },
    { label = "Ready check", value = "Sound\\Interface\\ReadyCheck.wav" },
    { label = "Alarm clock", value = "Sound\\Interface\\AlarmClockWarning3.wav" },
    { label = "Map ping", value = "Sound\\Interface\\MapPing.wav" },
}

local firstTabs = {
    { label = "Last used tab", value = "last" },
    { label = "Loot", value = "loot" },
    { label = "Tactics", value = "tactics" },
}

local previewModes = {
    { label = "On hover", value = "hover" },
    { label = "On click (set names only)", value = "click" },
}

-- ElvUI's skins for the controls when ElvUI is loaded.
local Skins = widgets.ElvUISkins

----------------------------------------------------------------------------------------------------
-- Controls
----------------------------------------------------------------------------------------------------

local controlCount = 0
local function UniqueName(kind)
    controlCount = controlCount + 1
    return journal.addonName .. "Option" .. kind .. controlCount
end

local function SetTooltip(frame, title, text)
    if text then widgets.SetTooltip(frame, title, text, "ANCHOR_RIGHT") end
end

-- A page: title, a line of help, and a cursor that places controls one under the other.
local function Page(name, parentName, title, help)
    local panel = CreateFrame("Frame", journal.addonName .. name, InterfaceOptionsFramePanelContainer or UIParent)
    panel:Hide()
    panel.name = title
    panel.parent = parentName
    panel.controls = {}
    local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    heading:SetPoint("TOPLEFT", 16, -16)
    heading:SetText(parentName and (parentName .. ": " .. title) or title)
    local subtitle = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    subtitle:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -8)
    subtitle:SetWidth(PANEL_WIDTH)
    subtitle:SetJustifyH("LEFT")
    subtitle:SetText(help)
    panel.y = -64
    return panel
end

local function Place(panel, frame, height, x)
    frame:SetPoint("TOPLEFT", panel, "TOPLEFT", 16 + (x or 0), panel.y)
    panel.y = panel.y - height
end

-- A gold section title with a thin line, like Blizzard's option groups.
local function Section(panel, text)
    panel.y = panel.y - 8
    local label = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    label:SetText(text)
    Place(panel, label, 18)
    local line = panel:CreateTexture(nil, "ARTWORK")
    line:SetTexture(1, 1, 1, .18)
    line:SetHeight(1)
    line:SetPoint("LEFT", label, "RIGHT", 8, 0)
    line:SetPoint("RIGHT", panel, "LEFT", 16 + PANEL_WIDTH, 0)
    return label
end

-- get() returns the current value; set(value) stores it.
local function CheckBox(panel, label, tooltip, get, set, x)
    local name = UniqueName("Check")
    local check = CreateFrame("CheckButton", name, panel, "OptionsCheckButtonTemplate")
    check.text = _G[name .. "Text"]
    check.text:SetText(label)
    Place(panel, check, 28, x)
    local skins = Skins()
    if skins and skins.HandleCheckBox then skins:HandleCheckBox(check) end
    SetTooltip(check, label, tooltip)
    check:SetScript("OnClick", function(self)
        local on = self:GetChecked() and true or false
        PlaySound(on and "igMainMenuOptionCheckBoxOn" or "igMainMenuOptionCheckBoxOff")
        set(on)
        options.Refresh()
    end)
    check.Update = function(self) self:SetChecked(get()) end
    check.SetEnabled = function(self, enabled)
        if enabled then
            self:Enable()
            self.text:SetTextColor(1, 1, 1)
        else
            self:Disable()
            self.text:SetTextColor(.5, .5, .5)
        end
    end
    panel.controls[#panel.controls + 1] = check
    return check
end

-- format(value) gives the text above the slider.
local function Slider(panel, label, tooltip, low, high, step, format, get, set, x)
    local name = UniqueName("Slider")
    panel.y = panel.y - 14
    local slider = CreateFrame("Slider", name, panel, "OptionsSliderTemplate")
    slider:SetWidth(170)
    slider:SetMinMaxValues(low, high)
    slider:SetValueStep(step)
    slider.title = _G[name .. "Text"]
    _G[name .. "Low"]:SetText(format(low))
    _G[name .. "High"]:SetText(format(high))
    Place(panel, slider, 40, (x or 0) + 4)
    local skins = Skins()
    if skins and skins.HandleSliderFrame then skins:HandleSliderFrame(slider) end
    SetTooltip(slider, label, tooltip)
    local updating
    slider:SetScript("OnValueChanged", function(self, value)
        value = tonumber(("%.4f"):format(math.floor(value / step + .5) * step))
        self.title:SetText(label .. ": " .. format(value))
        if not updating and math.abs(value - get()) > step / 10 then set(value) end
    end)
    slider.Update = function(self)
        updating = true
        local value = get()
        self:SetValue(value)
        self.title:SetText(label .. ": " .. format(value))
        updating = false
    end
    slider.SetEnabled = function(self, enabled)
        if enabled then
            self:EnableMouse(true)
            self.title:SetTextColor(1, .82, 0)
        else
            self:EnableMouse(false)
            self.title:SetTextColor(.5, .5, .5)
        end
    end
    panel.controls[#panel.controls + 1] = slider
    return slider
end

-- A dropdown of { label, value } choices, with its label above it.
local function Dropdown(panel, label, tooltip, choices, get, set, x)
    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
    title:SetText(label)
    Place(panel, title, 14, (x or 0) + 2)
    local name = UniqueName("Dropdown")
    local dropdown = CreateFrame("Frame", name, panel, "UIDropDownMenuTemplate")
    Place(panel, dropdown, 34, (x or 0) - 16)
    UIDropDownMenu_SetWidth(dropdown, 190)
    local skins = Skins()
    if skins and skins.HandleDropDownBox then skins:HandleDropDownBox(dropdown, 210) end
    local function LabelOf(value)
        for _, choice in ipairs(choices) do
            if choice.value == value then return choice.label end
        end
        return tostring(value)
    end
    UIDropDownMenu_Initialize(dropdown, function()
        for _, choice in ipairs(choices) do
            local info = UIDropDownMenu_CreateInfo()
            info.text = choice.label
            info.value = choice.value
            info.checked = choice.value == get()
            info.func = function()
                set(choice.value)
                options.Refresh()
            end
            UIDropDownMenu_AddButton(info)
        end
    end)
    local button = _G[name .. "Button"]
    if button then SetTooltip(button, label, tooltip) end
    dropdown.title = title
    dropdown.Update = function(self) UIDropDownMenu_SetText(self, LabelOf(get())) end
    dropdown.SetEnabled = function(self, enabled)
        if enabled then
            UIDropDownMenu_EnableDropDown(self)
            self.title:SetTextColor(1, .82, 0)
        else
            UIDropDownMenu_DisableDropDown(self)
            self.title:SetTextColor(.5, .5, .5)
        end
    end
    panel.controls[#panel.controls + 1] = dropdown
    return dropdown
end

local function PushButton(parent, label, width, action, tooltip)
    local button = CreateFrame("Button", UniqueName("Button"), parent, "UIPanelButtonTemplate")
    button:SetSize(width, 22)
    button:SetText(label)
    local skins = Skins()
    if skins and skins.HandleButton then skins:HandleButton(button) end
    button:SetScript("OnClick", action)
    SetTooltip(button, label, tooltip)
    return button
end

----------------------------------------------------------------------------------------------------
-- Key binding button: click, then press a key combination. Right-click clears it.
----------------------------------------------------------------------------------------------------

local ignoredKeys = {
    LSHIFT = true, RSHIFT = true, LCTRL = true, RCTRL = true, LALT = true, RALT = true, UNKNOWN = true,
}

local function BindingText()
    local key1, key2 = GetBindingKey(BINDING)
    if not key1 then return "Not bound" end
    local text = GetBindingText and GetBindingText(key1, "KEY_") or key1
    if key2 then text = text .. ", " .. (GetBindingText and GetBindingText(key2, "KEY_") or key2) end
    return text
end

local function SaveKeyBindings()
    local set = GetCurrentBindingSet and GetCurrentBindingSet() or 1
    SaveBindings(set)
end

local function ClearBinding()
    local key1, key2 = GetBindingKey(BINDING)
    if key1 then SetBinding(key1) end
    if key2 then SetBinding(key2) end
end

local function KeyBindButton(panel)
    local button = PushButton(panel, "", 180, nil,
        "Click, then press a key or key combination. Right-click to clear. Esc cancels.")
    Place(panel, button, 30)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    local function StopWaiting(self)
        self.waiting = nil
        self:EnableKeyboard(false)
        self:SetText(BindingText())
        self:UnlockHighlight()
    end
    button:SetScript("OnClick", function(self, mouseButton)
        if InCombatLockdown and InCombatLockdown() then
            journal.Print("key bindings can't be changed in combat.")
            return
        end
        if mouseButton == "RightButton" then
            ClearBinding()
            SaveKeyBindings()
            StopWaiting(self)
            return
        end
        if self.waiting then return StopWaiting(self) end
        self.waiting = true
        self:EnableKeyboard(true)
        self:LockHighlight()
        self:SetText("Press a key...")
    end)
    button:SetScript("OnKeyDown", function(self, key)
        if not self.waiting or ignoredKeys[key] then return end
        if key == "ESCAPE" then return StopWaiting(self) end
        local combination = (IsAltKeyDown() and "ALT-" or "") .. (IsControlKeyDown() and "CTRL-" or "")
            .. (IsShiftKeyDown() and "SHIFT-" or "") .. key
        ClearBinding()
        SetBinding(combination, BINDING)
        SaveKeyBindings()
        StopWaiting(self)
    end)
    button:SetScript("OnHide", function(self) if self.waiting then StopWaiting(self) end end)
    button.Update = function(self) if not self.waiting then self:SetText(BindingText()) end end
    panel.controls[#panel.controls + 1] = button
    return button
end

----------------------------------------------------------------------------------------------------
-- Pages
----------------------------------------------------------------------------------------------------

local Setting, SetSetting = journal.Setting, journal.SetSetting
local function Getter(key) return function() return Setting(key) end end
local function Setter(key) return function(value) SetSetting(key, value) end end
local function Percent(value) return ("%d%%"):format(math.floor(value * 100 + .5)) end

local pages = {}

-- Keys each page resets with the Defaults button.
local pageKeys = {
    main = { "windowScale", "windowAlpha", "windowPosition", "firstTab", "minimapButton", "minimapAngle" },
    map = { "mapPins", "mapPinSize", "mapButton", "setPreview", "setPreviewMode" },
}

local function ResetKeys(keys)
    local settings = journal.Settings()
    for _, key in ipairs(keys) do settings[key] = nil end
    journal.ApplySettings()
    options.Refresh()
end

local function BuildMainPage()
    local version = GetAddOnMetadata and GetAddOnMetadata(journal.addonName, "Version")
    local panel = Page("OptionsMain", nil, TITLE,
        "Version " .. (version or "?") .. ". Type /codex to open the journal and /codex help for the commands.")
    pages.main = panel

    local open = PushButton(panel, "Open journal", 130, function()
        -- Closing the options brings back the game menu, so close that too.
        if InterfaceOptionsFrame then InterfaceOptionsFrame:Hide() end
        if GameMenuFrame and GameMenuFrame:IsShown() then HideUIPanel(GameMenuFrame) end
        journal.Open()
    end)
    Place(panel, open, 26)

    Section(panel, "Window")
    -- Scale and opacity side by side, so the page fits the options window.
    local rowTop = panel.y
    Slider(panel, "Scale", "Size of the journal window.", .6, 1.5, .05, Percent,
        Getter("windowScale"), Setter("windowScale"))
    local rowBottom = panel.y
    panel.y = rowTop
    Slider(panel, "Opacity", "How see-through the journal window is.", .3, 1, .05, Percent,
        Getter("windowAlpha"), Setter("windowAlpha"), 200)
    panel.y = rowBottom
    local reset = PushButton(panel, "Reset position", 130, function() journal.ResetWindowPosition() end,
        "Moves the journal window back to the middle of the screen.")
    Place(panel, reset, 28)

    Section(panel, "Encounters")
    Dropdown(panel, "Open each boss on", "Which side tab a boss opens on when it has tactics: Loot, "
        .. "Tactics, or whichever you looked at last.", firstTabs, Getter("firstTab"), Setter("firstTab"))

    Section(panel, "Minimap and key binding")
    CheckBox(panel, "Show minimap button", "Left-click opens the journal, Shift-right-click opens these options. "
        .. "Drag it to move it around the minimap.", Getter("minimapButton"), Setter("minimapButton"))
    local bindLabel = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
    bindLabel:SetText("Key to open the journal")
    Place(panel, bindLabel, 16, 2)
    KeyBindButton(panel)

    panel.default = function() ResetKeys(pageKeys.main) end
    return panel
end

local function BuildLootPage()
    local panel = Page("OptionsLoot", TITLE, "Favorite loot",
        "When an item you starred in the journal drops or is up for a roll, its row in the loot "
        .. "window glows gold.")
    pages.loot = panel
    local function Get(key) return function() return alert.Settings()[key] end end
    local function Set(key) return function(value) alert.Settings()[key] = value end end

    Section(panel, "Alert")
    panel.enabled = CheckBox(panel, "Glow on favorite loot", "Turns the whole alert on or off "
        .. "(also /codex alert on|off).", Get("enabled"), Set("enabled"))
    panel.sound = CheckBox(panel, "Play a sound", "Also /codex sound on|off.", Get("sound"), Set("sound"), 16)
    panel.soundFile = Dropdown(panel, "Sound", "Plays when you pick it.", options.sounds, Get("soundFile"),
        function(value)
            alert.Settings().soundFile = value
            PlaySoundFile(value, "Master")
        end, 16)
    panel.chat = CheckBox(panel, "Print a line in chat", "\"Favorite dropped: [item]\" in the chat window.",
        Get("chat"), Set("chat"), 16)

    local preview = PushButton(panel, "Show preview", 130, function() alert.ShowPreview() end,
        "Shows a loot window and a roll with one of your favorites, as the alert looks (also /codex test).")
    Place(panel, preview, 28)

    panel.default = function()
        local settings = alert.Settings()
        settings.enabled, settings.sound, settings.chat, settings.soundFile = nil, nil, nil, nil
        alert.Settings()
        options.Refresh()
    end
    return panel
end

local function BuildMapPage()
    local panel = Page("OptionsMap", TITLE, "Map and set preview",
        "Boss pins on the world map's instance maps, and the preview of gear on your character.")
    pages.map = panel

    Section(panel, "World map")
    panel.pins = CheckBox(panel, "Show boss pins", "A skull on the instance map for each boss; "
        .. "click it to open the boss's loot.", Getter("mapPins"), Setter("mapPins"))
    panel.pinSize = Slider(panel, "Pin size", nil, 14, 32, 1, function(value) return tostring(value) end,
        Getter("mapPinSize"), Setter("mapPinSize"), 16)
    CheckBox(panel, "Show the Codex button", "A Codex button in the corner of instance maps that opens "
        .. "the journal on that instance.", Getter("mapButton"), Setter("mapButton"))

    Section(panel, "Set preview")
    panel.preview = CheckBox(panel, "Preview gear on your character", "Shows your character wearing a set "
        .. "or an item beside the journal.", Getter("setPreview"), Setter("setPreview"))
    panel.previewMode = Dropdown(panel, "Show the preview", "On hover: when the mouse is over a set name, "
        .. "a set piece or a gear item. On click: only when you click a set name; the preview then stays "
        .. "open until you close it.", previewModes, Getter("setPreviewMode"), Setter("setPreviewMode"), 16)

    panel.default = function() ResetKeys(pageKeys.map) end
    return panel
end

-- Redraws every control from the saved settings and greys out the ones that depend on an option
-- that is off.
function options.Refresh()
    for _, panel in pairs(pages) do
        for _, control in ipairs(panel.controls) do control:Update() end
    end
    local loot, map = pages.loot, pages.map
    if loot then
        local settings = alert.Settings()
        loot.sound:SetEnabled(settings.enabled)
        loot.soundFile:SetEnabled(settings.enabled and settings.sound)
        loot.chat:SetEnabled(settings.enabled)
    end
    if map then
        map.pinSize:SetEnabled(Setting("mapPins"))
        map.previewMode:SetEnabled(Setting("setPreview"))
    end
end

local function Build()
    if pages.main or not InterfaceOptions_AddCategory then return end
    for _, build in ipairs({ BuildMainPage, BuildLootPage, BuildMapPage }) do
        local panel = build()
        panel.refresh = options.Refresh
        panel.okay = function() end
        panel.cancel = function() end
        panel:SetScript("OnShow", options.Refresh)
        InterfaceOptions_AddCategory(panel)
    end
end

-- Opens Esc > Interface > AddOns > Codex of Azeroth.
function journal.OpenOptions()
    Build()
    if not pages.main then return end
    -- The journal window sits above the options window, so close it first.
    journal.Hide()
    -- In 3.3.5 the first call can stop at the AddOns list before the page exists; the second opens it.
    InterfaceOptionsFrame_OpenToCategory(pages.main)
    InterfaceOptionsFrame_OpenToCategory(pages.main)
end

local slash = journal.slashCommands
slash.config = journal.OpenOptions
slash.options = journal.OpenOptions
slash.settings = journal.OpenOptions

-- The pages must exist before the player opens Esc > Interface, so build them at login.
local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()
    Build()
end)
