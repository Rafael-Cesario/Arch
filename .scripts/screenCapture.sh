#!/usr/bin/env bash

option=$(printf "%s\n" "󰍹 HDMI-A-1" "󰍹 DP-1" " Area" | rofi -dmenu -i -p '' -theme "$HOME/.scripts/rofi/themes/menu.rasi")
option=${option:2}

[[ -z $option ]] && exit 1

sleep 0.2

case $option in
    "HDMI-A-1") grim -o HDMI-A-1 $HOME/Imagens/ScreenCaptures/$(date "+%Y%m%d%H%M%S").png;;
    "DP-1") grim -o DP-1 $HOME/Imagens/ScreenCaptures/$(date "+%Y%m%d%H%M%S").png;;
    "Area") grim -g "$(slurp -c '#aaaaaaff')" $HOME/Imagens/ScreenCaptures/$(date "+%Y%m%d%H%M%S").png;;
esac

notify-send " Screen Capture" "$option Saved"