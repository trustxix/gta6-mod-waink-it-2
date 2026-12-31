# WAiNK IT 2.0

**What you scan with WAiNK can be hacked: cars, cameras and cash machines.**

A single-player mod for GTA VI on PC.

![WAiNK IT 2.0: cameras](media/1-cameras.gif)

![WAiNK IT 2.0: cash machine](media/2-cash-machine.gif)

## Where it comes from

The main inspiration is **[Patchbay](https://github.com/abyssalcurse/Patchbay) by abyssalcurse**, and this mod is built on its code. Patchbay is a full city-hacking mod, with its own phone app, drones and much more. Go and try it if that is what you want.

I wanted something **much lighter and vanilla friendly**: no app, no battery, no drones, no extra screens. Just the WAiNK scanner the game already has, with a few more things to do with it.

## How it works

Open the game's own WAiNK scanner and hold **WAiNK IT** (**R1 / RB**) on something. Once it is identified, its hacks join the game's own list. No new app, no extra screen.

## Keyboard and mouse

*Added in this fork (2.0.29-tx.1). Tested against a simulated game (`tests/`), not played yet.*

The mod listens to the game's own actions, so it follows the keys you have set. With the usual keys:

| What | Keys |
|---|---|
| Open WAiNK | hold the phone key (Up arrow or middle mouse button) |
| Scan | hold **Q** |
| Pick a hack | the key shown on its line, or **1**, **2**, **3** |
| Put WAiNK away, leave a camera, stop hacking | **Backspace**, or the key shown |
| Look around through a camera | **I J K L** |
| Zoom a camera | **W S** |
| Remote drive | **W A S D** |

## What you can hack

| Target | Hacks |
|---|---|
| Any car | **Trigger alarm**, **Access dashcam** |
| Electric vehicles | **Stall engine** and **Remote drive** as well |
| Security cameras | **Access camera**, **Disable camera** |
| Cash machines | **Hack ATM**: real banknotes fall out, and you pick them up. Each machine then stays empty for an hour |

## Be discreet

- Scanning a camera looks suspicious: staff and passers-by who see you react.
- Hacking a cash machine is a crime. A police officer who sees it means a star, and a witness may call the police.

## Requirements

- GTA VI **1.0.2.1**. Other versions are not supported.
- [VISE](https://github.com/letilav0/VISE). Developed with a lightly modified 0.9.5, and not tested yet with the standard version.
- Linux with **PengVIn**. For Windows, see below.
- A controller, or keyboard and mouse (see below). With a controller on Linux, WAiNK closes by itself when you access a camera or a dashcam.

## Install

### Linux (PengVIn)

1. Download `waink-it-2.0-v2.0.29-tx.1-pengvin.zip` from the **Releases** page.
2. Extract the `waink_it_2` folder into PengVIn's `mods` folder, usually `~/.local/share/PengVIn/mods`.
3. Turn on VISE and WAiNK IT 2.0 in PengVIn, then restart the game.

Do not run it together with Patchbay.

### Windows

**Experimental: not tested yet.** All the hacks should work. Only the small Linux module is missing, and it does one thing: close WAiNK cleanly for you. Without it:

- After **Access camera** or **Access dashcam**, press **Circle / B** yourself to put WAiNK away. If you do not, the picture comes up after about 4 seconds anyway.
- The game's card for a scooter may flash up for a moment at the end of a scan.

1. Download `waink-it-2.0-v2.0.29-tx.1-vise-scripts.zip` from the **Releases** page.
2. Extract it into the folder that already holds VISE's `scripts` folder, and let the folders merge.

If you try it, please open an issue to say how it went.

## Known limits

- People cannot be hacked.
- A car's alarm can be offered even when the game says it has no security.
- The camera picture can look dark in HDR.

## Build from source

`./build.sh` compiles the small native module with any C compiler and puts the archives in `dist/`.

## Make it yours

Fork it, take it apart, fix what bothers you, or use it as the starting point for your own mod. You do not need to ask. The licence only asks that you keep the credits and share your version's source under the same terms.

## Credits

- **[Patchbay](https://github.com/abyssalcurse/Patchbay) 0.73.5 by abyssalcurse** (MIT): this mod is built on it. Its drones, phone app and voices are not included.
- PengVIn (GPL-3.0): `pengvin_mod.h`, the mod interface
- [VISE](https://github.com/letilav0/VISE) by letilav0 (MIT): the script engine this mod runs on

Vibe-coded with Claude, tested in the game by hand.

## Licence

[GPL-3.0-or-later](LICENSE) for what is new here. Patchbay's own code stays under the MIT licence: see [`licenses`](licenses).

This is an unofficial fan project, not affiliated with Rockstar Games or Take-Two Interactive. It contains no game files.
