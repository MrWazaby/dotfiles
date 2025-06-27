#!/bin/bash

STATE_FILE="$HOME/.config/sway/.current_layout"
KEY_QWERTY="$HOME/.config/sway/keybindings_qwerty.conf"
KEY_AZERTY="$HOME/.config/sway/keybindings_azerty.conf"
KEY_CURRENT="$HOME/.config/sway/keybindings_current.conf"

if [ ! -f "$STATE_FILE" ]; then
    echo "qwerty" > "$STATE_FILE"
fi

CURRENT_LAYOUT=$(cat "$STATE_FILE")

if [ "$CURRENT_LAYOUT" = "qwerty" ]; then
    cp "$KEY_AZERTY" "$KEY_CURRENT"
    swaymsg reload
    swaymsg input type:keyboard xkb_layout fr
    echo "azerty" > "$STATE_FILE"
else
    cp "$KEY_QWERTY" "$KEY_CURRENT"
    swaymsg reload
    swaymsg 'input * xkb_options compose:ralt'
    echo "qwerty" > "$STATE_FILE"
fi

