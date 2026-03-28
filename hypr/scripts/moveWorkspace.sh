#!/usr/bin/env bash

currentGroup="$HOME/.config/hypr/scripts/currentGroup.txt"
group=$(cat $currentGroup)
workspace=$1

case $group in
    "1") hyprctl dispatch movetoworkspace $1;;
    "2") hyprctl dispatch movetoworkspace $(( $1 + 10 ));;
esac