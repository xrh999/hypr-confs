local mainMod = "SUPER"
local programs = require("modules.programs")

-- Helper for executing commands
local function exec(command)
    return hl.dsp.exec_cmd(command)
end

-- Shutdown/logout menu
hl.bind(mainMod .. " + SHIFT + E", exec("lua ~/.config/hypr/scripts/powermenu.lua"), { description = "Exit Hyprland" })

-- Applications

hl.bind(mainMod .. " + Q", exec(programs.terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + F", exec(programs.fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({
    action = "toggle",
}))
hl.bind(mainMod .. " + SHIFT + N", exec("swaync-client -t"))
hl.bind(mainMod .. " + SPACE", exec(programs.menu))
hl.bind(mainMod .. " + B", exec(programs.browser))
hl.bind(mainMod ..  " + ALT + N", exec('xdg-open "https://google.com"'))
hl.bind(mainMod ..  " + M", exec('xdg-open "https://spotify.com"'))

-- Window management

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- Screenshots

hl.bind("PRINT", exec("hyprshot -m output"))
hl.bind("SHIFT + PRINT", exec("hyprshot -m window"))
hl.bind(mainMod .. " + SHIFT + PRINT", exec("hyprshot -m region"))

-- Scrolling layout

-- Navigate columns
hl.bind(mainMod .. " + L", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + H", hl.dsp.layout("move -col"))

-- Navigate windows vertically
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

-- Swap individual windows vertically
hl.bind(mainMod .. " + SHIFT + K",
    hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J",
    hl.dsp.window.swap({ direction = "d" }))

-- Swap columns
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("swapcol l"))

-- Resize columns
hl.bind("ALT + SHIFT + L", hl.dsp.layout("colresize +conf"))
hl.bind("ALT + SHIFT + H", hl.dsp.layout("colresize -conf"))

-- Center current column
hl.bind(mainMod .. " + O", hl.dsp.layout("center"))

-- Consume / expel windows
hl.bind(mainMod .. " + CTRL + H",
    hl.dsp.layout("consume_or_expel prev"))
hl.bind(mainMod .. " + CTRL + L",
    hl.dsp.layout("consume_or_expel next"))


-- Switch workspaces with mainMod + [0-9]
-- Move active window with mainMod + SHIFT + [0-9]

for i = 1, 10 do
    local key = i % 10

    hl.bind(
        mainMod .. " + " .. key,
        hl.dsp.focus({
            workspace = i,
        })
    )

    hl.bind(
        mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({
            workspace = i,
        })
    )
end


-- Special workspace (scratchpad)

hl.bind(
    mainMod .. "+ ALT + S",
    hl.dsp.workspace.toggle_special("magic")
)

hl.bind(
    mainMod .. " + ALT + SHIFT + S",
    hl.dsp.window.move({ workspace = "special:magic" })
)

hl.bind(
    mainMod .. "+ ALT + M",
    hl.dsp.workspace.toggle_special("music")
)

hl.bind(
    mainMod .. " + ALT + SHIFT + M",
    hl.dsp.window.move({ workspace = "special:music" })
)

-- Scroll through existing workspaces

hl.bind(
    mainMod .. " + mouse_down",
    hl.dsp.focus({
        workspace = "e+1",
    })
)

hl.bind(
    mainMod .. " + mouse_up",
    hl.dsp.focus({
        workspace = "e-1",
    })
)


-- Move/resize windows with mainMod + LMB/RMB

hl.bind(
    mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

hl.bind(
    mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)


-- External monitor brightness

hl.bind(
    mainMod .. " + UP",
    exec("ddcutil --bus 4 setvcp 10 + 10"),
    { repeating = true }
)

hl.bind(
    mainMod .. " + DOWN",
    exec("ddcutil --bus 4 setvcp 10 - 10"),
    { repeating = true }
)


-- Software dimming

local shader = "/home/helipop/.config/hypr/shaders/extra_dim.frag"

hl.bind(
    mainMod .. " + SHIFT + DOWN",
    function()
        hl.config({
            decoration = {
                screen_shader = shader,
            },
        })
    end
)

hl.bind(
    mainMod .. " + SHIFT + UP",
    function()
        hl.config({
            decoration = {
                screen_shader = "",
            },
        })
    end
)

-- Volume controls

hl.bind(
    "XF86AudioRaiseVolume",
    exec("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86AudioLowerVolume",
    exec("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86AudioMute",
    exec("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86AudioMicMute",
    exec("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true }
)


-- Media controls (requires playerctl)

hl.bind(
    "XF86AudioNext",
    exec("playerctl next"),
    { locked = true }
)

hl.bind(
    "XF86AudioPause",
    exec("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioPlay",
    exec("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioPrev",
    exec("playerctl previous"),
    { locked = true }
)
