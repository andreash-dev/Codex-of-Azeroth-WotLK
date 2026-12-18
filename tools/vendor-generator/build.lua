-- Turns AtlasLoot menus into journal vendor instances. Usage: lua build.lua <AddOnsDir> <mode: summary|lua>
dofile("/root/gen/load.lua")
local D = AtlasLoot_Data
local structure = dofile("/root/gen/structure.lua")
local mode = arg[2] or "summary"
local skipInEmblemMenus = { LEVEL80PVPSETS = true }

local function plain(text)
    text = AtlasLoot_FixText(text or "")
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("^%s+", ""):gsub("%s+$", "")
    return text
end
local function isMenu(t) for _, r in ipairs(t) do if type(r[2]) == "string" and D[r[2]] then return true end end return false end
local function sortedRows(t)
    local rows = {}
    for i, r in ipairs(t) do rows[#rows + 1] = { i = i, r = r } end
    table.sort(rows, function(a, b) if a.r[1] ~= b.r[1] then return a.r[1] < b.r[1] end return a.i < b.i end)
    local out = {} for _, x in ipairs(rows) do out[#out + 1] = x.r end
    return out
end
local function factionKey(key)
    local base = key:match("^(.*)_A$")
    if base and D[base .. "_H"] then return base end
end
local function chain(key, stops)
    local pages, seen = {}, {}
    while key and D[key] and not seen[key] do
        seen[key] = true
        pages[#pages + 1] = key
        key = D[key].Next
        if key and stops[key] then break end
    end
    return pages
end
local function menuTitle(row, groupName)
    local title, sub = plain(row[4]), plain(row[5])
    if sub ~= "" and sub ~= "Level 80" and sub ~= "Level 70" and sub ~= "Level 60" and sub ~= "10/25 Man" and sub ~= groupName then
        title = title .. " - " .. sub
    end
    return title
end

local used = {}
local instances = {}
local function makeEncounter(title, key, icon, stops)
    local base = factionKey(key)
    local e = { title = title, icon = icon }
    if base then
        e.alliance = chain(key, stops)
        e.horde = chain(base .. "_H", stops)
        e.id = base
    else
        e.pages = chain(key, stops)
        e.id = key
    end
    for _, list in ipairs({ e.pages or {}, e.alliance or {}, e.horde or {} }) do for _, k in ipairs(list) do used[k] = true end end
    return e
end

local function expandMenu(menuKey, only, prefix, out, category)
    local menu = D[menuKey]
    local stops = {}
    for _, r in ipairs(menu) do stops[r[2]] = true end
    local byKey = {}
    for _, r in ipairs(sortedRows(menu)) do
        local key = r[2]
        local allowed = not only
        if only then for _, k in ipairs(only) do if k == key then allowed = true end end end
        if allowed and D[key] and not (category == "Emblems" and skipInEmblemMenus[key]) then
            local title = (prefix and (prefix .. ": ") or "") .. menuTitle(r, GROUP)
            if isMenu(D[key]) then
                expandMenu(key, nil, (menuTitle(r, GROUP):gsub(" Sets$", "")), out, category)
            elseif byKey[key] then
                byKey[key].title = byKey[key].title .. " / " .. plain(r[4])
            else
                local e = makeEncounter(title, key, r[3], stops)
                byKey[key] = e
                out[#out + 1] = e
            end
        end
    end
    if only then
        -- Keep the order the structure file lists them in.
        local order = {} for i, k in ipairs(only) do order[k] = i end
        table.sort(out, function(a, b) return (order[a.alliance and (a.id .. "_A") or a.id] or 99) < (order[b.alliance and (b.id .. "_A") or b.id] or 99) end)
    end
end

local function pageTitle(key, index)
    for _, r in ipairs(sortedRows(D[key])) do
        if r[2] == 0 then local t = plain(r[4]); if t ~= "" then return t end end
    end
    return "Page " .. index
end

for _, section in ipairs(structure) do
    for _, g in ipairs(section.groups) do
      if g.split then
        -- AtlasLoot's Crafted Sets pages, one journal group per profession and armor type.
        local prefixes = {
            { "BlacksmithingPlate", "Blacksmithing - Plate" }, { "BlacksmithingMail", "Blacksmithing - Mail" },
            { "LeatherworkingLeather", "Leatherworking - Leather" }, { "LeatherworkingMail", "Leatherworking - Mail" },
            { "Tailoring", "Tailoring - Cloth" },
        }
        local rows, stops, byName = {}, {}, {}
        local key = g.split
        while key do
            for _, r in ipairs(sortedRows(D[key])) do
                if r[2] ~= "" and D[r[2]] then rows[#rows + 1] = r; stops[r[2]] = true end
            end
            key = D[key].Next
        end
        for _, r in ipairs(rows) do
            local groupName
            for _, p in ipairs(prefixes) do if r[2]:sub(1, #p[1]) == p[1] then groupName = p[2]; break end end
            local inst = byName[groupName]
            if not inst then
                inst = { name = groupName, category = section.category, tab = section.tab, icon = r[3], encounters = {} }
                byName[groupName] = inst
                instances[#instances + 1] = inst
            end
            GROUP = groupName
            inst.encounters[#inst.encounters + 1] = makeEncounter(menuTitle(r, GROUP), r[2], r[3], stops)
        end
      else
        local name, ref, only = g[1], g[2], g[3]
        GROUP = name
        local inst = { name = name, category = section.category, tab = section.tab, encounters = {} }
        for _, menuKey in ipairs({ "SETMENU", "PVPMENU", "PVPMENU2", "CRAFTINGMENU" }) do
            for _, r in ipairs(D[menuKey]) do
                if r[2] == ((only and only[1]) or ref) and not inst.icon then inst.icon = r[3] end
            end
        end
        if isMenu(D[ref]) then
            expandMenu(ref, only, nil, inst.encounters, section.category)
        else
            -- A plain loot table: all of its AtlasLoot pages in one journal entry.
            inst.encounters[1] = makeEncounter(name, ref, nil, {})
        end
        instances[#instances + 1] = inst
      end
    end
end

if mode == "summary" then
    for _, inst in ipairs(instances) do
        print(("[%s / %s] %s"):format(inst.category, inst.tab, inst.name))
        for _, e in ipairs(inst.encounters) do
            local list = e.pages or e.alliance
            local n = 0
            for _, k in ipairs(list) do for _, r in ipairs(D[k]) do if type(r[2]) == "number" and r[2] > 0 then n = n + 1 end end end
            print(("    %s  (%s%s, %d items)"):format(e.title, table.concat(list, ","), e.horde and " +H" or "", n))
        end
    end
end
_G.BUILD = { instances = instances, used = used, plain = plain, sortedRows = sortedRows }
