-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

hl.on("hyprland.start", function () 
  -- hl.exec_cmd("nm-applet")
  -- hl.exec_cmd("quickshell")
  hl.exec_cmd("/usr/lib/pam_kwallet_init")
  hl.exec_cmd("noctalia")
  -- hl.exec_cmd("waybar")
  -- hl.exec_cmd("mako")
  -- hl.exec_cmd("hyprpaper")
  hl.exec_cmd("flameshot")
  hl.exec_cmd("fcitx5")
  hl.exec_cmd("syncthing --no-browser")
  hl.exec_cmd("bitwarden")
  hl.exec_cmd("systemctl --user start hyprpolkitagent.service")
end)

