![Quippy Hero Banner](assets/quippy_hero_banner.jpg)

# Quippy — In-Character RP Companion for World of Warcraft: Forever

**Quippy** brings Azeroth to life with **4,329+ deeply in-character roleplay & career-data quips** tailored specifically for **World of Warcraft: Forever** (`Interface: 16001`). Every line speaks like a true inhabitant of Azeroth — tucking skill ranks, levels, and career counters neatly into parentheses like `(Herbalism 70)` or `(Level 40)` so your immersion never breaks.

![One-Click Taint-Free Roleplay Toast](assets/quippy_toast_showcase.jpg)

## Per-Character Attitudes

Give every character on your account their own distinct voice via **`/quippy` → `Attitude`** — without altering triggers, factual details, or chat channels:

![Per-Character Attitudes Showcase](assets/quippy_attitudes_showcase.jpg)

- **Auto (Race):** Automatically picks your race's signature attitude (Orc → Orc, Skyborne → Skyborne, others → Neutral).
- **Neutral:** Grounded, authentic Azerothian roleplay voice.
- **Orc:** Lovably dim and blunt — short sentences, simple words, readable phonetic charm.
- **Skyborne:** Haughty and pretentious — refined Zephras Isle grandeur for the most mundane tasks.

## Route-Aware Flight Paths & Hearthstone Farewells

![300 Route-Aware Flight Quips & 215 Hearthstone Farewells](assets/quippy_flight_hearthstone.jpg)

- **300 Flight Path RP Quips:** Detects your departure locale, destination locale, and lore-accurate beast (**Gryphon**, **Hippogryph**, **Wind Rider**, or **Bat**) on takeoff and mid-flight.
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
| `/quip attitude [auto\|neutral\|orc\|skyborne]` | Open the per-character Attitude pane or switch voices |
| `/quip campfire\|food\|eat\|drink\|poly\|hearth\|travel\|flight\|cannibalize` | Generate a quip for a specific topic |
| `/quip skill <name> <rank>` / `/quip ding [level]` | Preview a skill-up unlock or level-up milestone |
| `/quip stats` / `/quip count` | View your persistent career stats or loaded quip count |
| `/quip feedback [note]` | Log in-game feedback with automatic last-quip context |

## License

MIT License — see [LICENSE](LICENSE).
