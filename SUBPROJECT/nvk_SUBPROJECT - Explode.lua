-- @noindex
-- Instructions: Run this script with your subproject items selected in the main project. The tracks inside each subproject are copied into a folder under its item's track, and the subproject items are muted. The subproject files are not changed. Choose in the nvk_SUBPROJECT settings whether the copies play where the subproject item does or keep their positions from the subproject.
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end

LuaFile.DoFile(DATA_PATH .. 'explode.lua').Run {
    keep_subproject_time = config.explode_keep_subproject_time,
    undo_name = scr.name,
}
