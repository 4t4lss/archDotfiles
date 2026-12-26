#!/usr/bin/env bash

ROFI_STYLE='
window {
    width: 60%;
}
listview {
    lines: 14;
}
entry {
    placeholder: "Search Keybinds:";
}
'

hyprctl binds -j | jq -r '
def has_mod($bit): ((.modmask / $bit | floor) % 2) == 1;

  # Rename raw keysyms or add Nerd Font glyphs here
  def key_alias: {
      "F23":			 "󰴜 Copilot",
      "F13":			 "󰍺 Screen2",
      "XF86Display":           "󰖲 F8",
      "XF86AudioMute":         "󰸈 F1",
      "XF86AudioLowerVolume":  "󰕿 F2",
      "XF86AudioRaiseVolume":  "󰖀 F3",
      "XF86AudioMicMute":      "󰍭 F9",
      "XF86MonBrightnessDown": " F5",
      "XF86MonBrightnessUp":   " F6",
      "SEMICOLON":             ";",
      "COMMA":		 ",",
      "SLASH":		 "/",
      "BACKSLASH":             "\\",
      "BACKSPACE":             "󰁮 Backspace",
      "Print":		 "Prt Sc",
      "mouse:272":             "󰍽 LMB",
      "mouse:273":             "󰍽 RMB",
      "mouse_up":		 "󰍽 Scroll↑",
      "mouse_down":            "󰍽 Scroll↓"
  };

.[]
# Only show binds that have a description (remove this line to show all binds)
| select(.has_description == true)
| ((
    (if has_mod(64) then ["SUPER"] else [] end) +
    (if has_mod(4)  then ["CTRL"]  else [] end) +
    (if has_mod(8)  then ["ALT"]   else [] end) +
    (if has_mod(1)  then ["SHIFT"] else [] end) +
    [(key_alias[.key // ""] // (.key // ""))]
  ) | join(" + ")) as $combo
| (28 - ($combo | length)) as $n
| (if $n > 0 then (" " * $n) else "" end) as $pad
| "<b>\($combo | @html)</b>\($pad)  \(.description | @html)"
' | rofi -dmenu -i -markup-rows -theme-str "$ROFI_STYLE"
