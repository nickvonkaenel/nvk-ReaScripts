--[[
Description: nvk_SUBPROJECT
Version: 2.16.0
About:
    # nvk_SUBPROJECT

    nvk_SUBPROJECT: Select either items, tracks, or folder items and run the script. Type in the name you want and the script will automatically create a new subproject, set the markers, and split/name your items. A huge timesaver when it comes to adding subprojects to your workflow. If you make any changes, select your subproject items in the main project and run the script again to re-split and rename the items. If you use folder items in the subproject, it will even copy those names over for you. If you don't have any items selected, the script will simply fix your subproject markers to the unmuted items in the project. Available for purchase at https://nvk.tools/workflow
Author: nvk
Links:
    Store Page https://nvk.tools/workflow
    User Guide https://nvk.tools/docs/workflow/subproject
Changelog:
    2.16.0
        - Choose where new subprojects are saved, including the main project's media folder, with or without a folder for each one
        - Choose where a new subproject keeps its media: its own folder, the main project's media folder, or a custom path. Subprojects that share a folder each get their own media folder by default.
        - Add a prefix and suffix to the file and track name of new subprojects
        - Show a track icon and an item image on new subprojects
        - Add an Explode action that copies the tracks inside selected subproject items back into the main project, with a setting to keep their positions from the subproject
    2.15.1
        - Clarify when timeline settings apply and trim marker and region tooltips
    2.15.0
        - Preserve parent items when REAPER cannot split a new subproject into columns or remove the gap between them
        - Save new subproject files under the name entered in Create
        - Create one subproject per selected folder item with a preview of filenames and conflicts. Update keeps each batch item in place with its original render span.
        - Preserve each selected placement when updating multiple copies of a subproject
        - Prevent partial selections from creating duplicate subproject slices during Update
        - Keep muted top-level tracks from changing render markers, item splits, and names during subproject updates
        - Fix a crash when dragging between the remove button and the name of a master track FX to reorder it
        - Right-click the Tail field to reset it, and double-click Channels or Tail to type a value
    2.14.3
        - Choose Create or Update from the active take when an item holds both media and a subproject
        - Preserve each subproject's manual render markers when another selected subproject needs new bounds
        - Keep rendering and item setup on the created subproject when a configured action changes tabs or parent selections
        - Skip empty items during updates and preserve the parent project when a selected subproject cannot open
        - Restore parent edits after cancelled creation and stop setup if the new subproject cannot open
        - Search for a run action directly in Preferences
        - Clarify the difference between timeline offset and item position in settings tooltips
        - Add an option to skip copying the main project's VIDEO track into new subprojects
        - Add a setting to save a new subproject's media in the main project's media folder
        - Add settings to choose whether a new subproject keeps its time position, markers and regions
        - Fix the default custom color having red and blue swapped on Windows
        - Move Preferences into a sidebar window with General, Keyboard shortcuts, and License sections
        - Add options to create subprojects without a wrapping folder, run a chosen action, and insert a track template
        - Match the main project's time offset, with an option to disable this
        - Exclude muted items from initial render bounds
        - Improve master-track FX reordering
        - Fix split subproject items with Folder Items naming requirements
        - Fix split subproject items overlapping and fading into each other when crossfade on split is enabled
        - Keep the moved tracks' VCA groups on the new subproject track, so its level matches the original mix
        - Honor custom update scripts that re-enable rendering
        - Improve settings recovery and support custom installation paths, including Windows paths with non-English characters
        - Requires nvk_FOLDER_ITEMS 2.18.0 or newer
        - Faster startup, especially on Windows
    2.12.2
        Selected folder items settings tab will now propagate to the subproject on creation
    2.12.1
        Match main project positions now renders properly again
    2.12.0
        Change subproject fix behavior to no longer require subproject items to be in folders. Using folders/folder items is still recommended if you want names from the subproject to be used in the main project.
    2.11.0
        Compatibility with nvk_SHARED 4.0.0. Make sure to update all your scripts to the latest version.
        Fixing regression where folder tracks were being created in the main project instead of the subproject
    For full changelog, visit https://nvk.tools/docs/workflow/subproject#changelog
Provides:
    Data/**/*.lua
    Data/modules.pack
    [main] *.lua
--]]
-- SETUP --
r = reaper

local function remove_extensions(name)
    if not name then
        return ''
    end
    name = name:match('(.+)%.[^%.]+$') or name
    name = name:match('(.-)[- ]*glued') or name
    name = name:match('(.+)[_ -]+%d+$') or name
    name = name:match('(.-)[ ]*render') or name
    name = name:match('(.+)reversed') or name
    name = name:match('(.-)[_ -]+$') or name
    return name
end

FOCUS = r.GetCursorContext()
SUBPROJECT_NAME = ''
SUBPROJECT_CHANNELS = 2
SCRIPT_FOLDER = 'subproject'
if FOCUS == 0 then
    local track = r.GetSelectedTrack(0, 0)
    if track then
        _, SUBPROJECT_NAME = r.GetTrackName(track)
        SUBPROJECT_NAME = remove_extensions(SUBPROJECT_NAME)
    end
else
    local item_count = r.CountSelectedMediaItems(0)
    if item_count > 0 then
        local only_subprojects = true
        for i = 0, item_count - 1 do
            local item = r.GetSelectedMediaItem(0, i)
            local take = r.GetActiveTake(item)
            local source = take and r.GetMediaItemTake_Source(take)
            if not source or r.GetMediaSourceType(source) ~= 'RPP_PROJECT' then
                only_subprojects = false
                if take then
                    SUBPROJECT_NAME = remove_extensions(r.GetTakeName(take))
                end
                break
            end
        end
        if only_subprojects then
            DO_SUBPROJECT_FIX = true
            SCRIPT_FOLDER = nil
        end
    end
end

SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end

if DO_SUBPROJECT_FIX then
    run(SubProjectFix)
end
