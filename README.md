# Quipper (WoW Forever Addon)

A campfire, Well-Fed XP feast, and snack/drink RP companion addon for **World of Warcraft: Forever** (`Interface: 16001`) packed with **1,331 unique speech lines**.

## Features

- **Campfire Resting Triggers** (`Cozy Fire`, campfires, sleeping bags, camp tents, outdoor resting):
  - **50% Career-Data Templates (`Data_Templates.lua` — 311 lines):** Powered by your persistent `QuipperDB` career database.
  - **30% Contextual Conversation Starters (`Data_Starters.lua` — 553 lines):** Race, Class, Zone, and Nearest Dungeon questions (100% end in `?`).
  - **20% Fireside RP (`Data_Fireside.lua` — 172 lines):** Campfire lore, tall tales, and class/race reflections.
- **Well-Fed (+5% XP) Feast Triggers (`Data_Food.lua` — 195 lines):** Dedicated culinary templates, food conversation starters, and XP feast banter.
- **Eat or Drink Anything Triggers (`Data_EatDrink.lua` — 100 lines):** Quick snacks, water, mana breaks, and hydration banter.
- **Taint-Free `/say` Toast:** Uses a Blizzard `SecureActionButtonTemplate` macro button + keybindings (`Bindings.xml`) so speaking in `/say` never triggers Blizzard UI blocks.

## Installation

```powershell
Copy-Item -Recurse -Force "C:\Users\kyle\.gemini\antigravity\scratch\quipper\Quipper" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\"
```

Restart WoW Forever and enable **Quipper** on the AddOns menu.

## Slash Commands (`/quipper` or `/quip`)

- `/quip` — Speak a weighted campfire line (50% data / 30% starter / 20% RP)
- `/quip data` | `/quip starter` | `/quip rp`
- `/quip food` — Well-Fed XP feast line
- `/quip eat` | `/quip drink` — Quick snack or mana/drink break line
- `/quip stats` — Show tracked career stats
- `/quip count` — Show total loaded quip count (1,331)
- `/quip channel <SAY|PARTY|EMOTE|SELF>`
- `/quip cooldown <seconds>` | `/quip toggle`
