![Quippy Hero Banner](assets/quippy_hero_banner.jpg)

# Quippy — Role-Playing Assistant for World of Warcraft: Forever

**Quippy** is a **Role-Playing Assistant** for **World of Warcraft: Forever** (`Interface: 16001`) that brings Azeroth to life with **15,000+ deeply in-character roleplay & career-data quips** packed into a lightweight **~0.6 MB** addon. Every line speaks like a true inhabitant of Azeroth, tucking skill ranks, levels, and career counters neatly into parentheses like `(Herbalism 70)`, `(Level 40)`, or `(25 humanoids devoured)` so your immersion never breaks.

![One-Click Taint-Free Roleplay Toast](assets/quippy_toast_showcase.jpg)

## Per-Character Race Attitudes (All 9 Playable Races)

Give every character on your account their own distinct voice via **`/quippy` → `Attitude`** — without altering triggers, factual details, or chat channels! **Race shapes *what* you talk about; Attitude shapes *how* you phrase it** (so an Undead using a haughty Skyborne attitude still speaks about Undead heritage and Cannibalize in refined, haughty cadence):

![Per-Character Attitudes Showcase](assets/quippy_attitudes_showcase.jpg)

- **Auto (Race) — Default:** Automatically matches your character's own playable race voice.
- **All 9 Race Voices (800+ race-agnostic lines each + smart 9-voice phrasing restyler):** **Human**, **Dwarf**, **Night Elf**, **Gnome**, **Skyborne**, **Orc**, **Undead**, **Tauren**, and **Troll** — plus an optional **Neutral** voice, all selectable in a clean **2-column Attitude Grid** with hover samples and assorted live previews.

## Social, Party, Death & World Immersion (New in v1.5.0!)

- **Party-Aware Banter Everywhere:** When traveling in a party or raid, Quippy naturally speaks directly to your companions (`{partyMember}`) — heavily boosted around **Campfires** (with all 9 Race Attitudes!) and woven into **Eating/Drinking (Start & Ready-Up)**, **Well-Fed Feasts**, **Level-Ups**, **Travel**, **Docks/Zeps/Tram**, **Hearthstone Farewells**, **Polymorph**, and **Cannibalize**.
- **Party Member Heals You (`148+ lines`):** 100% taint-free attribution of direct heals, mouseover/AoE heals, and HoTs/shields naming `{healerName}` & `{healSpell}` across all 9 Race Attitudes — firing right away out of combat or queuing a heartfelt post-combat save thank-you once the fight ends!
- **Stranger Passing Buffs (`172+ lines`):** Thanks passing travelers who gift you **Blessing of Kings/Might/Wisdom/Sanctuary/Light/Salvation**, **Arcane Intellect**, **Power Word: Fortitude**, **Mark of the Wild**, **Thorns**, **Divine Spirit**, **Water Walking**, **Unending Breath**, and more — automatically filtering self-buffs & party buffs and debouncing multi-buff chains.
- **1,060+ Circumstance-Aware Upon-Death Lines (`106+ per Attitude`):** Every single Attitude (all 9 playable races + Neutral) has over 100 bespoke death quips reacting to your **killer (`{killer}`)**, **locale (`{zone}`/`{subzone}`/`{dungeon}`)**, **falling**, **drowning**, **party companions (`{partyMember}`)**, and **career falls (`{deaths}`)** — with a smart dead-state primary button (`/p` or `/ra` when grouped, local `Echo` when solo, and instant restore to `/s` upon revival!).
- **627+ Social Emote Quips (Solo & Target-Aware):** Reacts to **100+ common WoW slash commands** (`/flirt`, `/dance`, `/sleep`, `/silly`, `/wave`, `/bye`, `/cheer`, `/laugh`, `/thank`, `/bow`, `/salute`, `/hug`, `/kiss`, `/wink`, `/cry`, `/flex`, `/taunt`, `/chicken`, `/poke`, `/bonk`, `/sorry`, `/pray`, `/smile`, `/ponder`, `/toast`, `/point`, `/train`, `/no`, `/gasp`, etc.) — speaking differently when you have someone targeted (`{emoteTarget}`) vs. solo!
- **Quest Progress & Ready-to-Turn-In Quips:** Mob-aware slaying & item-aware collection quips (naturally mixing pure RP lines with progress-to-date like `4/8` or remaining count, queued post-combat so fights stay uncluttered) PLUS **Quest Ready to Turn In** celebrations naming both `{questTitle}` and the turn-in destination `{questTurnIn}`!
- **Can't Gather Yet (`125+ lines`):** Profession- and node-aware (`{reqSkill}`, `{reqRank}`, `{gatherTarget}`) quips when trying to mine an ore vein, pick an herb, skin a beast, or pick a lock above your current rank.
- **800 Long Autorun (`>20s`) Trek Quips:** 40 on-foot + 40 mounted lines for every playable Race Attitude + Neutral, firing via a zero-polling 20-second continuous travel timer (`3-minute` cooldown).
- **Time-of-Day & Zone Atmosphere Chill Quips:** Weaves accurate server time-of-day (`Dawn`, `Dusk`, `Night`) and true zone biome atmosphere (`Snow`, `Desert`, `Swamp`, `Jungle`, `Coast`, `Forest`) into chill moments — Campfires, Sleeping Bags, Boat/Zeppelin Waiting, Long Rides, and Flights!

## Travel, Inns & Campfire Realism

![300 Route-Aware Flight Quips & 215 Hearthstone Farewells](assets/quippy_flight_hearthstone.jpg)

- **Sit / Lie Down Campfire Posture Guard:** No more firing from 15+ yards away while walking or riding past a campfire — campfire quips wait until you actually **sit or lie down** (`X`, `/sit`, `/sleep`, `/lay`, `/kneel`) beside the fire!
- **3-Phase Flight Path RP Quips (300+ lines):** Splits flights into **Takeoff** (departure/liftoff), **Mid-Flight** (scenic cruising on very long routes), and **Approach** (triggered upon entering your destination zone/subzone) — detecting departure, destination, and lore-accurate beast (**Gryphon**, **Hippogryph**, **Wind Rider**, or **Bat**).
- **360 Zeppelin, Boat & Deeprun Tram Quips:** Zero-overhead zone-gated detection when waiting at or riding classic docks, zeppelin towers, the Deeprun Tram, and Zephras Isle.
- **470 Cozy Sleeping Bag Quips (20s Trigger + Sleep-Partner Banter):** Automatically triggers after 20 seconds in a Sleeping Bag — and detects when you're sharing a bag or sleeping beside another player to banter directly with them by name!
- **240 Location-Aware New Inn Home Quips:** Celebrates binding your Hearthstone at any Innkeeper, tracking both your previous home and new home — with bespoke lore lines for 17 iconic hubs (Stormwind, Ironforge, Darnassus, Orgrimmar, Undercity, Thunder Bluff, Booty Bay, Gadgetzan, Ratchet, Crossroads, Goldshire, Menethil, Theramore, Everlook, Kargath, Tarren Mill, and Zephras Isle).
- **240 Item-Aware Auction House Quips:** Hooks Classic and Modern posting to name the exact item (and price) you just listed, gated by global cooldown so bulk posting never spams.
- **215 Hearthstone & Astral Recall Farewells:** Pops at cast start so you can deliver your parting line before teleporting — naming your bind location 30% of the time.

## Customize Quips & JSON Import/Export

Author your own lines for **any of the 23 triggers** via **`/quippy` → `Customize Quips...`** or **`/quip custom`**:

- **Per-Character & Global Scopes:** Save lines just for one character (`This Character`) or share them across your entire account (`Global`).
- **Default `/quip` Output:** Optionally switch plain `/quip` (when not in an active trigger like flight, sleeping bag, docks, or moving) to speak from **Custom Quips** instead of Random.
- **Blend or Exclusive Mode:** Mix your custom quips 50/50 with built-in quips, or choose **Custom Only** for any trigger where you've added custom lines.
- **Live Dynamic Tokens:** Click-to-insert tokens (`{zone}`, `{hearth}`, `{name}`, `{level}`, `{skill}`, `{auctionItem}`, `{sleepPartner}`, `{partyMember}`, `{healerName}`, `{healSpell}`, `{buffName}`, `{killer}`, `{emoteTarget}`, `{questTitle}`, `{questTurnIn}`, and more) work inside custom quips too!
- **Built-in JSON Import / Export:** Share packs with friends or back up your quips directly in-game using 3 supported formats:
  1. **Scoped object:** `{ "global": { "campfire": ["..."] }, "character": { "general": ["..."] } }`
  2. **Trigger map** (imports into current scope tab): `{ "campfire": ["..."], "death": ["Not again, {killer}!"] }`
  3. **Plain array** (imports into current scope & trigger): `["Line one!", "Line two in {zone}!"]`
- **Valid JSON trigger keys:** `general`, `campfire`, `food`, `eat`, `drink`, `sleepingbag`, `hearthstone`, `flight`, `transport`, `travel`, `skillup`, `levelup`, `polymorph`, `cannibalize`, `auction`, `innbind`, `partyheal`, `randobuff`, `death`, `emotes`, `gatherfail`, `questprog`, `questready`.

> **Content Disclaimer:** Custom quips are user-authored content. Quippy is not responsible for the content of custom quips you create or import.

## More Highlights

- **Exact WoW Forever Profession & Skill-Up Intelligence:** Celebrates exact WoW Forever unlock ranks across all gathering, crafting, secondary (including **First Aid Healing Potions** and Mage **Comprehension** scroll tiers), combat, wand, ranged, and lockpicking skills — plus Herbalism picked-herb & skill-filtered Alchemy recipe awareness, and Weapon/Defense `every N` cadence until the final 10 points (`291–300+`).
- **Congruous Eat & Drink Phases:** Splits eating and drinking into **Start** vs. **≥90% Refreshed** (event-driven via `UNIT_HEALTH` / `UNIT_POWER_UPDATE`, strictly at most 1 quip per sit) so you never say "refreshed!" the moment you sit down.
- **Smart Click-to-Say Toast + Optional Auto-Speak in Party:** Uses Blizzard's native `SecureActionButtonTemplate` + `SecureHandlerWrapScript` so clicking `[Say]`, `[≡]` channel picker (`/s`, `/p`, `/g`, `/ra`, `/y`, `/e`, `/1`), `[Dismiss]`, or `X` hides immediately **even during combat**. Popups open cleanly **upward** (2-column Topic grid), the toast dynamically resizes for multi-line quips, **[Reroll]** strictly locks to the exact trigger & context, and an optional **"Auto-Speak in Party (no click)"** toggle (or `/quip autoparty`) sends triggers straight to `/party` automatically when grouped — just like Questie!
- **Built-in Version Update Check:** Quietly compares versions with guildmates and party members (`QUIPPY_VER` addon comm) and notifies you on login/`/reload` whenever a newer Quippy release is out on CurseForge.
- **Persistent Career Database (`QuippyDB`):** Tracks per-mob kills (including gray & level-60 kills), spells (filtering dummy zone/scroll casts), quests, campfires rested, meals eaten, herbs gathered, party heals received, passing buffs, and zones visited across sessions — and **Reset Stats** preserves your Attitude & Custom Quips!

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
| `/quip death [killer\|fall\|drown]` | Preview an Upon-Death quip (with killer, falling, or drowning context) |
| `/quip emote <name> [target]` / `/quip flirt [target]` / `/quip dance [target]` | Preview any solo or targeted Social Emote quip |
| `/quip heal [healer] [spell]` / `/quip buff [buffName]` | Preview Party Heal thank-yous or Passing Stranger Buff quips |
| `/quip gatherfail [skill] [rank] [node]` | Preview Can't Gather Yet quips |
| `/quip questprog [target]` / `/quip questready [title\|dest]` | Preview Quest Progress or Quest Ready to Turn In quips |
| `/quip sleep [partner]` / `/quip ah [item]` / `/quip inn [place]` | Test Sleeping Bag (solo or partner), Auction House, or New Inn Home quips |
| `/quip flight [takeoff\|mid\|approach]` / `/quip transport\|zep\|boat\|tram` | Test any Flight phase or Dock/Zeppelin/Tram quip |
| `/quip campfire\|food\|eat [start\|full]\|drink [start\|full]\|poly\|hearth\|travel\|cannibalize` | Generate a quip for a specific topic or phase |
| `/quip skill <name> <rank>` / `/quip ding [level]` | Preview a skill-up unlock or level-up milestone |
| `/quip stats` / `/quip count` | View your persistent career stats or loaded quip count |
| `/quip feedback [note]` | Log in-game feedback with automatic last-quip context |

## License

MIT License — see [LICENSE](LICENSE).
