# Install Diablo II on your handheld

You need a Linux ARM64 handheld, its games SD card, and your own installed copy of Diablo II: Resurrected on a PC. The download contains the port and launcher.

## First installation

1. Put the unopened ZIP into the `ports/autoinstall/` folder for your firmware and start PortMaster. For manual installation, extract the ZIP and copy `Diablo II.sh` and `diablo-ii/` side by side into the `ports` folder on your games card. The `images/` and `videos/` folders are optional frontend media.
2. On your PC, open the Diablo II: Resurrected installation in your CASC browser. Select the folder that contains .build.info and Data. Find the branch with global, local and hd. The browser may show it as data or data/data.
3. Export these folders and preserve the structure inside each one.

   | Folder in the CASC browser | Folder on the card |
   | --- | --- |
   | data/global | ports/diablo-ii/data/global |
   | data/local | ports/diablo-ii/data/local |
   | data/hd/global/excel | ports/diablo-ii/data/hd/global/excel |
   | data/hd/global/sfx | ports/diablo-ii/data/hd/global/sfx |
   | data/hd/ui | ports/diablo-ii/data/hd/ui |

   For the original Warlock skill icons, also export this file from your own Resurrected installation:

   | File in the CASC browser | File on the card |
   | --- | --- |
   | `data/hd/global/ui/spells/warlock/waskillicon.lowend.sprite` | `ports/diablo-ii/data/hd/global/ui/spells/warlock/waskillicon.lowend.sprite` |
   | `data/hd/global/ui/spells/skill_trees/waskilltree.lowend.sprite` | `ports/diablo-ii/data/hd/global/ui/spells/skill_trees/waskilltree.lowend.sprite` |

   The ZIP does not include these files. The port converts them when you open the Warlock skill tree. Either file can be omitted to use the corresponding fallback art.

4. Confirm that ports/diablo-ii/data/global/palette/act1/pal.dat exists. Reinsert the card and choose **Diablo II** under **Ports**. The first launch uses English. You can change the language in the main menu.

## Update

1. Extract the ZIP and copy its top-level `Diablo II.sh` and `diablo-ii/` into the existing `ports` folder on the same games card. Copy the optional frontend media folders to update the artwork and video.
2. Choose **Replace all** when prompted. The ZIP contains no files under diablo-ii/save or diablo-ii/data, so your characters and imported game files stay in place.
3. Launch **Diablo II** from **Ports**. INSTALL.md and PATCH-NOTES.txt can stay on your PC.
4. The original Warlock skill icons are optional. If you want them and have not already exported the icon sheet, follow step 3 under **First installation**. The update works with the fallback icons.

## Loot filter files

Each character slot has three profiles under `ports/diablo-ii/save/loot-filters/`. Select a profile in **Pause → Loot Filter** to create its text file. For example, `slot6-profile1.txt` belongs to slot 6.

Edit or copy these files on a PC. Use **Reload Profile** to apply edits while a game is open. Rules are checked from top to bottom and the first match wins. Each file supports 12 rules. These examples highlight runes, show elite armor with exactly four sockets, and hide ordinary potions that do not match an earlier exception.

    highlight category=rune
    show category=armor rarity=normal tier=elite sockets=4
    show category=potion stack=fits
    hide category=potion

Use `code=` with an item code for an exact match and `min=` for a minimum amount. Top-up switches still fill matching stacks for potions, scrolls and keys. In LAN games, item rules affect the local labels.

## Optional intro and act cinematics

Export the video (WEBM) and English audio (FLAC) tracks from your own copy. In CASC, look under data/global/video for video and data/local/video or data/hd/local/video for audio. Check the act subfolders.

Convert each pair into an MPEG file with MPEG-1 video and 44.1 kHz MP2 audio. This example uses FFmpeg:

    ffmpeg -i act02start.webm -i act02start.flac -map 0:v:0 -map 1:a:0 -vf "scale=640:360:force_original_aspect_ratio=decrease,pad=640:360:(ow-iw)/2:(oh-ih)/2" -r 24 -c:v mpeg1video -q:v 5 -c:a mp2 -b:a 128k -ac 2 -ar 44100 -f mpeg act02start.mpg

Put the converted files in ports/diablo-ii/data/global/video.

Expected names are d2intro.mpg, act02start.mpg, act03start.mpg, act04start.mpg, act04end.mpg, d2x_intro.mpg and d2x_out.mpg.

## Optional gameplay recording

**Pause → Record Gameplay** records 480p MP4 clips with game audio and saves them in `ports/diablo-ii/recordings/`. Select **Stop Recording** in the same menu to finish the clip. Each saved clip is limited to 50 MB. The REC indicator is visible while you play.

Recording requires FFmpeg with H.264 (libx264) and AAC encoding. The port uses FFmpeg from the firmware or an executable named `ffmpeg` next to the game binary. Match the executable to your handheld's OS and architecture and mark it executable if you supply it yourself.

## Optional Ports preview

If your EmulationStation theme supports media metadata, point the Diablo II entry in ports/gamelist.xml at:

- image: ./images/Diablo II.png
- thumbnail: ./images/Diablo II-thumb.png
- marquee: ./images/Diablo II-marquee.png
- video: ./videos/Diablo II-video.mp4

A theme may show the video or thumbnail in place of the cover. The update keeps your existing gamelist.
