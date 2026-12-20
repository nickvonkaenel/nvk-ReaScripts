-- @noindex
-- Renders the selected items with the preset at tab position 2 in Render SMART, without opening its window.
local sep = package.config:sub(1, 1)
local data_path = debug.getinfo(1, 'S').source:match('@(.+[/\\])') .. 'Data' .. sep
local render_smart_preset = dofile(data_path .. 'render_smart_preset.lua')
render_smart_preset(2)
