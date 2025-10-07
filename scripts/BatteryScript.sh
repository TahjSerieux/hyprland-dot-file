#!/bin/zsh
# Get the battery percentage (assumes acpi is installed)
battery_percentage=$(acpi -b | grep -P -o '[0-9]+(?=%)')
charging_status=$(acpi  -b | grep -oP '(Charging|Discharging|Full)')
#"󰂎", "󰁺", "󰁻",| "󰁼",| "󰁽", "󰁾", |"󰁿", "󰂀", "󰂁", "󰂂", "󰁹"
# Define icons for different battery levels
if [ "$charging_status" = "Charging" ]; then
	icon=""
elif [ "$battery_percentage" -ge 99 ]; then
    icon="󰁹"
elif [ "$battery_percentage" -ge 90 ]; then
    icon="󰂂"
elif [ "$battery_percentage" -ge 80 ]; then
    icon="󰂀"
elif [ "$battery_percentage" -ge 70 ]; then
    icon="󰁿"
elif  [ "$battery_percentage" -ge 60 ]; then
    icon="󰁿"
elif [ "$battery_percentage" -ge 50 ]; then
    icon="󰁾"
elif [ "$battery_percentage" -ge 50 ]; then
    icon="󰁽"
elif [ "$battery_percentage" -ge 40 ]; then
    icon="󰁼"
elif [ "$battery_percentage" -ge 30 ]; then
    icon="󰁻"
elif [ "$battery_percentage" -ge 20 ]; then
    icon="󰁺"
elif [ "$battery_percentage" -ge 1 ]; then
    icon="󰂎"
fi

#if [ "$charging_status" = "Charging" ]; then
#	icon=" $icon"
#fi
# Output the battery icon and percentage
echo "$icon $battery_percentage%"
