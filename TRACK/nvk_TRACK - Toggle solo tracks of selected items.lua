-- @noindex
-- SETUP --
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
run(function()
    if r.GetCursorContext() ~= 0 then
        for i = 0, r.CountTracks(0) - 1 do
            if r.GetMediaTrackInfo_Value(r.GetTrack(0, i), 'I_SOLO') > 0 then
                r.Main_OnCommand(40340, 0) -- unsolo all
                return
            end
        end
    end
    ToggleTracksOfSelectedItems(r.CSurf_OnSoloChangeEx)
end)
