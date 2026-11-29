local options = {
    {
        label = "Sleep",
        icon = "weather-clear-night",
        command = "systemctl suspend",
        text = "'Let me rest for a while?' "
    },
    {
        label = "Shut down",
        icon = "system-shutdown",
        command = "hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0'",
        text = "'Are you sure you want to shut me down?' "
    },
    {
        label = "Restart",
        icon = "system-reboot",
        command = "hyprshutdown -t 'Restarting...' --post-cmd 'reboot'",
        text = "'Are you sure you want me to start from scratch?' "
    },
    {
        label = "Exit Hyprland",
        icon = "system-log-out",
        command = "hyprshutdown",
        text = "'Are you sure you want to exit the best de?' "
    }
}

-- "printf 'idk\nidk\nidk' | rofi -dmenu -p 'heh'"
local command = "printf '"
for _, cmd in ipairs(options) do
    command = command .. cmd.label .. '\n'
end

command = command .. "' | rofi -dmenu -p 'Power menu'"

local handle = assert(io.popen(command))
local selection = handle:read("*l")
handle:close()

for _, option in ipairs(options) do
    if (selection == option.label) then
        local result = os.execute(
            "zenity --question " ..
            "--title='Are you sure?' " ..
            "--icon-name=".. option.icon .. " " ..
            "--text=" .. option.text ..
            "--ok-label='Yep' " ..
            "--cancel-label='Nah'"
        )
        if result then
            os.execute(option.command)
        end
        break
    end
end

