-- @noindex
-- SETUP --
local r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
local Navigation = LuaFile.DoFile(DATA_PATH .. 'item_navigation.lua')

run(function()
    local columns = Navigation.Columns()
    if not columns or #columns == 0 then
        return
    end
    local cursorPos = r.GetCursorPosition()
    for _, column in ipairs(columns) do
        if column.e > cursorPos then
            column.items:Select(true)
            if column.s <= cursorPos then
                r.Main_OnCommand(40375, 0) -- Item navigation: Move cursor to next transient in items
                if cursorPos == r.GetCursorPosition() then
                    r.SetEditCurPos(column.e, true, true)
                end
            else
                r.SetEditCurPos(column.s, true, true)
            end
            Navigation.SelectFolderChildren(column)
            return
        end
    end
end)
