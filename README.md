# Diablo II Reimagined

![Diablo II Reimagined project artwork](docs/artwork/reimagined-banner.png)

Diablo II Reimagined is a community fork of **d2port** for handhelds and PCs. Play the campaign solo, share a screen with friends, or play over your local network. The project focuses on making the game comfortable on a controller, from a small handheld screen to a PC or TV.

**Development status.** Diablo II Reimagined is a pre-1.0 beta. Public beta builds are available on GitHub Releases.

Join the [Sanctuary Unbound Steam group](https://steamcommunity.com/groups/sanctuaryunbound) to share screenshots, gameplay clips and controller layouts.

## What you can do

- **Play together.** Play local co-op with up to two players on compact displays. **Four-player local co-op is experimental** and available on supported widescreen setups. Please report controller, split-screen and performance issues. Players share the view when close and split into separate views when they move apart or open individual menus. LAN sessions support up to eight players across compatible devices, including Windows and PortMaster cross-play.
- **Set up your controller.** Remap buttons and assign primary and secondary skill sets. Adjust the HUD and display for your screen, with optional scanlines and CRT curvature.
- **Manage loot on a small screen.** Set loot filters per character, name your stash tabs and configure how the belt refills potions.
- **Capture gameplay.** Use the pause menu to take screenshots or record short gameplay clips on supported setups.
- **Create a character at the campfire.** Browse classes in an in-engine selection scene with animated sprites and an on-screen keyboard.

## Screenshots

[See character creation, single-player, four-player split-screen, the controller layout and language menus.](docs/screenshots/README.md)

## Platforms

| Platform | Status |
| --- | --- |
| **Linux ARM64 handhelds via PortMaster** | Public beta |
| **Windows PC** | Public beta |
| **Linux Desktop x86-64** | Experimental since v0.529. Linux testers welcome. |
| **macOS** | Possible future build |
| **Android handhelds** | Under consideration for a separate Android build |

You supply the game data from your own Diablo II: Resurrected installation.

## Get started

- [Game data export and installation](docs/install/INSTALL.md) for Windows and PortMaster.
- [Linux Desktop installation and updates](docs/install/INSTALL-LINUX.md) for the experimental x86-64 build.
- [Releases](../../releases) for the latest Windows, PortMaster and experimental Linux Desktop downloads.
- [Changelog](scripts/handheld-package/CHANGELOG-AFTER-V0.302.md) for recent changes and fixes.
- [Roadmap](ROADMAP.md) for priorities, possible future features, and suggestions.
- [Report an issue](../../issues) with your build version, device and steps to reproduce it.
- [Volunteer pixel art](docs/warlock-art.md) for the original 2D Warlock sprite.

The port builds contain the engine and support files. Keep your imported game data and saves in your own installation.

## Credits and license

Reimagined builds on **d2port** by **rodrireddev** and its contributors. The engine is distributed under the [MIT license](LICENSE). Diablo II and Diablo II: Resurrected are Blizzard Entertainment titles. Reimagined is a fan project.

The [original d2port documentation](UPSTREAM.md) covers the upstream release, including Raspberry Pi, Batocera and browser setup.
