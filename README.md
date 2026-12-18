# Sanctuary Unbound

![Sanctuary Unbound](assets/branding-v0600/GitHub.png)

**Sanctuary Unbound** (formerly Diablo II Reimagined) is an unofficial Diablo II port designed for controllers. Play solo, share a screen with friends or connect PCs and handhelds over your local network. The port is based on [d2port](https://github.com/rodrireddev/d2r-re-imagination) and requires game data from your own copy of **Diablo II: Resurrected**.

[Download the latest beta](https://github.com/RoesMeister/diablo-ii-reimagined/releases/latest) · [Installation guide](docs/install/INSTALL.md) · [Roadmap](ROADMAP.md) · [Steam community](https://steamcommunity.com/groups/sanctuaryunbound)

**Updating?** Back up your entire `save/` folder first. The repository address and desktop filenames still use the old name so existing shortcuts and updates keep working. [See the v0.601 campfire fix](https://github.com/RoesMeister/diablo-ii-reimagined/releases/tag/v0.601).

## Platforms

| Platform | Status | Setup |
| --- | --- | --- |
| Windows x86-64 | Beta | [Windows guide](docs/install/INSTALL.md#windows-pc) |
| PortMaster ARM64 handhelds | Beta, varies by device and firmware | [Handheld guide](docs/install/INSTALL.md#portmaster-handheld) |
| Linux Desktop x86-64 | Experimental | [Linux guide](docs/install/INSTALL-LINUX.md) |

Linux desktop gameplay, controllers, audio, display modes, recording, LAN and the full update process still need testing on real hardware. macOS and Android builds are under consideration.

### Which PortMaster ZIP should I use?

- **First install** or already using `ports/sanctuaryunbound/`? Choose [sanctuaryunbound.zip](https://github.com/RoesMeister/diablo-ii-reimagined/releases/download/v0.601/sanctuaryunbound.zip). This is the PortMaster test package distributed through GitHub.
- **Already using `ports/sanctuary_unbound/`?** Choose [sanctuary_unbound.zip](https://github.com/RoesMeister/diablo-ii-reimagined/releases/download/v0.601/sanctuary_unbound.zip) to update in place.

Install **one** package. Both use `Sanctuary Unbound.sh`, so installing the other launcher changes where the game looks for your saves. Only the package without the underscore can import older saves automatically. Copy game data separately when changing folders. [How to keep your characters and stash](docs/install/INSTALL.md#handheld-save-migration).

## First installation

1. [Download the archive for your platform](https://github.com/RoesMeister/diablo-ii-reimagined/releases/latest) under **Assets**.
2. [Export the game folders](docs/install/INSTALL.md#3-export-the-folders) from your own copy of Diablo II: Resurrected on a Windows PC.
3. [Install the port](docs/install/INSTALL.md#4-install-on-your-platform) and copy your exported folder or [create a single data.zip](docs/install/INSTALL.md#optional-single-file-game-data). [Cutscenes](docs/install/INSTALL.md#optional-cinematics) are optional.

[Optional localized voices](docs/install/INSTALL.md#optional-in-game-voices) can be added later without repacking your game data.

![Choose an existing character or the campfire card to create a new one](docs/screenshots/character-select.png)

## What you can do

- **Local co-op.** Play with up to two people on compact displays. Four-player local co-op is experimental on supported widescreen setups.
- **Dynamic split-screen.** Share a view when nearby. The screen splits as players move apart or open individual menus.
- **LAN cross-play.** Up to eight players can play together across Windows PCs and PortMaster handhelds. Use the same release on every device. Linux Desktop LAN is experimental.
- **Join in the lobby.** All devices must connect before the game starts. A device cannot join or reconnect to a running session. Reconnecting a local controller is a separate action.
- **Set up your controller.** Remap buttons and assign primary and secondary skill sets. Adjust the HUD and display for your screen, with optional scanlines and CRT curvature.
- **Manage loot on a small screen.** Set loot filters per character, name your stash tabs and configure how the belt refills potions.
- **Capture gameplay.** Use the pause menu to take screenshots or record short gameplay clips on supported setups.
- **Create a character at the campfire.** Browse classes in an in-engine selection scene with animated sprites and an on-screen keyboard.

| Shared screen | Split screen |
| --- | --- |
| ![Four local players together in camp](docs/screenshots/four-player-shared.png) | ![Four independent views with inventories open](docs/screenshots/four-player-split.png) |

[See the controller layout, languages and more gameplay screenshots](docs/screenshots/README.md)

## Updates and community

- [GitHub Releases](https://github.com/RoesMeister/diablo-ii-reimagined/releases) lists downloads, changes and known issues by version. See also the [v0.600 renaming notes](docs/release-v0600.md) and [detailed changelog](scripts/handheld-package/CHANGELOG-AFTER-V0.302.md).
- [Share screenshots, clips and controller layouts on Steam](https://steamcommunity.com/groups/sanctuaryunbound).
- [Report an issue](https://github.com/RoesMeister/diablo-ii-reimagined/issues) with your build version, device and steps to reproduce it.
- [Volunteer pixel art](docs/warlock-art.md) to contribute a new 2D Warlock sprite.

The port builds contain the engine and support files. Keep your imported game data and saves in your own installation.

## Credits and license

Sanctuary Unbound builds on [d2port](https://github.com/rodrireddev/d2r-re-imagination) by **rodrireddev** and its contributors. The engine is distributed under the [MIT license](LICENSE). Diablo II and Diablo II: Resurrected are Blizzard Entertainment titles. Sanctuary Unbound is a fan project.

Thanks to The Phrozen Keep and the [D2MOO team](https://github.com/ThePhrozenKeep/D2MOO). The engine generates sequence tables from D2MOO's SequenceTbls.cpp and follows its reconstruction for map generation, monster AI, spawning, quests and items. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) for details.

The [original d2port documentation](UPSTREAM.md) covers the upstream release, including Raspberry Pi, Batocera and browser setup.
