-- @noindex
-- Trim each selected audio item to its first visible detected variation.
-- SETUP --
local r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT --
run(function()
    for _, item in ipairs(Items().audio) do
        TrimToFirstVariation(item)
    end
end)
