-- SOURCE --
-- Runs one of the Render SMART - Preset N actions: asks Render SMART to render the selected items with a preset
-- without opening its window. data/preset_run.lua in render_smart takes the request.
local r = reaper
local SECTION = 'nvk_FOLDER_ITEMS - Render SMART'
local RENDER_SMART = '_RSfaa7657f9dc1372325043c3979f1f3997b109fb6' -- Script: nvk_FOLDER_ITEMS - Render SMART.lua
local WINDOW_TIMEOUT_SECONDS = 2

---@param preset integer 0 for the default preset
return function(preset)
    local started_at = r.time_precise()
    -- The project too: another tab can be in front by the time a running Render SMART takes the request.
    local request = ('%d %.6f %s'):format(preset, started_at, tostring(r.EnumProjects(-1)))
    r.SetExtState(SECTION, 'preset', request, false)
    if r.GetExtState(SECTION, 'state') == '' then
        r.Main_OnCommand(r.NamedCommandLookup(RENDER_SMART), 0)
        return
    end
    -- Render SMART is already running, with its window open or hidden, and takes the request on its next frame.
    -- Launching it here would bring the window forward, or close it under the preference that does so.
    local function wait()
        if r.GetExtState(SECTION, 'preset') ~= request then
            return
        end
        if r.time_precise() - started_at < WINDOW_TIMEOUT_SECONDS then
            r.defer(wait)
            return
        end
        -- Nothing answered. An ordinary launch replaces an instance that stopped, and takes the request itself.
        r.Main_OnCommand(r.NamedCommandLookup(RENDER_SMART), 0)
    end
    r.defer(wait)
end
