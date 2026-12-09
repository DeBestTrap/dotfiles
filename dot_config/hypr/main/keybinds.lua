---------------------
---- KEYBINDINGS ----
---------------------
local vars = require("vars")

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
local speaker_led_path = "/home/tyler/.local/bin/toggle-speaker-led.sh"
local mic_led_path = "/home/tyler/.local/bin/toggle-mic-led.sh"

-- Misc keybinds
hl.bind(vars.mainMod .. " + Q", hl.dsp.exec_cmd(vars.terminal))
local closeWindowBind = hl.bind(vars.mainMod .. " + SHIFT + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(vars.mainMod .. " + E", hl.dsp.exec_cmd(vars.fileManager))
hl.bind(vars.mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(vars.mainMod .. " + R", hl.dsp.exec_cmd(vars.launcher))
hl.bind(vars.mainMod .. " + R", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
-- hl.bind(vars.mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(vars.mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(vars.mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Moving focus
hl.bind(vars.mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(vars.mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(vars.mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(vars.mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))
hl.bind(vars.mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(vars.mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(vars.mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(vars.mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(vars.mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(vars.mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end



-- Screen brightness controls using brightnessctl
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { description = "Brightness Up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { description = "Brightness Down" })

-- Close lid and lock
    -- hl.dsp.exec_cmd(speaker_led_path .. "&&" .. mic_led_path .. " && pidof hyprlock || hyprlock"),
hl.bind(
    "switch:on:Lid Switch",
    hl.dsp.exec_cmd(speaker_led_path .. "&&" .. mic_led_path),
    { locked = true }
)
hl.bind(
    "ALT + SHIFT + L",
    hl.dsp.exec_cmd("pidof hyprlock || hyprlock"),
    { locked = true }
)


-- Example special workspace (scratchpad)
hl.bind(vars.mainMod .. " + W",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(vars.mainMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = "special:magic" }))

-- Example special workspace (scratchpad)
hl.bind(vars.mainMod .. " + D",         hl.dsp.workspace.toggle_special("magic2"))
hl.bind(vars.mainMod .. " + SHIFT + D", hl.dsp.window.move({ workspace = "special:magic2" }))

-- Scroll through existing workspaces with vars.mainMod + scroll
hl.bind(vars.mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(vars.mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with vars.mainMod + LMB/RMB and dragging
hl.bind(vars.mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(vars.mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && " .. speaker_led_path),     { locked = true, repeating = true }) -- t14s / also visudo
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && " .. mic_led_path),   { locked = true, repeating = true }) -- t14 / also visudo
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Flameshot screenshot
hl.bind(vars.mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("flameshot gui"))
hl.bind("Print", hl.dsp.exec_cmd("flameshot full -c"))

-- hl.bind("Print", function()
--     local mon = hl.get_active_monitor()
--     local n = mon and mon.id or 0
--     hl.exec_cmd("sleep 0.2 && flameshot screen --number " .. n .. " --edit")
-- end)

hl.bind(vars.mainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

