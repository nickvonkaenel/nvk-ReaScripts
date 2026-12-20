-- @noindex
-- Sorts items onto as few tracks as possible. With no items selected it will take into account folders and only work on the folder you have selected. If a non-folder track is selected, it will work on the entire project. It takes into account tracks with fx/sends/names/etc so that things don't get messed up hopefully. If you have items selected, it doesn't check the tracks and just sorts the selected items on the tracks starting with the first track the items are on.
-- SETUP --
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
local get_track_groups = LuaFile.DoFile(DATA_PATH .. 'track_groups.lua')

run(function()
    for _, track_group in ipairs(get_track_groups()) do
        local track_group_tracks = track_group.tracks
        local track_group_items = track_group.items
        local item_columns = Columns.New(track_group_items)
        for _, column in ipairs(item_columns) do
            local items_by_track = column.items:ByTrack()
            for i, items in ipairs(items_by_track) do
                items.track = track_group_tracks[i]
            end
        end
        track_group_tracks.unused:Delete()
    end
end)
