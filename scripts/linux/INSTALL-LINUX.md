# Sanctuary Unbound — unofficial Diablo II port for Linux Desktop

Back up `save/` before updating. Keep the existing launcher filename for updater compatibility.

**Experimental in v0.600.** The desktop executable has been built and the updater's package handling has been tested with a local fixture. Display modes, controllers, sound, recording, installation through the updater, and LAN co-op still need testing on a Linux desktop.

Download the Linux x86-64 .tar.gz from [GitHub Releases](https://github.com/RoesMeister/diablo-ii-reimagined/releases/latest). Extract this archive on an x86-64 Linux desktop with glibc 2.31 or newer and SDL2 2.26 or newer. Install SDL2 through your distribution's package manager. On Debian 12, the package is `libsdl2-2.0-0`. Install `ffmpeg` separately if you want to record gameplay.

Follow the [online installation guide](https://github.com/RoesMeister/diablo-ii-reimagined/blob/main/docs/install/INSTALL.md) or the bundled INSTALL.md to export game data from your own copy of Diablo II: Resurrected. Place the resulting `data/` folder or optional `data.zip` beside the launcher. Loose files take precedence, so optional files and converted cinematics can still go in `data/`.

Open a terminal in the extracted folder. Keep the original launcher name, including the spaces.

```sh
./"Diablo II Reimagined.sh"
```
Add `--windowed` to launch it in a window. In Steam, add the launcher as a non-Steam game and run it without a forced Proton compatibility tool.

The launcher uses `save/` beside the game for characters and settings. For LAN co-op, use the same release version on Linux, Windows and handhelds.

## Updates

The launcher checks GitHub Releases in the background. Install Python 3 and Tkinter to see update prompts. On Debian 12 these are the `python3` and `python3-tk` packages. The game still starts offline and can be launched without those packages.

The updater asks before downloading. If you accept, save and exit the game once the download is ready. The updater replaces the Linux launcher and program files. Your saves, settings, recordings and exported game data stay in place.

Test builds are off by default. Run `./Diablo\ II\ Reimagined.sh --update-settings` to change this. To update manually, close the game and merge the new package into the same folder.

Please include the Linux distribution and version, desktop session (Wayland or X11), controller, and steps to reproduce when [reporting an issue](https://github.com/RoesMeister/diablo-ii-reimagined/issues). For LAN issues, also include the versions and platforms of the other devices.
