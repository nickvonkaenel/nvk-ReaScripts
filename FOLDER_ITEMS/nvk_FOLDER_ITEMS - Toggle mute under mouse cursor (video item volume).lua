-- @noindex
-- Mutes folder items, items, tracks or selected items, or tracks depending on where the mouse is hovering.
-- SETUP --
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
LuaFile.DoFile(DATA_PATH .. 'toggle_mute_under_mouse.lua')(function(item)
    if not item.video then
        item.mute = not item.mute
        return
    end
    local vol = item.vol
    if vol > 0 then
        item.vol = 0
        item:SetExtState('nvk_TOGGLEVOL', vol)
    else
        item.vol = tonumber(item:GetExtState('nvk_TOGGLEVOL')) or 1
    end
end)
