#!/usr/bin/env bash

theme=$(printf "󱥚 %s\n" "Full" "Dock" "Mixed" | rofi -dmenu -i -p '' -theme "~/.scripts/rofi/themes/menu.rasi")
theme=${theme:2}
theme=${theme,}

[[ -z $theme ]] && exit 1

# Change hypr config
ln -sf "$HOME/.config/hypr/themes/$theme/interface.conf" "$HOME/.config/hypr/configs/interface.conf"

# Change waybar
ln -sf "$HOME/.config/waybar/themes/$theme/config.jsonc" "$HOME/.config/waybar/config.jsonc"
ln -sf "$HOME/.config/waybar/themes/$theme/style.css" "$HOME/.config/waybar/style.css"

pkill waybar 2>/dev/null
while pgrep -x waybar >/dev/null; do sleep 0.1; done

waybar >/dev/null 2>&1 &
hyprctl reload

notify-send "󱥚 Style $theme"