-- Turns AtlasLoot's reputation and set menus into journal entries, as JSON for emit_extra.py.
-- Usage: lua5.1 build_extra.lua <AddOnsDir> <genDir> [summary]
local GEN = arg[2] or "/root/gen"
dofile(GEN .. "/load.lua")
local D = AtlasLoot_Data
local structure = dofile(GEN .. "/structure_extra.lua")

local function plain(text)
    text = AtlasLoot_FixText(text or "")
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("^%s+", ""):gsub("%s+$", "")
    return text
end
local function sortedRows(t)
    local rows = {}
    for i, r in ipairs(t) do rows[#rows + 1] = { i = i, r = r } end
    table.sort(rows, function(a, b) if a.r[1] ~= b.r[1] then return a.r[1] < b.r[1] end return a.i < b.i end)
    local out = {} for _, x in ipairs(rows) do out[#out + 1] = x.r end
    return out
end
local levels = { Neutral = 1, Friendly = 2, Honored = 3, Revered = 4, Exalted = 5 }

-- Every page a menu points at ends a page chain, so T0Druid's Next (T1T2Druid) is not pulled into T0.
local stops = {}
for _, section in ipairs(structure) do
    for _, g in ipairs(section.groups or { { nil, section.factions } }) do
        for _, r in ipairs(D[g[2]]) do stops[r[2]] = true end
    end
end
local function chain(key)
    local pages, seen = {}, {}
    while key and D[key] and not seen[key] do
        seen[key] = true
        pages[#pages + 1] = key
        key = D[key].Next
        if key and stops[key] then break end
    end
    return pages
end

local function cost(r)
    local c = r[6] or ""
    if c == "" then
        local alt = (r[5] or ""):gsub("^=ds=", "")
        if alt:find("^%d") and alt:find("#%a") then c = alt end
    end
    return c
end
-- Where a set piece drops (a boss name) or how a reward is earned ("Quest Reward"); empty for item details.
local function source(r)
    local raw = r[5] or ""
    if type(raw) ~= "string" or raw == "" then return "" end
    local how = raw:match("^=q1=(#m%d+#):")
    if how then return plain(how) end
    if raw:find("#[sahwep]%d") or raw:find("#m%d") or raw:find("#e%d") then return "" end
    if not raw:find("^=ds=") then return "" end
    local text = plain(raw:gsub("^=ds=", ""))
    if text:find("%d+%s*#") or text == "" then return "" end
    return text
end

-- Rows of the pages grouped under their headers. filter, when given, keeps only the sections whose
-- header names that faction or set (for pages AtlasLoot shares between several menu entries).
local function merge(pages, opts)
    local groups, order = {}, {}
    for _, key in ipairs(pages) do
        local header, keep = "", not opts.filter
        for _, r in ipairs(sortedRows(D[key])) do
            if type(r[2]) == "number" then
                if r[2] == 0 then
                    local title, sub = plain(r[4]), plain(r[5])
                    if opts.filter then keep = title == opts.filter or (opts.bySub and sub == opts.filter) end
                    if opts.rep then
                        if levels[title] then header = title
                        elseif levels[sub] then header = opts.filter and sub or (title .. " - " .. sub)
                        else header = opts.filter and "" or title end
                    else
                        header = title
                        if sub ~= "" then header = (header .. " - " .. sub):gsub(" %- %(", " (") end
                    end
                    -- Sets keep every header block apart (10 and 25 man share a set name); reputation
                    -- merges the same level across pages.
                    if not opts.rep then header = header .. "\0" .. key .. r[1] end
                elseif r[2] > 0 and keep then
                    local g = groups[header]
                    if not g then g = { header = (header:gsub("%z.*", "")), rows = {}, seen = {} }; groups[header] = g; order[#order + 1] = g end
                    if not g.seen[r[2]] then
                        g.seen[r[2]] = true
                        g.rows[#g.rows + 1] = { r[2], r[4], cost(r), source(r) }
                    end
                end
            end
        end
    end
    if opts.rep then
        -- Friendly before Honored and so on; other headers (Cracked Egg) stay after the level before them.
        local rank, last = {}, 0
        for i, g in ipairs(order) do last = levels[g.header] or last; rank[g] = last * 1000 + i end
        table.sort(order, function(a, b) return rank[a] < rank[b] end)
    end
    local out = {}
    for _, g in ipairs(order) do out[#out + 1] = { header = g.header, rows = g.rows } end
    return out
end

local function sharedCount(menuKey)
    local n = {}
    for _, r in ipairs(D[menuKey]) do n[r[2]] = (n[r[2]] or 0) + 1 end
    return n
end
-- How to cut a shared page: by header title (a faction or set name) or by subtitle (a class name).
local function sections(pages, name)
    local bySub
    for _, key in ipairs(pages) do
        for _, r in ipairs(D[key]) do
            if r[2] == 0 and plain(r[4]) == name then return "title" end
            if r[2] == 0 and plain(r[5]) == name then bySub = "sub" end
        end
    end
    return bySub
end

-- One journal page: a page chain, split by faction when AtlasLoot has _A and _H versions.
local function encounter(id, title, icon, key, opts)
    local e = { id = id, title = title, icon = icon or "" }
    local base = key:match("^(.*)_A$")
    if base and D[base .. "_H"] then
        e.alliance = merge(chain(key), opts); e.horde = merge(chain(base .. "_H"), opts)
    else
        e.rows = merge(chain(key), opts)
    end
    return e
end

local instances = {}
for _, section in ipairs(structure) do
    if section.factions then
        local shared = sharedCount(section.factions)
        for _, r in ipairs(sortedRows(D[section.factions])) do
            local name, key = plain(r[4]), r[2]
            local filter = shared[key] > 1 and sections(chain(key), name) == "title" and name or nil
            local sub = plain(r[5])
            local id = "Rep" .. name:gsub("[^%w]", "")
            instances[#instances + 1] = { name = name, category = section.category, tab = section.tab, icon = r[3],
                encounters = { encounter(id, sub ~= "" and ("Rewards - " .. sub) or "Rewards", r[3], key, { rep = true, filter = filter }) } }
        end
    else
        for _, g in ipairs(section.groups) do
            local name, menuKey = g[1], g[2]
            local inst = { name = name, category = section.category, tab = section.tab, encounters = {} }
            for _, m in ipairs({ "SETMENU", "PVPMENU" }) do
                for _, r in ipairs(D[m]) do if r[2] == menuKey and inst.icon == nil then inst.icon = r[3] end end
            end
            local shared = sharedCount(menuKey)
            for _, r in ipairs(sortedRows(D[menuKey])) do
                local key, title, sub = r[2], plain(r[4]), plain(r[5])
                if sub ~= "" and not sub:find("^Tier") and sub ~= "10/25 Man" then title = title .. " - " .. sub end
                local how = shared[key] > 1 and sections(chain(key), plain(r[4]))
                local opts = { filter = how and plain(r[4]) or nil, bySub = how == "sub" }
                local id = "Set" .. section.tab .. menuKey .. r[1]
                local e = encounter(id, title, r[3], key, opts)
                -- AtlasLoot lists Tier 1/2 and Tier 3 as two rows per class; show the class's sets together.
                local same
                for _, other in ipairs(inst.encounters) do if other.title == title then same = other end end
                if same and same.rows and e.rows then
                    for _, g in ipairs(e.rows) do same.rows[#same.rows + 1] = g end
                else
                    inst.encounters[#inst.encounters + 1] = e
                end
            end
            instances[#instances + 1] = inst
        end
    end
end

if arg[3] == "summary" then
    for _, inst in ipairs(instances) do
        print(("[%s / %s] %s"):format(inst.category, inst.tab, inst.name))
        for _, e in ipairs(inst.encounters) do
            local function show(gs, tag)
                local parts = {}
                for _, g in ipairs(gs) do parts[#parts + 1] = ("%s(%d)"):format(g.header, #g.rows) end
                print(("    %s%s: %s"):format(e.title, tag, table.concat(parts, " | ")))
            end
            if e.rows then show(e.rows, "") else show(e.alliance, " [A]"); show(e.horde, " [H]") end
        end
    end
    return
end

local function json(v)
    local t = type(v)
    if t == "table" then
        if #v > 0 or next(v) == nil then
            local p = {} for i, x in ipairs(v) do p[i] = json(x) end return "[" .. table.concat(p, ",") .. "]"
        end
        local p, keys = {}, {} for k in pairs(v) do keys[#keys + 1] = k end table.sort(keys)
        for _, k in ipairs(keys) do p[#p + 1] = json(tostring(k)) .. ":" .. json(v[k]) end
        return "{" .. table.concat(p, ",") .. "}"
    elseif t == "string" then
        return '"' .. v:gsub('\\', '\\\\'):gsub('"', '\\"'):gsub("\n", "\\n") .. '"'
    elseif t == "nil" then return "null" end
    return tostring(v)
end
io.write(json(instances))
