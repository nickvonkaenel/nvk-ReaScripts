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
    local tracks = Tracks.Selected()
    UnselectTracksNotMoved(tracks)
    local move_tracks = Tracks.Selected()
    for i, track in ipairs(move_tracks) do
        local idx = track.num - 1
        if idx == 0 then
            return
        end
        local prev_track, prev_track_idx
        for j = idx - 1, 0, -1 do
            prev_track = assert(Track(j + 1))
            if prev_track.visible then
                prev_track_idx = j
                break
            end
        end
        if prev_track.folderdepth < 0 then
            r.ReorderSelectedTracks(idx, 2)
        elseif prev_track.folderdepth == 1 and prev_track ~= track.parent and prev_track.foldercompact == 2 then
            r.ReorderSelectedTracks(prev_track_idx, 0)
            r.SetOnlyTrackSelected(prev_track.track)
            r.ReorderSelectedTracks(prev_track_idx, 0)
        else
            r.ReorderSelectedTracks(prev_track_idx, 0)
        end
        if i == 1 then
            RetouchMovedTrack(idx)
        end
    end
    tracks:Select(true)
end)
