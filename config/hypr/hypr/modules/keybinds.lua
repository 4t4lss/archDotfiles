----------------------
-- HELPER FUNCTIONS --
----------------------
local possibleMonitors = { "HDMI-A-1", "eDP-1", "eDP-2" }

-- HELPER: MAP OF CURRENTLY ENABLED MONITORS BY NAME
local function get_enabled_monitors()
    local enabled = {}
    for _, mon in ipairs(hl.get_monitors() or {}) do
        if mon.enabled then
            enabled[mon.name] = mon
        end
    end
    return enabled
end

-- HELPER: GET TARGET MONITOR NAME ONLY
local function get_target_monitor(direction)
    local enabled = get_enabled_monitors()
    local available = {}
    local current_index = 1
    for _, name in ipairs(possibleMonitors) do
        local mon = enabled[name]
        if mon then
            table.insert(available, name)
            if mon.focused then
                current_index = #available
            end
        end
    end
    local total = #available
    if total <= 1 then return nil end
    if direction == "up" then
        return available[((current_index - 2) % total) + 1]
    elseif direction == "down" then
        return available[(current_index % total) + 1]
    end
end

---------------------
---- MY PROGRAMS ----
---------------------
local terminal            = "kitty"
local fileManager         = "nemo"
local browser             = "firefox"
local mediaTransfer       = "localsend"
local launcher            = "rofi -show drun -show-icons"
local runner              = "rofi -show run"
local discord             = "discord --enable-features=WaylandWindowDecorations --ozone-platform-hint=auto"
local clipboard           = 'cliphist list | rofi -dmenu -i -p -theme-str \'entry{ placeholder : \"Clipboard Search:\";}\' -display-columns 2 | cliphist decode | wl-copy'
local notifications       = "swaync-client -t"
local screenshotToClip    = 'grim -g "$(slurp -d)" - | wl-copy'
local screenshotToFiles   = 'grim -g "$(slurp -d)" ~/Pictures/screenshot-$(date +%Y-%m-%d_%H-%M-%S).png'
local emailClient         = "thunderbird"
local barToggle           = "killall -SIGUSR1 waybar"
local themeSwitcher       = "~/.config/hypr/scripts/theme_switcher.sh"
local controlMenu         = "~/.config/hypr/scripts/power_menu.sh"
local colorPicker         = "hyprpicker -a"
local animationToggler    = "~/.config/hypr/scripts/animation_switcher.sh"
local helpMenu            = "~/.config/hypr/scripts/keybind_search.sh"

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"
local secondMod = "SUPER + SHIFT"

---------------------
-- QUICKLAUNCHAPPS --
---------------------
hl.bind(mainMod .. " + SEMICOLON", hl.dsp.exec_cmd(terminal), {description = "Keybind, Launch kitty"})
hl.bind(secondMod .. " + SEMICOLON", hl.dsp.exec_cmd(terminal,
    { float = true, size = { 660, 500 }}), {description = "Keybind, Launch kitty floating"})
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(browser), {description = "Keybind, Launch firefox"})
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager, { float = true}), {description = "Keybind, Launch nemo floating"})
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(mediaTransfer), {description = "Keybind, Launch localSend"})
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(discord), {description = "Keybind, Launch discord"})
hl.bind("ALT + Space", hl.dsp.exec_cmd(launcher), {description = "Keybind, Open launcher"})
hl.bind("ALT + SHIFT + Space", hl.dsp.exec_cmd(runner), {description = "Keybind, Open runner"})
hl.bind(mainMod .. " + COMMA", hl.dsp.exec_cmd(clipboard), {description = "Keybind, Open clipboard"})
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(emailClient), {description = "Keybind, Launch thunderbird"})
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd(notifications), {description = "Keybind, Toggle notifications panel"})
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(screenshotToClip), {description = "Keybind, Screenshot and save to clipboard"})
hl.bind(secondMod .. " + Print", hl.dsp.exec_cmd(screenshotToFiles), {description = "Keybind, Screenshot and save to ~/Pictures/"})
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), {description = "Keybind, Closes current tile"})
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(barToggle), {description = "Keybind, Toggle waybar visibility(visible/hidden)"})
hl.bind("CTRL + " .. mainMod .. " + L", hl.dsp.exec_cmd(controlMenu), {description = "Keybind, Open control menu"})
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(colorPicker), {description = "Keybind, Open hyprcolor-picker"})
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(themeSwitcher), {description = "Keybind, Open theme switcher"})
hl.bind(secondMod .. " + Space", hl.dsp.exec_cmd(animationToggler), {description = "Keybind, Toggle animations(on/off)"})
hl.bind(secondMod .. " + SLASH", hl.dsp.exec_cmd(helpMenu), {description = "Keybind, Open help menu"})
-- temporary binds
hl.bind(mainMod .. " + BACKSPACE", hl.dsp.exec_cmd("hyprlock"), {description = "Keybind, Lock laptop"})

---------------------
---- MOVE-AROUND ----
---------------------
-- Move focus (mainMod + hjkl) and move tiles (secondMod + hjkl)
for _, d in ipairs({ { "H", "left" }, { "L", "right" }, { "K", "up" }, { "J", "down" } }) do
    hl.bind(mainMod .. " + " .. d[1],   hl.dsp.focus({ direction = d[2] }))
    hl.bind(secondMod .. " + " .. d[1], hl.dsp.window.move({ direction = d[2] }))
end
-- Resize tiles relative to the tile you're on
for _, r in ipairs({ { "left", -10, 0 }, { "right", 10, 0 }, { "down", 0, 10 }, { "up", 0, -10 } }) do
    hl.bind(mainMod .. " + " .. r[1], hl.dsp.window.resize({ x = r[2], y = r[3], relative = true }), {repeating = true, description = "Keybind, Resize current tile"})
end
-- Toggle tile layout
hl.bind(mainMod .. " + P", hl.dsp.window.fullscreen({ mode = "maximized" }), {description = "Keybind, Toggle tile's window state(fullscreen/windowed)"})
hl.bind(mainMod .. " + BACKSLASH", hl.dsp.window.pseudo(), {description = "Keybind, Toggle tile's pseudo mode(correct dimensions for application)"})
hl.bind(secondMod .. " + U", hl.dsp.layout("togglesplit"), {description = "Keybind, Toggle tile's layout(vertical/horizontal)"})
hl.bind(mainMod .. " + V", hl.dsp.window.float(), {description = "Keybind, Toggle window's tile's state(floating/tiled)"})
-- Switch workspaces (mainMod + [0-9]) & move active window (secondMod + [0-9])
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,   hl.dsp.focus({ workspace = i }))
    hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end
-- Move focus (mainMod + O/I) & move tile (secondMod + O/I) between monitors
for _, m in ipairs({ { "O", "up" }, { "I", "down" } }) do
    local key, dir = m[1], m[2]
    hl.bind(mainMod .. " + " .. key, function()
        local target = get_target_monitor(dir)
        if target then hl.dispatch(hl.dsp.focus({ monitor = target })) end
    end, {description = "Keybind, Move focus to screen(above/below)"})
    hl.bind(secondMod .. " + " .. key, function()
        local target = get_target_monitor(dir)
        if target then hl.dispatch(hl.dsp.window.move({ monitor = target })) end
    end, {description = "Keybind, Move workspace to screen above(above/below)"})
end

---------------------
--- HOT KEY BINDS ---
---------------------
--F1 : XF86AudioMute
--F2 : XF86AudioLowerVolume
--F3 : XF86AudioRaiseVolume
--F4 : XF86KbdLightOnOff
--F5 : XF86MonBrightnessDown
--F6 : XF86MonBrightnessUp
--F7 : FULLSCREEN (CTRL+P)
--F8 : XF86Display
--F9 : XF86AudioMicMute
--F10: Camera Toggle
--F11: XF86Calculator
--F12: XF86Favorites
--F13: F13
--F23: XF86Assistant
hl.bind("XF86AudioMute",                         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),          {locked = true, repeating = true, description = "Hotkeys, Mute audio"})
hl.bind("XF86AudioLowerVolume",                  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),           {locked = true, repeating = true, description = "Hotkeys, Lower audio volume"})
hl.bind("XF86AudioRaiseVolume",                  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"),      {locked = true, repeating = true, description = "Hotkeys, Raise audio volume"})
hl.bind("XF86MonBrightnessDown",                 hl.dsp.exec_cmd("brightnessctl --device=intel_backlight s 1%-"),        {locked = true, repeating = true, description = "Hotkeys, Lower screen1 brightness"})
hl.bind("XF86MonBrightnessUp",                   hl.dsp.exec_cmd("brightnessctl --device=intel_backlight s +1%"),        {locked = true, repeating = true, description = "Hotkeys, Raise screen1 brightness"})
hl.bind(mainMod .. " + XF86MonBrightnessDown",   hl.dsp.exec_cmd("brightnessctl --device=card1-eDP-2-backlight s 1%-"),  {locked = true, repeating = true, description = "Hotkeys, Lower screen2 brightness"})
hl.bind(mainMod .. " + XF86MonBrightnessUp",     hl.dsp.exec_cmd("brightnessctl --device=card1-eDP-2-backlight s +1%"),  {locked = true, repeating = true, description = "Hotkeys, Raise screen2 brightness"})
hl.bind(secondMod .. " + XF86MonBrightnessDown", hl.dsp.exec_cmd("sh -c 'brightnessctl --device=intel_backlight s 1%- && brightnessctl --device=card1-eDP-2-backlight s 1%-'"), {locked = true, repeating = true, description = "Hotkeys, Lower screen1 AND screen2 brightness"})
hl.bind(secondMod .. " + XF86MonBrightnessUp",   hl.dsp.exec_cmd("sh -c 'brightnessctl --device=intel_backlight s +1% && brightnessctl --device=card1-eDP-2-backlight s +1%'"), {locked = true, repeating = true, description = "Hotkeys, Raise screen1 AND screen2 brightness"})
hl.bind("XF86AudioMicMute",                      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),        {locked = true, repeating = true, description = "Hotkeys, Mute microphone"})
local touchpad_enabled = true
hl.bind(secondMod .. " + F23", function()
    touchpad_enabled = not touchpad_enabled
    hl.device({
        name = "filtered-touchpad",
        enabled = touchpad_enabled,
    })
end, { description = "Hotkeys, Toggle trackpad state(on/off)" })
hl.bind("F13", function()
    if get_enabled_monitors()["eDP-2"] then
        hl.monitor({ output = "eDP-2", disabled = true })
    else
        hl.monitor({ output = "eDP-2", disabled = false })
        hl.exec_cmd('sleep 0.1 && val=$(brightnessctl -d intel_backlight get 2>/dev/null); brightnessctl --device=card1-eDP-2-backlight set "${val:-150}"')
    end
end, { description = "Hotkeys, Toggle screen2 state(on/off)" })
hl.bind("XF86Display", function()
    local enabled = get_enabled_monitors()
    if enabled["eDP-1"] and enabled["eDP-2"] then
        hl.dispatch(hl.dsp.workspace.swap_monitors({ monitor1 = "eDP-1", monitor2 = "eDP-2" }))
    end
end, { description = "Hotkeys, Swap workspaces between screen1 and screen2" })

---------------------
---- OTHER-BINDS ----
---------------------
-- Special workspaces (scratchpads)
for _, s in ipairs({ { "M", "music" }, { "N", "coding" } }) do
    hl.bind(mainMod .. " + " .. s[1],   hl.dsp.workspace.toggle_special(s[2]))
    hl.bind(secondMod .. " + " .. s[1], hl.dsp.window.move({ workspace = "special:" .. s[2] }))
end
-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       {locked = true})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   {locked = true})
