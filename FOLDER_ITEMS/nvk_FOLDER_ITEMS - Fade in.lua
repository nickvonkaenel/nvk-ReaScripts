-- @noindex
-- SETUP --
r = reaper
SEP = package.config:sub(1, 1)
DATA_PATH = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. SEP
dofile(DATA_PATH .. 'functions.lua')
if not functionsLoaded then
    return
end
-- SCRIPT ---
local r = reaper
---@param item Item
---@param cursorPos number
local function fadein(item, cursorPos)
    -- a leftover automatic crossfade length (kept by copied items) overrides the manual length
    item.fadeinlen_auto = 0
    if cursorPos > item.e then
        item.fadeinpos = item.e - FADE_LENGTH_MIN
    elseif cursorPos < item.pos then
        item.fadeinlen = FADE_LENGTH_MIN
    else
        item.fadeinpos = cursorPos
    end
    if not item.folder and FADE_OVERSHOOT then
        item:FadeOvershoot()
    end
end

local fade_envelope = LuaFile.DoFile(DATA_PATH .. 'fade_envelope.lua')

run(function()
    local mouseItem, cursorPos = Item.NearestToMouse()
    if not mouseItem or not cursorPos then
        return
    end
    if mouseItem.folder then
        if FADE_FOLDER_ENVELOPE then
            mouseItem.fadeinpos = cursorPos
            fadein(mouseItem, cursorPos)
            fade_envelope(mouseItem, true)
            mouseItem:GroupSelect(true, true)
            return
        else
            mouseItem:GroupSelect(true, true)
        end
    else
        mouseItem:Select(true)
    end

    local items = Items.Selected()

    local init_fade_pos = items[1].fadeinpos

    for i, item in ipairs(items) do
        local doFade = FADE_CHILD_LATCH_ALL or i == 1
        if FADE_CHILD_LATCH_SMART then
            if item.fadeinpos < cursorPos or item.pos == items[1].pos or item.fadeinpos == init_fade_pos then
                doFade = true
            end
        else -- default behavior, check if overlapping or shared edge
            if item.pos <= cursorPos or item.pos == items[1].pos then
                doFade = true
            end
        end
        if doFade then
            fadein(item, cursorPos)
        end
    end
end)
