-- vim:foldlevel=0

--- HYPRLAND CONFIG ---

--- MONITORS {{{

hl.monitor({
    output   = "eDP-1",
    disabled = false,
    mode     = "preferred",
    position = "auto",
    scale    = "1.33",
    -- scale    = "1",
})

hl.monitor({
    output   = "HDMI-A-1",
    disabled = true,
    mode     = "2560x1440@60",
    position = "auto",
    scale    = "1.25",
    supports_hdr = -1,
})

-- }}}

--- AUTOSTART {{{

hl.on("hyprland.start", function () 
  hl.exec_cmd("wl-paste --type image --watch cliphist store & wl-paste --type text --watch cliphist store")
  -- hl.exec_cmd("clipse -listen")

  hl.exec_cmd("waybar & hyprpaper")
  hl.exec_cmd("kitty -1 --start-as=hidden")
  -- hl.exec_cmd("pidof emacs || emacs --daemon")
end)

-- }}}

--- CONFIGURATION {{{

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,
        border_size = 2,
        col = { active_border   = "#393552", inactive_border = "#000000" },
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding       = 0,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = false },
        blur = { enabled = false },
    },

    dwindle = { preserve_split = true },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        disable_splash_rendering = true,
    },
    xwayland = { force_zero_scaling = true },

    input = {
        kb_layout  = "us",
        kb_options = "ctrl:swapcaps,altwin:swap_lalt_lwin",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = { natural_scroll = true, scroll_factor = 0.3 },
    },
})

-- }}}

--- VARIABLES {{{
  
local term = "kitty -1"
local menu = "rofi -show combi"
local clip = "cliphist list | rofi -dmenu -display-columns 2 -p 'Clipboard' -show-icons | cliphist decode | wl-copy"
-- local clip = "kitty -1 --class clipse -e clipse"
local shut = "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
local shot = 'grim -g "$(slurp)" - | wl-copy'
local edit = "emacsclient -nc --alternate-editor='kitty --class neovim -e nvim'"

hl.env("XCURSOR_SIZE", "20")
hl.env("XCURSOR_THEME", "Capitaine")
hl.env("HYPRCURSOR_SIZE", "20")
hl.env("HYPRCURSOR_THEME", "Capitaine")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")

-- }}}

--- KEYBINDINGS {{{

hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd(shut))
hl.bind("SUPER + W"        , hl.dsp.window.close())
hl.bind("SUPER + F"        , hl.dsp.window.fullscreen())
hl.bind("SUPER + T"        , hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + MINUS"    , hl.dsp.dpms("on"))

hl.bind("SUPER + E"      , hl.dsp.exec_cmd(edit))
hl.bind("SUPER + V"      , hl.dsp.exec_cmd(clip))
hl.bind("SUPER + RETURN" , hl.dsp.exec_cmd(term))
hl.bind("SUPER + SPACE"  , hl.dsp.exec_cmd(menu))
hl.bind("SUPER + Print"  , hl.dsp.exec_cmd(shot))
hl.bind("SUPER + Delete", hl.dsp.exec_cmd("makoctl dismiss -a"))

hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

hl.bind("SUPER + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

hl.bind("SUPER + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind("SUPER + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("mpc --host=$HOME/.config/mpd/socket prev"))
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("mpc --host=$HOME/.config/mpd/socket next"))
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd("mpc --host=$HOME/.config/mpd/socket toggle"))
hl.bind("XF86AudioPause",       hl.dsp.exec_cmd("mpc --host=$HOME/.config/mpd/socket toggle"))

hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- }}}

--- ANIMATIONS {{{

hl.config({ animations = { enabled = false } })

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })
hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- }}}

--- RULES {{{

local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
   name  = "float-rules",
   match = { float = true },
   center = true,
   border_size = 2,
   border_color = "#393552",
   rounding    = 10,
})

hl.window_rule({
   name  = "neovim-kitty",
   match = { class = "^(neovim-kitty)$" },
   float  = true,
   center = true,
   size  = { "monitor_w * 0.9", "monitor_h * 0.8" },
})

hl.window_rule({
   name  = "pqiv",
   match = { class = "^(Pqiv)$" },
   float  = true,
   center = true,
   size  = { "monitor_w * 0.9", "monitor_h * 0.8" },
})

hl.window_rule({
   name  = "clipse",
   match = { class = "^(clipse)$" },
   float  = true,
   center = true,
   size  = { "monitor_w * 0.45", "monitor_h * 0.8" },
})

hl.window_rule({
   name  = "float_everything_center",
   match = { float = true },
   center = true,
})

-- }}}
