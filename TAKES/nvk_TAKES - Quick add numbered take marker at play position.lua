-- @noindex
-- Add a take marker to every selected item under the play position (the edit cursor while stopped, as REAPER's own
-- action has it), then number that take's markers 1..n in source order.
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
    local before = {}
    for i = 0, r.CountSelectedMediaItems(0) - 1 do
        local take = r.GetActiveTake(r.GetSelectedMediaItem(0, i))
        if take then
            before[take] = r.GetNumTakeMarkers(take)
        end
    end
    r.Main_OnCommand(42390, 0) -- Item: Quick add take marker at play position or edit cursor
    for take, count in pairs(before) do
        local now = r.GetNumTakeMarkers(take)
        if now > count then -- only the takes that got a marker are renumbered
            for i = 0, now - 1 do
                r.SetTakeMarker(take, i, tostring(i + 1))
            end
        end
    end
end)
