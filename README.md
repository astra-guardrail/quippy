# Quippy (WoW Forever Addon)

A campfire, Well-Fed XP feast, snack/drink, Polymorph, skill-up, and level-up RP companion addon for **World of Warcraft: Forever** (`Interface: 16001`) packed with **3,301 unique speech lines**.

## Features

- **Campfire Resting Triggers** (`Cozy Fire`, campfires, sleeping bags, camp tents, outdoor resting):
  - **50% Career-Data Templates (`Data_Templates.lua` — 311 lines):** Powered by your persistent `QuippyDB` career database.
  - **30% Contextual Conversation Starters (`Data_Starters.lua` — 553 lines):** Race, Class, Zone, and Nearest Dungeon questions (100% end in `?`).
  - **20% Fireside RP (`Data_Fireside.lua`):** Campfire lore, tall tales, and class/race reflections.
- **Well-Fed (+5% XP) Feast Triggers (`Data_Food.lua` — 203 lines):** Dedicated culinary templates, food conversation starters, and XP feast banter.
- **Eat or Drink Anything Triggers (`Data_EatDrink.lua` — 124 lines):** Quick snacks, water, mana breaks, party/nearby-mob context, and exact consumed-item banter.
- **Polymorph Casts (`Data_Polymorph.lua` — 30 lines):** Sheep quips on Polymorph casts.
- **Skill-Ups & Milestones (`Data_Skills_*.lua` — 1,798 lines):** Every gathering, crafting, secondary (including WoW Forever Comprehension), weapon, wand, ranged, defense, and lockpicking skill with unlock callouts and Herbalism + Alchemy recipe awareness.
- **Level-Ups / Ding! (`Data_Fireside.lua` — 110 lines):** General, career-data, class-specific, and exact milestone celebrations (6, 10, 20, 30, 40, 50, 59, 60) that bypass the 60s global cooldown.
- **Taint-Free Click-to-Say Toast + Channel Menu:** Uses Blizzard `SecureActionButtonTemplate` macro buttons (`[Say]`, `[≡]` channel picker, `[Reroll]`, `[Dismiss]`) and keybindings (`Bindings.xml`) so speaking in `/say`, `/party`, `/raid`, `/guild`, `/yell`, or `/emote` never triggers Blizzard UI blocks.

## Installation

```powershell
Copy-Item -Recurse -Force "C:\Users\kyle\.gemini\antigravity\scratch\quipper\Quippy" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\"
```

Restart WoW Forever and enable **Quippy** on the AddOns menu.

## Slash Commands (`/quippy` and `/quip`)

- `/quip` — Generate an arbitrary quip from any applicable pool
- `/quippy` — Open the WoW-style Quippy Options panel
- `/quip campfire` | `/quip data` | `/quip starter` | `/quip rp`
- `/quip food` | `/quip eat` | `/quip drink` | `/quip poly`
- `/quip skill <name> <rank>` — Preview a skill-up or milestone quip
- `/quip ding [level]` — Preview a level-up quip
- `/quip stats` | `/quip resetstats` | `/quip count`
- `/quip channel <SAY|PARTY|EMOTE|SELF>` | `/quip cooldown <seconds>` | `/quip toggle`
