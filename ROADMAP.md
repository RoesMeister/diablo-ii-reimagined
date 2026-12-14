# Roadmap

The current focus is testing v0.500 on Windows and PortMaster ARM64.

## Priorities after v0.500

- **Four-player local co-op.** Test controller assignment and reconnects, split-screen transitions, menus, and performance on widescreen devices.
- **LAN cross-play.** Test Windows and handhelds together, especially joining and leaving a session and keeping each player’s character progress.
- **Original 2D Warlock artwork.** Start with a single pose or short walk cycle and test its readability on a handheld. See the [volunteer artist call](docs/warlock-art.md).

## Ideas to explore

- **Optional update checks.** Check GitHub Releases and offer the correct download for the platform. Ask before installing an update and preserve saves and imported game data.
- **More platforms.** Investigate desktop Linux, macOS and Android handheld builds. Each needs its own packaging, controller and performance testing.
- **Borrow or transfer a character.** With the owner's approval, borrow their character for a co-op session on the host's PC or handheld and sync the progress back afterward. Keep a backup on the owner's device until the sync succeeds. A transfer instead moves the character to the receiving player profile or device after it confirms receipt. Personal progress and inventory travel with the character. The host's shared stash stays with the host.
- **Sync your own character across devices.** Pick up where you left off when moving between your PC and handheld. Explore local-network sync with a clear choice if both devices have played the character since the last sync.
- **Offline device-to-device play.** Explore whether a direct wired connection can support LAN play on handhelds without a Wi-Fi network.

## Suggestions welcome

[Open an issue](../../issues/new) with a short title starting with **Suggestion**. Describe what you’d like to do, which device or platform you use, and what would make the feature useful to you. Screenshots or examples are welcome. Ideas here are open for discussion and have no scheduled release.
