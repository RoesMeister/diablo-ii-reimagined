# Sanctuary Unbound

![Sanctuary Unbound](assets/branding-v0600/GitHub.png)

**Unofficial Diablo II port for Windows, PortMaster handhelds and experimental Linux Desktop.** [Installation and save migration](docs/install/INSTALL.md) · [Downloads](https://github.com/RoesMeister/diablo-ii-reimagined/releases/latest)

Join the [Sanctuary Unbound Steam group](https://steamcommunity.com/groups/sanctuaryunbound) to share screenshots, gameplay clips and controller layouts.

**Previously Diablo II Reimagined.** [Read the v0.600 release notes](docs/release-v0600.md).

**Repository rename planned for v0.601.** This release still uses `RoesMeister/diablo-ii-reimagined`. Install v0.600 before the move to `RoesMeister/sanctuary-unbound` so Windows and Linux can find future updates. If you skip this release and your updater stops finding downloads, back up your saves and install the latest desktop archive manually.

**PortMaster folder change.** The original [GitHub v0.600 download](https://github.com/RoesMeister/diablo-ii-reimagined/releases/tag/v0.600) uses `ports/sanctuary_unbound/`. The revised PortMaster submission uses `ports/sanctuaryunbound/`. Only the revised launcher imports older saves automatically. [Check your package and back up your saves](docs/install/INSTALL.md#portmaster-handheld) before updating. Desktop paths are unchanged.

This community fork of **d2port** uses data from your own Diablo II: Resurrected installation. Play the campaign solo, share a screen with friends, or play over your local network. The project focuses on making the game comfortable on a controller, from a small handheld screen to a PC or TV.

## First installation

1. [Download the archive for your platform](https://github.com/RoesMeister/diablo-ii-reimagined/releases/latest) under **Assets**.
2. [Export the game folders](docs/install/INSTALL.md#3-export-the-folders) from your own copy of Diablo II: Resurrected on a Windows PC.
3. [Install the port](docs/install/INSTALL.md#4-install-on-your-platform) and copy your exported folder or [create a single data.zip](docs/install/INSTALL.md#optional-single-file-game-data). [Cutscenes](docs/install/INSTALL.md#optional-cinematics) are optional.

**Optional in-game voices.** Install your preferred spoken language in Diablo II: Resurrected, then reopen CASC Modern. For German, for example, export the contents of `locales/audio/dede/data/local/sfx/` into the port's `data/local/sfx/`, keeping all subfolders. Back up any files you replace. Loose files take priority over matching files in `data.zip`. Changing the text language does not switch voices. [Voice installation guide](docs/install/INSTALL.md#optional-in-game-voices)

![Choose an existing character or the campfire card to create a new one](docs/screenshots/character-select.png)

## What you can do

- **Play together.** Play local co-op with up to two players on compact displays. **Four-player local co-op is experimental** and available on supported widescreen setups. Please report controller, split-screen and performance issues. Players share the view when close and split into separate views when they move apart or open individual menus. LAN sessions support up to eight players across compatible devices, including Windows and PortMaster cross-play. Join from the lobby before the game starts. External late join and reconnect are planned for a follow-up.
- **Set up your controller.** Remap buttons and assign primary and secondary skill sets. Adjust the HUD and display for your screen, with optional scanlines and CRT curvature.
- **Manage loot on a small screen.** Set loot filters per character, name your stash tabs and configure how the belt refills potions.
- **Capture gameplay.** Use the pause menu to take screenshots or record short gameplay clips on supported setups.
- **Create a character at the campfire.** Browse classes in an in-engine selection scene with animated sprites and an on-screen keyboard.

| Shared screen | Split screen |
| --- | --- |
| ![Four local players together in camp](docs/screenshots/four-player-shared.png) | ![Four independent views with inventories open](docs/screenshots/four-player-split.png) |

[See the controller layout, languages and more gameplay screenshots](docs/screenshots/README.md)

## Platforms

| Platform | Status |
| --- | --- |
| **Linux ARM64 handhelds via PortMaster** | v0.600 beta |
| **Windows PC** | v0.600 beta |
| **Desktop Linux x86-64** | Experimental |
| **macOS** | Possible future build |
| **Android handhelds** | Under consideration for a separate Android build |

You supply the game data from your own Diablo II: Resurrected installation.

## Get started

- [Linux Desktop installation and updates](docs/install/INSTALL-LINUX.md) (experimental).
- [Installation guide](docs/install/INSTALL.md) with screenshots, download sources, folder layouts and save migration steps.
- [Releases](https://github.com/RoesMeister/diablo-ii-reimagined/releases) for available Windows, PortMaster and Linux downloads.
- [Changelog](scripts/handheld-package/CHANGELOG-AFTER-V0.302.md) for recent changes and fixes.
- [Roadmap](ROADMAP.md) for priorities, possible future features, and suggestions.
- [Report an issue](https://github.com/RoesMeister/diablo-ii-reimagined/issues) with your build version, device and steps to reproduce it.
- [Volunteer pixel art](docs/warlock-art.md) to contribute a new 2D Warlock sprite.

The port builds contain the engine and support files. Keep your imported game data and saves in your own installation.

## Credits and license

Sanctuary Unbound builds on **d2port** by **rodrireddev** and its contributors. The engine is distributed under the [MIT license](LICENSE). Diablo II and Diablo II: Resurrected are Blizzard Entertainment titles. Sanctuary Unbound is a fan project.

Thanks to The Phrozen Keep and the [D2MOO team](https://github.com/ThePhrozenKeep/D2MOO). The engine generates sequence tables from D2MOO's SequenceTbls.cpp and follows its reconstruction for map generation, monster AI, spawning, quests and items. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) for details.

The [original d2port documentation](UPSTREAM.md) covers the upstream release, including Raspberry Pi, Batocera and browser setup.
