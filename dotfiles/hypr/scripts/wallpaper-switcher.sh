#!/usr/bin/env bash
#
# wallpaper-switcher.sh
# Shows a rofi grid of wallpaper thumbnails (name below each image),
# lets the user pick one, and prints the full path of the chosen file.
#
# Plug your actual "set the wallpaper" command in at the bottom.

set -euo pipefail

# --- config you'll want to edit -------------------------------------------
wallpaper_dir="$HOME/.config/hypr/backgrounds/"
theme_file="$HOME/.config/rofi/wallpaper-menu.rasi"
# ---------------------------------------------------------------------------

# Bash strings/variables can't hold NUL bytes, but a *stream* (stdout/a pipe)
# can. Rofi's per-entry icon metadata needs a real NUL byte between the
# label and the "icon\x1f<path>" part, so we build the associative array
# (name -> full path) first, in the *current* shell, then stream the
# formatted entries straight into rofi afterwards - never storing the NUL
# bytes inside a variable.

declare -A path_for_name=()

# `< <(...)` is process substitution, NOT a pipe, so this while-loop runs
# in the current shell and path_for_name survives after the loop ends.
# (If you used `find ... | while read ...` instead, the loop would run in
# a subshell and the array would be empty again once the pipe finished.)
while IFS= read -r -d '' file; do
    filename="$(basename -- "$file")"
    name="${filename%.*}"          # strip the extension, e.g. beach.jpg -> beach
    path_for_name["$name"]="$file"
done < <(find "$wallpaper_dir" -maxdepth 1 -type f \
            \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
               -o -iname '*.bmp' -o -iname '*.webp'  -o -iname '*.gif' \) -print0)

if [[ ${#path_for_name[@]} -eq 0 ]]; then
    echo "No images found in $wallpaper_dir" >&2
    exit 1
fi

# Now stream "name\0icon\x1f/full/path\n" lines directly into rofi.
# This whole block (for-loop | rofi) runs inside $(...) as one unit, so the
# NUL bytes only ever exist transiently in the pipe, never in a variable.
selected=$(
    for name in "${!path_for_name[@]}"; do
        printf '%s\0icon\x1f%s\n' "$name" "${path_for_name[$name]}"
    done | rofi -dmenu -i -p "Wallpaper" -show-icons -theme "$theme_file"
)

# User hit Escape / closed the menu without picking anything
[[ -z "$selected" ]] && exit 0

selected_path="${path_for_name[$selected]}"

# --- this is the part you already have, swap in your own setter ----------
echo "Selected: $selected_path"
$HOME/.config/hypr/scripts/changeTheme.sh $selected_path
# feh --bg-fill "$selected_path"
# swaybg -i "$selected_path" -m fill &
# nitrogen --set-zoom-fill "$selected_path"
# ---------------------------------------------------------------------------
