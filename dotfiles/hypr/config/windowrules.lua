--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.workspace_rule({ workspace = "1", persistent = true, default = true, on_created_empty = "ghostty", monitor = "DP-1"})
hl.workspace_rule({ workspace = "2", persistent = true, on_created_empty = "firefox &", monitor = "DP-3"})
hl.workspace_rule({ workspace = "3", persistent = true, monitor = "DP-1" })
hl.workspace_rule({ workspace = "4", persistent = true, monitor = "DP-3" })
hl.workspace_rule({ workspace = "5", persistent = true, monitor = "DP-1" })
hl.workspace_rule({ workspace = "6", persistent = true, monitor = "DP-3" })

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
 suppressMaximizeRule:set_enabled(true)

-- hl.window_rule({
--   name  = "ghostty-blur",
--   match = { class = "com.mitchellh.ghostty" }, -- verify with `hyprctl clients`
--   no_blur = true,
-- })
hl.layer_rule({
    name = "quickshell-bar-blur",
    match = { namespace = "^quickshell.bar" },
    blur = true,
    xray = false,
    blur_popups = true
})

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
