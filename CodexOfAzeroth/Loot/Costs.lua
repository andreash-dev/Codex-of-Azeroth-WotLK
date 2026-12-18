local _, journal = ...

-- Vendor prices use AtlasLoot's cost markers: "13200 #faction# 770 #arena# / 95 #eoffrost#".
-- Each "/" separates a price option; "#reqrating# 1800" adds an arena rating requirement and
-- "#item:40625#" pays with an item (a tier token or a Mark of Sanctification).

-- Marker = { icon, name for the tooltip }.
local currencies = {
    eoffrost = { "Interface\\Icons\\inv_misc_frostemblem_01", "Emblem of Frost" },
    eoftriumph = { "Interface\\Icons\\spell_holy_summonchampion", "Emblem of Triumph" },
    eofconquest = { "Interface\\Icons\\Spell_Holy_ChampionsGrace", "Emblem of Conquest" },
    eofvalor = { "Interface\\Icons\\Spell_Holy_ProclaimChampion_02", "Emblem of Valor" },
    eofheroism = { "Interface\\Icons\\Spell_Holy_ProclaimChampion", "Emblem of Heroism" },
    heroic = { "Interface\\Icons\\Spell_Holy_ChampionsBond", "Badge of Justice" },
    trophyofthecrusade = { "Interface\\Icons\\INV_Misc_Trophy_Argent", "Trophy of the Crusade" },
    arena = { "Interface\\PVPFrame\\PVP-ArenaPoints-Icon", "Arena Points" },
    horde = { "Interface\\PVPFrame\\PVP-Currency-Horde", "Honor Points" },
    alliance = { "Interface\\PVPFrame\\PVP-Currency-Alliance", "Honor Points" },
    wintergrasp = { "Interface\\Icons\\INV_Misc_Platnumdisks", "Stone Keeper's Shard" },
    wintergraspmark = { "Interface\\Icons\\INV_Jewelry_Ring_66", "Wintergrasp Mark of Honor" },
    venturecoin = { "Interface\\Icons\\INV_Misc_Coin_16", "Venture Coin" },
    spiritshard = { "Interface\\Icons\\INV_Jewelry_FrostwolfTrinket_04", "Spirit Shard" },
    halaabattle = { "Interface\\Icons\\INV_Misc_Rune_08", "Halaa Battle Token" },
    halaaresearch = { "Interface\\Icons\\INV_Misc_Rune_09", "Halaa Research Token" },
    gold = { "Interface\\MoneyFrame\\UI-GoldIcon", "Gold" },
    silver = { "Interface\\MoneyFrame\\UI-SilverIcon", "Silver" },
    copper = { "Interface\\MoneyFrame\\UI-CopperIcon", "Copper" },
}
-- Markers that depend on the selected character's faction: a currency key or a { icon, name } pair.
local factionCurrencies = {
    faction = { Alliance = "alliance", Horde = "horde" },
    markthrallmarhhold = {
        Alliance = { "Interface\\Icons\\INV_Misc_Token_HonorHold", "Mark of Honor Hold" },
        Horde = { "Interface\\Icons\\INV_Misc_Token_Thrallmar", "Mark of Thrallmar" },
    },
}
local emblemTokens = {
    eoffrost = true, eoftriumph = true, eofconquest = true, eofvalor = true, eofheroism = true,
    heroic = true, trophyofthecrusade = true,
}

local function Currency(token)
    local itemID = tonumber(token:match("^item:(%d+)$"))
    if itemID then
        -- Exchanges such as a tier piece plus Mark of Sanctification for the Sanctified version.
        local names = journal.costItemNames
        local icon = GetItemIcon and GetItemIcon(itemID) or "Interface\\Icons\\INV_Misc_QuestionMark"
        return { icon, names and names[itemID] or GetItemInfo(itemID) or ("Item " .. itemID) }
    end
    local byFaction = factionCurrencies[token]
    if byFaction then
        local currency = byFaction[journal.SelectedCharacter().faction] or byFaction.Alliance
        return type(currency) == "string" and currencies[currency] or currency
    end
    return currencies[token]
end

local function ShortAmount(amount)
    local value = tonumber(amount)
    if value and value >= 10000 then return (("%.1fk"):format(value / 1000):gsub("%.0k$", "k")) end
    return amount
end

-- Reads one price option. Returns nil when it has no known currency, else
-- { label = amounts with icons, count, emblem, rating, pvp, line = tooltip text }.
-- Item currencies are added to costItems once.
local function ParseOption(option, costItems, seenItems)
    local icons, words, rating, emblem = {}, {}, nil, false
    option = option:gsub("#reqrating#%s*(%d+)", function(value) rating = value; return "" end)
    for amount, token in option:gmatch("([%d,%.]+)%s*#([%w:]+)#") do
        local currency = Currency(token)
        local itemID = tonumber(token:match("^item:(%d+)$"))
        if itemID and not seenItems[itemID] then
            seenItems[itemID] = true
            costItems[#costItems + 1] = itemID
        end
        if currency then
            icons[#icons + 1] = ("%s|T%s:14:14:1:0|t"):format(ShortAmount(amount), currency[1])
            words[#words + 1] = amount .. " " .. currency[2]
            emblem = emblem or emblemTokens[token] == true
        end
    end
    if #icons == 0 then return end
    local line = table.concat(words, " + ")
    if rating then line = line .. " (requires " .. rating .. " arena rating)" end
    return {
        label = table.concat(icons, " "), count = #icons, emblem = emblem, rating = tonumber(rating),
        pvp = option:find("#faction#", 1, true) or option:find("#arena#", 1, true), line = line,
    }
end

-- Turns a cost text into what the loot row shows. Returns the label with icons, the tooltip lines
-- (shown option first), the label width, the required rating and the item currencies.
-- Items sold for either honor or emblems show the emblem price when preferEmblems is set.
function journal.FormatCost(text, preferEmblems)
    if not text or text == "" then return end
    local options, costItems, seenItems = {}, {}, {}
    for option in (text .. " / "):gmatch("(.-)%s*/%s*") do
        options[#options + 1] = ParseOption(option, costItems, seenItems)
    end
    local shown = options[1]
    if not shown then return end
    -- Under Emblems show the emblem price. Elsewhere older PvP seasons are also sold without a
    -- rating requirement, so show that price first and leave the rest to the tooltip.
    local function Score(option)
        if preferEmblems then return option.emblem and 2 or 0 end
        return (option.rating and 0 or 2) + (option.pvp and 1 or 0)
    end
    for _, option in ipairs(options) do
        if Score(option) > Score(shown) then shown = option end
    end
    local lines = { shown.line }
    for _, option in ipairs(options) do
        if option ~= shown then lines[#lines + 1] = option.line end
    end
    local width = shown.count > 2 and 120 or shown.count > 1 and 92 or 62
    return shown.label, lines, width, shown.rating, #costItems > 0 and costItems or nil
end
