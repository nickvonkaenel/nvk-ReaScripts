--[[
Description: nvk_CREATE
Version: 1.9.14
About:
  # nvk_CREATE

  nvk_CREATE gives you a whole new way to find and import audio files from your Media Explorer databases.
  -Search multiple databases simultaneously with instant results as you type.
  -Automatically trim and add take markers to items.
  -Multi-layer mode allows you to intelligently create layered assets based on your search string with settings for length, pitch randomization, reverse, and insertion mode.
  -Swap out assets in your project based on the search string used for that item or the name of the track with the replace script.
  -And more!
Author: nvk, Neutronic
Links:
  Store Page https://nvk.tools/create
  User Guide https://nvk.tools/docs/create
  REAPER forum thread https://forum.cockos.com/showthread.php?t=259057
  Neutronic's REAPER forum profile https://forum.cockos.com/member.php?u=66313
  Neutronic's GitHub ReaScripts repository https://github.com/Neutronic/ReaScripts
Changelog:
  1.9.14
    Fix a crash when scrolling over a vertical control before clicking it
  1.9.13
    Fix Replace skipping Soundminer file path resolution with the current database selection
    Fix cursor loading on case-sensitive filesystems
    Resolve Soundminer volume paths to their mounted Windows drives when the Soundminer extension cannot
    Fix scripts failing to start on Windows when the installation path contains non-English characters
    Fix search, multi-layer variations and Replace skipping the first file of a database and some files in large databases
    Faster startup, especially on Windows
  1.9.10
    Fix error when attempting to search missing databases
  1.9.9
    Filter out .rpp files from search results
  1.9.8
    Better help text for Soundminer
  1.9.7
    Fix 32-bit peaks displaying outside of the waveform area
  1.9.6
    Compatibility with nvk_SHARED 4.0.0. Make sure to update all your scripts to the latest version.
  1.9.5
    Setting max automatic fade length to 4 seconds
  1.9.4
    Removing opacity options since it was causing UI glitches when resizing REAPER tracks
  1.9.3
    Removing support for Reaper 6. To use this script, you must upgrade to REAPER 7 or higher. Older versions can be downloaded from the full repository: https://raw.githubusercontent.com/nickvonkaenel/nvk-ReaScripts/main/index.xml
Provides:
  Data/**/*.lua
  Data/modules.pack
  Data/inv.cur
  [jsfx] *.jsfx
  [main] *.lua
--]]
SCRIPT_FOLDER = 'create'
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
