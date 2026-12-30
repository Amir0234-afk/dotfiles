-- SIGNALIS // Hyprland (Lua config, written against 0.57)
-- API reference: /usr/share/hypr/stubs/hl.meta.lua

---- PALETTE (taken from starship.toml, .zshrc and the wallpaper) ----
local red, blood, rust = "rgba(ff5555ff)", "rgba(950015ff)", "rgba(b0452aff)"
local dim              = "rgba(281428cc)"

local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "wofi --show drun"

---- MONITORS ----
-- eDP-1 and the USB-C port run off Intel; HDMI and DP-2 are wired to NVIDIA.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

---- ENVIRONMENT ----
hl.env("XCURSOR_THEME", "Breeze_Dark_Red")
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "kde")   -- Dolphin & co. keep their KDE colours
hl.env("XDG_MENU_PREFIX", "plasma-")    -- keeps Dolphin's "Open with" list populated

---- AUTOSTART ----
-- Started from here rather than as systemd user services, because those
-- would also start inside Plasma sessions.
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

---- LOOK AND FEEL ----
hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border   = { colors = { red, blood, rust }, angle = 45 },
            inactive_border = dim,
        },
        resize_on_border = true,
        layout = "dwindle",
    },
    decoration = {
        rounding = 0,           -- hard edges, terminal feel
        inactive_opacity = 0.94,
        shadow = { enabled = true, range = 14, render_power = 3, color = "rgba(57000b88)" },
        blur   = { enabled = true, size = 5, passes = 2, vibrancy = 0.15 },
    },
    dwindle = { preserve_split = true },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        background_color = "rgb(0d0a0b)",
    },
    input = {
        kb_layout  = "us,ir",
        kb_variant = ",winkeys",
        kb_options = "grp:win_space_toggle",
        follow_mouse = 1,
        touchpad = { natural_scroll = false },
    },
})

hl.curve("snap",   { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.animation({ leaf = "windows",    enabled = true, speed = 3,   bezier = "snap", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "linear", style = "popin 92%" })
hl.animation({ leaf = "border",     enabled = true, speed = 4,   bezier = "snap" })
hl.animation({ leaf = "fade",       enabled = true, speed = 2,   bezier = "linear" })
hl.animation({ leaf = "layers",     enabled = true, speed = 2,   bezier = "snap", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.5, bezier = "snap", style = "slide" })

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---- KEYBINDS (same letters as the old hyprland.conf) ----
local mod = "SUPER + "
local function run(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end

run(mod .. "Q", terminal)
run(mod .. "E", fileManager)
run(mod .. "R", menu)
run(mod .. "D", menu)
run(mod .. "B", "brave")
run(mod .. "L", "loginctl lock-session")
run(mod .. "SHIFT + V", "cliphist list | wofi --dmenu | cliphist decode | wl-copy")
run("Print", [[mkdir -p ~/Pictures/Screenshots && grim ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png]])
run("SHIFT + Print", [[grim -g "$(slurp)" - | wl-copy]])

hl.bind(mod .. "C", hl.dsp.window.close())
hl.bind(mod .. "M", hl.dsp.exit())
hl.bind(mod .. "F", hl.dsp.window.fullscreen())
hl.bind(mod .. "V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. "P", hl.dsp.window.pseudo())
hl.bind(mod .. "J", hl.dsp.layout("togglesplit"))

for _, d in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. d,            hl.dsp.focus({ direction = d }))
    hl.bind(mod .. "SHIFT + " .. d, hl.dsp.window.move({ direction = d }))
end

for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. key,               hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. "SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mod .. "S",          hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. "SHIFT + S",  hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mod .. "mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. "mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. "mouse:272",  hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. "mouse:273",  hl.dsp.window.resize(), { mouse = true })

local held, tap = { locked = true, repeating = true }, { locked = true }
run("XF86AudioRaiseVolume",  "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", held)
run("XF86AudioLowerVolume",  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", held)
run("XF86AudioMute",         "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", tap)
run("XF86AudioMicMute",      "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", tap)
run("XF86MonBrightnessUp",   "brightnessctl -e4 -n2 set 5%+", held)
run("XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-", held)
run("XF86AudioNext",  "playerctl next", tap)
run("XF86AudioPrev",  "playerctl previous", tap)
run("XF86AudioPlay",  "playerctl play-pause", tap)
run("XF86AudioPause", "playerctl play-pause", tap)

---- RULES ----
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({
    name = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})
hl.window_rule({ name = "float-network", match = { class = "^(nm-connection-editor|nm-applet)$" }, float = true })
hl.layer_rule({ name = "blur-panels", match = { namespace = "^(waybar|wofi|notifications)$" }, blur = true, ignore_alpha = 0.3 })
