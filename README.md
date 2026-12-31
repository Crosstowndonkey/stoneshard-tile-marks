# Tile Marks, a Stoneshard mod

Mark floor tiles so you remember them: the loot you left behind, a trap, a spot to lead an enemy to. The marks show in the normal game view, right on the tile. A quality of life mod for [Stoneshard](https://store.steampowered.com/app/625960/Stoneshard/).

**[Download the latest version](https://github.com/Crosstowndonkey/stoneshard-tile-marks/releases/latest)** · [Install with ModShardLauncher](#install-with-modshardlauncher-msl) · [Install with StoneForge](#install-with-stoneforge) · [Discord](https://discord.gg/AabyFdsP5p) · [Website](https://donkeyworkgames.com) · [Commissions](#want-a-mod-of-your-own)

<img src="docs/looks.png" width="1140" alt="The six looks in a crypt: moving dashes, exclamation mark, flag, light beam, glowing tile and rising sparks">

## How to use it

- Point at a tile and press **X** to mark it. Press X again to remove the mark.
- Press **Z** to hide or show all marks.
- Items you drop light up their tile by themselves, until you pick them up again.

The game tells you this too: a few short hints appear in the message log, once per character.

Marks are kept in your save, separately for every area and dungeon floor. They change nothing about the game itself: no turns, no effect on enemies, and items hidden in the fog stay hidden.

## Settings

In the game, open **Settings > MODS**.

<img src="docs/settings.png" width="600" alt="The Tile Marks settings page">

| Setting | Choices |
|---|---|
| Look | Moving dashes, exclamation mark, flag, light beam, glowing tile, rising sparks |
| Colour | Gold, cyan, green, violet, white |
| Keys | Twelve letters the game doesn't use by default |
| Marks per area | 3, 5, 10, 20 or no limit. When it's full, the oldest mark is removed. Only marks you place yourself count. |
| Marks are placed | **By hand + my drops**: also on items you drop. **Only by hand**: nothing lights up by itself. **By hand + all drops**: also on other loot that drops while you play, such as from dead enemies. |
| Also mark items that are always there | Such as the buckets in towns. Off at first. Does nothing with "Only by hand". |
| Show hints | The short hints in the message log |

## Before you install

- You need **Stoneshard 0.9.4.25 on Steam for Windows, on the modbranch**. In Steam, right-click Stoneshard > Properties > Betas and choose `modbranch`. The game then shows a version ending in `-vm`.
- **Copy your saves.** Press Windows key + R, type `%LOCALAPPDATA%\StoneShard`, press Enter, and copy the folder `characters_v1` somewhere safe.
- **Playing with a ready-made `data.win`** that somebody gave you, with mods already in it? Installing Tile Marks replaces that file, and its mods go with it. To keep them, you need their own `.sml` files, so you can add them all together.
- **Download `TileMarks.sml`** from the [latest release](https://github.com/Crosstowndonkey/stoneshard-tile-marks/releases/latest). Ignore the two "Source code" files that GitHub adds. The same file works in both mod loaders.

Then follow the steps for **one** of the two loaders. If you already use one, stay with it. If you're new to modding, StoneForge has fewer steps.

Mods for both loaders run program code on your PC while they're being added, so only use mods you trust. All of this one's code is here to read.

**Linux and Steam Deck:** the game with Tile Marks in it runs through Proton, but both loaders are made for Windows, so I can't promise the steps below work there.

## Install with ModShardLauncher (MSL)

**If you already use it:** put the `.sml` file in its `Mods` folder, load your `vanilla.win`, tick Tile Marks together with your other mods, and save as you always do.

**If it's new to you** (about 10 minutes, once):

1. Download `msl.zip` from [ModShardLauncher's releases](https://github.com/ModShardTeam/ModShardLauncher/releases) and extract it.
2. Start `ModShardLauncher.exe` once and close it. It makes a folder called `Mods` next to itself. Put the `.sml` file in there. If Windows shows a blue "Windows protected your PC" box and you downloaded the program from the link above, click More info > Run anyway. If the program closes straight away by itself, install Microsoft's [.NET Desktop Runtime 6.0 (x64)](https://dotnet.microsoft.com/download/dotnet/6.0) and try again.
3. Close Stoneshard. In Steam, right-click Stoneshard > Manage > Browse local files. Rename `data.win` to `vanilla.win`. This is your normal game, so keep it. If Windows shows the file as just `data`, rename it to `vanilla`.
4. Start `ModShardLauncher.exe`. Click the anvil on the left, then the folder button at the top left, and choose `vanilla.win`. It can look frozen for a while.
5. Tick the box next to Tile Marks.
6. Click the save button and save in the Stoneshard folder as `data.win`. Type the full name, with `.win`.
7. Close ModShardLauncher and start the game from Steam.

**To update:** replace the file in `Mods`, then do steps 4 to 7 again. Always load `vanilla.win`, never the `data.win` that already has mods in it. After a Stoneshard update your old `vanilla.win` is out of date, so start again from step 3 with the new `data.win`.

**To remove it:** delete `data.win` and rename `vanilla.win` back to `data.win`.

## Install with StoneForge

1. Install [StoneForge](https://github.com/StoneForgeTeam/StoneForge#install) by following its own steps. It needs the .NET 10 Windows Desktop Runtime (x64), and you don't need ModShardLauncher as well. If your `data.win` was already modded with ModShardLauncher, put the normal one back first.
2. In Steam, right-click Stoneshard > Manage > Browse local files, and open the `mods` folder.
3. Put the `.sml` file straight into `mods`, not in a folder of its own.
4. Start the game from Steam. The first start takes longer, because StoneForge is adding the mod.
5. Check that Tile Marks is on in the **Mods** window on the main menu.

If it doesn't show up, the reason is in `dotnet\msl-patch.log` in the Stoneshard folder. The usual one is that the game isn't on the modbranch.

**To update:** replace the file in `mods` and restart the game.

**To remove it:** switch it off in the **Mods** window, or delete the file, and restart.

## Removing the mod, and your saves

Your saves work without the mod. The marks just aren't shown, and they come back if you add the mod again.

A Stoneshard update can switch your mods off until there is a version made for the new game version.

## Works with other mods

Tested with UI+ 2.3.1, loaded before or after it. The mod's text is in English in every language. In a Chinese game the message log leaves out the spaces, so you may want to switch the hints off there.

## Questions and bugs

Come and chat on the [Donkeywork Games Discord](https://discord.gg/AabyFdsP5p), or [open an issue](https://github.com/Crosstowndonkey/stoneshard-tile-marks/issues/new/choose) here. Say which mod loader you use and which other mods you have.

## Want a mod of your own?

**Donkeywork Games takes commissions:**

- **Game mods**, for Stoneshard, Factorio and other games that can be modded
- **Pixel art**: sprites, icons and stream art
- **Software**: tools, scripts and Discord bots
- **Websites**, built and put online

Email your idea to **[admin@donkeyworkgames.com](mailto:admin@donkeyworkgames.com)** or ask on [Discord](https://discord.gg/AabyFdsP5p). See more of my work at **[donkeyworkgames.com](https://donkeyworkgames.com)**, including my own game, [Coin & Contract: Brackenmarch](https://crosstowndonkey.itch.io/brackenmarch).

## Credits

- Idea: **Leonarddono**, who asked for this mod and chose three of its looks

## Building it yourself

`python3 tools/build.py MSL_FOLDER` makes `dist/TileMarks.sml`. The start of [tools/build.py](tools/build.py) says what you need. The mod is one C# file, [TileMarks.cs](mod/TileMarks/TileMarks.cs), with its scripts and pictures beside it.

## License

[MIT](LICENSE) for the mod's code and pictures. This is an unofficial fan mod. Stoneshard belongs to Ink Stains Games, and so does the game's art in the screenshots. None of the game's files are included here.
