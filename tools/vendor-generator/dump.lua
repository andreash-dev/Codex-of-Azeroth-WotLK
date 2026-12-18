-- Dumps the vendor structure as JSON for emit.py.
dofile("/root/gen/build.lua")
local D, plain, sortedRows = AtlasLoot_Data, BUILD.plain, BUILD.sortedRows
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
local function cost(r)
    local c = r[6] or ""
    if c == "" then
        local alt = (r[5] or ""):gsub("^=ds=", "")
        if alt:find("^%d") and alt:find("#%a") then c = alt end
    end
    return c
end
-- Flatten pages into one list, keeping AtlasLoot's slot order and grouping rows under their headers.
local function merge(pages)
    local groups, order = {}, {}
    for _, key in ipairs(pages) do
        local header = ""
        for _, r in ipairs(sortedRows(D[key])) do
            local spell = type(r[2]) == "string" and tonumber(r[2]:match("^s(%d+)$"))
            if type(r[2]) == "number" or spell then
                if r[2] == 0 then
                    header = plain(r[4])
                else
                    local g = groups[header]
                    if not g then g = { header = header, rows = {}, seen = {} }; groups[header] = g; order[#order + 1] = g end
                    local row
                    if spell then
                        -- A recipe: created item (or the spell itself for enchants), skill and where it is learned.
                        local item = tonumber(r[3])
                        local detail = (r[5] or ""):gsub("^=ds=", "")
                        local skill = tonumber(detail:match("#sr#%s*(%d+)") or detail:match("%((%d+)%)%s*$"))
                        local source = plain((detail:gsub("#sr#%s*%d+", ""):gsub("%s*%(%d+%)%s*$", "")))
                        local name = (r[4] or ""):gsub("^=ds=", "=q1=")
                        row = { item or -spell, name, "", spell, skill or 0, source, (not item) and r[3] or "" }
                    else
                        row = { r[2], r[4], cost(r) }
                    end
                    if not g.seen[row[1]] then
                        g.seen[row[1]] = true
                        g.rows[#g.rows + 1] = row
                    end
                end
            end
        end
    end
    local out = {}
    for _, g in ipairs(order) do out[#out + 1] = { header = g.header, rows = g.rows } end
    return out
end
local result = {}
for _, inst in ipairs(BUILD.instances) do
    local i = { name = inst.name, category = inst.category, tab = inst.tab, icon = inst.icon or "", encounters = {} }
    for _, e in ipairs(inst.encounters) do
        local enc = { id = e.id, title = e.title, icon = e.icon or "" }
        if e.alliance then
            enc.alliance = merge(e.alliance); enc.horde = merge(e.horde)
        else
            -- A page chain can still pass through a faction-specific page.
            local a, h, sided = {}, {}, false
            for _, k in ipairs(e.pages) do
                local base = k:match("^(.*)_A$")
                a[#a + 1] = k
                if base and D[base .. "_H"] then h[#h + 1] = base .. "_H"; sided = true else h[#h + 1] = k end
            end
            if sided then enc.alliance = merge(a); enc.horde = merge(h) else enc.rows = merge(a) end
        end
        i.encounters[#i.encounters + 1] = enc
    end
    result[#result + 1] = i
end
io.write(json(result))
