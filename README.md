![Quippy Hero Banner](assets/quippy_hero_banner.jpg)

# Quippy — In-Character RP Companion for World of Warcraft: Forever

**Quippy** brings Azeroth to life with **10,000+ deeply in-character roleplay & career-data quips** tailored specifically for **World of Warcraft: Forever** (`Interface: 16001`). Every line speaks like a true inhabitant of Azeroth — tucking skill ranks, levels, and career counters neatly into parentheses like `(Herbalism 70)` or `(Level 40)` so your immersion never breaks.

![One-Click Taint-Free Roleplay Toast](assets/quippy_toast_showcase.jpg)

## Per-Character Race Attitudes (All 9 Playable Races)

Give every character on your account their own distinct voice via **`/quippy` → `Attitude`** — without altering triggers, factual details, or chat channels! **Race shapes *what* you talk about; Attitude shapes *how* you phrase it** (so an Undead using a haughty Skyborne attitude still speaks about Undead lore in refined Zephras Isle cadence):

![Per-Character Attitudes Showcase](assets/quippy_attitudes_showcase.jpg)

- **Auto (Race) — Default:** Automatically matches your character's own playable race voice.
- **All 9 Race Voices (700+ dedicated lines each + live phrasing restyler):** **Human**, **Dwarf**, **Night Elf**, **Gnome**, **Skyborne**, **Orc**, **Undead**, **Tauren**, and **Troll** — plus an optional **Neutral** voice.

## Route-Aware Flights, Transport Docks & Hearthstone Farewells

![300 Route-Aware Flight Quips & 215 Hearthstone Farewells](assets/quippy_flight_hearthstone.jpg)

- **300 Flight Path RP Quips:** Detects your departure locale, destination locale, and lore-accurate beast (**Gryphon**, **Hippogryph**, **Wind Rider**, or **Bat**) on takeoff and mid-flight.
- **360 Zeppelin, Boat & Deeprun Tram Quips:** Detects when you're waiting at or riding classic docks, zeppelin towers, the Deeprun Tram, and Zephras Isle — zero combat overhead.
- **215 Hearthstone & Astral Recall Farewells:** Pops at cast start so you can deliver your parting line before teleporting — naming your bind location 30% of the time.

## More Highlights

- **Exact WoW Forever Profession & Skill-Up Intelligence:** Celebrates exact WoW Forever unlock ranks across all gathering, crafting, secondary (including **First Aid Healing Potions** and Mage **Comprehension** scroll tiers), combat, wand, ranged, and lockpicking skills — plus Herbalism picked-herb & skill-filtered Alchemy recipe awareness.
- **Campfires, Feasts, Eat/Drink, Level-Ups, Polymorph, Cannibalize & Autorun Travel:** Every automatic trigger is toggleable in `/quippy` Options and includes a hoverable **`?`** tooltip showing exactly what triggered it.
- **Taint-Free Click-to-Say Toast:** Uses Blizzard's native `SecureActionButtonTemplate` with `[Say]`, `[≡]` channel picker (`/s`, `/p`, `/g`, `/ra`, `/y`, `/e`, `/1`), `[Reroll]`, `[Topic:]` switcher, `[Dismiss]`, and interaction-aware auto-hide.
- **Persistent Career Database (`QuippyDB`):** Tracks per-mob kills (including gray & level-60 kills), spells, quests, campfires rested, meals eaten, herbs gathered, and zones visited across sessions.

## Installation

Copy the `Quippy` folder into your WoW Forever `Interface\AddOns\` directory:

```powershell
Copy-Item -Recurse -Force ".\Quippy" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\"
```

Or install directly from **CurseForge**: https://www.curseforge.com/wow/addons/quippy

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/quip` | Generate a random quip (or **On the Road** / **In Flight** if moving/flying) |
| `/quippy` | Open the WoW-style Quippy Options panel |
| `/quip attitude [auto\|human\|dwarf\|nightelf\|gnome\|skyborne\|orc\|undead\|tauren\|troll\|neutral]` | Open the per-character Attitude grid or switch voices |
| `/quip campfire\|food\|eat\|drink\|poly\|hearth\|travel\|flight\|transport\|cannibalize` | Generate a quip for a specific topic |
| `/quip skill <name> <rank>` / `/quip ding [level]` | Preview a skill-up unlock or level-up milestone |
| `/quip stats` / `/quip count` | View your persistent career stats or loaded quip count |
| `/quip feedback [note]` | Log in-game feedback with automatic last-quip context |

## License

MIT License — see [LICENSE](LICENSE).
