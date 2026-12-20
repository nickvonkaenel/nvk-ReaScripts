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
    local items = Items.Selected()
    Navigation.Move(Navigation.NEXT_ITEM, false, items)
    items:Select()
end)
