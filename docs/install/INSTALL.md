# Install Sanctuary Unbound

Sanctuary Unbound is an unofficial Diablo II port. You need your own game files. **Upgrading from v0.5? Back up the entire save folder before installation.** See [Updating an existing installation](#updating-an-existing-installation).

These instructions cover the v0.600 PortMaster and Windows builds. Linux Desktop is experimental. See INSTALL-LINUX.md in the Linux download for its dependencies and launch instructions.

## 1. Get the software

- Install your own copy of Diablo II: Resurrected on the PC you will use for the export. [Diablo II: Resurrected on Battle.net](https://diablo2.blizzard.com/)
- Download the Windows build of CASC Modern from the author's release page. The steps below use version 0.4.0. [CASC Modern releases](https://github.com/TrayHard/casc-modern/releases)
- For a handheld, install PortMaster if your firmware does not already have it. [Official PortMaster setup guide](https://portmaster.games/installation/installing-portmaster/)
- Get the release archive for your platform. Use the PortMaster ARM64 ZIP for your handheld, Windows x64 ZIP for Windows or Linux x86-64 archive for Linux Desktop. The downloads contain the port. The game data comes from your installed copy.

## 2. Open your copy of Resurrected

1. Close Diablo II: Resurrected.
2. Open CASC Modern and select **Open storage…**.
3. Select the game installation folder itself, where you can see both `.build.info` and `Data`. The app will then show a virtual folder tree.
4. Open `data` and locate `global`, `local` and `hd`. On some installations these appear under `data/data`.

![CASC Modern with Open storage, the folder tree and the Windows export folders highlighted](casc-raw-overview.png)

![The Data folder and .build.info file in the installed game directory](resurrected-install-folder.png)

## 3. Export the folders

Create an empty staging directory, such as `D2R export`. Use **Export folder…** on each listed folder and choose a staging destination. Before copying, check which parent directories CASC Modern created. Use the relative paths in the table when placing the exported files. If CASC Modern shows the extra level pictured above, start at `data/data/` in CASC Modern. The destination paths stay the same.

| Folder in CASC Modern | Path inside the port's data folder |
| --- | --- |
| `data/global` | `global/` |
| `data/local` | `local/` |
| `data/hd/global/excel` (optional) | `hd/global/excel/` |
| `data/hd/global/sfx` (optional) | `hd/global/sfx/` |
| `data/hd/ui` (optional) | `hd/ui/` |

![CASC Modern showing Export folder in the context menu and its location next to the file list](casc-menu-overview.png)

The legacy folders are the base installation. With the optional HD folders omitted, the port uses the available legacy game data and may fall back on graphics or audio. The HD Excel folder provides updated game tables. The two optional Warlock sprite files are listed separately below.

Keep the files and subfolders inside each export intact. The finished path to the Act I palette should end in `data/global/palette/act1/pal.dat`, with exactly one `data` folder above `global`.

## 4. Install on your platform

### PortMaster handheld

1. **Automatic install.** Copy the unopened `sanctuary_unbound.zip` into the `ports/autoinstall/` folder for your firmware, then launch PortMaster. [PortMaster's firmware-specific folder list](https://portmaster.games/installation/installing-ports/)
2. **Manual alternative.** Extract the ZIP and copy `Sanctuary Unbound.sh` and `sanctuary_unbound/` side by side into the existing `ports/` folder on the games card.
3. Copy the exported files into `ports/sanctuary_unbound/data/`, following the table above. Eject the card, insert it into the handheld and choose **Sanctuary Unbound** under **Ports**.

### Windows PC

1. Extract the complete Windows ZIP to a folder of your choice. Keep its executable, DLLs and launch scripts together.
2. Copy your exported files into a `data/` folder next to the executable. Verify the palette path inside that folder.
3. Start **Diablo II Reimagined.exe** directly. The Windows build defaults to fullscreen.

![The Windows test installation with the data folder beside the launcher and executable](windows-port-folder.png)

![Folder layout for the handheld and Windows installations](install-layout.svg)

## Optional Steam shortcut and artwork

1. Open the Steam desktop client. Choose **Games → Add a Non-Steam Game to My Library**.
2. Select **Browse**, find `Diablo II Reimagined.exe` inside the extracted Windows port, and choose **Add Selected Programs**.
3. In the Steam Library, open the shortcut's **Properties** if you want to rename it to **Sanctuary Unbound**. Point the shortcut at the executable in your permanent installation folder. [Steam Support instructions](https://help.steampowered.com/en/faqs/view/4B8B-9697-2338-40EC)
4. Use the images in **Steam Artwork**. In the Library grid, right-click the game tile and use **Manage → Set custom artwork**. Choose **Library Cover.png** for the tall cover or **Library Tile.png** for a wide tile.
5. On the game's Library page, right-click the header area and use the custom background and logo options. Choose **Library Background.png** and **Library Logo.png**.

The Steam entry launches your local copy. For updates, follow the instructions below.
## Updating an existing installation

Close the game first. Keep a backup of your saves before an update.

### Handheld migration to v0.600

1. Close the game and make a backup of the entire `ports/diablo-ii/save/` folder on your PC. Keep the checkpoint files, shared stash files, settings and any `.fallen` files together.
2. Install the new release. Copy the backup to `ports/sanctuary_unbound/save/`. Character files must be directly in that folder, without an extra `save/` level. If both installations already contain saves, keep a backup of both. The files are named by slot, so replacing them can overwrite a character.
3. Copy `data.zip` and/or the loose `data/` directory from the old port into `ports/sanctuary_unbound/`. If you used both, copy both.
4. Launch the new entry. Check that the character picker, stash and settings are correct before removing the old launcher or folder.

### Desktop updates

**Windows** — Accept the update prompt only when ready, then exit normally so the updater can replace the program. The existing `Diablo II Reimagined.exe` filename keeps shortcuts and v0.5 updates working. Your characters continue to use the same `save/` folder beside the executable. No manual move is needed for an in-place update.

On the first regular v0.600 launch with existing saves, Windows copies the contents of `save/`, including loot filter profiles, into `save-backup-v0.600/`. This copy is never refreshed. Custom `D2_SAVE_DIR` locations are excluded. Linked folders are not traversed. Check the backup before relying on it. If needed, close the game, keep the current folder separately and copy the backup files into an empty `save/`. A failed backup is logged in `d2port.log`.

**Linux Desktop (experimental)** — Update in place and keep `save/`, `data/` and `data.zip`. Make a manual backup. See INSTALL-LINUX.md for requirements.

**Moving to another folder** — Close the game, install the full archive and copy your entire old `save/` folder and game data into the new installation. Never merge occupied slots. Verify characters, settings and shared stash before retiring the old folder. For fresh artwork or updated guides, extract the full archive. Automatic updates only refresh program components.

**LAN** — Use identical releases. Connect all devices in the lobby before starting. Late joining and reconnecting from a separate device are still experimental and should not be relied on.

## Optional single-file game data

On builds with packed-data support, you can copy a single `data.zip` to your device instead of copying the exported folders separately. This avoids creating thousands of separate files on the SD card during setup. In one handheld comparison from the same SD card, measured loading took **5.31 seconds with the ZIP** and **6.66 seconds with loose files**, about **20% faster**. Both stayed around **60 FPS** once in play. Results may vary by device and card.

Export the Resurrected files on your PC as above. Download [pack-game-data.ps1](https://github.com/RoesMeister/diablo-ii-reimagined/blob/main/tools/pack-game-data.ps1), open PowerShell in the folder containing it, and run:

```powershell
.\pack-game-data.ps1 -DataDirectory 'C:\D2R export\data' -OutputDirectory 'C:\D2R export'
```

You can also create the ZIP manually using **Store** or **No compression**. Include the top-level `data/` folder so paths inside the ZIP start with `data/global/` and `data/local/`.

Copy `data.zip` beside the port executable. Keep the original export on your PC. A loose `data/` folder still works by itself. With both sources present, the port loads a matching loose file first and uses the ZIP for files missing from `data/`. You can add optional files such as Warlock icons this way. The packer skips `global/video/`. Put any converted cinematics in the loose `data/global/video/` folder. Saves stay in `save/`.

The archive uses the ZIP Store method. This option bundles your files for copying and does not compress them. If the archive exceeds the 4 GB per-file limit of a FAT32 card, use loose files on that card. Older builds still use loose files.

## Optional Warlock skill icons and panels

Export these two files from your own Resurrected installation. Place them under the same relative paths inside the port's `data/` folder.

- `hd/global/ui/spells/warlock/waskillicon.lowend.sprite`
- `hd/global/ui/spells/skill_trees/waskilltree.lowend.sprite`

The port uses fallback art when an optional file is missing.

## Optional cinematics

Export the corresponding WEBM video and FLAC audio from your game. Look under `data/global/video` for video and `data/local/video` or `data/hd/local/video` for audio. Check the act subfolders. For Windows conversion, choose a Windows executable build listed on [FFmpeg's official download page](https://ffmpeg.org/download.html).

Run the following examples from the folder containing the two exported tracks. Substitute the actual filenames if necessary.

### Windows PC

Keep the source resolution. The Act II source tested with v0.500 was 1920×1080 at 24 fps. The Windows build decoded it with MP2 audio. This profile produces larger files than the handheld profile.

```text
ffmpeg -i act02start.webm -i act02start.flac -map 0:v:0 -map 1:a:0 -r 24 -c:v mpeg1video -q:v 3 -maxrate 12M -bufsize 1792k -c:a mp2 -b:a 192k -ac 2 -ar 44100 -f mpeg act02start.mpg
```

### PortMaster handheld

Export at 640×360 to reduce decoding work and file size on handhelds.

```text
ffmpeg -i act02start.webm -i act02start.flac -map 0:v:0 -map 1:a:0 -vf "scale=640:360:force_original_aspect_ratio=decrease,pad=640:360:(ow-iw)/2:(oh-ih)/2" -r 24 -c:v mpeg1video -q:v 5 -c:a mp2 -b:a 128k -ac 2 -ar 44100 -f mpeg act02start.mpg
```

Copy the converted files to `data/global/video/` inside the port. Recognized names include `d2intro.mpg`, `act02start.mpg`, `act03start.mpg`, `act04start.mpg`, `act04end.mpg`, `d2x_intro.mpg` and `d2x_out.mpg`. FFmpeg on the PC is only needed for this conversion step. In-game handheld recording separately uses a compatible FFmpeg from the firmware or next to the port binary.
## Optional gameplay recording

Screenshots and ordinary gameplay work without FFmpeg. MP4 recording uses FFmpeg to encode video and game audio.

- **Windows.** Follow the Windows build links on the [official FFmpeg download page](https://ffmpeg.org/download.html). Choose a build with H.264 (libx264) and AAC support. Extract the archive and copy `bin/ffmpeg.exe` next to `Diablo II Reimagined.exe`. No system-wide install or PATH change is needed when you launch the game from that folder.
- **PortMaster.** Use a compatible ARM64 `ffmpeg` supplied by your firmware or place one next to the port binary.

In the pause menu, choose **Record Gameplay**, return to the game, and then choose **Stop Recording**. Wait for the save confirmation and open the `recordings/` folder next to the port executable. If the Windows build reports that it cannot save the MP4, first check that `ffmpeg.exe` is next to the game executable.

## Windows updates

The Windows port checks GitHub Releases in the background when it starts. Offline play starts normally. If a newer Windows package is available, the updater asks before downloading or installing it. Save and exit when the download is ready. The updater replaces the Windows program files and keeps your saves, settings, recordings and game data.

The updater checks stable releases by default. To include test builds, run the game executable once with `--update-settings` and choose **Yes**. Choose **No** in the same dialog to return to stable releases. For example, open PowerShell in the installation folder and run `& '.\Diablo II Reimagined.exe' --update-settings`.

For LAN co-op, check that every PC and handheld runs the exact same version before joining, including the test build number if applicable. Get the corresponding handheld package from [GitHub Releases](https://github.com/RoesMeister/diablo-ii-reimagined/releases).
