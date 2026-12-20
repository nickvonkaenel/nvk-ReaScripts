-- SOURCE --
-- BOILERPLATE --
-- Variant shim for a package that runs on FOLDER_ITEMS' bootstrap. It ships as source (the marker on line 1 tells
-- `compile` to copy it), locates the repository from its own real path, enters the FOLDER_ITEMS shim (a source
-- file too, which seeds LuaFile and runs the FOLDER_ITEMS bootstrap), then enters this package's own
-- Data/bootstrap.lua through LuaFile with this directory's absolute path. SHARED/tests/package_shim_test.lua
-- lists the variant shims and checks this shape.
local r = reaper
SUBPROJECT = true
local bootstrap_data_path = assert(debug.getinfo(1, 'S').source:match('^@?(.*[\\/])[^\\/]-$'))
local repository_path = bootstrap_data_path:match('^(.*[\\/])[^\\/]+[\\/]Data[\\/]$')
if not repository_path then
    r.MB('Could not determine the nvk-ReaScripts repository path from:\n' .. bootstrap_data_path, 'Error', 0)
    return
end
local functions_path = repository_path .. 'FOLDER_ITEMS' .. SEP .. 'Data' .. SEP .. 'functions.lua'
if r.file_exists(functions_path) then
    dofile(functions_path)
    if not functionsLoaded then
        return
    end
    if not FOLDER_ITEMS_VERSION or FOLDER_ITEMS_VERSION < 3.2 or type(LuaFile) ~= 'table' then
        functionsLoaded = nil
        r.MB('Please update nvk_FOLDER_ITEMS in order to use the script', 'Outdated File', 0)
        if r.ReaPack_BrowsePackages then
            r.ReaPack_BrowsePackages('nvk_FOLDER_ITEMS')
        end
        return
    end
else
    r.MB('Please install nvk_FOLDER_ITEMS in order to use the script', 'Missing File', 0)
    if r.ReaPack_BrowsePackages then
        r.ReaPack_BrowsePackages('nvk_FOLDER_ITEMS')
    end
    return
end
-- END VARIANT SHIM --

-- ReaPack puts a package's files in place one at a time and does not undo them when one fails, so this shim can be
-- here before the module pack that holds its bootstrap is.
if LuaFile.Exists and not LuaFile.Exists(bootstrap_data_path .. 'bootstrap.lua') then
    functionsLoaded = nil
    local package_name = 'nvk_' .. bootstrap_data_path:match('([^\\/]+)[\\/]Data[\\/]$')
    r.MB(
        package_name
            .. ' is only partly installed, because its last update did not finish. Please update it'
            .. (r.ReaPack_BrowsePackages and ' from ReaPack.' or ' with the nvk.tools Installer.'),
        'Error',
        0
    )
    if r.ReaPack_BrowsePackages then
        r.ReaPack_BrowsePackages(package_name)
    end
    return
end

LuaFile.DoFile(bootstrap_data_path .. 'bootstrap.lua')(bootstrap_data_path)
