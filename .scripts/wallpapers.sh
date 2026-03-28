#!/usr/bin/env bash

monitorTheme="$HOME/.scripts/rofi/themes/menu.rasi"
wallpaperTheme="$HOME/.scripts/rofi/themes/wallpaper.rasi"

# Lista monitores
monitors=$(hyprctl monitors -j | jq -r '.[].name' | sort -r)

monitor=$(printf "󰹑 %s\n" $monitors | rofi -dmenu -p '' -theme "$monitorTheme")

[[ -z "$monitor" ]] && exit 1

# Define orientação por monitor
case "$monitor" in
   "󰹑 HDMI-A-1") orientation="Wide";;
   "󰹑 DP-1") orientation="Portrait";;
   *) exit 1;;
esac 

folderPath="$HOME/Imagens/wallpapers/$orientation"

# Lista wallpapers com ícones
wallpaper=$(find "$folderPath" -type f | while read -r img; do
    filename=$(basename "$img")
    printf "%s\0icon\x1f%s\n" "$filename" "$img"
done | rofi -dmenu -p '' -show-icons -theme "$wallpaperTheme")

[[ -z "$wallpaper" ]] && exit 1

# Aplica wallpaper
awww img "$folderPath/$wallpaper" \
    --outputs "${monitor:2}" \
    --transition-type center \
    --transition-fps 60 \
    --transition-duration 1