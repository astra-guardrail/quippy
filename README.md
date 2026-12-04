# Quippy (World of Warcraft: Forever Addon)

An immersive, deeply in-character roleplay & career-data quip companion for **World of Warcraft: Forever** (`Interface: 16001`) packed with **4,279 unique lines**.

## Features

- **Pure In-Character Azerothian Roleplay:** All quips are written in-character, with numeric skill ranks, levels, and career tallies tucked cleanly into parentheses (e.g. `(Herbalism 70)`, `(Level 40)`) so speech never breaks immersion.
- **Per-Character Selectable Attitudes (`/quippy` → `Attitude:`):** Choose **Auto (Race)**, **Neutral**, **Orc** (lovably dim & blunt), or **Skyborne** (haughty Zephras Isle refinement) independently per character without changing triggers, factual details, or chat channels.
- **Persistent Career Database (`QuippyDB`):** Tracks per-mob kills (including gray & level-60 kills), spells cast, quests, deaths, deathless streaks, campfires rested, Well-Fed meals, herbs picked, looted/crafted items, and zones visited across sessions.
- **Smart Automatic Triggers** (all toggleable in `/quippy` Options, with a hoverable `?` tooltip showing what triggered each popup):
  - **Campfire Resting:** 50% career-data stories, 30% race/class/zone/dungeon campfire questions (`?`), 20% fireside RP.
  - **Well-Fed Feasts & Eat/Drink Anything:** Taint-free bag diff detects the exact food/drink consumed, plus party-member and nearby-mob context lines.
  - **Skill-Ups & WoW Forever Milestones:** Exact WoW Forever unlock callouts across every gathering, crafting, secondary (including First Aid Healing Potions and Mage Comprehension), combat, wand, ranged, and lockpicking skill — plus Herbalism picked-herb & skill-filtered Alchemy recipe awareness.
  - **Level-Ups:** General, class-specific, and exact milestone celebrations (6, 10, 20, 30, 40, 50, 59, 60) that bypass the 60s global cooldown and queue cleanly during combat.
  - **Hearthstone & Astral Recall:** 215 in-character farewells triggered at cast start (so you can speak before teleporting), naming your bind location 30% of the time.
  - **Flight Paths (Gryphon / Hippogryph / Wind Rider / Bat):** 300 route-, destination-, departure-, and beast-aware RP lines triggered on takeoff and via `/quip` mid-flight.
  - **Autorun / Autoride Travel:** Typing `/quip` while moving on foot or mounted automatically serves an in-character travel quip.
  - **Polymorph Casts:** 30 Dalaran/Kirin Tor Mage sheep quips.
- **Taint-Free Click-to-Say Toast:** Uses Blizzard `SecureActionButtonTemplate` macro buttons (`[Say]`, `[≡]` channel picker for `/s`, `/p`, `/g`, `/ra`, `/y`, `/e`, `/1`, `[Reroll]`, `[Topic:]` switcher, `[Dismiss]`) and pauses auto-dismiss whenever you hover, drag, click, or browse menus.

## Installation

Copy the `Quippy` folder into your WoW Forever `Interface\AddOns\` directory:

```powershell
Copy-Item -Recurse -Force ".\Quippy" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\"
```

Launch WoW Forever and ensure **Quippy** is enabled in the AddOns list.

## Slash Commands

- `/quip` — Generate a random quip (or an **On the Road** / **In Flight** quip if currently moving/flying)
- `/quippy` — Open the WoW-style Quippy Options panel (also under **Options → AddOns → Quippy**)
- `/quip attitude [auto|neutral|orc|skyborne]` — Open the per-character Attitude pane or switch voices
- `/quip campfire | data | starter | rp | food | eat | drink | poly | hearth | travel | run | ride | flight`
- `/quip skill <name> <rank>` | `/quip ding [level]`
- `/quip stats` | `/quip resetstats` | `/quip count`
- `/quip channel <SAY|PARTY|EMOTE|SELF>` | `/quip cooldown <seconds>` | `/quip toggle`

## License

MIT License — see [LICENSE](LICENSE).
