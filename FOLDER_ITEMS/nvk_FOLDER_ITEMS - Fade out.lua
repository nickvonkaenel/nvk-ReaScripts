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
local function fadeout(item, cursorPos)
    -- a leftover automatic crossfade length (kept by copied items) overrides the manual length
    item.fadeoutlen_auto = 0
    if cursorPos < item.s then
        item.fadeoutpos = item.s + FADE_LENGTH_MIN
    elseif cursorPos > item.e then
        item.fadeoutlen = FADE_LENGTH_MIN
    else
        item.fadeoutpos = cursorPos
    end
    if not item.folder and FADE_OVERSHOOT then
        item:FadeOvershoot()
    else
        local available = math.max(0, item.fadeoutpos - item.s)
        if item.fadeinlen > available then
            item.fadeinlen = available
        end
        if item.fadeinlen_auto > available then
            item.fadeinlen_auto = available
        end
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
            mouseItem.fadeoutpos = cursorPos
            fadeout(mouseItem, cursorPos)
            fade_envelope(mouseItem, false)
            mouseItem:GroupSelect(true, true)
            mouseItem.sel = true
            return
        else
            mouseItem:GroupSelect(true, true)
        end
    else
        mouseItem:Select(true)
    end

    local items = Items.Selected()

    local init_fade_pos = items[1].fadeoutpos

    for i, item in ipairs(items) do
        local doFade = FADE_CHILD_LATCH_ALL or i == 1
        if FADE_CHILD_LATCH_SMART then
            if item.fadeoutpos > cursorPos or item.e == items[1].e or item.fadeoutpos == init_fade_pos then
                doFade = true
            end
        else -- default behavior, check if overlapping or shared edge
            if item.e >= cursorPos or item.e == items[1].e then
                doFade = true
            end
        end
        if doFade then
            fadeout(item, cursorPos)
        end
    end
end)
