# Icarus Icon Bar

A small HUD icon bar for the Steam game **Icarus** that shows which of your Icarus Field Kit mods are running, built as a [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) Lua mod.

**For players who love Icarus but can't play it every day.** These mods don't play the game for you. They get you back into it faster. This one helps you **pick up where you left off**: it reminds you which mods you have, and using them stays up to you.

- Adds a faint row of icons between the compass and the temperature.
- Shows one icon for each Field Kit mod that is running, and nothing else. It always looks the same, whatever the mods are doing.
- Stays out of the way: it is faint, takes no mouse clicks, and hides in menus and when the game's HUD is off.

It only reads what the other mods say about themselves. It does not change any game file, game state or save data. Without other Field Kit mods it shows nothing.

![The icon bar with all seven icons](preview.png)

*The picture is put together from the mod's own icons. It is not a game screenshot.*

Part of the **Icarus Field Kit**: the [Icarus Field Kit app](https://github.com/javidigani/icarus-field-kit) installs these mods, keeps them up to date and turns each one on or off.

## Install with the Icarus Field Kit app (easiest)

The Icarus Field Kit app is the easiest way to install the Field Kit mods and turn them on or off. It is a small program for Windows, and it can install UE4SS for you too.

1. Download [IcarusFieldKit-Setup.exe](https://github.com/javidigani/icarus-field-kit/releases/latest/download/IcarusFieldKit-Setup.exe) and run it. Windows may warn about an unknown publisher, because the app isn't signed. To run it anyway, choose **More info**, then **Run anyway**.
2. Open **Icarus Field Kit** from the Start menu.
3. Confirm the Icarus folder it finds, or choose the folder yourself.
4. Close Icarus. If the app offers to install UE4SS, do that first. Then turn on **Icon Bar** with its switch. The first time, that also installs it.

If you'd rather not install the app, its [releases page](https://github.com/javidigani/icarus-field-kit/releases/latest) also has a zip with the same program. Extract it into a folder of its own and open `Icarus Field Kit.exe`.

If you only want this one mod, you can install it without the app, with an AI agent or by hand:

## Install with an AI agent

If you use an AI coding agent that can work with files on your PC (for example Claude Code), paste this prompt into it:

```text
Install the Icarus icon bar mod from https://github.com/javidigani/icarus-field-kit-mod-bar
on this Windows PC, following the "Manual install" steps in its README.

1. Find my Icarus install through Steam (check every Steam library folder listed in
   steamapps\libraryfolders.vdf). The target folder is
   <library>\steamapps\common\Icarus\Icarus\Binaries\Win64.
2. If UE4SS is not already there (no dwmapi.dll and ue4ss folder in Win64), download the
   stable UE4SS v4.0.0 zip (UE4SS_v4.0.0.zip, not the zDEV one) from
   https://github.com/UE4SS-RE/RE-UE4SS/releases and extract dwmapi.dll and the ue4ss
   folder into Win64.
3. Copy the IcarusFieldKit_ModBar folder from the repository into Win64\ue4ss\Mods\, keeping
   its enabled.txt file. If an older version is there, replace only that folder
   and keep IcarusFieldKit_ModBar_settings.txt in Mods, which holds my settings.
   If there is a folder called IcarusVanillaPlus_ModBar, the mod's earlier name, rename it to
   IcarusFieldKit_ModBar before copying, and remove its line from Mods\mods.txt if it has one.
4. Apart from that folder, only add new files. Don't change, move or delete any existing
   game file, and don't touch my save data.
5. Before each step, tell me what you will download or copy and where, and wait for my OK.
   At the end, list every file you added so I can remove them later.
```

Then start Icarus and load into a prospect. Check the agent's steps before you approve them, as you would with any download.

## Manual install

You only copy UE4SS and this mod folder into the game's `Win64` folder by hand.

1. Download the **stable UE4SS v4.0.0** release (the `UE4SS_v4.0.0` zip, not the `zDEV` one) from
   https://github.com/UE4SS-RE/RE-UE4SS/releases
2. Extract `dwmapi.dll` and the `ue4ss` folder into
   `<Steam library>\steamapps\common\Icarus\Icarus\Binaries\Win64`.
   These are new files; no existing game file is changed. Skip steps 1 and 2 if another mod already added UE4SS.
3. Copy the `IcarusFieldKit_ModBar` folder from this repository into
   `...\Win64\ue4ss\Mods\`, so you end up with `...\Win64\ue4ss\Mods\IcarusFieldKit_ModBar\Scripts\main.lua`.
   The `enabled.txt` file inside it turns the mod on.
4. Start Icarus and load into a prospect. The icons of your other Field Kit mods appear at the top of the screen, between the compass and the temperature.

A dedicated server needs nothing installed.

### Updating

The app updates the mod for you. If you installed it without the app:

Close Icarus and replace the mod's folder with the new one. Your settings are kept beside it, in `ue4ss\Mods\IcarusFieldKit_ModBar_settings.txt`. Update the other Field Kit mods at the same time.

The folder was called `IcarusVanillaPlus_ModBar` before. If you have that one, close Icarus, rename it to `IcarusFieldKit_ModBar`, and copy the new folder over it. If `ue4ss\Mods\mods.txt` has a line for the earlier name, delete that line. The mod renames its settings file. If both folders are there and turned on, only the old one runs.

## Controls

The bar has no key, and you can't click it. To show or hide what the mods draw, press F2: that opens the menu of the Field Kit mods. The bar stays on the screen while that menu is open.

The icons, from left to right:

- [Upkeep Board](https://github.com/javidigani/icarus-field-kit-upkeep-board)
- [Network Graph](https://github.com/javidigani/icarus-field-kit-network-graph)
- [Cairn Atlas](https://github.com/javidigani/icarus-field-kit-cairn-atlas)
- [Orbital Notepad](https://github.com/javidigani/icarus-field-kit-orbital-notepad)
- [Minimap](https://github.com/javidigani/icarus-field-kit-minimap)
- [Box Sorting](https://github.com/javidigani/icarus-field-kit-box-sorting)
- [Bench Fetch](https://github.com/javidigani/icarus-field-kit-bench-fetch)

To try the bar without starting the game, download [docs/simulation.html](docs/simulation.html) and open it in a browser.

These settings are in `ue4ss\Mods\IcarusFieldKit_ModBar_settings.txt`, which appears after the first start. Restart the game after a change. Delete the file to go back to the defaults.

| Setting | What it does |
| --- | --- |
| `FAINT` | How visible the bar is, in percent: 10 to 100 (60) |
| `SIZE` | Size of the bar in percent: 50 to 130 (100). On a narrow screen the bar shrinks to fit. |

## Uninstall

Delete the `IcarusFieldKit_ModBar` folder, and `IcarusFieldKit_ModBar_settings.txt` beside it. The other mods work the same without the bar. To remove UE4SS entirely, delete `dwmapi.dll` and the `ue4ss` folder from `Win64`; this also stops any other UE4SS mods.

## Troubleshooting

Look in `...\Win64\ue4ss\UE4SS.log` for lines starting with `[IcarusFieldKit_ModBar]`.

- `loaded`: the mod started.
- `showing UpkeepBoard ...`: the mods the bar found.
- `7 icons at ...`: where the bar was placed, and its size.
- `could not load ...`: a picture is missing or can't be read. Its place on the bar stays empty.
- `can't use ...`: a setting has a value that doesn't fit. The bar uses the default for it.
- `error: ...`: something went wrong. The same error is not repeated in a row.

If a mod has no icon, it isn't running, or it is an older version that doesn't tell the bar about itself yet.

## Files

| Path | What it does |
| --- | --- |
| `Scripts/main.lua` | Entry point: default settings, timer, when to show or hide the bar |
| `Scripts/renamed.lua` | Keeps the mod from running twice while a copy under its earlier name is still turned on |
| `Scripts/mods.lua` | Looks which of the other mods are running |
| `Scripts/bar.lua` | Draws the bar in the game |
| `Scripts/place.lua` | Works out where the bar fits between the compass and the temperature |
| `Scripts/options.lua` | Reads your settings, and writes the file at the first start |
| `icons/` | A picture for each mod |
| `docs/` | Interactive simulation of the bar, see [docs/README.md](docs/README.md) |
| `.github/` | Publishes a release with the mod's zip, started by hand from the Actions tab |
| `enabled.txt` | Tells UE4SS to load the mod |
| `tests/bar_test.lua` | Checks the mod against a small stand-in for the game: `lua tests/bar_test.lua` (Lua 5.4) |

Tested with Icarus 3.1.1 and UE4SS v4.0.0, in single player with all seven mods.

### For mod authors

Each mod keeps a UE4SS shared variable called `IcarusVanillaPlus_<Mod>.bar`, set when it starts. The bar shows an icon for each one that has a text in it, whatever the text is. The mods write `;0;0`, because version 1.0.0 of the bar expects a key, whether the mod is showing something, and a count. The mods and their order are listed in `Scripts/mods.lua`.

## How does this mod control performance impact and lag?

Icarus can lag on its own, so this mod is built to stay out of the way:

- **Client-side only.** It runs on your PC and sends nothing to the server or other players. A dedicated server needs nothing installed.
- **No per-frame work.** Ten times a second it reads one short text for each mod. It changes the bar only when a mod appears or the screen size changes.
- **No full-object scans.** Scanning every object in the game is what usually causes hitches in UE4SS mods. This mod never does that.
- **Pictures are loaded once for each world.** They are seven small files of 64 by 64 pixels.
- **Read-only.** It never changes game state or save data.

## License

Apache License 2.0, see [LICENSE](LICENSE).
