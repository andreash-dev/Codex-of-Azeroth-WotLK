local _, journal = ...

-- The Wrath arena sets can also be bought with emblems. This lists them at the end of each emblem's
-- vendor pages, below a divider. They are the same loot tables as in the PvP category; under
-- Emblems their rows show the emblem price. Kept apart from Vendors.lua, which is generated.
local emblems = {
    ["Emblem of Frost"] = { season = "Relentless", currency = "#eoffrost#" },
    ["Emblem of Triumph"] = { season = "Furious", currency = "#eoftriumph#" },
    ["Emblem of Conquest"] = { season = "Deadly", currency = "#eofconquest#" },
    ["Emblem of Valor"] = { season = "Hateful", currency = "#eofvalor#" },
    ["Emblem of Heroism"] = { season = "Savage", currency = "#eofheroism#" },
}

-- True when a page has something to buy with the emblem; relics, boots and such do not. The Deadly
-- shoulders of Hunters and Retribution Paladins are the only set pieces no vendor sells for
-- emblems. They stay in the list, with their honor price, so the set is complete.
local function SoldFor(currency, key)
    for _, row in ipairs(journal.lootTables[key] or {}) do
        if (row[4] or ""):find(currency, 1, true) then return true end
    end
    return false
end

local pvpPages = {}
for _, instance in ipairs(journal.vendorInstances) do
    if instance.expansion == "PvP" and instance.tab == "Wrath" then
        pvpPages[instance.name:match("^%a+")] = instance.encounters
    end
end

for _, instance in ipairs(journal.vendorInstances) do
    local emblem = instance.expansion == "Emblems" and emblems[instance.name]
    local divider = "PvP Sets"
    for _, page in ipairs(emblem and pvpPages[emblem.season] or {}) do
        if SoldFor(emblem.currency, page[1]) then
            table.insert(instance.encounters, {
                page[1], title = emblem.season .. ": " .. page.title, icon = page.icon, divider = divider,
            })
            divider = nil
        end
    end
end
