# mpr

mpr is an mpv plugin that helps you quickly find the episode you were watching last night.

## Install

First, enable watch history and playback resume in your mpv configuration file (default: `~/.config/mpv/mpv.conf`).

```ini
save-watch-history=yes
save-position-on-quit=yes
```

Run the following command from the project directory to install the plugin, then restart mpv.

```sh
install -Dm644 mpr.lua "${XDG_CONFIG_HOME:-$HOME/.config}/mpv/scripts/mpr.lua"
```

## Usage

Press **g** then **j** to open your watch history. Episodes are grouped by show, with the most recently watched shows first. Type to search, press **Enter** to play, or press **Esc** to exit.
