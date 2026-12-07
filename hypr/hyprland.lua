local snippets = require("snippets")
-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "",
    -- mode     = "preferred",
    mode     = "1920x1080@144",
    position = "auto",
    -- scale    = "auto",
    scale    = "1.0",
    bitdepth = 8
})


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal         = "rio" -- alacritty or rio
local fileManager      = "dolphin"
local menu             = "sherlock-gpui" -- wofi, rofi, tofi, yofi, hyprlauncher, walker, sherlock

-- Beyond here are my configurations:
local browser          = "zen-browser" -- zen or zen-browser depending on distribution

-- Status Bar
local statusBar        = "wayle" -- use either waybar, ashell, ironbar, or wayle

-- Wallpaper Backend
local wallpaperBackend = "awww" -- use either awww/swww or hyprpaper

-- Clipboard Manager
local clipboard        = "cursor-clip" -- either cliphist, clipvault, or cursor-clip

-- Matrix
-- can be cmatrix (the original), rsmatrix (the Rust version), and unimatrix (the Unicode version)
local matrix           = "cmatrix"

-- Text Editor
-- Can be Zed, Neovim, Kwrite, Kate, VSCode, Code, VSCodium, etc.
local textEditor       = "zeditor"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    -- polkit agent for hyprland
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

    -- For auto-mounting removable media
    hl.exec_cmd("udiskie")
    -- idle management daemon
    hl.exec_cmd("hypridle")

    hl.exec_cmd("awww-daemon")
    -- restore the last chosen wallpaper on startup, using the specified backend
    hl.exec_cmd("waypaper --restore --backend " .. wallpaperBackend)

    hl.exec_cmd(statusBar .. " panel start")

    hl.exec_cmd("sunsetr")
    -- Application Launchers
    hl.exec_cmd("sherlock-gpui")
    hl.exec_cmd("zlaunch")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Oxygen_Blue")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Oxygen_Blue")
-- Nvidia related environment variables
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
-- Enable native Wayland support for most Electron apps
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
-- For VA-API hardware video acceleration via Nvidia
hl.env("NVD_BACKEND", "direct")

-- Toolkit Backend Environment Variables
hl.env("GDK_BACKEND", "wayland,x11,*")       -- GTK: use Wayland if available, else X11, else anything
hl.env("QT_QPA_PLATFORM", "wayland;xcb")     -- Qt: use Wayland if available, else X11
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- XDG Specifications
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Qt Variables
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", 1) -- enables automatic scaling, based on the monitor's pixel density


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        -- gaps_in  = 5,
        -- gaps_out = 20,

        gaps_in     = 0, -- custom
        gaps_out    = 0, -- custom

        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
-- formerly on old config:
-- hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
-- formerly on old config:
-- hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easeOutQuint",         style = "popin 87%" })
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

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
hl.window_rule({
    name  = "no-gaps-wtv1",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
    rounding    = 0,
})
hl.window_rule({
    name  = "no-gaps-f1",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.gesture({ fingers = 3, direction = "up", mods = "SUPER", scale = 1.5, action = "fullscreen" })

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

-- Added as it fixes the "double cursor problem"
-- Credits to mark-boute: https://github.com/hyprwm/Hyprland/issues/3973#issuecomment-3669919251
-- Explanation: https://wiki.hypr.land/Configuring/Variables/#cursor
hl.config({
    cursor = {
        no_hardware_cursors = 0,
    },
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local shiftMod = "SHIFT"

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- [Terminal]
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))                                    -- Alacritty/rio
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(terminal .. " -e cava"))              -- Cava
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(terminal .. " -e " .. matrix))        -- Matrix
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
closeWindowBind:set_enabled(true)
hl.bind(mainMod .. " + SHIFT + ALT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd(terminal .. " -e yazi"))

-- [Miscellaneous]
hl.bind(mainMod .. " + ALT + W", hl.dsp.exec_cmd(terminal .. " -e weathr"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + TAB", snippets.cycle_layout())

hl.bind("SUPER+P", hl.dsp.submap("ws_tens"), { description = "Workspace picker (01-99)" })

hl.define_submap("ws_tens", function()
    for tens = 0, 9 do
        hl.bind(tostring(tens), hl.dsp.submap("ws_units_" .. tens))
    end

    local letters = "abcdefghijklmnopqrstuvwxyz"
    for i = 1, #letters do
        hl.bind(letters:sub(i, i), hl.dsp.submap("reset"))
    end
    hl.bind("escape", hl.dsp.submap("reset"))
end)

for tens = 0, 9 do
    hl.define_submap("ws_units_" .. tens, "reset", function()
        for units = 0, 9 do
            local target = tens * 10 + units
            if target > 0 then
                hl.bind(tostring(units), hl.dsp.focus({ workspace = target }))
            end
        end
        hl.bind("escape", hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))
    end)
end

-- [Layout Binds]
hl.bind("SUPER + A", snippets.layout_bind({
    scrolling = hl.dsp.layout("swapcol l"),  -- Scrolling: swap column with left one
    dwindle   = hl.dsp.layout("swapsplit"),  -- Dwindle: swap window split
    monocle   = hl.dsp.layout("cycleprev"),  -- Monocle and master: cycle prev window
    master    = hl.dsp.layout("cycleprev"),
}))

hl.bind("SUPER + D", snippets.layout_bind({
    scrolling = hl.dsp.layout("swapcol r"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("togglesplit"), -- Dwindle: toggle window split
    monocle   = hl.dsp.layout("cyclenext"),   -- Monocle and master: cycle next window
    master    = hl.dsp.layout("cyclenext"),
}))

-- [Text Editor]
hl.bind(mainMod .. " + ALT + SHIFT + Z", hl.dsp.exec_cmd(textEditor))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(textEditor))

-- [Menu] (sherlock)
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(menu))                    -- [Primary] Menu
hl.bind("ALT + space", hl.dsp.exec_cmd(menu))                            -- [Tertiary] Menu
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(menu .. " --sub-menu emoji")) -- Emoji Picker (sherlock)
-- hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("zlaunch show --modes emojis")) -- Emoji Picker (zlaunch)
hl.bind("ALT + Z", hl.dsp.exec_cmd("zlaunch toggle"))

-- [Rofi]
-- hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("rofi -show drun"))       -- custom for rofi-wayland
-- hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("rofi -show window"))     -- custom for rofi-wayland
-- hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("rofi-theme-selector"))
-- hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("rofi -show filebrowser"))

-- [Discord]
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("equibop")) -- Equibop

-- Screenshot a monitor/region with wayshot
-- [Screenshot]
hl.bind("PRINT", hl.dsp.exec_cmd("wayshot --clipboard")) -- entire screen
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("wayshot -g --clipboard")) -- crop region

hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd(browser)) -- Zen Browser

-- Bind to use Waypaper
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("waypaper"))

-- [Panel/Bar]
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd(statusBar .. " panel restart"))
hl.bind("F5", hl.dsp.exec_cmd(statusBar .. " panel start"))
hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd(statusBar .. " panel settings"))

-- [Logout]
-- Custom flags for wleave enabled:
-- -x or --no-version-info
-- -k or --show-keybinds
-- -b or --buttons-per-row
-- -c or --column-spacing
-- -r or --row-spacing
-- -m or --margin
-- -l or --layout
-- -C or --css
-- -p or --protocol
-- Note: You can simply call wleave with no flags if you are running it as a service, otherwise you have to add flags
-- Pros: Running wleave as a service allows it to start up faster
-- Cons: Running wleave as a service will not save changes to your configuration until after you restart it
-- To allow hot-reloading after changes to configs, you must not run it as a service
--
-- hl.bind("CTRL + ALT + DELETE",
--     hl.dsp.exec_cmd(
--         'wleave -b 6 -c 0 -r 0 -m 0 --layout "$HOME/.config/wleave/layout.json" --css "$HOME/.config/wleave/style.css" --protocol layer-shell'))
-- hl.bind("CTRL + ALT + L",
--     hl.dsp.exec_cmd(
--         'wlogout -b 6 -c 0 -r 0 -m 0 --layout "$HOME/.config/wlogout/layout" --css "$HOME/.config/wlogout/style.css" --protocol layer-shell'))
hl.bind("CTRL + ALT + DELETE", hl.dsp.exec_cmd('wleave'))
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd('wlogout -b 6 -c 0 -r 0 -m 0'))

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))           -- [Secondary] Menu
-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())          -- dwindle
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces through existing workspaces with mainMod + SHIFT + left/right
-- [Move Workspace]
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.focus({ workspace = "e+1" }))
-- Also add a Vim binding to that particular command
-- [Vim]
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.focus({ workspace = "e+1" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Lock when laptop lid is closed
hl.bind("switch:Lid Switch", hl.dsp.exec_cmd("hyprlock"), { locked = true })

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
-- hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true }) -- original controls for brightnessctl
-- hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true }) -- original controls for brightnessctl
hl.bind(mainMod .. " + XF86AudioRaiseVolume", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true })
hl.bind(mainMod .. " + XF86AudioLowerVolume", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Game Mode
-- hl.bind("WIN + F1", hl.dsp.exec_cmd("~/.config/hypr/gamemode.sh"))
hl.bind("WIN + F1", snippets.toggle_game_mode())

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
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

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "xwayland-video-bridge-fixes",
    match = { class = "xwaylandvideobridge" },

    no_initial_focus = true,
    no_focus         = true,
    no_anim          = true,
    no_blur          = true,
    max_size         = "1 1",
    opacity          = 0.0,

})

-- Hide Telegram, Obsidian and Bitwarden from screen sharing
hl.window_rule({
    name = "no-screen-share",
    match = { class = "^(org.telegram.desktop|obsidian|bitwarden)$" },

    no_screen_share = true
})

-- Extras and Debug Stuff
-- hl.config({ debug = { disable_logs = false } })

hl.window_rule({
    name  = "show-me-the-key",
    match = {
        class = "^(one.alynx.showmethekey)$",
        float = true,
    },
})

hl.window_rule({
    name  = "show-me-the-key-gtk",
    match = {
        class = "^(showmethekey-gtk)$",
        float = true,
        pin   = true,
    },
})
