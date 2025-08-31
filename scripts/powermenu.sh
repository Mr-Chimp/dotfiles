#!/bin/bash
theme="$HOME/.config/rofi/powermenu/theme.rasi"
uptime="`uptime -p | sed -e 's/up //g'`"
host=`hostname`

# Nerd Font Icons (optional)
lock="  Lock"
logout="󰍃  Logout"
reboot="  Reboot"
shutdown="  Shutdown"


rofi_command="rofi -dmenu -i -p \"$host\" -mesg \"Uptime: $uptime\" -theme ${theme}"

rofi_cmd() {
	rofi -dmenu \
	-p "$host" \
	-mesg "Uptime: $uptime" \
	-theme ${dir}/${theme}
}

run_rofi() {
	echo -e "$lock\n$logout\n$reboot\n$shutdown" | rofi_cmd
}



chosen="$(run_rofi)"

case "$chosen" in
    "$lock") betterlockscreen -l ;;
    "$logout") bspc quit ;;
    "$reboot") systemctl reboot ;;
    "$shutdown") systemctl poweroff ;;
esac

