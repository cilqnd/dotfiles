hfix() {
  history -n &&
    history |
    sort -k2 -k1nr |
    uniq -f1 |
    sort -n |
    cut -c8- > ~/.tmp$$ &&
    history -c &&
    history -r ~/.tmp$$ &&
    history -w &&
    rm ~/.tmp$$
}

ranger() {
    [ -n "$RANGER_LEVEL" ] && exit || command ranger "$@";
}

function update_battery_loop() {
	while true; do
		# Get the current battery percentage.
		battery=$(pmset -g batt | grep -Eo "\d+%" | cut -d% -f1)

		if [ $battery -gt 84 ]; then
			yabai -m config status_bar_power_icon_strip battery-full plug
		elif [ $battery -gt 60 ]; then
			yabai -m config status_bar_power_icon_strip battery-three-quarters plug
		elif [ $battery -gt 39 ]; then
			yabai -m config status_bar_power_icon_strip battery-half plug
		elif [ $battery -gt 14 ]; then
			yabai -m config status_bar_power_icon_strip battery-quarter plug
		else
			yabai -m config status_bar_power_icon_strip battery-empty plug
		fi

		# wait 5 minutes
		sleep $frequency
	done
}

# run the function async
#update_battery_loop &
