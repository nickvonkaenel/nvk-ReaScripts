-- @noindex
-- Instructions: Run this script with the subproject open to adjust settings such as tail length and split behavior.
SCRIPT_FOLDER = 'simple'
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end

local SettingsUI = LuaFile.DoFile(DATA_PATH .. 'settings_ui.lua')

bar.no_logo_text = true

---@diagnostic disable: duplicate-set-field
function Bar.LogoPopup()
    ImGui.TextWrapped(
        ctx,
        'Run this script with a subproject open in order to change the settings for that subproject next time it is updated with nvk_SUBPROJECT or one of the update scripts.'
    )
end

function SimpleDraw()
    local proj = r.EnumProjects(-1)
    if proj ~= scr.proj then
        scr.proj = proj
        scr.proj_name = r.GetProjectName(proj)
        scr.proj_name = scr.proj_name:match('(.+)%.[^%.]+$') or scr.proj_name
        LoadSubprojectSettings()
    end

    bar.hover_txt = bar.hover_txt or 'nvk_SP Settings'
    SettingsUI.TailField()
    SettingsUI.Buttons(ImGui.CalcItemWidth(ctx), 'Ok', Actions.Run)
    ImGui.Spacing(ctx)
end

function SimpleRun()
    StoreSubprojectSettings()
    SubProjectMarkers()
end
