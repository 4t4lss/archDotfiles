------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

local targetMac = "C3:D7:D1:BF:04:DF"

local function keyboardConnnected(mac)
    local command = string.format("bluetoothctl info %s 2>/dev/null | grep 'Connected: yes'", mac)
    local handle = io.popen(command)
    if not handle then return false end
    local result = handle:read("*a")
    handle:close()

    return (result ~= nil and result ~= "")
end

local btConnected = keyboardConnnected(targetMac)

local edpScale   = 1.5
local hdmiScale  = 0.833333 -- exact 5/6 (1/120 step) -> logical 2304x1296
local hdmiOffset = -200        -- nudge +down / -up relative to bottom-flush with eDP-1

local edpW  = math.floor(2880 / edpScale + 0.5)
local edpH  = math.floor(1800 / edpScale + 0.5)
local hdmiH = math.floor(1080 / hdmiScale + 0.5)

hl.monitor({
    output   = "eDP-1",
    disabled = false,
    mode     = "2880x1800@60",
    position = "0x0",
    --other valid scale is 1.33
    scale    = edpScale,
    vrr = true,
})

hl.monitor({
    output   = "eDP-2",
    disabled = not btConnected,
    mode     = "2880x1800@60",
    position = "auto-down",
    --other valid scale is 1.33
    scale    = "1.5",
    vrr = true,
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@60",
    -- position = "auto-up",
    position = string.format("%dx%d", edpW, edpH - hdmiH + hdmiOffset),
    scale    = hdmiScale,
    --rotate clcokwise 90 degrees * input
    transform = 2,
})

hl.monitor({
    output   = "DP-2",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
    --rotate clcokwise 90 degrees * input
    transform = 0,
})

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

