-- @noindex
-- This saves the last touched fx parameter as the fx and parameter to use for 'nvk_TAKES - Toggle width fx or toggle track width envelope'. Click the fx parameter then run this script to save it.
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
local function last_touch()
    if r.GetTouchedOrFocusedFX then
        return r.GetTouchedOrFocusedFX(0)
    end
    local ok, track, fx, param = r.GetLastTouchedFX()
    if not ok then
        return false
    end
    local item = (track >> 16) - 1
    local take = fx >> 16
    if item >= 0 then
        fx = fx & 0xffff
    end
    return true, (track & 0xffff) - 1, item, take, fx, param
end

local function touched_setting()
    local ok, track_idx, item_idx, take_idx, fx, param = last_touch()
    if not ok or fx < 0 or param < 0 then
        return
    end
    local track
    if track_idx == -1 then
        track = r.GetMasterTrack(0)
    else
        track = r.GetTrack(0, track_idx)
    end
    if not track then
        return
    end

    local found, name
    if item_idx >= 0 then
        local item = r.GetTrackMediaItem(track, item_idx)
        local take = item and r.GetTake(item, take_idx)
        if not take or param >= r.TakeFX_GetNumParams(take, fx) then
            return
        end
        found, name = r.TakeFX_GetFXName(take, fx, '')
    else
        if param >= r.TrackFX_GetNumParams(track, fx) then
            return
        end
        found, name = r.TrackFX_GetFXName(track, fx, '')
    end
    if found then
        name = name:gsub('.*: ', '')
        if name ~= '' then
            return name, param
        end
    end
end

run(function()
    local fxName, param = touched_setting()
    if fxName then
        r.SetExtState('nvk_TAKES - WidthFX', 'fxName', fxName, true)
        r.SetExtState('nvk_TAKES - WidthFX', 'param', tostring(param), true)
    else
        r.ShowMessageBox(
            'Click the fx parameter you want to use for automation, then run the script again.\n\nThe fx and parameter you select will be saved and loaded the next time you run \'nvk_TAKES - Toggle width fx or toggle track width envelope\'',
            scr.name .. ' - Custom',
            0
        )
    end
end)
