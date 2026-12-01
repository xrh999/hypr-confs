hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("swaync")
    hl.exec_cmd("hypridle")

    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("io.github.alainm23.planify --background")
end)

