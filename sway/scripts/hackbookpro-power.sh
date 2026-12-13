#!/usr/bin/env sh

if command -v powerprofilesctl >/dev/null 2>&1; then
    powerprofilesctl set power-saver >/dev/null 2>&1 || true
fi

on_battery=false
for supply in /sys/class/power_supply/AC*/online /sys/class/power_supply/ADP*/online; do
    [ -r "$supply" ] || continue
    if [ "$(cat "$supply")" = "0" ]; then
        on_battery=true
    else
        on_battery=false
        break
    fi
done

if [ "$on_battery" = true ] && command -v brightnessctl >/dev/null 2>&1; then
    # Cap the backlight on battery; never raise it.
    current="$(brightnessctl -m 2>/dev/null | cut -d, -f4 | tr -d %)"
    if [ "${current:-0}" -gt 30 ]; then
        brightnessctl set 30% >/dev/null 2>&1 || true
    fi
    brightnessctl --device='smc::kbd_backlight' set 0% >/dev/null 2>&1 || true
fi
