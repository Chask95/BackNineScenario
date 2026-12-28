# Back Nine Scenario (`BackNineScenario`)

A lightweight **Project Zomboid Build 42** challenge scenario mod (`id=BackNineScenario`, v1.0.0) that starts you on the back nine with a golf cart, a club in the rack, and the boys nowhere to be found.

## Problem & Purpose

Standard Project Zomboid starts drop players into generic residential spawns with little immediate theme or pacing. `BackNineScenario` provides a compact, self-contained scenario built as a companion showcase for `GolfCartB42`, giving players an immediate themed objective and spawn loadout.

## Architecture / Stack

- **Platform:** Project Zomboid Build 42 (`versionMin=42.0.0`)
- **Language:** Lua (Kahlua2) + JSON/TXT localization
- **Dependency:** Requires `GolfCartB42`
- **Layout:**
  - `42/mod.info` — Mod metadata and dependency declaration
  - `42/media/lua/client/Challenge/BackNine.lua` — Challenge scenario definition and spawn setup
  - `42/media/lua/shared/Translate/EN/` — English UI and Challenge translations (`Challenge.json`, `Challenge_EN.txt`, `UI.json`, `UI_EN.txt`)
  - `42/*.png` — Poster, icon, and scenario preview art

## Quickstart

1. Install both **`GolfCartB42`** (`golfcartpz`) and **`BackNineScenario`** in your Project Zomboid Build 42 mods directory (`~/Zomboid/mods/` on Linux/SteamOS or `%USERPROFILE%\Zomboid\mods\` on Windows).
2. Launch Project Zomboid Build 42.
3. Open **Mods** and enable **Golf Cart** (`GolfCartB42`) and **Back Nine** (`BackNineScenario`).

## Usage / Output

Start a new game from the **Challenges / Scenarios** menu and select **Back Nine**. You will spawn on the golf course back nine with your electric golf cart (`Base.GolfCart`) and starting gear ready to play.
