# Roadmap

The current focus is testing v0.500 on Windows and PortMaster ARM64.

v0.500 is a pre-1.0 beta. Fixing and retesting the issues in the current build comes before public distribution.

## Priorities after v0.500

- **Four-player local co-op.** Test controller assignment and reconnects, split-screen transitions, menus, and performance on widescreen devices.
- **LAN cross-play.** Test Windows and handhelds together, especially joining and leaving a session and keeping each player’s character progress.
- **Original 2D Warlock artwork.** Start with a single pose or short walk cycle and test its readability on a handheld. See the [volunteer artist call](docs/warlock-art.md).

## Ideas to explore

- **Optional game data archive.** Explore packing the files exported from your own Diablo II: Resurrected installation into one archive on PC, then reading it directly from the handheld’s SD card. Keep support for loose `data/` files and give them priority when both sources contain the same file. Saves stay separate. Test load times and memory use on handhelds before deciding whether to ship it.

- **Internet multiplayer.** Investigate whether the existing LAN co-op can support invite-only sessions over the internet, including Windows and PortMaster cross-play. Start with a private-network prototype on supported devices, then evaluate direct connections and a relay for networks where direct connections fail. Test latency, disconnects and safe save handling before deciding whether to ship it.

- **Optional update checks.** Check GitHub Releases and offer the correct download for the platform. Ask before installing an update and preserve saves and imported game data.
- **More platforms.** Investigate desktop Linux, macOS and Android handheld builds. Each needs its own packaging, controller and performance testing.
- **Borrow or transfer a character over LAN.** In the character picker, browse characters offered by another device on the local network. The owner gets a **Borrow / Transfer / Decline** prompt. **Borrow** lets a guest play their character on the host's TV, including split-screen, while their handheld can be off. When the session ends, the host keeps the temporary save and prompts the guest to reopen the game on their device. Sync XP, quest progress, inventory and personal stash back, then remove the temporary character from the host's list once the handoff is confirmed. Keep the original save on the owner's device until sync succeeds. **Transfer** permanently moves the character to the receiving player profile after the destination confirms it saved the character. The host can also use this flow while setting up a solo session. Shared stash contents stay with the host's game.
- **Sync your own character across devices.** Pick up where you left off when moving between your PC and handheld. Explore local-network sync with a clear choice if both devices have played the character since the last sync.
- **Offline device-to-device play.** Explore whether a direct wired connection can support LAN play on handhelds without a Wi-Fi network.

## Suggestions welcome

[Open an issue](../../issues/new) with a short title starting with **Suggestion**. Describe what you’d like to do, which device or platform you use, and what would make the feature useful to you. Screenshots or examples are welcome. Ideas here are open for discussion and have no scheduled release.
