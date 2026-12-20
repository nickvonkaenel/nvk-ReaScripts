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
    Navigation.Move(Navigation.PREVIOUS_TRACK)
end)
