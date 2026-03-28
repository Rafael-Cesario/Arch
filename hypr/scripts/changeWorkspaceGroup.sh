#!/usr/bin/env bash

currentGroup="$HOME/.config/hypr/scripts/currentGroup.txt"
group=$(cat $currentGroup)

case $group in
    "1") echo 2 > "$currentGroup";;
    "2") echo 1 > "$currentGroup";;
esac

pkill -RTMIN+5 waybar
