-- @noindex
-- nvk_API dispatches this one-shot action after a theme update. Load just
-- the archive editor, without Settings, window state or preset handling.
local r = reaper
local function restore()
    local dir = assert(debug.getinfo(1, 'S').source:match('^@(.+[\\/])'))
    local shared = assert(dir:match('^(.+[\\/])[^\\/]+[\\/]$')) .. 'SHARED/Data/'
    local loader = dofile(shared .. 'lua_file.lua')
    local height = loader.Require(dir .. 'Data/track_height.lua')
    local changed, warning = height.Restore()
    if changed and r.HasExtState('nvk-ReaScripts', 'min_track_height') then
        loader.DoFile(shared .. 'meta/track.lua')
        Track.InvalidateMinHeight()
    end
    return warning
end

-- Restore in the idle callback that checked the transport and modal state.
-- An empty defer prevents REAPER from creating a project undo point.
r.defer(function() end)
local ok, warning = pcall(restore)
if not ok or warning then
    r.ShowConsoleMsg('nvk_THEME could not restore the minimum track height. ' .. tostring(warning) .. '\n')
end
