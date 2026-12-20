-- @noindex
-- USER CONFIG --
MOUSEWHEEL_SELECT_ITEM_UNDER_MOUSE = true
MOUSEWHEEL_FADECURVE_AMOUNT = 0.25 -- higher values will change the curve faster (curves go from -1 to 1)
MOUSEWHEEL_FADECURVE_OUT = true -- if true, will use fade out when mouse isn't hovering over any items, otherwise will choose fade in or out based on mouse position
-- SETUP --
local is_new, _, _, _, _, _, val = reaper.get_action_context() -- has to be called first to get proper action context for mousewheel
local r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
LuaFile.DoFile(DATA_PATH .. 'fade_curve_smart.lua')(is_new, val)
