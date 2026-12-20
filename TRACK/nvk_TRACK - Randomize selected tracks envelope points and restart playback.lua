-- @noindex
-- Randomizes the envelope points in the time selection of the selected tracks.
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end

run(function()
    RandomizeSelectedTracksEnvelopePoints()
    if r.GetPlayState() == 1 then
        r.Main_OnCommand(1007, 0) -- Transport: Play
    end
end)
