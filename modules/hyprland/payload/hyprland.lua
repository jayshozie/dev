-- Copyright (C)  2026  Emir Baha YILDIRIM
--
-- This program is free software: you can redistribute it and/or modify
-- it under the terms of the GNU General Public License as published by
-- the Free Software Foundation, either version 3 of the License, or
-- (at your option) any later version.
--
-- This program is distributed in the hope that it will be useful,
-- but WITHOUT ANY WARRANTY; without even the implied warranty of
-- MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-- GNU General Public License for more details.
--
-- You should have received a copy of the GNU General Public License
-- along with this program.  If not, see <https://www.gnu.org/licenses/>.

---------------
-- Variables --
---------------
local home = "/home/jaysh"
local pics = home .. "/pics"
local screenshots = pics .. "/screenshots"
local src = home .. "/src"
-- -- In case we need them:
-- local dev_env = home .. '/dev'
-- local projects = home .. '/projects'
-- local downloads = home .. '/Downloads'

--------------
-- Monitors --
--------------
local builtin_monitor = "eDP-1"
local external_monitor = "HDMI-A-1"
-- Built-In Display
hl.monitor({
  output = builtin_monitor,
  mode = "2560x1600@240",
  position = "auto",
  scale = 1.33,
  transform = 0,
})
-- External 1080p Monitor
hl.monitor({
  output = external_monitor,
  mode = "1920x1080@60",
  position = "auto-left",
  scale = 1,
  transform = 0,
})
-- TV at an Airbnb. This is here as a reminder for me to think about refresh
-- rates when there are problems with external monitors. Took me over 30 minutes
-- to realize that it simply didn't support 1080p@60, because the TV *did*
-- report 1080p@60 as a valid configuration. Fuck Arcelik/Beko.
-- hl.monitor({
--     output = external_monitor,
--     mode = "1920x1080@30",
--     position = "auto-up",
--     scale = 1,
--     transform = 0,
-- })

---------------------
-- Workspace Rules --
---------------------
for i = 1, 10 do
  local monitor_name
  if i ~= 3 then
    monitor_name = "eDP-1"
  else
    monitor_name = "HDMI-A-1"
  end
  hl.workspace_rule({
    workspace = i,
    monitor = monitor_name,
  })
end

--------------
-- Programs --
--------------
local terminal = "alacritty"
local fileManager = "thunar"
local drun = "rofi -show drun"
local notifs = "makoctl history | rofi -dmenu"
local browser = "librewolf"
local waybar = src .. "/upstream/waybar/build/waybar"
local notif_daemon = "mako"
local auth_agent = "/usr/bin/rofi-polkit-agent"
local wallpaper_mgr = "hyprpaper"

---------------
-- Autostart --
---------------
-- stylua: ignore start
hl.on("hyprland.start", function()
  hl.exec_cmd("tmux start")
  hl.exec_cmd("alacritty -e tmux new-session -A -s dev")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd(waybar)
  hl.exec_cmd(notif_daemon) -- notification daemon
  hl.exec_cmd(auth_agent) -- auth agent
  hl.exec_cmd(wallpaper_mgr) -- wallpaper manager
  hl.exec_cmd("hypridle")
  hl.exec_cmd('cd "${XDG_DATA_HOME}/actual-budgeting" && actual-server') -- budgeting program's server
  hl.exec_cmd("wl-paste --watch cliphist store") -- cliphist
  hl.exec_cmd("sleep 3 && bluetoothctl connect 8C:0D:D9:19:43:B3")
  hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "Tokyonight-Dark"') -- for GTK3 apps
  hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"') -- for GTK4 apps
  -- hl.exec_cmd('protonvpn-app')
  ---@TODO: Uncomment the line below when support is added.
  hl.exec_cmd("hypr-session restore")
end)
-- stylua: ignore end

---------------------------
-- Environment Variables --
---------------------------
hl.env("AQ_DRM_DEVICES", "/dev/dri/intel-igpu:/dev/dri/nvidia-dgpu")
hl.env("GRIM_DEFAULT_DIR", screenshots)
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_SCALE_FACTOR", "1.0")

-------------------
-- Look and Feel --
-------------------
hl.config({
  general = {
    gaps_in = 0,
    gaps_out = 0,
    -- gaps_in = 5,
    -- gaps_out = 10,
    border_size = 1,

    col = {
      active_border = {
        colors = {
          "rgba(7aa2f7ee)",
          "rgba(bb9af7ee)",
        },
        angle = 45,
      },
      inactive_border = "rgba(515c7eaa)",
    },
    resize_on_border = true,
    allow_tearing = false,
    layout = "dwindle",

    snap = {
      enabled = true,
    },
  },

  decoration = {
    rounding = 0,
    -- rounding = 12,
    rounding_power = 2,

    active_opacity = 1.0,
    -- inactive_opacity = 0.65,
    inactive_opacity = 1.0,

    shadow = {
      enabled = false,
      range = 4,
      render_power = 3,
      color = "rgba(1a1a1aee)",
    },

    blur = {
      enabled = true,
      size = 2,
      passes = 2,
      noise = 0.0117,
      contrast = 0.8916,
      brightness = 0.5,
      vibrancy = 0.1696,
      vibrancy_darkness = 0.0,
    },
  },

  animations = {
    enabled = false,
  },

  dwindle = {
    preserve_split = true,
  },

  master = {
    new_status = "master",
  },

  scrolling = {
    fullscreen_on_one_column = true,
  },

  misc = {
    force_default_wallpaper = -1,
    disable_hyprland_logo = false,
    disable_splash_rendering = true,
  },

  input = {
    kb_layout = "us,tr",
    kb_variant = "dvorak",
    kb_model = "",
    kb_options = "",
    -- kb_options = "grp:alt_shift_toggle",
    kb_rules = "",

    numlock_by_default = true,
    repeat_rate = 35,
    repeat_delay = 300,

    follow_mouse = 1,

    sensitivity = 0.0,
    accel_profile = "adaptive",
    force_no_accel = false,

    touchpad = {
      natural_scroll = true,
    },
  },

  xwayland = {
    force_zero_scaling = true,
  },
})

--------------
-- Gestures --
--------------
hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})

-------------
-- Devices --
-------------
hl.device({
  name = "e-signal-usb-gaming-mouse",
  sensitivity = -0.093,
  accel_profile = "flat",
})

-- stylua: ignore start
-----------------
-- Keybindings --
-----------------
-- Open tmux
local main_mod = "SUPER"
hl.bind(
  main_mod .. " + T",
  hl.dsp.exec_cmd(terminal .. ' -e tmux attach')
)
-- Open the Alacritty w/o tmux
hl.bind(
  main_mod .. " + SHIFT + T",
  hl.dsp.exec_cmd(terminal)
)
-- Close the active window
hl.bind(
  main_mod .. " + C",
  hl.dsp.window.close()
)
-- Shutdown hyprland
-- hl.bind(
--   main_mod .. ' + M',
--   hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
-- )
-- Open the file manager
hl.bind(
  main_mod .. " + E",
  hl.dsp.exec_cmd(fileManager)
)
-- Toggle float
hl.bind(
  main_mod .. " + V",
  hl.dsp.window.float({ action = "toggle" })
)
-- Run `rofi -show drun`
hl.bind(
  main_mod .. " + R",
  hl.dsp.exec_cmd(drun)
)
hl.bind(
  main_mod .. " + SHIFT + N",
  hl.dsp.exec_cmd(notifs)
)
-- Toggle pseudo
hl.bind(
  main_mod .. " + P",
  hl.dsp.window.pseudo({ action = "toggle" })
)
-- Toggle split
hl.bind(
  main_mod .. " + SHIFT + J",
  hl.dsp.layout("togglesplit") -- @FIXME: may be deprecated, test needed
)
-- Run the browser
hl.bind(
  main_mod .. " + B",
  hl.dsp.exec_cmd(browser)
)
-- Take a screenshot
hl.bind(
  main_mod .. " + SHIFT + S",
  hl.dsp.exec_cmd(
    'grim -g "$(slurp)" - | tee '
      .. screenshots
      .. "/screenshot_$(date +%Y%m%d_%H%M%S).png | wl-copy"
  )
)
-- Show the clipboard history
hl.bind(
  main_mod .. " + SHIFT + C",
  hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy")
)
-- Toggle window fullscreen
hl.bind(
  main_mod .. " + F",
  hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })
)
-- Run hyprpicker color picker
hl.bind(
  main_mod .. " + ALT + C",
  hl.dsp.exec_cmd("hyprpicker -n -a -f hex")
)
-- Free Keybind to Use
-- hl.bind(
--   main_mod .. ' + SHIFT + Z',
--   hl.dsp.exec_cmd('')
-- )
-- Run hyprlock
hl.bind(
  main_mod .. " + BACKSPACE",
  hl.dsp.exec_cmd("hyprctl switchxkblayout all next")
)
hl.bind(
  main_mod .. " + SHIFT + L",
  hl.dsp.exec_cmd("hyprlock")
)
-- Run hyprlock when the laptop lid is closed
hl.bind(
  "switch:on:Lid Switch",
  hl.dsp.exec_cmd("hyprlock"),
  { -- options
    locked = true,
  }
)
hl.bind(
  main_mod .. " + H",
  hl.dsp.focus({ direction = "l" })
)
hl.bind(
  main_mod .. " + L",
  hl.dsp.focus({ direction = "r" })
)
hl.bind(
  main_mod .. " + K",
  hl.dsp.focus({ direction = "u" })
)
hl.bind(
  main_mod .. " + J",
  hl.dsp.focus({ direction = "d" })
)
for workspace = 1, 10 do
    -- Change focus
  local key = workspace % 10
  hl.bind(
    main_mod .. " + " .. key,
    hl.dsp.focus({
      workspace = workspace,
    })
  )
  -- Move the active window to a workspace
  hl.bind(
    main_mod .. " + SHIFT + " .. key,
    hl.dsp.window.move({
      workspace = workspace,
      follow = false,
    })
  )

  -- oh my god thank god this exists
  -- Send workspace to builtin_monitor
  hl.bind(
    main_mod .. " + CTRL + " .. key,
    hl.dsp.workspace.move({
      workspace = workspace,
      monitor = builtin_monitor
    })
  )
  -- Send workspace to external monitor
  hl.bind(
    main_mod .. " + CTRL + SHIFT + " .. key,
    hl.dsp.workspace.move({
      workspace = workspace,
      monitor = external_monitor
    })
  )
end
-- Swap the workspaces in monitor 1 and 2
hl.bind(
  main_mod .. " + SHIFT + W",
  hl.dsp.workspace.swap_monitors({
    monitor1 = builtin_monitor,
    monitor2 = external_monitor
  })
)
-- Move the window around with the mouse when main_mod and LMB is pressed
hl.bind(
  main_mod .. " + mouse:272", -- LMB
  hl.dsp.window.drag(),
  { -- options
    mouse = true,
  }
)
-- Resize the window with the mouse when main_mod and RMB is pressed
hl.bind(
  main_mod .. " + mouse:273", -- RMB
  hl.dsp.window.resize(),
  { -- options
    mouse = true,
  }
)
-- Mute output audio via FN+F5
hl.bind(
  "XF86AudioMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { -- options
    repeating = true,
    locked = true,
  }
)
-- Volume down 5% via FN+F6
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { -- options
    repeating = true,
    locked = true,
  }
)
-- Volume up 5% via FN+F7
hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),
  { -- options
    repeating = true,
    locked = true,
  }
)
-- XF86AudioMicMute FN key doesn't exist on HP Omen Max laptop keyboards
-- hl.bind(
--   "XF86AudioMicMute",
--   hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
--   { -- options
--     repeating = true,
--     locked = true,
--   }
-- )
-- Brightness doesn't work on HP Omen Max with the built-in monitor
-- hl.bind(
--   'XF86MonBrightnessUp',
--   hl.dsp.exec_cmd('brightnessctl -e4 -n2 set 5%+')
-- )
-- hl.bind(
--   'XF86MonBrightnessDown',
--   hl.dsp.exec_cmd('brightnessctl -e4 -n2 set 5%-')
-- )

-- Spotify controls
local playerctl = "playerctl"
local playerctl_next = playerctl .. " next"
local playerctl_next_spotify = playerctl_next .. " --player spotify"
local playerctl_previous = playerctl .. " previous"
local playerctl_previous_spotify = playerctl_previous .. " --player spotify"
local playerctl_helper = home .. "/.local/bin/scripts/playerctl-helper"
hl.bind(
  "CONTROL + ALT + space",
  hl.dsp.exec_cmd(playerctl_helper),
  { -- options
    locked = true,
  }
)
hl.bind(
  "CONTROL + ALT + N",
  hl.dsp.exec_cmd(playerctl_next_spotify),
  { -- options
    locked = true,
  }
)
hl.bind(
  "CONTROL + ALT + P",
  hl.dsp.exec_cmd(playerctl_previous_spotify),
  { -- options
    locked = true,
  }
)
hl.bind("XF86AudioNext",
  hl.dsp.exec_cmd(playerctl_next_spotify),
  { -- options
    repeating = true,
    locked = true,
  }
)
hl.bind(
  "XF86AudioPrev",
  hl.dsp.exec_cmd(playerctl_previous_spotify),
  { -- options
    repeating = true,
    locked = true,
  }
)
-- Player play with FN+F8
hl.bind("XF86AudioPlay",
  hl.dsp.exec_cmd(playerctl_helper),
  { -- options
    repeating = true,
    locked = true,
  }
)
-- Player pause with FN+F8
hl.bind("XF86AudioPause",
  hl.dsp.exec_cmd(playerctl_helper),
  { -- options
    repeating = true,
    locked = true,
  }
)
------------------------
-- Special Workspaces --
------------------------
local ws_gaps_in = 20
local ws_gaps_out = 40
local workspace_programs = {
  ["special:spotify"] = {
    ws_name = "spotify",
    cmd_name = "spotify-launcher",
    display_name = "Spotify",
    bind_key = "M",
    gaps = {
      i = ws_gaps_in,
      o = ws_gaps_out,
    },
    rules = {},
  },
  ["special:torrent"] = {
    ws_name = "torrent",
    cmd_name = "qbittorrent",
    display_name = "qBittorrent",
    bind_key = "Q",
    gaps = {
      i = ws_gaps_in,
      o = ws_gaps_out,
    },
    rules = {},
  },
  ["special:discord"] = {
    ws_name = "discord",
    cmd_name = "discord",
    display_name = "Discord",
    bind_key = "D",
    gaps = {
      i = ws_gaps_in,
      o = ws_gaps_out,
    },
    rules = {},
  },
}
for ws, spec in pairs(workspace_programs) do
  hl.workspace_rule({
    workspace = ws,
    default = false,
    default_name = spec.display_name,
    gaps_in = spec.gaps.i,
    gaps_out = spec.gaps.o,
  })
  hl.bind(main_mod .. " + SHIFT + " .. spec.bind_key,
    hl.dsp.window.move({
        workspace = ws
    })
  )
  hl.bind(main_mod .. " + " .. spec.bind_key,
    hl.dsp.workspace.toggle_special(spec.ws_name)
  )
end
hl.on("workspace.created", function(ws)
  if not ws.is_empty then
    return
  end
  local spec = workspace_programs[ws.addressable_name]
  if not spec then
    return
  end
  local shallow_rules = {}
  for k, v in pairs(spec.rules) do
    shallow_rules[k] = v
  end
  shallow_rules.workspace = ws.addressable_name .. " silent"
  hl.exec_cmd(spec.cmd_name, shallow_rules)
end)

----------------------------
-- Windows and Workspaces --
----------------------------
-- To Disable:
-- local suppressMaximizeRule = hl.window_rule({
hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})
-- To Disable:
-- suppressMaximizeRule:set_enabled(false)

-- To Disable:
-- local fixWaylandDrags = hl.window_rule({
hl.window_rule({
  -- Fix some dragging issues with XWayland
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },

  no_focus = true,
})
-- To Disable:
-- fixWaylandDrags:set_enabled(false)

-- To Disable:
-- local hyprlandRunWindowRule = hl.window_rule({
hl.window_rule({
  -- Hyprland-run windowrule
  name = "move-hyprland-run",
  match = { class = "hyprland-run" },

  move = "20 monitor_h-120",
  float = true,
})
-- To Disable:
-- hyprlandRunWindowRule:set_enabled(false)

-- stylua: ignore start
---------------------------
-- Curves And Animations --
---------------------------
------------
-- Curves --
------------
-- Custom Curves
hl.curve("creamy", { type = "bezier", points = { { 0.05, 0.09 }, { 0.1, 1.0 } } })
hl.curve("bounce", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("smoothOut", { type = "bezier", points = { { 0.36, 0 }, { 0.66, -0.56 } } })
-- Default Curves
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

----------------
-- Animations --
----------------
-- Custom Animations
-- -- Creamy & Fast Animations
-- hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "creamy", style = "popin 90%", })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "creamy", style = "popin 90%", })
-- hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "creamy", })
-- hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "creamy" })
-- hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "creamy", style = "fade", })
-- hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "linear" })
-- hl.animation({ leaf = "borderangle", enabled = true, speed = 30, bezier = "creamy", style = "loop", })
-- -- Bouncy Boi Animations
-- hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "bounce", style = "popin 80%", })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "smoothOut", style = "popin 80%", })
-- hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "bounce", })
-- hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default", })
-- hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "linear", style = "loop", })
-- hl.animation({ leaf = "fade", enabled = true, speed = 10, bezier = "default" })
-- hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "bounce", style = "slide", })
-- Default Animations
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default", })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint", })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint", })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%", })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%", })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear", })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear", })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint", style = "fade", })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "linear", style = "fade", })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.15, bezier = "linear", style = "fade", })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear", })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear", })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade", })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade", })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade", })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick", })
-- stylua: ignore end
