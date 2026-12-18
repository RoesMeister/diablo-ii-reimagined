# Roadmap

These priorities and ideas may change. See [GitHub Releases](https://github.com/RoesMeister/diablo-ii-reimagined/releases) for shipped changes and [Platforms](README.md#platforms) for current support.

## Current testing priorities

- **Four-player local co-op.** Test controller assignment and local controller reconnection, split-screen transitions, menus and performance on widescreen devices.
- **LAN cross-play.** Test lobby connections, session stability and saved progress across Windows and PortMaster. Verify Linux Desktop separately. Joining from another device after the game starts and reconnecting a disconnected device are future work.
- **Hardcore characters.** Solo, local co-op and LAN have distinct character pools and permanent death. Local Hardcore has a separate shared stash. Verify the fallen-character picker and mixed-mode rejection on real devices.
- **PvP and ear trophies.** The pause menu supports town-only hostility declarations. Melee and many missile and area attacks can hit hostile players, and PvP deaths drop a persistent ear trophy. Verify each skill and gear effect against the original and playtest local and LAN duels, including Hardcore deaths.
- **Original 2D Warlock artwork.** Start with a single pose or short walk cycle and test its readability on a handheld. See the [volunteer artist call](docs/warlock-art.md).

- **Rogue Encampment exits.** Support original camp layouts with exits in different directions. Update Blood Moor placement, transitions, zone boundaries and pathfinding for each layout. Verify that both areas remain connected across many seeds and new games.
- **New-game world seeds.** Investigate seed selection when starting another game from the menu, including appropriate map persistence for single-player characters and synchronized LAN games.
- **Desktop updates.** Check that existing Windows installations find new releases. Test the full update on Linux desktops. Verify save preservation on both platforms.

## Ideas to explore

- **Classic MPQ archives.** Investigate direct loading alongside loose files and the existing uncompressed ZIP option. MPQ loading is not currently supported.
- **More platforms.** Investigate macOS and Android handheld builds. Each needs its own packaging, controller and performance testing.
- **Borrow or transfer a character over LAN.** In the character picker, browse characters offered by another device on the local network. The owner gets a **Borrow / Transfer / Decline** prompt. **Borrow** lets a guest play their character on the host's TV, including split-screen, while their handheld can be off. When the session ends, the host keeps the temporary save and prompts the guest to reopen the game on their device. Sync XP, quest progress, inventory and personal stash back, then remove the temporary character from the host's list once the handoff is confirmed. Keep the original save on the owner's device until sync succeeds. **Transfer** permanently moves the character to the receiving player profile after the destination confirms it saved the character. The host can also use this flow while setting up a solo session. Shared stash contents stay with the host's game.
- **Sync your own character across devices.** Pick up where you left off when moving between your PC and handheld. Explore local-network sync with a clear choice if both devices have played the character since the last sync.
- **Offline device-to-device play.** Explore whether a direct wired connection can support LAN play on handhelds without a Wi-Fi network.

## Suggestions welcome

[Open an issue](https://github.com/RoesMeister/diablo-ii-reimagined/issues/new) with a short title starting with **Suggestion**. Describe what you’d like to do, which device or platform you use, and what would make the feature useful to you. Screenshots or examples are welcome. Ideas here are open for discussion and have no scheduled release.
