local ADDON_NAME, ns = ...

-- WoW Forever 16001 Secret Value safety wrapper
local issecret = issecretvalue or function() return false end
ns.IsSecret = issecret

function ns.SafeNum(val, fallback)
    if issecret(val) or type(val) ~= "number" then
        return fallback or 0
    end
    return val
end

function ns.SafeStr(val, fallback)
    if issecret(val) or type(val) ~= "string" then
        return fallback or ""
    end
    return val
end

function ns.Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cffff9933[Quippy]|r " .. tostring(msg))
end

function ns.FormatNumber(n)
    n = math.floor(tonumber(n) or 0)
    local s = tostring(n)
    local k
    while true do
        s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return s
end

function ns.FormatGold(copper)
    copper = math.floor(tonumber(copper) or 0)
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    if g > 0 then
        return string.format("%dg %ds", g, s)
    elseif s > 0 then
        return string.format("%ds %dc", s, c)
    end
    return string.format("%dc", c)
end

-- Event dispatcher
local eventFrame = CreateFrame("Frame", "QuippyEventFrame")
ns.EventFrame = eventFrame
local handlers = {}

function ns.RegisterEvent(event, fn)
    if not handlers[event] then
        handlers[event] = {}
        pcall(eventFrame.RegisterEvent, eventFrame, event)
    end
    handlers[event][#handlers[event] + 1] = fn
end

eventFrame:SetScript("OnEvent", function(_, event, ...)
    local list = handlers[event]
    if not list then return end
    for i = 1, #list do
        pcall(list[i], event, ...)
    end
end)

-- SavedVariables bootstrap
function ns.GetCharKey()
    local name = ns.SafeStr(UnitName("player"), "Adventurer")
    local realm = ns.SafeStr(GetRealmName and GetRealmName(), "Forever")
    if realm == "" then realm = "Forever" end
    return realm .. ":" .. name
end

function ns.EnsureDB()
    QuippyDB = QuippyDB or {}
    QuippyDB.settings = QuippyDB.settings or {
        enabled = true,
        globalCooldown = 60,       -- global internal cooldown (seconds) across all automatic quips
        toastDuration = 25,        -- seconds before toast auto-dismisses
        channel = "SAY",           -- SAY, EMOTE, PARTY, SELF
        showToast = true,
        triggers = {
            campfire = true,
            food = true,
            eatdrink = true,
            polymorph = true,
            skillup = true,
            levelup = true,
            hearthstone = true,
        },
        skillSteps = {
            gathering = 1,
            combat = 5,
            secondary = 10,
            crafting = 20,
        },
    }
    local s = QuippyDB.settings
    if not s.globalCooldown then s.globalCooldown = 60 end
    if not s.toastDuration then s.toastDuration = 25 end
    if not s.triggers then
        s.triggers = { campfire = true, food = true, eatdrink = true, polymorph = true, skillup = true, levelup = true, hearthstone = true }
    else
        if s.triggers.levelup == nil then s.triggers.levelup = true end
        if s.triggers.hearthstone == nil then s.triggers.hearthstone = true end
    end
    if not s.skillSteps then
        s.skillSteps = { gathering = 1, combat = 5, secondary = 10, crafting = 20 }
    end
    QuippyDB.chars = QuippyDB.chars or {}
    local key = ns.GetCharKey()
    if not QuippyDB.chars[key] then
        QuippyDB.chars[key] = ns.NewCareerRecord()
    end
    return QuippyDB, QuippyDB.chars[key]
end

-- Anti-repeat ring buffer (remembers last 60 spoken lines this session)
local recentLines = {}
local recentOrder = {}
local MAX_RECENT = 60

local function markRecent(line)
    if recentLines[line] then return end
    recentLines[line] = true
    recentOrder[#recentOrder + 1] = line
    if #recentOrder > MAX_RECENT then
        local old = table.remove(recentOrder, 1)
        recentLines[old] = nil
    end
end

function ns.PickRandom(list)
    if not list or #list == 0 then return nil end
    -- Try up to 12 times to avoid repeating a recently spoken line
    for _ = 1, 12 do
        local candidate = list[math.random(1, #list)]
        if candidate and not recentLines[candidate] then
            markRecent(candidate)
            return candidate
        end
    end
    local fallback = list[math.random(1, #list)]
    if fallback then markRecent(fallback) end
    return fallback
end

-- Render a template string like "I have felled {kills} foes..." using current career stats.
-- Returns renderedString or nil if any required stat is missing/zero.
function ns.RenderTemplate(entry, ctx)
    local text = type(entry) == "table" and entry.t or entry
    local req = type(entry) == "table" and entry.req or nil
    local minVal = type(entry) == "table" and entry.min or 1

    if req then
        if type(req) == "table" then
            for _, k in ipairs(req) do
                local v = ctx.raw[k]
                if v == nil or (type(v) == "number" and v < minVal) or (type(v) == "string" and v == "") then
                    return nil
                end
            end
        else
            local v = ctx.raw[req]
            if v == nil or (type(v) == "number" and v < minVal) or (type(v) == "string" and v == "") then
                return nil
            end
        end
    end

    -- Class or race filter on template if provided
    if type(entry) == "table" then
        if entry.class and entry.class ~= ctx.classFile then return nil end
        if entry.race and entry.race ~= ctx.raceFile then return nil end
    end

    local missing = false
    local rendered = text:gsub("{(%w+)}", function(tok)
        local val = ctx.tokens[tok]
        if val == nil or val == "" then
            missing = true
            return ""
        end
        return tostring(val)
    end)

    if missing then return nil end
    return rendered
end

-- Build eligible pool of data-templated lines for campfire or food
function ns.PickTemplatedLine(pool, ctx)
    if not pool or #pool == 0 then return nil end
    local eligible = {}
    for i = 1, #pool do
        local line = ns.RenderTemplate(pool[i], ctx)
        if line then
            eligible[#eligible + 1] = line
        end
    end
    return ns.PickRandom(eligible)
end

-- Build contextual conversation starter pool (30% bucket: race, class, zone, nearest dungeon — ALL end in ?)
function ns.PickConversationStarter(ctx)
    local S = ns.Starters
    if not S then return nil end
    local pool = {}

    local function appendAll(tbl)
        if not tbl then return end
        for i = 1, #tbl do
            pool[#pool + 1] = tbl[i]
        end
    end

    appendAll(S.Race and S.Race[ctx.raceFile])
    appendAll(S.Class and S.Class[ctx.classFile])
    appendAll(S.Zone and S.Zone[ctx.zoneKey])
    if ctx.nearestDungeonKey and S.Dungeon then
        appendAll(S.Dungeon[ctx.nearestDungeonKey])
    end

    -- Fallback to universal conversation starters if in an unmapped subzone
    if #pool < 10 then
        appendAll(S.General)
    else
        -- Lightly mix in general starters too
        if S.General and math.random() < 0.15 then
            appendAll(S.General)
        end
    end

    return ns.PickRandom(pool)
end

-- Weighted campfire line picker:
--   50% Data-oriented career template
--   30% Race / Class / Zone / Nearest Dungeon conversation starter (ends in ?)
--   20% General fireside RP / campfire lore / tall tales
function ns.GenerateCampfireLine(forceCategory)
    local ctx = ns.BuildSpeechContext()
    local roll = math.random()
    local category = forceCategory

    if not category then
        if roll < 0.50 then
            category = "data"
        elseif roll < 0.80 then
            category = "starter"
        else
            category = "fireside"
        end
    end

    local line
    if category == "data" then
        line = ns.PickTemplatedLine(ns.DataTemplates, ctx)
    elseif category == "starter" then
        line = ns.PickConversationStarter(ctx)
    elseif category == "fireside" then
        local pool = {}
        for _, v in ipairs(ns.FiresideLines or {}) do pool[#pool + 1] = v end
        if ns.FiresideByClass and ns.FiresideByClass[ctx.classFile] then
            for _, v in ipairs(ns.FiresideByClass[ctx.classFile]) do pool[#pool + 1] = v end
        end
        if ns.FiresideByRace and ns.FiresideByRace[ctx.raceFile] then
            for _, v in ipairs(ns.FiresideByRace[ctx.raceFile]) do pool[#pool + 1] = v end
        end
        line = ns.PickTemplatedLine(pool, ctx)
    end

    -- Graceful fallback across categories if a bucket was empty
    if not line then
        line = ns.PickConversationStarter(ctx) or ns.PickRandom(ns.FiresideLines) or "Nothing beats a warm fire after a long road."
    end

    return line, category
end

-- Helper: roll a Party Member or Nearby Mob eat/drink template; if unqualified, reroll cleanly
local function tryRollPartyOrMobEatDrink(kind, ctx)
    local E = ns.EatDrinkLines
    if not E then return nil end

    local partyPool = (kind == "drink") and E.PartyDrinkTemplates or E.PartyEatTemplates
    local mobPool = (kind == "drink") and E.MobDrinkTemplates or E.MobEatTemplates

    -- Roll 50/50 between party template and nearby-mob template, then check qualification;
    -- if the rolled side isn't qualified, check the other side or return nil to reroll into standard templates.
    local wantPartyFirst = (math.random() < 0.50)
    local firstPool = wantPartyFirst and partyPool or mobPool
    local secondPool = wantPartyFirst and mobPool or partyPool

    local line = ns.PickTemplatedLine(firstPool, ctx)
    if line then return line end
    return ns.PickTemplatedLine(secondPool, ctx)
end

-- Dedicated Food / Well-Fed XP buff line picker:
--   10% Accurate item-named template (ONLY when we know the exact food item you just ate)
--   40% Food templated lines (20% of these roll a Party Member or Nearby Mob template, rerolling if unqualified)
--   25% Food conversation starters (ending in ?)
--   25% Culinary & XP-feast RP lines (race/class/general)
function ns.GenerateFoodLine()
    local ctx = ns.BuildSpeechContext()
    local F = ns.FoodLines
    if not F then return "Good food, good company, and a sharper mind for the hunt." end

    -- 10% draw: insert the exact consumed food item name if accurately known
    if math.random() < 0.10 and F.ItemTemplates then
        local itemLine = ns.PickTemplatedLine(F.ItemTemplates, ctx)
        if itemLine then return itemLine, "food_item" end
    end

    local roll = math.random()
    local line, cat
    if roll < 0.44 then
        cat = "food_data"
        -- 20% of templated draws roll a nearby-mob or party-member line (rerolls to standard if unqualified)
        if math.random() < 0.20 then
            line = tryRollPartyOrMobEatDrink("eat", ctx)
        end
        if not line then
            line = ns.PickTemplatedLine(F.Templates, ctx)
        end
    elseif roll < 0.72 then
        cat = "food_starter"
        local pool = {}
        for _, v in ipairs(F.Starters or {}) do pool[#pool + 1] = v end
        if F.RaceStarters and F.RaceStarters[ctx.raceFile] then
            for _, v in ipairs(F.RaceStarters[ctx.raceFile]) do pool[#pool + 1] = v end
        end
        line = ns.PickRandom(pool)
    else
        cat = "food_rp"
        local pool = {}
        for _, v in ipairs(F.RP or {}) do pool[#pool + 1] = v end
        if F.ByClass and F.ByClass[ctx.classFile] then
            for _, v in ipairs(F.ByClass[ctx.classFile]) do pool[#pool + 1] = v end
        end
        if F.ByRace and F.ByRace[ctx.raceFile] then
            for _, v in ipairs(F.ByRace[ctx.raceFile]) do pool[#pool + 1] = v end
        end
        line = ns.PickRandom(pool)
    end

    if not line then
        line = ns.PickRandom(F.RP) or ns.PickRandom(F.Starters) or "Nothing fuels an adventurer like a proper meal."
    end
    return line, cat
end

-- General Eating / Drinking anything line picker (from Data_EatDrink.lua)
--   10% Accurate item-named template inserting the real food/drink name you just consumed
--   25% Templated lines (20% of these roll a Party Member or Nearby Mob template, rerolling if unqualified)
--   65% Generic eat/drink lines (never assume a wrong food or drink item)
-- kind = "eat", "drink", or nil (either)
function ns.GenerateEatDrinkLine(kind)
    local ctx = ns.BuildSpeechContext()
    local E = ns.EatDrinkLines
    if not E then return "Quick refreshment break—back in a moment!" end

    -- 10% draw: insert exact consumed food or drink item name if accurately known
    if math.random() < 0.10 then
        local itemPool = (kind == "drink") and E.DrinkItemTemplates or E.EatItemTemplates
        if itemPool then
            local itemLine = ns.PickTemplatedLine(itemPool, ctx)
            if itemLine then return itemLine, "eatdrink_item" end
        end
    end

    -- 25% chance to use a templated line (with 20% of those rolling party-member / nearby-mob context)
    if math.random() < 0.25 then
        if math.random() < 0.20 then
            local ctxLine = tryRollPartyOrMobEatDrink(kind or "eat", ctx)
            if ctxLine then return ctxLine, "eatdrink_context" end
        end
        local tpl = ns.PickTemplatedLine(E.Templates, ctx)
        if tpl then return tpl, "eatdrink_data" end
    end

    if kind == "drink" then
        return ns.PickTemplatedLine(E.Drink, ctx) or ns.PickTemplatedLine(E.Eat, ctx), "drink"
    elseif kind == "eat" then
        return ns.PickTemplatedLine(E.Eat, ctx) or ns.PickTemplatedLine(E.Drink, ctx), "eat"
    end

    local pool = {}
    for _, v in ipairs(E.Eat or {}) do pool[#pool + 1] = v end
    for _, v in ipairs(E.Drink or {}) do pool[#pool + 1] = v end
    return ns.PickTemplatedLine(pool, ctx) or "Taking a quick bite and sip.", "eatdrink"
end

-- Polymorph quip picker (from Data_Polymorph.lua — 30 lines)
function ns.GeneratePolymorphLine()
    local ctx = ns.BuildSpeechContext()
    local P = ns.PolymorphLines
    if not P or #P == 0 then return "Sheeping this one—hands off the wool!", "polymorph" end
    local eligible = {}
    for i = 1, #P do
        local rendered = ns.RenderTemplate(P[i], ctx)
        if rendered then
            eligible[#eligible + 1] = rendered
        end
    end
    return ns.PickRandom(eligible) or "Sheeping this one—hands off the wool!", "polymorph"
end

-- Map any WoW Forever skill name to its quip category key
ns.SkillCategories = {
    ["alchemy"] = "ALCHEMY",
    ["blacksmithing"] = "BLACKSMITHING",
    ["enchanting"] = "ENCHANTING",
    ["engineering"] = "ENGINEERING",
    ["leatherworking"] = "LEATHERWORKING",
    ["tailoring"] = "TAILORING",
    ["herbalism"] = "HERBALISM",
    ["mining"] = "MINING",
    ["skinning"] = "SKINNING",
    ["cooking"] = "COOKING",
    ["first aid"] = "FIRSTAID",
    ["fishing"] = "FISHING",
    ["lockpicking"] = "LOCKPICKING",
    ["poisons"] = "LOCKPICKING",
    ["comprehension"] = "COMPREHENSION",
    ["comprehend"] = "COMPREHENSION",
    ["defense"] = "DEFENSE",
    ["riding"] = "DEFENSE",
    ["unarmed"] = "WEAPONS",
    ["swords"] = "WEAPONS",
    ["two-handed swords"] = "WEAPONS",
    ["axes"] = "WEAPONS",
    ["two-handed axes"] = "WEAPONS",
    ["maces"] = "WEAPONS",
    ["two-handed maces"] = "WEAPONS",
    ["daggers"] = "WEAPONS",
    ["staves"] = "WEAPONS",
    ["polearms"] = "WEAPONS",
    ["bows"] = "RANGED",
    ["crossbows"] = "RANGED",
    ["guns"] = "RANGED",
    ["thrown"] = "RANGED",
    ["wands"] = "WANDS",
    ["fist weapons"] = "WEAPONS",
}

-- Exact Classic / WoW Forever unlock milestones by skill category and rank
ns.SkillUnlocks = {
    HERBALISM = {
        [15]  = "Earthroot",
        [50]  = "Mageroyal",
        [70]  = "Briarthorn",
        [85]  = "Stranglekelp",
        [100] = "Bruiseweed",
        [115] = "Wild Steelbloom",
        [120] = "Grave Moss",
        [125] = "Kingsblood",
        [150] = "Liferoot",
        [160] = "Fadeleaf",
        [170] = "Goldthorn",
        [185] = "Khadgar's Whisker",
        [195] = "Wintersbite",
        [205] = "Firebloom",
        [210] = "Purple Lotus",
        [220] = "Arthas' Tears",
        [230] = "Sungrass",
        [235] = "Blindweed",
        [245] = "Ghost Mushroom",
        [250] = "Gromsblood",
        [260] = "Golden Sansam",
        [270] = "Dreamfoil",
        [280] = "Mountain Silversage",
        [285] = "Plaguebloom",
        [290] = "Icecap",
        [300] = "Black Lotus",
    },
    MINING = {
        [65]  = "Tin Veins",
        [75]  = "Silver Veins",
        [125] = "Iron Deposits",
        [155] = "Gold Veins",
        [175] = "Mithril Deposits",
        [230] = "Truesilver & Dark Iron Deposits",
        [245] = "Small Thorium Veins",
        [275] = "Rich Thorium Veins",
        [300] = "every ore vein in Azeroth",
    },
    SKINNING = {
        [50]  = "level 15 beasts & Journeyman Skinning",
        [100] = "level 20 beasts & Medium Hides",
        [125] = "Expert Skinning & level 25 beasts",
        [150] = "level 30 beasts & Heavy Leather",
        [200] = "Artisan Skinning & level 40 beasts",
        [225] = "level 45 beasts & Rugged Leather",
        [250] = "level 50 beasts in Felwood and Un'Goro",
        [275] = "level 55 elites and Devilsaurs",
        [300] = "level 60 beasts, Devilsaurs, and raid dragons",
    },
    FISHING = {
        [50]  = "Journeyman Fishing training",
        [125] = "Expert Fishing (via Old Man Heming's book in Booty Bay)",
        [150] = "Stranglethorn and Hillsbrad coastal schools",
        [200] = "Feralas, Hinterlands, and Tanaris pools",
        [225] = "Artisan Fishing & Nat Pagle's challenge",
        [250] = "Stonescale Eels & Nightfin Snapper waters",
        [300] = "Azshara & Bay of Storms without needing a lure",
    },
    COOKING = {
        [40]  = "Smoked Bear Meat",
        [50]  = "Journeyman Cooking, Boiled Clams & Coyote Steak",
        [125] = "Expert Cooking & Goblin Deviled Clams",
        [130] = "Curiously Tasty Omelets",
        [150] = "Tasty Lion Steak",
        [175] = "Soothing Turtle Bisque & Roast Raptor",
        [200] = "Spider Sausage & Carrion Surprise",
        [225] = "Artisan Cooking & Monster Omelets",
        [240] = "Grilled Squid",
        [250] = "Nightfin Soup",
        [275] = "Runn Tum Tuber Surprise",
        [285] = "Smoked Desert Dumplings",
        [300] = "Dirge's Kickin' Chimaerok Chops",
    },
    FIRSTAID = {
        [40]  = "Heavy Linen Bandages",
        [50]  = "Journeyman First Aid training",
        [55]  = "Lesser Healing Potions",
        [80]  = "Wool Bandages",
        [110] = "Healing Potions",
        [115] = "Heavy Wool Bandages",
        [125] = "Expert First Aid (Under Wraps manual)",
        [150] = "Silk Bandages",
        [155] = "Greater Healing Potions",
        [180] = "Heavy Silk Bandages",
        [210] = "Mageweave Bandages",
        [215] = "Superior Healing Potions",
        [225] = "Artisan First Aid (Triage quest)",
        [240] = "Heavy Mageweave Bandages",
        [260] = "Runecloth Bandages",
        [275] = "Major Healing Potions",
        [290] = "Heavy Runecloth Bandages",
    },
    LOCKPICKING = {
        [25]  = "Heavy Bronze Lockboxes",
        [70]  = "Iron Lockboxes",
        [125] = "Strong Iron Lockboxes",
        [175] = "Steel Lockboxes & Scarlet Monastery doors",
        [225] = "Reinforced Steel, Mithril, Thorium & Eternium Lockboxes",
        [250] = "Blackrock Depths prison doors & Heavy Junkboxes",
        [280] = "Scholomance & Shadowforge doors",
        [300] = "every lock and vault in Azeroth",
    },
    ALCHEMY = {
        [25]  = "Minor Mana Potions",
        [30]  = "Minor Mender's Potions",
        [35]  = "Minor Spellblasting Potions",
        [40]  = "Minor Frenzy Potions",
        [50]  = "Journeyman Alchemy & Minor Discolored Healing Potions",
        [60]  = "Swiftness Potions",
        [90]  = "Elixir of Wisdom",
        [120] = "Lesser Mana Potions & Discolored Healing Potions",
        [125] = "Expert Alchemy training",
        [150] = "Free Action Potions",
        [160] = "Mana Potions & Greater Discolored Healing Potions",
        [200] = "Artisan Alchemy training",
        [205] = "Greater Mana Potions",
        [210] = "Arcane Elixirs",
        [225] = "Philosopher's Stone & Transmutations",
        [260] = "Superior Mana Potions",
        [275] = "Transmute: Arcanite",
        [280] = "Elixir of the Mongoose & Major Mender's Potions",
        [285] = "Greater Arcane Elixirs & Major Spellblasting Potions",
        [290] = "Greater Fire Protection Potions & Major Frenzy Potions",
        [295] = "Major Mana Potions",
        [300] = "endgame Flasks",
    },
    BLACKSMITHING = {
        [50]  = "Journeyman Blacksmithing training",
        [125] = "Expert Blacksmithing training & Iron gear",
        [200] = "Artisan Blacksmithing & Armorsmith/Weaponsmith specialization",
        [250] = "Thorium & Imperial Plate plans",
        [300] = "Lionheart Helm & Sulfuron-tier masterworks",
    },
    ENCHANTING = {
        [50]  = "Journeyman Enchanting training",
        [100] = "Runed Silver Rod",
        [125] = "Expert Enchanting training",
        [150] = "Runed Golden Rod",
        [200] = "Artisan Enchanting & Runed Truesilver Rod",
        [265] = "Fiery Weapon",
        [290] = "Runed Arcanite Rod",
        [300] = "Crusader & endgame weapon enchants",
    },
    ENGINEERING = {
        [50]  = "Journeyman Engineering training",
        [75]  = "Coarse Blasting Powder",
        [125] = "Expert Engineering & Heavy Blasting Powder",
        [150] = "Explosive Sheep",
        [175] = "Iron Grenades",
        [200] = "Artisan Engineering & Gnomish/Goblin Specialization",
        [205] = "Goblin Sapper Charges",
        [250] = "Dense Dynamite",
        [260] = "Thorium Widgets",
        [300] = "Arcanite Dragonlings & masterwork gizmos",
    },
    LEATHERWORKING = {
        [50]  = "Journeyman Leatherworking training",
        [125] = "Expert Leatherworking training & Heavy Leather",
        [200] = "Artisan Leatherworking & Thick Leather patterns",
        [225] = "Tribal, Elemental, or Dragonscale Specialization",
        [250] = "Cured Rugged Hides (Salt Shaker) & Devilsaur Gauntlets",
        [260] = "Devilsaur Leggings",
        [300] = "Corehound & endgame dragonscale masterworks",
    },
    TAILORING = {
        [50]  = "Journeyman Tailoring training",
        [75]  = "Woolen Bags",
        [125] = "Expert Tailoring training",
        [150] = "Small Silk Packs",
        [200] = "Artisan Tailoring training",
        [225] = "Mageweave Bags",
        [230] = "Mooncloth",
        [260] = "Runecloth Bags",
        [295] = "Robe of the Archmage",
        [300] = "Truefaith Vestments & endgame epics",
    },
    COMPREHENSION = {
        [15]  = "Tier 2 scrolls (Cryoblast, Frog Familiars & Frost Imbues)",
        [50]  = "Tier 3 scrolls (Cat Familiars, Weapon Imbues & Khadgar's Unlocking)",
        [175] = "Tier 4 scrolls (Greater Flame/Frost & Precision)",
        [300] = "every arcane scroll and cipher in Azeroth",
    },
}

ns.SkillUnlockQuips = {
    GATHER = {
        "My hands have grown steady enough at last to seek out {skillUnlock}. ({skill} {skillRank})",
        "Look out, {zone}—my eye is finally sharp enough for {skillUnlock}. ({skill} {skillRank})",
        "At long last I have the knack for {skillUnlock}; the wilds grow richer by the day. ({skill} {skillRank})",
        "A finer touch and a keener gaze—now I can finally turn my attention to {skillUnlock}. ({skill} {skillRank})",
        "No more walking past {skillUnlock} with empty hands; today I am ready. ({skill} {skillRank})",
        "Every trace of {skillUnlock} across Azeroth just became far more inviting. ({skill} {skillRank})",
        "Practice pays in patience—at last I am seasoned enough to claim {skillUnlock}. ({skill} {skillRank})",
        "My tools are worn, my eye is true, and {skillUnlock} now lies within my reach. ({skill} {skillRank})",
        "There is room in my pack and skill in my fingers—time to go after {skillUnlock}. ({skill} {skillRank})",
        "I have earned the measure of the wilds; from this day on, {skillUnlock} is mine to gather. ({skill} {skillRank})",
    },
    CRAFT = {
        "At last my hands are steady enough to turn my craft toward {skillUnlock}. ({skill} {skillRank})",
        "All those long hours of practice have paid off—I am ready to take on {skillUnlock}. ({skill} {skillRank})",
        "Something clicked in my technique just now; {skillUnlock} is finally within my grasp. ({skill} {skillRank})",
        "A quiet triumph of patience and craft—now I can try my hand at {skillUnlock}. ({skill} {skillRank})",
        "My work grows surer with every piece; it is time to set my sights on {skillUnlock}. ({skill} {skillRank})",
        "I have mastered the fundamentals well enough at last to tackle {skillUnlock}. ({skill} {skillRank})",
        "The finer subtleties make sense to me now—{skillUnlock} awaits. ({skill} {skillRank})",
        "My fingers know the rhythm now; time to seek out a master and take up {skillUnlock}. ({skill} {skillRank})",
    },
    LOCK = {
        "A gentler wrist and a sharper ear—my picks are ready for {skillUnlock} now. ({skill} {skillRank})",
        "Every tumbler tells its secret eventually; bring on {skillUnlock}. ({skill} {skillRank})",
        "No rusted bolt or stubborn pin will hold me back—{skillUnlock} cannot keep me out any longer. ({skill} {skillRank})",
        "My touch is light enough at last; {skillUnlock} will yield to my picks soon enough. ({skill} {skillRank})",
    },
}

function ns.GetSkillUnlock(skillName, rank)
    local cat = ns.ResolveSkillCategory(skillName)
    local tbl = ns.SkillUnlocks[cat]
    if not tbl then return nil end
    return tbl[tonumber(rank) or 0]
end

ns.SkillMilestones = {
    [50] = true,
    [75] = true,
    [100] = true,
    [150] = true,
    [200] = true,
    [225] = true,
    [250] = true,
    [275] = true,
    [300] = true,
}

-- Per-category skill-up trigger step (still gated by the 60s global cooldown & always fires on major milestones):
--   1  : Slow world/gathering skills (Herbalism, Mining, Skinning, Fishing, Lockpicking)
--   5  : Combat skills capped at 5/level (Weapons, Defense) -> ~once per level once caught up
--   10 : Gradual camp/secondary crafts (Cooking, First Aid)
--   20 : Batch crafting professions (Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring)
ns.SkillTriggerStep = {
    HERBALISM      = 1,
    MINING         = 1,
    SKINNING       = 1,
    FISHING        = 1,
    LOCKPICKING    = 1,
    COMPREHENSION  = 1,
    ENCHANTING     = 1,
    WEAPONS        = 5,
    RANGED         = 5,
    WANDS          = 5,
    DEFENSE        = 5,
    COOKING        = 10,
    FIRSTAID       = 10,
    ALCHEMY        = 20,
    BLACKSMITHING  = 20,
    ENGINEERING    = 20,
    LEATHERWORKING = 20,
    TAILORING      = 20,
}

function ns.ResolveSkillCategory(skillName)
    local low = (skillName or ""):lower()
    if ns.SkillCategories[low] then
        return ns.SkillCategories[low]
    end
    if low:find("comprehen") then
        return "COMPREHENSION"
    end
    if low:find("wand") then
        return "WANDS"
    end
    if low:find("bow") or low:find("gun") or low:find("thrown") then
        return "RANGED"
    end
    if low:find("sword") or low:find("axe") or low:find("mace") or low:find("dagger")
        or low:find("staff") or low:find("stave") or low:find("polearm") or low:find("fist") or low:find("unarmed") then
        return "WEAPONS"
    end
    return "DEFENSE"
end

-- Map each skill category to its configurable cadence group
ns.SkillCadenceGroup = {
    HERBALISM      = "gathering",
    MINING         = "gathering",
    SKINNING       = "gathering",
    FISHING        = "gathering",
    LOCKPICKING    = "gathering",
    COMPREHENSION  = "gathering",
    ENCHANTING     = "gathering",
    WEAPONS        = "combat",
    RANGED         = "combat",
    WANDS          = "combat",
    DEFENSE        = "combat",
    COOKING        = "secondary",
    FIRSTAID       = "secondary",
    ALCHEMY        = "crafting",
    BLACKSMITHING  = "crafting",
    ENGINEERING    = "crafting",
    LEATHERWORKING = "crafting",
    TAILORING      = "crafting",
}

function ns.IsSkillTriggerRank(skillName, rank)
    rank = tonumber(rank) or 0
    if rank <= 0 then return false end
    if ns.GetSkillUnlock(skillName, rank) ~= nil then return true end
    if ns.SkillMilestones[rank] == true then return true end
    local cat = ns.ResolveSkillCategory(skillName)
    local grp = ns.SkillCadenceGroup[cat] or "crafting"
    -- High-rank combat skills (Weapons/Ranged/Wands/Defense >= 150) ding slowly, so celebrate every point!
    if grp == "combat" and rank >= 150 then
        return true
    end
    local db = ns.EnsureDB()
    local step = (db.settings.skillSteps and db.settings.skillSteps[grp]) or ns.SkillTriggerStep[cat] or 20
    if step <= 0 then return false end -- 0 = Milestones Only
    return (rank % step == 0)
end

-- Level-Up ("Ding!") quip generator (uses iconic milestone lines on 6, 10, 20, 30, 40, 50, 60!)
function ns.GenerateLevelUpLine(newLevel)
    local ctx = ns.BuildSpeechContext()
    if newLevel and tonumber(newLevel) then
        local lvl = tonumber(newLevel)
        ctx.raw.level = lvl
        ctx.tokens.level = tostring(lvl)
        -- Recompute level-dependent attire for level 40 ding (mail -> plate, leather -> mail!)
        if ctx.classFile == "HUNTER" or ctx.classFile == "SHAMAN" then
            ctx.tokens.attire = (lvl >= 40) and "mail" or "leathers"
        elseif ctx.classFile == "WARRIOR" or ctx.classFile == "PALADIN" then
            ctx.tokens.attire = (lvl >= 40) and "plate" or "mail"
        end
    end

    local lvl = tonumber(ctx.raw.level) or 1
    ns.lastDingLevel = lvl
    -- Mages hitting level 6 unlock Comprehension in WoW Forever!
    if lvl == 6 and ctx.classFile == "MAGE" and math.random() < 0.70 then
        return "The hidden ciphers of the arcane suddenly fall into place before my eyes—at last I can decipher the mysterious scrolls of Azeroth. (Level 6)", "levelup"
    end
    -- Always prioritize exact iconic milestones (10, 20, 30, 40, 50, 59, 60; 70% chance on 6)
    if ns.LevelUpMilestones and ns.LevelUpMilestones[lvl] then
        if lvl ~= 6 or math.random() < 0.70 then
            local mLine = ns.PickTemplatedLine(ns.LevelUpMilestones[lvl], ctx)
            if mLine then return mLine, "levelup" end
        end
    end

    local pool = {}
    for _, v in ipairs(ns.LevelUpLines or {}) do pool[#pool + 1] = v end
    if ns.LevelUpByClass and ns.LevelUpByClass[ctx.classFile] then
        -- Add class lines twice so class flavor shines nicely
        for _, v in ipairs(ns.LevelUpByClass[ctx.classFile]) do
            pool[#pool + 1] = v
            pool[#pool + 1] = v
        end
    end
    local line = ns.PickTemplatedLine(pool, ctx)
    return line or string.format("A surge of quiet strength settles over me—the road ahead feels clearer. (Level %s)", ctx.tokens.level), "levelup"
end

-- Hearthstone / Astral Recall RP quip generator:
--   30% of the time (when bind location is known via GetBindLocation), names {hearth} via templated RP lines.
--   70% of the time (or when bind location is unavailable), draws from 20 standard + 10 race + 10 class RP lines.
function ns.GenerateHearthstoneLine()
    local ctx = ns.BuildSpeechContext()

    if ctx.raw.hearthDest and ctx.raw.hearthDest ~= "" and ns.HearthstoneWithDest and math.random() < 0.30 then
        local destLine = ns.PickTemplatedLine(ns.HearthstoneWithDest, ctx)
        if destLine then return destLine, "hearthstone" end
    end

    local pool = {}
    for _, v in ipairs(ns.HearthstoneStandard or {}) do
        pool[#pool + 1] = v
    end
    local rKey = ctx.raceFile
    if rKey == "Undead" then rKey = "Scourge" end
    if ns.HearthstoneByRace and ns.HearthstoneByRace[rKey] then
        for _, v in ipairs(ns.HearthstoneByRace[rKey]) do
            pool[#pool + 1] = v
        end
    end
    if ns.HearthstoneByClass and ns.HearthstoneByClass[ctx.classFile] then
        for _, v in ipairs(ns.HearthstoneByClass[ctx.classFile]) do
            pool[#pool + 1] = v
        end
    end

    local line = ns.PickTemplatedLine(pool, ctx)
    return line or "The stone warms against my palm... it is time I returned home.", "hearthstone"
end

-- Arbitrary quip generator for plain `/quip`: randomly selects across all applicable pools!
function ns.GenerateArbitraryLine()
    local ctx = ns.BuildSpeechContext()
    local choices = {
        function() return ns.GenerateCampfireLine("data") end,
        function() return ns.GenerateCampfireLine("starter") end,
        function() return ns.GenerateCampfireLine("fireside") end,
        function() return ns.GenerateFoodLine() end,
        function() return ns.GenerateEatDrinkLine("eat") end,
        function() return ns.GenerateEatDrinkLine("drink") end,
    }
    if ctx.classFile == "MAGE" then
        choices[#choices + 1] = function() return ns.GeneratePolymorphLine() end
    end
    local _, stats = ns.EnsureDB()
    if stats.lastSkillName and stats.lastSkillName ~= "" and (stats.lastSkillRank or 0) > 0 then
        choices[#choices + 1] = function() return ns.GenerateSkillUpLine(stats.lastSkillName, stats.lastSkillRank) end
    end
    local fn = choices[math.random(1, #choices)]
    local line = fn()
    return line, "arbitrary"
end

-- Skill-up quip picker (supports exact unlock callouts + 100 quips per skill category + 100 grand milestones)
function ns.GenerateSkillUpLine(skillName, skillRank)
    local ctx = ns.BuildSpeechContext()
    if skillName and skillName ~= "" then
        ctx.raw.skill = skillName
        ctx.tokens.skill = skillName
    end
    if skillRank and tonumber(skillRank) then
        ctx.raw.skillRank = tonumber(skillRank)
        ctx.tokens.skillRank = tostring(tonumber(skillRank))
    end

    local cat = ns.ResolveSkillCategory(ctx.tokens.skill)
    local rank = tonumber(ctx.raw.skillRank) or 0
    local unlock = ns.GetSkillUnlock(ctx.tokens.skill, rank)

    -- If this exact rank unlocks a specific herb, ore, recipe, lockbox, or tier (e.g. 70 Herbalism -> Briarthorn),
    -- explicitly celebrate what we can now get!
    if unlock and unlock ~= "" then
        ctx.raw.skillUnlock = unlock
        ctx.tokens.skillUnlock = unlock
        local uPool
        if cat == "LOCKPICKING" then
            uPool = ns.SkillUnlockQuips.LOCK
        elseif cat == "HERBALISM" or cat == "MINING" or cat == "SKINNING" or cat == "FISHING" then
            uPool = ns.SkillUnlockQuips.GATHER
        else
            uPool = ns.SkillUnlockQuips.CRAFT
        end
        local uLine = ns.PickTemplatedLine(uPool, ctx)
        if uLine then return uLine, "skillup" end
    end

    -- On Herbalism skill-ups where we know the exact herb just picked:
    --   If player ALSO has Alchemy: 35% herb+Alchemy recipe quip, 25% herb-picked quip, 40% general Herbalism pool
    --   Otherwise: 45% herb-picked quip, 55% general Herbalism pool
    if cat == "HERBALISM" and ctx.raw.pickedHerb and ctx.raw.pickedHerb ~= "" then
        local r = math.random()
        if ctx.raw.herbCraft and ctx.raw.herbCraft ~= "" then
            if r < 0.35 and ns.HerbAlchemyQuips then
                local alchLine = ns.PickTemplatedLine(ns.HerbAlchemyQuips, ctx)
                if alchLine then return alchLine, "skillup" end
            elseif r < 0.60 and ns.HerbPickedQuips then
                local herbLine = ns.PickTemplatedLine(ns.HerbPickedQuips, ctx)
                if herbLine then return herbLine, "skillup" end
            end
        elseif r < 0.45 and ns.HerbPickedQuips then
            local herbLine = ns.PickTemplatedLine(ns.HerbPickedQuips, ctx)
            if herbLine then return herbLine, "skillup" end
        end
    end

    local isMilestone = ns.SkillMilestones[rank] == true
    local S = ns.SkillQuips or {}

    -- On major milestones (50, 75, 100, 150, 200, 225, 250, 275, 300), blend grand milestone quips (50%)
    if isMilestone and S.MILESTONES and math.random() < 0.50 then
        local mLine = ns.PickTemplatedLine(S.MILESTONES, ctx)
        if mLine then return mLine, "skillup" end
    end

    local pool = S[cat] or S.DEFENSE or S.MILESTONES
    local line = ns.PickTemplatedLine(pool, ctx)
    if not line and S.MILESTONES then
        line = ns.PickTemplatedLine(S.MILESTONES, ctx)
    end
    return line or string.format("%s reached %s—practice really does pay off!", ctx.tokens.skill, ctx.tokens.skillRank), "skillup"
end

-- Count all loaded speech lines across every module
function ns.CountTotalLines()
    local total = 0
    local function countTbl(t)
        if not t then return 0 end
        local n = 0
        for _, v in pairs(t) do
            if type(v) == "table" and not v.t then
                n = n + countTbl(v)
            else
                n = n + 1
            end
        end
        return n
    end
    total = total + #(ns.DataTemplates or {})
    total = total + countTbl(ns.Starters)
    total = total + #(ns.FiresideLines or {})
    total = total + countTbl(ns.FiresideByClass)
    total = total + countTbl(ns.FiresideByRace)
    total = total + countTbl(ns.FoodLines)
    total = total + countTbl(ns.EatDrinkLines)
    total = total + #(ns.PolymorphLines or {})
    total = total + countTbl(ns.SkillQuips)
    total = total + countTbl(ns.SkillUnlockQuips)
    total = total + #(ns.HerbPickedQuips or {})
    total = total + #(ns.HerbAlchemyQuips or {})
    total = total + #(ns.LevelUpLines or {})
    total = total + countTbl(ns.LevelUpByClass)
    total = total + countTbl(ns.LevelUpMilestones)
    total = total + #(ns.HearthstoneStandard or {})
    total = total + #(ns.HearthstoneWithDest or {})
    total = total + countTbl(ns.HearthstoneByRace)
    total = total + countTbl(ns.HearthstoneByClass)
    return total
end

-- Slash command `/quippy`: opens the WoW-style Quippy Options panel
SLASH_QUIPPY1 = "/quippy"
SLASH_QUIPPY2 = "/quipper"
SlashCmdList["QUIPPY"] = function(msg)
    msg = (msg or ""):gsub("^%s*(.-)%s*$", "%1")
    if msg == "" or msg:lower() == "options" or msg:lower() == "config" then
        if ns.ToggleOptionsPanel then
            ns.ToggleOptionsPanel()
        end
        return
    end
    -- Forward any subcommand (e.g. /quippy stats) to /quip handler
    if SlashCmdList["QUIP"] then
        SlashCmdList["QUIP"](msg)
    end
end

-- Slash command `/quip`: plain `/quip` generates an arbitrary quip; subcommands target specific pools
SLASH_QUIP1 = "/quip"
SlashCmdList["QUIP"] = function(msg)
    msg = (msg or ""):gsub("^%s*(.-)%s*$", "%1")
    local cmd, arg = msg:match("^(%S+)%s*(.*)$")
    cmd = cmd and cmd:lower() or ""

    local db = ns.EnsureDB()

    if cmd == "" or cmd == "random" or cmd == "any" then
        local line = ns.GenerateArbitraryLine()
        ns.SpeakLine(line, true, "arbitrary")
    elseif cmd == "options" or cmd == "config" or cmd == "settings" then
        if ns.ToggleOptionsPanel then ns.ToggleOptionsPanel() end
    elseif cmd == "campfire" or cmd == "fire" then
        local line = ns.GenerateCampfireLine()
        ns.SpeakLine(line, true, "campfire")
    elseif cmd == "data" then
        local line = ns.GenerateCampfireLine("data")
        ns.SpeakLine(line, true, "campfire")
    elseif cmd == "starter" or cmd == "ask" then
        local line = ns.GenerateCampfireLine("starter")
        ns.SpeakLine(line, true, "campfire")
    elseif cmd == "rp" then
        local line = ns.GenerateCampfireLine("fireside")
        ns.SpeakLine(line, true, "campfire")
    elseif cmd == "food" or cmd == "wellfed" then
        local line = ns.GenerateFoodLine()
        ns.SpeakLine(line, true, "food")
    elseif cmd == "eat" or cmd == "snack" then
        local line = ns.GenerateEatDrinkLine("eat")
        ns.SpeakLine(line, true, "eat")
    elseif cmd == "drink" then
        local line = ns.GenerateEatDrinkLine("drink")
        ns.SpeakLine(line, true, "drink")
    elseif cmd == "poly" or cmd == "sheep" or cmd == "polymorph" then
        local line = ns.GeneratePolymorphLine()
        ns.SpeakLine(line, true, "polymorph")
    elseif cmd == "skill" or cmd == "skillup" then
        local sName, sRank = (arg or ""):match("^(.-)%s+(%d+)$")
        if not sName or sName == "" then
            sName = (arg and arg ~= "") and arg or "Cooking"
            sRank = 300
        end
        local line = ns.GenerateSkillUpLine(sName, tonumber(sRank) or 100)
        ns.SpeakLine(line, true, "skillup")
    elseif cmd == "level" or cmd == "ding" or cmd == "levelup" then
        local lvl = tonumber(arg)
        local line = ns.GenerateLevelUpLine(lvl)
        ns.SpeakLine(line, true, "levelup")
    elseif cmd == "hearth" or cmd == "hearthstone" or cmd == "hs" or cmd == "recall" then
        local line = ns.GenerateHearthstoneLine()
        ns.SpeakLine(line, true, "hearthstone")
    elseif cmd == "toast" or cmd == "show" then
        local line = ns.GenerateArbitraryLine()
        if ns.ShowToast then ns.ShowToast(line, "arbitrary") end
    elseif cmd == "stats" or cmd == "career" then
        ns.PrintCareerSummary()
    elseif cmd == "resetstats" then
        local key = ns.GetCharKey()
        db.chars[key] = ns.NewCareerRecord()
        ns.Print("Career stats reset to 0 for this character.")
    elseif cmd == "count" then
        ns.Print("Total speech lines packed in addon: |cffffffff" .. ns.CountTotalLines() .. "|r")
    elseif cmd == "toggle" then
        db.settings.enabled = not db.settings.enabled
        ns.Print("Quippy triggers " .. (db.settings.enabled and "|cff10b981ENABLED|r" or "|cffef4444DISABLED|r"))
    elseif cmd == "channel" then
        local ch = (arg or ""):upper()
        if ch == "SAY" or ch == "PARTY" or ch == "EMOTE" or ch == "SELF" then
            db.settings.channel = ch
            ns.Print("Output channel set to: |cffffffff" .. ch .. "|r")
        else
            ns.Print("Valid channels: SAY, PARTY, EMOTE, SELF")
        end
    elseif cmd == "cooldown" then
        local sec = tonumber(arg)
        if sec and sec >= 5 then
            db.settings.globalCooldown = math.floor(sec)
            ns.Print("Global internal cooldown set to " .. math.floor(sec) .. "s")
        else
            ns.Print("Current global cooldown: " .. tostring(db.settings.globalCooldown or 60) .. "s (Usage: /quip cooldown <seconds>)")
        end
    else
        ns.Print("Commands:")
        ns.Print("  /quip               - Generate an arbitrary quip from any pool")
        ns.Print("  /quippy             - Open the Quippy Options panel")
        ns.Print("  /quip campfire|data|starter|rp|food|eat|drink|poly|hearth|skill <name> <rank>|ding <lvl>")
        ns.Print("  /quip stats | resetstats | count | channel <SAY|PARTY|EMOTE|SELF> | cooldown <s> | toggle")
    end
end

-- Keybind header strings
BINDING_HEADER_QUIPPY = "Quippy"
_G["BINDING_NAME_CLICK QuippySayBtn:LeftButton"] = "Say Pending Quip (/say)"
BINDING_NAME_QUIPPY_TOAST = "Pop a New Quippy Toast"

function Quippy_ToastBinding()
    local line = ns.GenerateCampfireLine()
    if ns.ShowToast then
        ns.ShowToast(line, "campfire")
    end
end
