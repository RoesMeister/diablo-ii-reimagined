## Notes

Thanks to Blizzard North and Blizzard Entertainment for creating Diablo II and Diablo II: Resurrected.

Sanctuary Unbound is an unofficial Diablo II port. It requires an ARM64 PortMaster handheld and game data from your own Diablo II: Resurrected installation.

## Install

1. Copy the unopened `sanctuary_unbound.zip` to your firmware’s `ports/autoinstall/` folder and start PortMaster. For a manual install, extract the ZIP into the existing `ports/` folder so that `Sanctuary Unbound.sh` and `sanctuary_unbound/` are side by side.
2. On your PC, use [CASC Modern](https://github.com/TrayHard/casc-modern/releases) to open your installed game and export `data/global` and `data/local` to `ports/sanctuary_unbound/data/global/` and `ports/sanctuary_unbound/data/local/`. If the browser shows an outer `data/data` level, use the inner folder. Check that the palette is at `ports/sanctuary_unbound/data/global/palette/act1/pal.dat`.
3. Optional exports include `hd/global/excel/` for updated game tables, `hd/global/sfx/` for additional audio and `hd/ui/` for interface assets. Place each under `ports/sanctuary_unbound/data/`. Missing optional assets may leave fallback graphics, sounds or game data, including fallback Warlock skill icons and panels.
4. Either keep loose files or put a Store/no-compression archive named `data.zip` beside `sanctuary_unbound.aarch64`. Paths inside it must start with `data/global/` and `data/local/`. Loose files take precedence. On FAT32 each file must fit under 4 GiB.
5. Launch **Sanctuary Unbound** from Ports.

## Upgrade from v0.5 or a test build

1. Close the game on the handheld. Copy the complete old `ports/diablo-ii/save/` folder to a separate backup location on your PC. Keep the entire folder, including checkpoints, stash files, settings and any `.fallen` files.
2. Install the new port. If you have not played on the new installation yet, copy the backed-up `save/` folder to `ports/sanctuary_unbound/save/`. Check that the slot files sit directly inside `ports/sanctuary_unbound/save/`. If both installations already contain saves, keep both backups. Copying one save folder over the other can overwrite characters.
3. Copy `data.zip` or the loose `data/` folder from `ports/diablo-ii/` to `ports/sanctuary_unbound/`. If you used both, copy both to retain your overrides.
4. Start the new entry and verify your characters, stash and settings before removing the old launcher or its folder. The port does not delete or move the old installation.

## Multiplayer

Use the same build on all devices. Connect every device before starting. External late join and reconnect are not supported in v0.600. PvP is experimental.

## Controls

| Control | Action |
| --- | --- |
| Left stick | Move |
| Face buttons | Use assigned skills and interact |
| D-pad | Navigate menus or select belt slots |
| Start | Inventory |
| Select | Pause |
| Start + Select | Exit to the handheld menu |
| Left stick click | Access secondary skill slots |
| Controls menu | Remap controls and choose dual-stick, single-stick or stickless layout |

## Help

See the [illustrated installation guide](https://github.com/RoesMeister/diablo-ii-reimagined/blob/main/docs/install/INSTALL.md) for the ZIP and video conversion steps. For startup issues, check `ports/sanctuary_unbound/log.txt` or `ports/sanctuary_unbound-startup.log`.
