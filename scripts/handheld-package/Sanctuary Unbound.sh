#!/bin/bash
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

# Log before sourcing control.txt to diagnose firmware startup failures.
d2_root="$(cd -- "$(dirname -- "$0")" && pwd)" || exit 1
exec > "$d2_root/sanctuary_unbound/log.txt" 2>&1 || exec > "$d2_root/sanctuary_unbound-startup.log" 2>&1
d2_stage() { echo "[+$SECONDS s] $*"; }
d2_stage "Launcher started: $0"
export D2_HANDHELD_EXIT=1
export D2_LOAD_TIMINGS=1

d2_stage "Loading $controlfolder/control.txt"
source "$controlfolder/control.txt" || exit 1
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"

d2_stage "Reading controls ($CFW_NAME)"
get_controls
GAMEDIR=/$directory/ports/sanctuary_unbound/
d2_stage "Opening game directory"
cd "$GAMEDIR" || exit 1


export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export D2_SAVE_DIR="$GAMEDIR/save"
mkdir -p "$D2_SAVE_DIR" || exit 1

d2_stage "Checking game data"
if [ ! -f "data/global/palette/act1/pal.dat" ] && [ ! -f "data.zip" ]; then
  pm_message "Game data missing. See the port's README.md."
  pm_finish
  exit 1
fi

if [ -n "$GPTOKEYB2" ]; then
    d2_stage "Starting gptokeyb2"
    $GPTOKEYB2 "sanctuary_unbound.aarch64" &
fi
d2_stage "Running platform helper"
pm_platform_helper "$GAMEDIR/sanctuary_unbound.aarch64"
d2_stage "Launching game"
./sanctuary_unbound.aarch64 --fullscreen
result=$?
d2_stage "Game exited: $result"
pm_finish
exit "$result"
