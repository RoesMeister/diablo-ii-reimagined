#!/bin/bash

ports="$(cd -- "$(dirname -- "$0")" && pwd)" || exit 1
game="$ports/diablo-ii"

controlfolder=
for candidate in /opt/system/Tools/PortMaster /opt/tools/PortMaster "${XDG_DATA_HOME:-$HOME/.local/share}/PortMaster" /roms/ports/PortMaster; do
    if [ -f "$candidate/control.txt" ]; then
        controlfolder="$candidate"
        break
    fi
done

if [ -n "$controlfolder" ]; then
    source "$controlfolder/control.txt" || exit 1
    [ -f "$controlfolder/mod_$CFW_NAME.txt" ] && source "$controlfolder/mod_$CFW_NAME.txt"
    get_controls
    if [ -n "${directory:-}" ]; then
        pm_game="/${directory#/}/ports/diablo-ii"
        if [ -f "$pm_game/diablo-ii" ] && [ ! -f "$game/diablo-ii" ]; then
            game="$pm_game"
        fi
    fi
    if [ -n "$sdl_controllerconfig" ]; then
        export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
    fi
fi

binary="$game/diablo-ii"
export D2_SAVE_DIR="$game/save"
cd "$game" || exit 1
mkdir -p "$D2_SAVE_DIR" || exit 1
exec > "$game/log.txt" 2>&1
if [ ! -f "data/global/palette/act1/pal.dat" ]; then
    echo "Missing game files. Follow INSTALL.md in the ZIP."
    if command -v pm_message >/dev/null 2>&1; then
        pm_message "Missing game files. See INSTALL.md in the ZIP."
        pm_finish
    fi
    exit 1
fi

chmod +x "$binary" || exit 1
if [ -f "$game/ffmpeg" ]; then
    chmod +x "$game/ffmpeg"
fi
if [ -n "$controlfolder" ]; then
    if [ -n "$GPTOKEYB2" ]; then
        $GPTOKEYB2 "$binary" &
    fi
    pm_platform_helper "$binary"
    "$binary" --fullscreen
    result=$?
    pm_finish
    exit "$result"
fi
exec "$binary" --fullscreen
