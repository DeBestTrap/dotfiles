-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

require("main.autostart")
require("main.env_vars")
require("main.permissions")
require("main.look_and_feel")
require("main.input")
require("main.keybinds")
require("main.windows")

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})

-- hyprmon: managed monitor profile include
require("hyprmon")

