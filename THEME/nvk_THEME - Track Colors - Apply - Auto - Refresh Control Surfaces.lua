-- @noindex
-- This script runs in the background and automatically applies track colors to the currently open project.
-- The colors are determined by the 'Track Colors' section in nvk_THEME - Settings.
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end

LuaFile.DoFile(DATA_PATH .. 'auto_track_colors.lua')(true)
