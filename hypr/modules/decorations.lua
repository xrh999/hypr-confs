hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 15,

        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(45818CDF)",
                },
            },

            inactive_border = "rgba(3A5160FF)",
        },

        resize_on_border = true,
        allow_tearing    = false,

        layout = "scrolling",
    },


    scrolling = {
        column_width = 0.95,
        explicit_column_widths = "0.333, 0.5, 0.65, 0.80, 0.95, 1.0",
        focus_fit_method = 0,
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled        = false,
            size           = 1,
            passes         = 2,
            ignore_opacity = true,
        },
    },


    animations = {
        enabled = true,
    },


    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
    },


    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll = false,
        },
    },


    cursor = {
        inactive_timeout = 0,
    },
})

