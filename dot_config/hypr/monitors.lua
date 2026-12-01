-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with:
-- hyprctl monitors all

-- Monitor scale
local omarchy_monitor_scale = 1

-- External monitor on the left (using the correct connector name HDMI-A-1)
-- Its width is 2560, so it occupies 0 to 2560
hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "0x0",
    scale = omarchy_monitor_scale
})

-- Laptop on the right (starting after the external monitor ends)
-- The external monitor's logical width is 2560, so the laptop's starting X coordinate is 2560
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "2560x0",
    scale = omarchy_monitor_scale
})-- GDK scale
local omarchy_gdk_scale = 1
hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
