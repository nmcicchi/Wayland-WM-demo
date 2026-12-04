local mod = "ALT"
local term = "alacritty"

hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 10,
    border_size = 2,
    layout = "dwindle",
  },
  decoration = {
    rounding = 6,
  },
  animations = {
    enabled = true,
  },
  input = {
    kb_options = "caps:swapescape",
    follow_mouse = 1,
  },
})

-- Spawn terminal & close active window
hl.bind(mod .. " + Return", hl.dsp.exec_cmd(term))
hl.bind(mod .. " + SHIFT + C", hl.dsp.window.close())

-- Move windows
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

-- Toggle floating & split
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + S", hl.dsp.exec_cmd("hyprctl dispatch layoutmsg togglesplit"))

-- Switch workspaces 1-3
for ws = 1, 3 do
  hl.bind(mod .. " + " .. ws, hl.dsp.focus({ workspace = tostring(ws) }))
end
