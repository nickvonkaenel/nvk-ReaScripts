--[[
Description: nvk_TRACK
Version: 1.9.6
About:
    # nvk_TRACK

    nvk_TRACK is a collection of scripts designed to improve Reaper workflows with tracks for game audio and sound design.
Author: nvk
Website: https://nvk.tools
Changelog:
    1.9.6
        - Explain when an update did not finish and open the package in ReaPack, instead of failing with an error
    1.9.5
        - Fix track mute and solo actions having no effect on Windows
    1.9.4
        - Clarify installer instructions when nvk_SHARED is missing or needs an update
    1.9.3
        - Add context-sensitive solo and playback actions, including temporary solo
        - Add an action to toggle all FX windows for the focused track or item
        - Fix folder muting in Toggle solo tracks of selected items - mute other tracks
        - Fix Move folder and named tracks to top/bottom of project not placing video tracks at the top
        - Reject invalid master-track and selected-track channel counts without changing tracks
        - Remove bypassed and offline FX now also removes them from inside FX containers
        - Support custom installation paths, including Windows paths with non-English characters
        - Faster startup, especially on Windows
    1.8.1
        Insert track would sometimes cause folder heirarchy to get modified unintentionally
    1.8.0
        Compatibility with nvk_SHARED 4.0.0. Make sure to update all your scripts to the latest version.
    1.7.1
        Fix error when using the "Move selected tracks down" script and the next track isn't visible
    1.7.0
        IMPORTANT: Removing support for Reaper 6. To use this script, you must upgrade to REAPER 7 or higher. Older versions can be downloaded from the full repository: https://raw.githubusercontent.com/nickvonkaenel/nvk-ReaScripts/main/index.xml
    1.6.1
        Duplicate tracks or items script now works with razor edits and envelope points
    1.6.0
        Deprecating SWS color scripts
    1.5.2
        Duplicate tracks or items depending on focus now prevents grouped items from being linked to the previous track group
    1.5.1
        Use track defaults when adding new tracks
    1.5
        New script: Insert. This script slightly improves the behavior of the default "Insert track" action by not adding a track to a collapsed folder track and adding a track to a folder track if it's the last track in the folder.
    1.4
        Compatibility with new nvk_SHARED functions, update both to latest version
    1.2
        New script: Duplicate tracks or items depending on focus (includes automation items too)
    1.1
        Adding some new scripts and renaming some old scripts
    1.0
        Initial release
Provides:
    Data/**/*.lua
    Data/modules.pack
    [main] *.lua
--]]
reaper.ShowMessageBox(
    'nvk_TRACK is a collection of scripts designed to improve Reaper workflows with tracks for game audio and sound design.',
    'nvk_TRACK',
    0
)
