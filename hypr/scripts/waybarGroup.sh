#!/usr/bin/env bash

currentGroup="$HOME/.config/hypr/scripts/currentGroup.txt"
group=$(cat $currentGroup)

case $group in
    "1") echo "{\"alt\":\"1\"}";;
    "2") echo "{\"alt\":\"2\"}";;
esac
