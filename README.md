# Icarus Icon Bar

A small HUD icon bar for the Steam game **Icarus** that shows which of your Icarus Vanilla+ mods are running, and which key opens each one, built as a [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) Lua mod.

**For players who love Icarus but can't play it every day.** These mods don't play the game for you. They get you back into it faster. This one helps you **pick up where you left off**: it reminds you which mods you have and what their keys are, and opening them stays up to you.

- Adds a faint row of icons between the compass and the temperature.
- Shows one icon for each Vanilla+ mod that is running, with its key if it has one.
- Lights up an icon while its mod is showing something. For Box Sorting and Bench Fetch, which have no key, the icon glows for two seconds after they moved items.
- Stays out of the way: it is faint by default, takes no mouse clicks, and hides in menus and when the game's HUD is off.

It only reads what the other mods say about themselves. It does not change any game file, game state or save data. Without other Vanilla+ mods it shows nothing.

![The icon bar with two icons lit](preview.png)

*The picture is put together from the mod's own icons. It is not a game screenshot.*

Part of the **Icarus Vanilla+** package: the [Icarus Vanilla+ Mod Manager](https://github.com/javidigani/icarus-vanilla-plus-mod-manager) installs these mods, keeps them up to date and turns each one on or off.

## Install with the mod manager (easiest)

The mod manager is the easiest way to install the Vanilla+ mods and turn them on or off. It is a small Windows app, and it can install UE4SS for you too.

1. Download [IcarusVanillaPlus-Setup.exe](https://github.com/javidigani/icarus-vanilla-plus-mod-manager/releases/latest/download/IcarusVanillaPlus-Setup.exe) and run it. Windows may warn about an unknown publisher, because the app isn't signed. To run it anyway, choose **More info**, then **Run anyway**.
2. Open **Icarus Vanilla+ Mod Manager** from the Start menu.
3. Confirm the Icarus folder it finds, or choose the folder yourself.
4. Close Icarus. If the manager offers to install UE4SS, do that first. Then turn on **Icon Bar** with its switch. The first time, that also installs it.

If you'd rather not install the manager, its [releases page](https://github.com/javidigani/icarus-vanilla-plus-mod-manager/releases/latest) also has a zip with the same app. Extract it into a folder of its own and open `Icarus Vanilla+ Mod Manager.exe`.

If you only want this one mod, you can install it without the manager, with an AI agent or by hand:

## Install with an AI agent

If you use an AI coding agent that can work with files on your PC (for example Claude Code), paste this prompt into it:

```text
Install the Icarus icon bar mod from https://github.com/javidigani/icarus-vanilla-plus-mod-bar
on this Windows PC, following the "Manual install" steps in its README.

1. Find my Icarus install through Steam (check every Steam library folder listed in
   steamapps\libraryfolders.vdf). The target folder is
   <library>\steamapps\common\Icarus\Icarus\Binaries\Win64.
2. If UE4SS is not already there (no dwmapi.dll and ue4ss folder in Win64), download the
   stable UE4SS v4.0.0 zip (UE4SS_v4.0.0.zip, not the zDEV one) from
   https://github.com/UE4SS-RE/RE-UE4SS/releases and extract dwmapi.dll and the ue4ss
   folder into Win64.
3. Copy the IcarusVanillaPlus_ModBar folder from the repository into Win64\ue4ss\Mods\, keeping
   its enabled.txt file. If an older version is there, replace only that folder
   and keep IcarusVanillaPlus_ModBar_settings.txt in Mods, which holds my settings.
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
3. Copy the `IcarusVanillaPlus_ModBar` folder from this repository into
   `...\Win64\ue4ss\Mods\`, so you end up with `...\Win64\ue4ss\Mods\IcarusVanillaPlus_ModBar\Scripts\main.lua`.
   The `enabled.txt` file inside it turns the mod on.
4. Start Icarus and load into a prospect. The icons of your other Vanilla+ mods appear at the top of the screen, between the compass and the temperature.

A dedicated server needs nothing installed.

### Updating

The mod manager updates the mod for you. If you installed it without the manager:

Close Icarus and replace the mod's folder with the new one. Your settings are kept beside it, in `ue4ss\Mods\IcarusVanillaPlus_ModBar_settings.txt`.

## Controls

The bar has no key of its own, and you can't click it. The keys on it belong to the other mods:

| Icon, from left to right | Key | Lights up |
| --- | --- | --- |
| [Upkeep Board](https://github.com/javidigani/icarus-vanilla-plus-upkeep-board) | F2 | While the board is on |
| [Network Graph](https://github.com/javidigani/icarus-vanilla-plus-network-graph) | F4 | While the graph or the wiring diagram is open |
| [Cairn Atlas](https://github.com/javidigani/icarus-vanilla-plus-cairn-atlas) | F5 | While the atlas is open |
| [Orbital Notepad](https://github.com/javidigani/icarus-vanilla-plus-orbital-notepad) | F6 | While the task list is on the screen |
| [Minimap](https://github.com/javidigani/icarus-vanilla-plus-minimap) | F8 | While the minimap is on the screen |
| [Box Sorting](https://github.com/javidigani/icarus-vanilla-plus-box-sorting) | none | For two seconds after it sorted something |
| [Bench Fetch](https://github.com/javidigani/icarus-vanilla-plus-bench-fetch) | none | For two seconds after it fetched something |

If you give one of these mods another key in its settings, the bar shows that key. When something happens while a menu is open, the icon glows once you close the menu.

To try the bar without starting the game, download [docs/simulation.html](docs/simulation.html) and open it in a browser.

These settings are in `ue4ss\Mods\IcarusVanillaPlus_ModBar_settings.txt`, which appears after the first start. Restart the game after a change. Delete the file to go back to the defaults.

| Setting | What it does |
| --- | --- |
| `FAINT` | How visible an icon is while its mod shows nothing, in percent: 10 to 100 (60) |
| `SIZE` | Size of the bar in percent: 50 to 130 (100). On a narrow screen the bar shrinks to fit. |

## Uninstall

Delete the `IcarusVanillaPlus_ModBar` folder, and `IcarusVanillaPlus_ModBar_settings.txt` beside it. The other mods work the same without the bar. To remove UE4SS entirely, delete `dwmapi.dll` and the `ue4ss` folder from `Win64`; this also stops any other UE4SS mods.

## Troubleshooting

Look in `...\Win64\ue4ss\UE4SS.log` for lines starting with `[IcarusVanillaPlus_ModBar]`.

- `loaded`: the mod started.
- `showing UpkeepBoard=F2 ...`: the mods the bar found, with their keys.
- `7 icons at ...`: where the bar was placed, and its size.
- `could not load ...`: a picture is missing or can't be read. The bar shows the key without it.
- `can't use ...`: a setting has a value that doesn't fit. The bar uses the default for it.
- `error: ...`: something went wrong. The same error is not repeated in a row.

If a mod has no icon, it isn't running, or it is an older version that doesn't tell the bar about itself yet.

## Files

| Path | What it does |
| --- | --- |
| `Scripts/main.lua` | Entry point: default settings, timer, when to show or hide the bar |
| `Scripts/mods.lua` | Reads what the other mods say about themselves, and decides which icons are lit |
| `Scripts/bar.lua` | Draws the bar in the game |
| `Scripts/place.lua` | Works out where the bar fits between the compass and the temperature |
| `Scripts/fonts.lua` | Finds the game's own fonts |
| `Scripts/options.lua` | Reads your settings, and writes the file at the first start |
| `icons/` | A faint and a lit picture for each mod |
| `docs/` | Interactive simulation of the bar, see [docs/README.md](docs/README.md) |
| `.github/` | Publishes a release with the mod's zip, started by hand from the Actions tab |
| `enabled.txt` | Tells UE4SS to load the mod |
| `tests/bar_test.lua` | Checks the mod against a small stand-in for the game: `lua tests/bar_test.lua` (Lua 5.4) |

The mod has not been tested in the game yet. It was checked only with the test above.

### For mod authors

Each mod keeps a UE4SS shared variable called `IcarusVanillaPlus_<Mod>.bar`, with the text `key;showing;count`: its key or nothing, 1 or 0 for whether it is showing something, and a number that goes up each time it did something. For example, `F2;1;0`. The mods and their order are listed in `Scripts/mods.lua`.

## How does this mod control performance impact and lag?

Icarus can lag on its own, so this mod is built to stay out of the way:

- **Client-side only.** It runs on your PC and sends nothing to the server or other players. A dedicated server needs nothing installed.
- **No per-frame work.** Ten times a second it reads one short text for each mod. It changes the bar only when an icon lights up or goes out, a mod appears, or the screen size changes.
- **One scan of the game's text.** Scanning every object in the game is what usually causes hitches in UE4SS mods. This mod looks through the game's text widgets when it first draws the bar, to pick up the game's fonts, and then remembers them.
- **Pictures are loaded once for each world.** They are 14 small files of 64 by 64 pixels.
- **Read-only.** It never changes game state or save data.

## License

Apache License 2.0, see [LICENSE](LICENSE).
