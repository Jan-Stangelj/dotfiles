#!/bin/sh

# Colours come from colors.sh (generated from ../palette by gen_colors.sh).
. "$(dirname "$0")/colors.sh"

exec i3lock \
    --color="$COL_BACKGROUND" \
    --inside-color="$COL_BACKGROUND" \
    --ring-color="$COL_FOREGROUND" \
    --line-color="$COL_BACKGROUND" \
    --separator-color="$COL_BACKGROUND" \
    --keyhl-color="$COL_SUCCESS" \
    --bshl-color="$COL_ALERT" \
    --verif-color="$COL_SUCCESS" \
    --wrong-color="$COL_ALERT" \
    --time-color="$COL_FOREGROUND" \
    --date-color="$COL_DISABLED" \
    --time-str="%H:%M" \
    --date-str="%a, %d %b" \
    --clock \
    --indicator \
    --radius=110 \
    --ring-width=5 \
    --time-font="AdwaitaMono Nerd Font" \
    --date-font="AdwaitaMono Nerd Font" \
    --time-size=48 \
    --date-size=18 \
    --verif-text="verifying..." \
    --wrong-text="incorrect password"
