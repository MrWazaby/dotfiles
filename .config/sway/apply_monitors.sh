#!/bin/bash
while read -r line; do swaymsg "$line"; done < ~/.config/sway/set_monitors.conf

