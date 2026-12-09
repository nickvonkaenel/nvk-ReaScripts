-- @noindex
-- Mark every detected variation in each take of the selected audio items, trim each item to the first variation of
-- its active take with every other take's first variation lined up on it, then implode the items on each track into
-- one item of takes for the SMART take actions.
-- SETUP --
local r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
run(function()
    local items = Items().audio
    if #items == 0 then
        return
    end
    for _, item in ipairs(items) do
        local firsts = {}
        for _, take in ipairs(item.takes) do
            -- A take analyzed before keeps its analysis (Detection's per-item settings) but is marked all the same.
            -- An analysis that finds nothing (offline media) leaves the markers it has.
            local clips = take:Clips(false)
            if #clips > 0 then
                take:AddTakeMarkers(clips)
            end
            firsts[#firsts + 1] = { take = take, clip = clips[1] }
        end
        if TrimToFirstVariation(item) then
            local active = item.take.take
            for _, first in ipairs(firsts) do
                local take = first.take
                if first.clip and take.take ~= active then
                    -- Each take opens on its own first variation, its peak at the item's snap point: a peak too
                    -- near the source start gets silent lead-in, unless the source loops into its own end.
                    local start = first.clip.p - item.snapoffset * take.rate
                    take.s = item.loopsrc and math.max(0, start) or start
                end
            end
        end
    end
    items:Select(true) -- folder items and other non-audio items stay out of the implode
    r.Main_OnCommand(40543, 0) -- Take: Implode items on same track into takes
end)
