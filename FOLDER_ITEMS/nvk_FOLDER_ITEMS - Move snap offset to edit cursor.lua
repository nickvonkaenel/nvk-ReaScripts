-- @noindex
-- Moves the left edge of selected items keeping relative positions, if no items are selected, moves the next item after or under the mouse cursor accounting for folder items
-- SETUP --
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
LuaFile.DoFile(DATA_PATH .. 'move_to_edit_cursor.lua')(function(items)
    local sum = 0.0
    for _, item in ipairs(items) do
        sum = sum + item.snapoffsetpos
    end
    return sum / #items
end)
