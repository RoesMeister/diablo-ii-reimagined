# Install Diablo II Reimagined

Use this guide to export your game data and set up Windows or PortMaster. For the experimental x86-64 desktop build, see [Linux Desktop installation](INSTALL-LINUX.md). Current handheld packages through v0.529 use `ports/diablo-ii/`. See the migration section before installing a future ZIP that uses `ports/diabloii/`.

## 1. Get the software

- Install your own copy of Diablo II: Resurrected on the PC you will use for the export. [Diablo II: Resurrected on Battle.net](https://diablo2.blizzard.com/)
- Download the Windows build of CASC Modern from the author's release page. The steps below use version 0.4.0. [CASC Modern releases](https://github.com/TrayHard/casc-modern/releases)
- For a handheld, install PortMaster if your firmware does not already have it. [Official PortMaster setup guide](https://portmaster.games/installation/installing-portmaster/)
- Get the Reimagined release package for your platform. Use the PortMaster ARM64 ZIP for a handheld, the Windows ZIP for a Windows PC, or the Linux x86-64 archive for an experimental Linux Desktop install. The downloads contain the port. The game data comes from your installed copy.

## 2. Open your copy of Resurrected

1. Close Diablo II: Resurrected.
2. Open CASC Modern and select **Open storage…**.
3. Select the game installation folder itself, where you can see both `.build.info` and `Data`. The app will then show a virtual folder tree.
4. Open `data` and locate `global`, `local` and `hd`. On some installations these appear under `data/data`.

![CASC Modern with Open storage, the folder tree and the Windows export folders highlighted](casc-raw-overview.png)

![The Data folder and .build.info file in the installed game directory](resurrected-install-folder.png)

## 3. Export the folders

Create an empty staging directory, such as `D2R export`. Use **Export folder…** on each listed folder and choose a staging destination. Before copying, check which parent directories CASC Modern created. Use the relative paths in the table when placing the exported files. If CASC Modern shows the extra level pictured above, start at `data/data/` in CASC Modern. The destination paths stay the same.

| Folder in CASC Modern | Path inside the port's data folder | Needed for |
| --- | --- | --- |
| `data/global` | `global/` | Basic setup |
| `data/local` | `local/` | Basic setup |
| `data/hd/global/excel` | `hd/global/excel/` | Optional features |
| `data/hd/global/sfx` | `hd/global/sfx/` | Optional features |
| `data/hd/ui` | `hd/ui/` | Optional features |

The `hd` folders are optional. The port uses the classic graphics with the `global/` and `local/` exports. You can add the optional files later.

- Without `hd/global/excel/desecratedzones.json`, Terror Zones are unavailable.
- Without `hd/global/sfx/`, sound effects that only exist in that folder may be missing.
- Without `hd/ui/`, some languages may use fallback fonts or be missing characters.
- Without the optional Warlock `.sprite` files listed below, the Warlock remains playable with fallback skill icons and panels.
- Cutscenes use a separate video and audio export and FFmpeg conversion. Some of the source audio is under `hd/local/video/`.

![CASC Modern showing Export folder in the context menu and its location next to the file list](casc-menu-overview.png)

Keep the files and subfolders inside each export intact. The finished path to the Act I palette should end in `data/global/palette/act1/pal.dat`, with exactly one `data` folder above `global`.

## 4. Install on your platform

### PortMaster handheld

1. **Automatic install.** Copy the unopened ZIP into the `ports/autoinstall/` folder for your firmware, then launch PortMaster. [PortMaster's firmware-specific folder list](https://portmaster.games/installation/installing-ports/)
2. **Manual alternative.** Extract the ZIP and copy `Diablo II.sh` and `diablo-ii/` side by side into the existing `ports/` folder on the games card. The optional `images/` and `videos/` folders go in that same `ports/` folder.
3. Copy the exported files into `ports/diablo-ii/data/`, following the table above. Eject the card, insert it into the handheld and choose **Diablo II** under **Ports**.

### Windows PC

1. Extract the complete Windows ZIP to a folder of your choice. Keep its executable, DLLs and launch scripts together.
2. Copy your exported files into a `data/` folder next to the executable. Verify the palette path inside that folder.
3. Start **Diablo II Reimagined.exe** directly. The Windows build defaults to fullscreen.

![The Windows test installation with the data folder beside the launcher and executable](windows-port-folder.png)

![Folder layout for the handheld and Windows installations](install-layout.svg)

## Optional Steam shortcut and artwork

1. Open the Steam desktop client. Choose **Games → Add a Non-Steam Game to My Library**.
2. Select **Browse**, find `Diablo II Reimagined.exe` inside the extracted Windows port, and choose **Add Selected Programs**.
3. In the Steam Library, open the shortcut's **Properties** if you want to rename it. Point the shortcut at the executable in your permanent installation folder. [Steam Support instructions](https://help.steampowered.com/en/faqs/view/4B8B-9697-2338-40EC)
4. Use the images in **Steam Artwork**. In the Library grid, right-click the game tile and use **Manage → Set custom artwork**. Choose **Library Cover.png** for the tall cover or **Library Tile.png** for a wide tile.
5. On the game's Library page, right-click the header area and use the custom background and logo options. Choose **Library Background.png** and **Library Logo.png**.

The Steam entry launches your local copy. For updates, follow the instructions below.
## Updating an existing installation

Close the game first. Keep a backup of your saves before an update.

- **Handheld.** Copy the new ZIP's `Diablo II.sh` and `diablo-ii/` into the existing `ports/` folder and merge the folders. Keep the existing imported `data/` and `save/` directories.
- **Windows.** Extract the new release files over the existing port installation, keeping `data/` and `save/`. Follow the release notes if your version needs a migration.

## Optional packed game data

On supported builds such as v0.529, `data.zip` beside the program can replace the exported loose data. On Windows, run the included `pack-game-data.ps1` with `-DataDirectory` pointing to the exported `data` folder and `-OutputDirectory` pointing outside that folder. Copy the resulting ZIP beside the program or into the handheld's `ports/diablo-ii/` folder. Matching loose files take precedence. Keep converted cinematics under loose `data/global/video/`.

### PortMaster migration for v0.6

The v0.6 PortMaster package is planned to use `ports/diabloii/`. Use these steps when your new ZIP contains `diabloii/`. For v0.529 and earlier compatible releases, continue to use `ports/diablo-ii/`.

1. Close the game and keep `ports/diablo-ii/` as a backup.
2. Install the new package. Before launching it, copy `data/` and the **entire** `save/` folder from `ports/diablo-ii/` into `ports/diabloii/`. This keeps your characters, shared stash and saved settings together.
3. If you have them, copy `ffmpeg`, `screenshots/` and `recordings/` too. If both installations already contain saves, back up both and choose which complete `save/` folder to use.
4. Launch the new build and check your characters and shared stash. A fresh install with no old saves only needs the game data in `ports/diabloii/data/`.

This folder change applies to the PortMaster build. On Windows, keep `data/` and `save/` in your existing installation.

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

Copy the converted files to `data/global/video/` inside the port. Recognized names include `d2intro.mpg`, `act02start.mpg`, `act03start.mpg`, `act04start.mpg`, `act04end.mpg`, `d2x_intro.mpg` and `d2x_out.mpg`.

## Optional gameplay recording

Screenshots and ordinary gameplay work without FFmpeg. MP4 recording uses FFmpeg to encode video and game audio.

- **Windows.** Follow the Windows build links on the [official FFmpeg download page](https://ffmpeg.org/download.html). Choose a build with H.264 (libx264) and AAC support. Extract the archive and copy `bin/ffmpeg.exe` next to `Diablo II Reimagined.exe`. No system-wide install or PATH change is needed when you launch the game from that folder.
- **PortMaster.** Use a compatible ARM64 `ffmpeg` supplied by your firmware or place one next to the port binary.

In the pause menu, choose **Record Gameplay**, return to the game, and then choose **Stop Recording**. Wait for the save confirmation and open the `recordings/` folder next to the port executable. If the Windows build reports that it cannot save the MP4, first check that `ffmpeg.exe` is next to the game executable.

## Controls and language after installation

Open **Controls** from the main menu to see the gamepad diagram. Use **Button Mapping** to adjust your layout.

![Gamepad diagram in the Controls menu](../screenshots/controller-layout.png)

Open **Language** from the main menu to change the interface language.

![Language choices in the main menu](../screenshots/language-menu.png)

See the [screenshot gallery](../screenshots/README.md) for character creation and examples of single-player and four-player co-op.
