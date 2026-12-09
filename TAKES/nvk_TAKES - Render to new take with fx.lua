-- @noindex
-- USER CONFIG --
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
    local items = Items()

    if #items > 5 and r.ShowMessageBox('Render ' .. #items .. ' items?', 'Confirm', 1) == 2 then
        return
    end

    for _, item in ipairs(items) do
        local take = item.take
        local playrate = take and take.playrate
        local render_length = take and take.srclen / playrate
        if render_length and render_length > 0 and render_length < math.huge then
            item:Select(true)
            local fadeinlen = item.fadeinlen
            local fadeoutlen = item.fadeoutlen
            local fade_shapes = FadeShape.Capture(r, item.item)
            local name = take.name
            local offset = take.offset
            local pos = item.pos
            local length = item.len
            item.offset = 0
            item.len = render_length
            local newOffset = offset / playrate
            -- local takemarkers = take.takemarkers
            r.Main_OnCommand(40209, 0) -- Item: Apply track/take FX to items
            local newtake = item.take
            assert(newtake, 'newtake is nil')
            take.offset = offset
            take:SetAllFXOffline(true)
            item.fadeinlen = fadeinlen
            item.fadeoutlen = fadeoutlen
            FadeShape.Apply(r, item.item, fade_shapes)
            newtake.name = name
            newtake.offset = newOffset
            item.pos = pos
            item.len = length
            item.vol = 1
            newtake:Clips()
        end
    end
    items:Select()
end)
