-- @noindex
-- Make each take's own take markers its SMART takes, in place of the detected ones, in every take of the selected
-- items that has markers. Each marker starts a take and is its sync point; the take runs to the next marker or the end
-- of the source. Next, previous and random SMART then step through them, and the markers are left as they are.
-- Running Detection on the item again replaces them with detected takes.
-- SETUP --
local r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
local SAME = 1e-6

---The take's marker positions inside its source, in the take's direction, without repeats.
local function marker_positions(take)
    local positions = {}
    for i = 0, r.GetNumTakeMarkers(take.take) - 1 do
        local pos = r.GetTakeMarker(take.take, i)
        if pos >= 0 and pos < take.srclen - SAME then
            positions[#positions + 1] = pos
        end
    end
    table.sort(positions)
    local out = {}
    for _, pos in ipairs(positions) do
        if not out[1] or pos - out[#out] > SAME then
            out[#out + 1] = pos
        end
    end
    return out
end

---Stores the markers as the take's analysis, in the cache format Clips.Get reads (peaks, starts and lengths in
---source order), and drops the detection thresholds, which no longer describe it.
local function store(take, positions)
    local srclen, n = take.srclen, #positions
    local cache = { t = {}, o = {}, l = {} }
    for i, pos in ipairs(positions) do
        local length = (positions[i + 1] or srclen) - pos
        if take.rev then -- the markers run in the reversed take's direction; the cache keeps source order
            local j = n - i + 1
            cache.t[j], cache.o[j], cache.l[j] = srclen - pos, srclen - pos - length, length
        else
            cache.t[i], cache.o[i], cache.l[i] = pos, pos, length
        end
    end
    r.GetSetMediaItemTakeInfo_String(
        take.take,
        'P_EXT:nvk_CREATE_TakeProcessor',
        Tbl.ConfigTableToString('tm', cache.t, true)
            .. Tbl.ConfigTableToString('o', cache.o, true)
            .. Tbl.ConfigTableToString('l', cache.l, true),
        true
    )
    r.GetSetMediaItemTakeInfo_String(take.take, 'P_EXT:nvk_CREATE_TakeProcessorThresholds', '', true)
end

run(function()
    for _, item in ipairs(Items().audio) do
        local takes = item.takes
        for i = 1, item.numtakes do -- an empty take lane leaves a hole that ipairs would stop at
            local take = takes[i]
            local positions = take and marker_positions(take) or {}
            if #positions > 0 then
                store(take, positions)
            end
        end
    end
end)
