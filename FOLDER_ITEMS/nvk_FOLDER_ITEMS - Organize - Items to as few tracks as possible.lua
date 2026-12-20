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
        local tracks = track_group.tracks
        local items = track_group.items
        local item_columns = {}
        local items_by_track, tracks_hash = {}, {}
        for _, item in ipairs(items) do
            local media_track = item.track.track
            local track_items = tracks_hash[media_track]
            if track_items then
                table.insert(track_items, item)
            else
                track_items = Items.New { item }
                tracks_hash[media_track] = track_items
                table.insert(items_by_track, track_items)
            end
        end
        for _, track_items in ipairs(items_by_track) do
            for _, column in ipairs(Columns.New(track_items)) do
                table.insert(item_columns, column)
            end
        end
        -- Columns that start together keep their tracks' order: table.sort promises no order between equals.
        local order = {}
        for i, column in ipairs(item_columns) do
            order[column] = i
        end
        table.sort(item_columns, function(a, b)
            if a.s ~= b.s then
                return a.s < b.s
            end
            return order[a] < order[b]
        end)
        local tracks_idx = 1
        while #item_columns > 0 do
            local track = tracks[tracks_idx]
            assert(track)
            local last_end = 0
            local i = 1
            while i <= #item_columns do
                local column = item_columns[i]
                if column.s >= last_end then
                    column.items.track = track
                    last_end = column.e
                    table.remove(item_columns, i)
                else
                    i = i + 1
                end
            end
            tracks_idx = tracks_idx + 1
        end
        tracks.unused:Delete()
    end
end)
