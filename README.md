# Take note:
My wallpaper is placed in the ./wallpapers

To replace it to your wallpaper, look for the relevant variables in both hypr/hyprlock.conf and hyprpaper.conf

# Requirements:
Ensure that waybar, rofi, swaync are installed on your system

# Misc
You can remove the shaders folder and the corresponding keybind in hypr/modules/keybinds.lua under software dimming
I have it bc my monitor is buns and its lowest brightness is too bright for me still

For the navigation between windows, I use vim hjkl, if you want to switch it back to arrows, you can do so by editing hypr/modules/keybinds.lua

I had to use some LLMs to help me convert the old conf to the new lua so if it looks a little sus that's the reason oops

Note for my future self: If you realise u have mono audio and dun wan that, run the command below:
wpctl settings --delete node.features.audio.mono

if you want to turn it on, run
wpctl settings --save node.features.audio.mono true

