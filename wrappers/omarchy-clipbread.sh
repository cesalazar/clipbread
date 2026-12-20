#!/usr/bin/env bash

# Apply clipbread transformations using the Omarchy menu

SCRIPT="$(dirname "$(realpath "$0")")/base-script.sh"
PROMPT="🍞 clipbread"

mapfile -t OPTIONS < <("$SCRIPT")
SELECT="$(omarchy-menu-select "$PROMPT" "${OPTIONS[@]}")" || exit 0

"$SCRIPT" "$SELECT"

# vim: fdm=manual tabstop=4 softtabstop=4 shiftwidth=4 expandtab:
