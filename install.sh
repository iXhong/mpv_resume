#!/bin/sh
set -eu
cd "$(dirname "$0")"
config="${XDG_CONFIG_HOME:-$HOME/.config}/mpv"
state="${XDG_STATE_HOME:-$HOME/.local/state}/mpv"
umask 077

for option in "$@"; do
    case "$option" in
        --enable-history)
            file="$config/mpv.conf"
            mkdir -p "$config"
            if ! grep -qsE '^[[:space:]]*save-watch-history[[:space:]]*=[[:space:]]*yes[[:space:]]*$' "$file"; then
                printf '\n[default]\nsave-watch-history=yes\n' >> "$file"
            fi ;;
        --import)
            test -s .mpr-legacy.jsonl || { echo "No legacy history found." >&2; exit 1; }
            mkdir -p "$state"
            if [ -e "$state/watch_history.jsonl" ]; then
                echo "Skipping import because mpv already has a watch history."
            else
                (set -C; cat .mpr-legacy.jsonl > "$state/watch_history.jsonl")
            fi ;;
        *) echo "Usage: ./install.sh [--enable-history] [--import]" >&2; exit 1 ;;
    esac
done

install -Dm644 mpr.lua "$config/scripts/mpr.lua"
echo "Installed mpr.lua. Restart mpv and press g, then j."
