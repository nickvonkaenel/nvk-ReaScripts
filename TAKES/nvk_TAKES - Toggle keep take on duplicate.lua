-- @noindex
-- Marks the selected audio items so Duplicate items and select next take SMART copies them without changing take. When
-- every selected item is already marked, unmarks them. The mark has no display of its own, so a tooltip reports it.
-- The mark is saved on the item and carried by its copies. Only that action reads it: Select next, previous and random
-- take, and VARIATIONS, still change a marked item's take.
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
    local items = Items.Selected().audio
    if #items == 0 then
        return
    end
    local keep = false
    for _, item in ipairs(items) do
        if not KeepsTakeOnDuplicate(item) then
            keep = true
            break
        end
    end
    for _, item in ipairs(items) do
        SetKeepTakeOnDuplicate(item, keep)
    end
    local x, y = r.GetMousePosition()
    local count = #items == 1 and '1 item' or #items .. ' items'
    local message = keep and 'Keep take when duplicating: ' or 'Select next take when duplicating: '
    r.TrackCtl_SetToolTip(message .. count, x + 16, y + 16, true)
end)
