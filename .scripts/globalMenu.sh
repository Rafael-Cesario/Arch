#!/usr/bin/env bash

options=$(printf "%s\n" "󰸉 Wallpapers" "󱥚 Styles" " Screen Capture" "󰀻 Apps" "⏻ Power")
option=$(echo -e "${options[@]}"| rofi -dmenu -i -p '' -theme "$HOME/.scripts/rofi/themes/menu.rasi")

case $option in
    "󰸉 Wallpapers") $HOME/.scripts/wallpapers.sh;;
    "󱥚 Styles") $HOME/.scripts/themes.sh;;
    " Screen Capture") $HOME/.scripts/screenCapture.sh;;
    "󰀻 Apps") $HOME/.config/rofi/launchers/type-1/launcher.sh;;
    "⏻ Power") $HOME/.config/rofi/powermenu/type-1/powermenu.sh;;
esac
