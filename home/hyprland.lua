-- Hyprland settings. Reference: https://wiki.hypr.land/configuring/
local palette = require("palette")

local function rgba(colour, alpha)
    return "rgba(" .. colour .. alpha .. ")"
end


---- MONITORS ----

-- Each monitor's largest resolution, at its highest refresh rate.
hl.monitor({
    output   = "",
    mode     = "highres",
    position = "auto",
    scale    = "auto",
})


---- LOOK AND FEEL ----

hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 10,
        border_size = 2,
        col = {
            active_border   = rgba(palette.accent, "ff"),
            inactive_border = rgba(palette.surface0, "ff"),
        },
        resize_on_border = true,
        layout           = "dwindle",
    },

    decoration = {
        rounding = 10,
        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = rgba(palette.crust, "99"),
        },
        blur = {
            enabled = true,
            size    = 6,
            passes  = 2,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        disable_hyprland_logo   = true,
        force_default_wallpaper = 0,
    },
})

-- Short and smooth, so nothing feels like it's waiting on an animation.
hl.curve("easeOut", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })

hl.animation({ leaf = "global",     enabled = true, speed = 3, bezier = "easeOut" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 3, bezier = "easeOut", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "easeOut", style = "popin 90%" })
hl.animation({ leaf = "layers",     enabled = true, speed = 2, bezier = "easeOut", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "easeOut", style = "slide" })

-- Blur behind the bar, launcher and notifications.
for _, namespace in ipairs({ "waybar", "launcher", "notifications" }) do
    hl.layer_rule({
        match        = { namespace = namespace },
        blur         = true,
        ignore_alpha = 0.2,
    })
end


---- INPUT ----

hl.config({
    input = {
        kb_layout    = "us",
        repeat_delay = 200,
        repeat_rate  = 30,
        follow_mouse = 1,
    },
})


---- KEYBINDINGS ----

local mod = "SUPER"

local function run(keys, command, flags)
    hl.bind(keys, hl.dsp.exec_cmd(command), flags)
end

-- Apps
run(mod .. " + Return", "alacritty")
run(mod .. " + B",      "firefox")
run(mod .. " + R",      "fuzzel")
run(mod .. " + Space",  "fuzzel")
run(mod .. " + V",      "clipboard-menu")

-- Session
run(mod .. " + Escape",    "loginctl lock-session")
run(mod .. " + SHIFT + E", "power-menu")
hl.bind(mod .. " + CTRL + R", hl.dsp.reload_config())

-- Screenshots
run(mod .. " + SHIFT + S", "screenshot area")
run("Print",               "screenshot screen")

-- Windows
hl.bind(mod .. " + W", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + S", hl.dsp.layout("togglesplit"))

-- Vim keys or arrows: focus, move with SHIFT, resize with CTRL
local directions = {
    { keys = { "H", "left" },  name = "left",  x = -40, y = 0 },
    { keys = { "J", "down" },  name = "down",  x = 0,   y = 40 },
    { keys = { "K", "up" },    name = "up",    x = 0,   y = -40 },
    { keys = { "L", "right" }, name = "right", x = 40,  y = 0 },
}
for _, d in ipairs(directions) do
    for _, key in ipairs(d.keys) do
        hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = d.name }))
        hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = d.name }))
        hl.bind(mod .. " + CTRL + " .. key,
            hl.dsp.window.resize({ x = d.x, y = d.y, relative = true }), { repeating = true })
    end
end

-- Workspaces 1-10 (0 is 10). SHIFT takes the window along.
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad: a hidden workspace that drops over the current one
hl.bind(mod .. " + grave",         hl.dsp.workspace.toggle_special("scratch"))
hl.bind(mod .. " + SHIFT + grave", hl.dsp.window.move({ workspace = "special:scratch" }))

-- Drag to move (left button) or resize (right button)
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media keys, which also work on the lock screen
run("XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", { locked = true, repeating = true })
run("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",      { locked = true, repeating = true })
run("XF86AudioMute",        "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",     { locked = true })
run("XF86AudioPlay",        "playerctl play-pause",                           { locked = true })
run("XF86AudioNext",        "playerctl next",                                 { locked = true })
run("XF86AudioPrev",        "playerctl previous",                             { locked = true })


---- WINDOW RULES ----

hl.window_rule({
    name           = "ignore-maximize-requests",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "float-small-tools",
    match = { class = "^(com.saivert.pwvucontrol|nmtui)$" },
    float = true,
})

-- From Hyprland's example config: fixes dragging in XWayland apps.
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

-- Printscreen
hl.bind("Print", hl.dsp.exec_cmd("grimblast --freeze copy area"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grimblast --freeze save area - | satty -f --copy-command wl-copy -o ~/Pictures/Screenshots/%Y%m%d_%H%M%S.png"))
