#!/usr/bin/env bash

# Apply clipbread transformations using the Omarchy menu, until Esc

SCRIPT="$(dirname "$(realpath "$0")")/base-script.sh"

# The header shows the current clipboard text on one line
preview() {
  local text
  text="$(wl-paste --no-newline --type text 2>/dev/null | tr '\n\r\t' '   ')"
  printf '%s' "🍞 ${text:0:100}"
}

mapfile -t OPTIONS < <("$SCRIPT")

while SELECT="$(omarchy-menu-select "$(preview)" "${OPTIONS[@]}" -- --width 700)"; do
  "$SCRIPT" "$SELECT"
done

# vim: fdm=manual tabstop=4 softtabstop=4 shiftwidth=4 expandtab:
