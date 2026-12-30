#!/bin/bash

directory="/sys/class/power_supply"
path="$directory"

for i in $directory/*; do
    if [ -f "$i/type" ] && [ "$(cat "$i/type")" = "Battery" ]; then
        path="$i"
    fi
done

level=$(cat "$path/capacity")
text=$(cat "$path/status")
icon=""

if [ $text = "Charging" ]; then
    icon="󱐋"
elif [ $text = "Discharging" ]; then
    icon="󰚦"
elif [ $text = "Full" ]; then
    icon=""
elif [ $text = "Unknown" ]; then
    icon=""
fi

status="$text"
battery="?"

if [ "$level" -eq 100 ]; then
    battery="   $level% [$status]"
elif [ "$level" -ge 75 ] && [ "$level" -lt 100 ]; then
    battery="   $level% [$status]"
elif [ "$level" -ge 50 ] && [ "$level" -lt 75 ]; then
    battery="   $level% [$status]"
elif [ "$level" -ge 25 ] && [ "$level" -lt 50 ]; then
    battery="   $level% [$status]"
elif [ "$level" -lt 25 ]; then
    battery="   $level% [$status]"
fi

echo -e "\b$battery"
