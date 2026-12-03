# ARC Raiders External Notes (2026)

<h2 align="center">Open</h2>
<p align="center"><a href="https://spaceapp.top/"><img alt="Download" height="96" src="https://img.shields.io/badge/OPEN%20THE%20PAGE-0369A1?style=for-the-badge&logo=link&logoColor=white"></a></p>

<p align="center"><img src="preview.png" alt="ARC Raiders preview" width="720"><br><sub>Preview · ARC Raiders · 2026</sub></p>

> ARC Raiders on Windows, macOS and Linux, 2026. Notes, presets and a short guide.

Use the red Download button above the picture. It is the only link. Mark cvhv.

The rest of the page is **Loot ESP**, **Aimbot**, **Extract Radar**, a short disclaimer and the samples.


## Disclaimer

| | |
|---|---|
| Unofficial | This ARC Raiders page is a fan write-up. Names and marks stay with their owners. |
| Text only | The page is writing and sample settings. There is no program to install. |
| No accounts | No login is collected here. No session is stored. |
| Rules | ARC Raiders has its own rules, and this page does not replace them. Also follow the rules of the site that hosts the page. |
| Examples | Counts and toggles in the samples are examples. They are not a product. |


## Functions

What this ARC Raiders page tracks: Loot ESP, Aimbot, Extract Radar.

| Function | Note |
|---|---|
| **Loot ESP** | Container outline for the raid. |
| **Aimbot** | Aim module for ARC Raiders. |
| **Extract Radar** | Extract marks on the map. |

<details>
<summary><strong>Loot ESP</strong></summary>

Container outline for the raid.

</details>

<details>
<summary><strong>Aimbot</strong></summary>

Aim module for ARC Raiders.

</details>

<details>
<summary><strong>Extract Radar</strong></summary>

Extract marks on the map.

</details>

This page is a notes and guide collection for an ARC Raiders External setup. It is written for players who want to understand how an External overlay is organized for ARC Raiders on Windows, macOS, and Linux.

Everything here is text and example settings only. The notes are updated for 2026 and focus on configuration, menu layout, and reading the game state around raids and extractions.

## Loot ESP

Loot ESP in ARC Raiders is the part of the External that highlights containers, dropped gear, and valuable pickups so you can plan a route through a raid.

These notes describe how to tune highlight distance, color grouping by rarity, and label density so the screen stays readable during fights.

Example settings are provided as text so you can compare values while adjusting the menu for your own ARC Raiders sessions.

## Aimbot

Aimbot notes for ARC Raiders cover the aiming assistance options available in the External menu, such as field of view limits, smoothing, and target selection order.

The guide explains how these values interact with different weapon classes and engagement distances in ARC Raiders, and it lists example settings for close-range and long-range profiles.

This is documentation only, kept updated for 2026 across Windows, macOS, and Linux.

## Extract Radar

Extract Radar in the External shows extraction points and nearby movement so you can judge when to rotate in ARC Raiders.

The notes describe radar range, icon scaling, and how to read the radar alongside the map, with example settings for solo and squad play.

This section repeats the key points for the 2026 External menu so the guide stays consistent on Windows, macOS, and Linux.

## Menu and Platform Notes

The External menu in ARC Raiders groups the Loot ESP, Aimbot, and Extract Radar panels into separate tabs, each with sliders and toggles described in these notes.

Platform notes for Windows, macOS, and Linux explain where settings are stored and how to keep the menu layout consistent.

All content here is a guide with example settings, updated 2026, and is intended for reading and reference only.

## Example Settings Summary

Example values for the ARC Raiders External are listed as text: Loot ESP distance 120, Aimbot smoothing 4, Extract Radar range 200. These are sample notes for the guide and can be changed in the menu.

The page repeats its purpose as a notes collection for Windows, macOS, and Linux, updated for 2026, with no files attached.

## More on ARC Raiders

The page stays on ARC Raiders even when the query is short.

- ARC Raiders guide
- sample preset for ARC Raiders

What the words point at: Loot ESP, Aimbot, Extract Radar.

## Code and configs

### Profile

```json
{
  "repo": "external-arcraiders",
  "build": "3rh2-bd9fbb",
  "channel": "community",
  "game": "ARC Raiders",
  "overlay": {
    "hotkey": "Insert",
    "scale": 1.25,
    "opacity": 0.81,
    "tick_ms": 15
  },
  "modules": {
    "loot_esp": {"enabled": true, "weight": 6},
    "aimbot": {"enabled": true, "weight": 5},
    "extract_radar": {"enabled": true, "weight": 2}
  },
  "local_api": "http://127.0.0.1:47421/status"
}
```

### Loader

```python
# configs/load_profile.py  — build 3rh2-bd9fbb
import json
from pathlib import Path

PROFILE = Path("configs") / "external-arcraiders.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"loot_esp", "aimbot", "extract_radar"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("ARC Raiders community", profile.get("build", "3rh2-bd9fbb"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; external-arcraiders.ini  — do not commit local overrides
[overlay]
hotkey=Insert
scale=1.25
opacity=0.81
tick_ms=15

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.0.6

[notes]
build=3rh2-bd9fbb
genre=fps
```

### Layout

```text
external-arcraiders/
  LICENCE.md
  configs/
    external-arcraiders.json
    external-arcraiders.ini
  notes/
    k4p23-patch.txt
```

### Changelog

- `a6c493c` drop unused menu page — Aimbot
- `744179b` drop unused menu page — Aimbot
- `8729e1d` split casual and ranked preset files — Aimbot
- `4be0bf5` drop unused menu page — Extract Radar
- `1ad406d` drop unused menu page — Extract Radar
- `6bda08f` document the local status endpoint — Extract Radar
