--[[
Description: nvk_SEARCH
Version: 2.7.0
About:
    # nvk_SEARCH

    This script is used to quickly search for FX, chains, actions, projects, etc in Reaper. Requires REAPER 7 or higher.
Author: nvk
Links:
    REAPER forum thread https://forum.cockos.com/showthread.php?t=286729
    User Guide: https://nvk.tools/docs/search
Changelog:
    2.7.0
        - Center FX windows on screen (Preferences > FX): open the plug-in window or FX chain in the middle of its display after adding an FX or choosing a Project FX result
        - Add an FX once to each folder track instead of to every selected folder item, with its bypass automated to run only over those items. Turn on Add to folder track for folder items in Preferences > FX.
        - Replace selected effects with an FX chain, and assign a shortcut to Replace focused FX
        - Open a project result with its FX offline, in the current or a new tab (REAPER 7.79 or later)
        - Keep a separate sidebar, Visual FX and result row style for each SEARCH action with Remember display per launcher in Preferences > Startup
        - Keep the sidebar's edge under the pointer while resizing it at any zoom level
        - Keep the names of deeply nested tags and folders readable in a narrow sidebar
        - Drag the sidebar narrower than before: long names are shortened, with the full name in a tooltip
        - Shift+double-click a result to add it and keep SEARCH open
        - Keep window focused (Preferences > FX) now also returns focus to SEARCH after Shift+Enter, without Stay open turned on
    2.6.1
        - Match REAPER when docked is back in Preferences: turn it on to use REAPER's background color while SEARCH is docked
        - Find a setting in Preferences: type in Search settings to see matches from every page, including words from a setting's description, and change them right in the results
        - See every setting you have changed on the new Changed page in Preferences, and reset any of them to its default with one click
        - Open FX and action searches faster in large projects. With the latest nvk_API, type while the first index builds and refresh unchanged projects and directories faster.
        - Typed searches stay inside the tag, folder or FX category selected in the sidebar again. Turn off Search within the selected tag or folder in Preferences to search everything as you type.
        - Explain why a startup option is unavailable
        - Search FX by REAPER category, so typing reverb also finds ValhallaShimmer. Turn off Include FX categories in Preferences to search without categories.
    2.5.1
        - Add search history: click the search field's magnifier, choose Search history in the palette menu or use its shortcut to bring back an earlier search with its filter and scope; star searches to keep them at the top
        - Add the Project FX filter (key X, or the nvk_SEARCH - Project FX action) to find any effect already in the project, including take, input, monitoring and container chains, and open its window or FX chain
        - Use Replace selected effects from the right-click menu or a shortcut to replace selected rows in one undo step, keeping their order, bypass, offline, parallel and wet/dry settings
        - Insert into the focused FX chain even when it is empty or has no selected effect
        - See newly scanned plug-ins in an open SEARCH within a second
        - Visual FX: choose Fitted to see each whole plug-in interface in an even grid with a blurred backdrop, show FX chains and track templates as mosaics, and paste or set custom images for effects and scripts, including image files copied from your file manager
        - Keep Visual FX previews generating on Windows when the screenshot folder check fails
        - Navigate the sidebar from the keyboard: Ctrl+Right/Left expands or collapses the selected category, and Cmd+Up/Down (macOS) or Ctrl+Up/Down (Windows and Linux) selects the previous or next visible row. Both shortcuts can be changed in Preferences
        - New Results settings: show or hide FX developer names and the New section in blank searches, list the effects inside FX chains and track templates, show secondary details beside result names, and choose whether the favorite heart and More actions appear only on hover
        - Add Include REAPER's recent projects (Settings > Projects) to list only projects from your project directories and tags
        - Sort projects in collections by last modification date, and list project templates kept in subfolders of ProjectTemplates
        - Add Name tracks after added FX (Settings > FX, off by default) to name tracks after the FX or FX chain you add
        - Add Edit in ReaScript editor to a script's right-click menu and the bindable shortcuts
        - Select text in the command palette, or drag the palette from the empty space around a query
        - Right-click Max recent results or Max suggested results to reset them, and double-click to type a value
        - Confirm clearing directories, tags and ranking history inside SEARCH
        - Get a free key opens the email form on the SEARCH page directly, and the reminder hides once the key is entered
        - Keep the Search color palette when docked
        - Fix FX categories, developers and folders missing for plug-ins whose file names contain parentheses or other punctuation
        - Fix MiniMenu reopening off-screen with Last position enabled, and hide its launcher from Recent Actions
        - Fix the sidebar edge drifting from the pointer while resizing, the Preferences Zoom drag letting go, and stray spaces in new instrument track names
        - The Fitted backdrop and the fastest Project FX and plug-in refresh results need the latest nvk_API
    2.2.2
        - Clarify installer instructions when nvk_SHARED is missing or needs an update
    2.2.1
        Search and browse
            - Redesign results with compact and detailed views, clearer metadata and a resizable Browse and Tags sidebar
            - Add an optional sidebar Add button showing where results will go, with more FX insertion options
            - Rename collections to Tags; tag results from their context menu and assign custom icons and colors
            - Add Tab-to-browse filters, visible search scopes, Suggested results, a New filter and optional recency/frequency ranking
            - Improve fuzzy matching, synonyms and relevance sorting, and explain which settings and extensions fuzzy matching needs
            - Search by action shortcut, assign shortcuts from results and view toggle states
            - Add searches for Project Templates, Subprojects, Take Markers and individual FX formats
            - Respect REAPER's Hidden FX folder in REAPER 7.83 and later
            - Double-click the header to collapse SEARCH; typing or launching it again expands it
            - Ctrl+R performs a full refresh and rescan; use the heart button to favorite results
        nvk_MINIMENU and Visual FX
            - Add a keyboard-driven launcher with folders, shortcuts, recents, a Chain Library, persistent and stay-open modes
            - Import and export layouts, REAPER toolbars and FX favorites; undo, redo, repeat or randomize commands
            - Browse FX with thumbnails or full-interface previews, bulk capture, custom PNGs and graphical JSFX
            - Recapture screenshots for multiple selected effects, including selections across plug-in formats
            - Insert into FX containers, target or replace focused chains and reveal plug-in paths
            - Show Visual FX cards with names below their previews; capture screenshots of scripts as well as effects
            - Open preview layout and capture settings beside Visual results; resize previews with Ctrl/Cmd+scroll
            - Visual FX requires the nvk_API extension package from ReaPack
        Improvements and fixes
            - Keep launch shortcuts from reaching REAPER when reopening SEARCH
            - Build the index in the background and improve large-library performance, keyboard navigation and drag-and-drop
            - Save tags, favorites and settings as they change so a REAPER crash no longer loses them
            - Keep narrow windows readable, confirm tag removal and keep MiniMenu entries stationary when batch actions appear
            - Keep persistent searches, filters, favorites and project results current after reopening, rescanning or changing projects
            - Fix the New filter disappearing after rescans and searches ignoring the character after a closing quote
            - Fix Enter on scrolled-out results, FX-slot actions, Clear folders and inserting AU plug-ins without manufacturer names
            - Fix MiniMenu FX-favorites import and removed project directories remaining searchable
            - Fix errors with pinned folders, deleted project objects, saved settings without ReaPack and Windows paths with non-English characters
            - Apply Instrument tracks auto-arm when selected to existing tracks receiving an instrument
    1.20.0
        Added 'Take Marker' as a result type
        Fix error when adding fx to a folder with the right click menu when an empty folder name exists
    1.19.1
        Improve behavior when nvk_SEARCH is set to always on top and a project is loaded with prompts in the same location as the script. Not completely fixed, recommend not using 'Always on Top' if possible
    1.19.0
        Updated layout for preferences window
        Reduce flicker when opening palette mode
    1.18.3
        Adding subprojects as a result type. Filter key for project templates is now 'n' instead of 's'.
    1.18.2
        Selecting multiple results and pressing enter will now add all of them properly
        Sidebar can now be moved to the right side of the window
        Font improvements
    1.18.1
        Fix for error when timestamps aren't parsed correctly
        New tracks added with drag and drop will now be selected and set to last touched in order to match behavior of the built-in FX browser
        Error when parsing smart fx folders with no string match
    1.18.0
        Compatibility with nvk_SHARED 4.0.0. Make sure to update all your scripts to the latest version.
    For full changelog, visit https://nvk.tools/docs/search#changelog
Provides:
    Data/**/*.lua
    Data/modules.pack
    [main] *.lua
--]]
STARTUP_TIME = reaper.time_precise()
SCRIPT_FOLDER = 'search'
r = reaper
if not r.APIExists('InsertTrackInProject') then
    r.MB('Please update to REAPER 7.18 or higher to use the script.', 'nvk_SEARCH', 0)
    return
end
-- Arm the launch keyboard guard inside the launching key's own event, before anything slow loads: until the new
-- window actually holds OS keyboard focus, keystrokes would otherwise fall through to REAPER's main window and run
-- whatever shortcuts they are bound to (github.com/cfillion/reaimgui/issues/26). While armed, the guard both blocks
-- and records the keys; Data/scripts/search/data/keyguard.lua replays them and releases the guard. nvk_API's ordered
-- native capture is preferred (typed order, repeats of the same key, a natively enforced deadline); js_ReaScriptAPI's
-- key intercept is the fallback. Either way the arm-time atexit frees the keyboard if loading fails before
-- keyguard.lua takes ownership by clearing the handoff global.
--
-- The guard is needed even on the nvk_GUI fork, which creates the window and gives it OS keyboard focus inside the
-- script's first defer callback (Present): keys typed during this synchronous load are dispatched from the event
-- queue to REAPER's main window as soon as this file returns, BEFORE the first defer tick can create the window.
-- No window or focus improvement can reach those keys; only intercepting them here, inside the launching key's own
-- event, can (verified 2026-08-31: with arming skipped on the fork, a Backspace+S burst still ran S's split
-- binding). The fork does shorten the guarded window and makes the focus-based release deterministic.
KEYGUARD_T0 = nil
KEYGUARD_NATIVE = nil
if r.APIExists('NVK_KeyCapture_Begin') and r.NVK_KeyCapture_Begin(2.5) then
    KEYGUARD_NATIVE = STARTUP_TIME
    r.atexit(function()
        if KEYGUARD_NATIVE then
            KEYGUARD_NATIVE = nil
            r.NVK_KeyCapture_End()
        end
    end)
elseif r.APIExists('JS_VKeys_Intercept') then
    KEYGUARD_T0 = STARTUP_TIME
    r.JS_VKeys_Intercept(-1, 1)
    r.atexit(function()
        if KEYGUARD_T0 then
            KEYGUARD_T0 = nil
            r.JS_VKeys_Intercept(-1, -1)
        end
    end)
end
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    -- This launch bounced: off the single-instance gate when the persistent instance will reopen (the gate leaves
    -- state at 'reopen'), or off a real load failure. Hand the armed guard to the running instance on a bounce and
    -- release it outright on a failure, so it can never outlive the launch it belonged to.
    local bounced = r.GetExtState('nvk_SEARCH', 'state') == 'reopen'
    if KEYGUARD_NATIVE then
        local t0 = KEYGUARD_NATIVE
        KEYGUARD_NATIVE = nil
        if bounced then
            -- The capture is global in the extension and its deadline is enforced natively, so the handoff is just
            -- an offer to take over polling; nothing here needs to stand watch.
            r.SetExtState('nvk_SEARCH', 'keyguard_native', tostring(t0), false)
        else
            r.NVK_KeyCapture_End()
        end
    elseif KEYGUARD_T0 then
        local t0 = KEYGUARD_T0
        KEYGUARD_T0 = nil
        local released = false
        local function release_guard()
            if released then
                return
            end
            released = true
            r.JS_VKeys_Intercept(-1, -1)
        end
        if not bounced then
            release_guard()
            return
        end
        r.atexit(release_guard)
        -- A crashed earlier handoff can leave a stale ADOPTED signal behind; it must not answer this offer.
        r.DeleteExtState('nvk_SEARCH', 'keyguard_adopted', false)
        r.SetExtState('nvk_SEARCH', 'keyguard', tostring(t0), false)
        local function watchdog()
            if r.HasExtState('nvk_SEARCH', 'keyguard_adopted') then
                -- The instance holds its own intercept now; dropping this one leaves the count above zero.
                r.DeleteExtState('nvk_SEARCH', 'keyguard_adopted', false)
                release_guard()
            elseif r.time_precise() - t0 > 1.0 then
                r.DeleteExtState('nvk_SEARCH', 'keyguard', false)
                release_guard()
            else
                r.defer(watchdog)
            end
        end
        watchdog()
    end
    return
end
