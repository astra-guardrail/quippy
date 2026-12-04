![Quippy Hero Banner](assets/quippy_hero_banner.jpg)

# Quippy — In-Character RP Companion for World of Warcraft: Forever

**Quippy** brings Azeroth to life with **11,500+ deeply in-character roleplay & career-data quips** tailored specifically for **World of Warcraft: Forever** (`Interface: 16001`) — packed into a lightweight **<0.5 MB** addon. Every line speaks like a true inhabitant of Azeroth, tucking skill ranks, levels, and career counters neatly into parentheses like `(Herbalism 70)` or `(Level 40)` so your immersion never breaks.

![One-Click Taint-Free Roleplay Toast](assets/quippy_toast_showcase.jpg)

## Per-Character Race Attitudes (All 9 Playable Races)

Give every character on your account their own distinct voice via **`/quippy` → `Attitude`** — without altering triggers, factual details, or chat channels! **Race shapes *what* you talk about; Attitude shapes *how* you phrase it** (so an Undead using a haughty Skyborne attitude still speaks about Undead heritage and Cannibalize in refined, haughty cadence):

![Per-Character Attitudes Showcase](assets/quippy_attitudes_showcase.jpg)

- **Auto (Race) — Default:** Automatically matches your character's own playable race voice.
- **All 9 Race Voices (700+ race-agnostic lines each + live 9-voice phrasing restyler):** **Human**, **Dwarf**, **Night Elf**, **Gnome**, **Skyborne**, **Orc**, **Undead**, **Tauren**, and **Troll** — plus an optional **Neutral** voice, all selectable in a clean **2-column Attitude Grid** with hover samples and assorted live previews.

## Travel, Inns & World Immersion

![300 Route-Aware Flight Quips & 215 Hearthstone Farewells](assets/quippy_flight_hearthstone.jpg)

- **3-Phase Flight Path RP Quips (300+ lines):** Splits flights into **Takeoff** (departure/liftoff), **Mid-Flight** (scenic cruising on very long routes), and **Approach** (triggered only upon entering your destination zone/subzone) — detecting departure, destination, and lore-accurate beast (**Gryphon**, **Hippogryph**, **Wind Rider**, or **Bat**).
- **360 Zeppelin, Boat & Deeprun Tram Quips:** Zero-overhead zone-gated detection when waiting at or riding classic docks, zeppelin towers, the Deeprun Tram, and Zephras Isle.
- **470 Cozy Sleeping Bag Quips (20s Trigger + Sleep-Partner Banter):** Automatically triggers after 20 seconds in a Sleeping Bag — and detects when you're sharing a bag or sleeping beside another player to banter directly with them by name!
- **240 Location-Aware New Inn Home Quips:** Celebrates binding your Hearthstone at any Innkeeper, tracking both your previous home and new home — with bespoke lore lines for 17 iconic hubs (Stormwind, Ironforge, Darnassus, Orgrimmar, Undercity, Thunder Bluff, Booty Bay, Gadgetzan, Ratchet, Crossroads, Goldshire, Menethil, Theramore, Everlook, Kargath, Tarren Mill, and Zephras Isle).
- **240 Item-Aware Auction House Quips:** Hooks Classic and Modern posting to name the exact item (and price) you just listed, gated by global cooldown so bulk posting never spams.
- **215 Hearthstone & Astral Recall Farewells:** Pops at cast start so you can deliver your parting line before teleporting — naming your bind location 30% of the time.

## Customize Quips & JSON Import/Export

Author your own lines for **any trigger** via **`/quippy` → `Customize Quips...`** or **`/quip custom`**:

- **Per-Character & Global Scopes:** Save lines just for one character (`This Character`) or share them across your entire account (`Global`).
- **Default `/quip` Output:** Optionally switch plain `/quip` (when not in an active trigger like flight, sleeping bag, docks, or moving) to speak from **Custom Quips** instead of Random.
- **Blend or Exclusive Mode:** Mix your custom quips 50/50 with built-in quips, or choose **Custom Only** for any trigger where you've added custom lines.
- **Live Dynamic Tokens:** Click-to-insert tokens (`{zone}`, `{hearth}`, `{name}`, `{level}`, `{skill}`, `{auctionItem}`, `{sleepPartner}`, `{partyMember}`, and more) work inside custom quips too!
- **Built-in JSON Import / Export:** Share packs with friends or back up your quips directly in-game using 3 supported formats:
  1. **Scoped object:** `{ "global": { "campfire": ["..."] }, "character": { "general": ["..."] } }`
  2. **Trigger map** (imports into current scope tab): `{ "campfire": ["..."], "auction": ["Fresh {auctionItem}!"] }`
  3. **Plain array** (imports into current scope & trigger): `["Line one!", "Line two in {zone}!"]`
- **Valid JSON trigger keys:** `general`, `campfire`, `food`, `eat`, `drink`, `sleepingbag`, `hearthstone`, `flight`, `transport`, `travel`, `skillup`, `levelup`, `polymorph`, `cannibalize`, `auction`, `innbind`.

> **Content Disclaimer:** Custom quips are user-authored content. Quippy is not responsible for the content of custom quips you create or import.

## More Highlights

- **Exact WoW Forever Profession & Skill-Up Intelligence:** Celebrates exact WoW Forever unlock ranks across all gathering, crafting, secondary (including **First Aid Healing Potions** and Mage **Comprehension** scroll tiers), combat, wand, ranged, and lockpicking skills — plus Herbalism picked-herb & skill-filtered Alchemy recipe awareness, and Weapon/Defense `every N` cadence until the final 10 points (`291–300+`).
- **Congruous Eat & Drink Phases:** Splits eating and drinking into **Start** vs. **≥90% Refreshed** (event-driven via `UNIT_HEALTH` / `UNIT_POWER_UPDATE`, strictly at most 1 quip per sit) so you never say "refreshed!" the moment you sit down.
- **Campfires, Feasts, Level-Ups, Polymorph, Cannibalize & Autorun Travel:** Every automatic trigger is toggleable in `/quippy` Options and includes a hoverable **`?`** tooltip showing exactly what triggered it.
- **Taint-Free Click-to-Say Toast (Combat-Safe Dismiss):** Uses Blizzard's native `SecureActionButtonTemplate` + `SecureHandlerWrapScript` so clicking `[Say]`, `[≡]` channel picker (`/s`, `/p`, `/g`, `/ra`, `/y`, `/e`, `/1`), `[Dismiss]`, or `X` hides immediately **even during combat**, alongside `[Reroll]`, `[Topic:]` switcher, and interaction-aware auto-hide.
- **Persistent Career Database (`QuippyDB`):** Tracks per-mob kills (including gray & level-60 kills), spells (filtering dummy zone/scroll casts), quests, campfires rested, meals eaten, herbs gathered, and zones visited across sessions.

## Installation

Install directly from **CurseForge**: https://www.curseforge.com/wow/addons/quippy

Or download the latest release zip from [GitHub Releases](https://github.com/astra-guardrail/quippy/releases) and copy the `Quippy` folder into your WoW Forever `Interface\AddOns\` directory:

```powershell
Copy-Item -Recurse -Force ".\Quippy" "C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\"
```

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/quip` | Generate a context-aware quip (**In Flight**, **Sleeping Bag**, **Docks**, **On the Road**, or your default: **Random** / **Custom Quips**) |
| `/quippy` | Open the WoW-style Quippy Options panel |
| `/quip custom [say]` | Open the **Customize Quips** UI (with JSON Import/Export), or speak a custom quip |
| `/quip attitude [auto\|human\|dwarf\|nightelf\|gnome\|skyborne\|orc\|undead\|tauren\|troll\|neutral]` | Open the 2-column Attitude grid or switch voices |
| `/quip sleep [partner]` / `/quip ah [item]` / `/quip inn [place]` | Test Sleeping Bag (solo or partner), Auction House, or New Inn Home quips |
| `/quip flight [takeoff\|mid\|approach]` / `/quip transport\|zep\|boat\|tram` | Test any Flight phase or Dock/Zeppelin/Tram quip |
| `/quip campfire\|food\|eat [start\|full]\|drink [start\|full]\|poly\|hearth\|travel\|cannibalize` | Generate a quip for a specific topic or phase |
| `/quip skill <name> <rank>` / `/quip ding [level]` | Preview a skill-up unlock or level-up milestone |
| `/quip stats` / `/quip count` | View your persistent career stats or loaded quip count |
| `/quip feedback [note]` | Log in-game feedback with automatic last-quip context |

## License

MIT License — see [LICENSE](LICENSE).
