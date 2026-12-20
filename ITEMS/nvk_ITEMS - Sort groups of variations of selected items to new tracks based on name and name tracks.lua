-- @noindex
-- USER CONFIG --
-- SETUP --
local r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
local NameGroups = LuaFile.DoFile(DATA_PATH .. 'name_groups.lua')

run(function()
    NameGroups.SortToNewTracks(true)
end)
