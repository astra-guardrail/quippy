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

function ns.NewDefaultSettings()
    return {
        enabled = true,
        globalCooldown = 180,       -- default global internal cooldown (seconds) across automatic quips
        toastDuration = 25,         -- seconds before toast auto-dismisses
        channel = "SAY",            -- SAY, EMOTE, PARTY, SELF
        showToast = true,
        autoSpeakInParty = false,   -- Default OFF (strictly opt-in): if enabled, auto-sends triggers to /party when in a 2-5 player party
        defaultQuipMode = "RANDOM", -- RANDOM or CUSTOM (plain /quip outside active triggers)
        customBlendMode = "BLEND",  -- BLEND (50/50 mix) or ONLY (100% custom when defined for a trigger)
        guildOptInMigrated = true,  -- v1.8.1+: Guild chat triggers are strictly opt-in (off by default)
        partyOptInMigrated = true,  -- v1.8.2+: Party auto-posting is strictly opt-in (off by default)
        triggers = {
            campfire = true,
            food = true,
            eatdrink = true,
            polymorph = true,
            skillup = true,
            levelup = true,
            hearthstone = true,
            flight = true,
            cannibalize = true,
            transport = true,
            sleepingbag = true,
            auction = true,
            innbind = true,
            partyheal = true,
            randobuff = true,
            death = true,
            emotes = true,
            gatherfail = true,
            questprog = true,
            questready = true,
            autorun = true,
            follow = true,
            honorkill = true,
            honorkillguild = false,
            training = true,
            bosskill = true,
            campplace = true,
            ghostrun = true,
        },
        skillSteps = {
            gathering = 5,
            skinning = 20,
            combat = 5,
            secondary = 10,
            crafting = 20,
        },
    }
end

function ns.EnsureDB()
    QuippyDB = QuippyDB or {}
    QuippyDB.settings = QuippyDB.settings or ns.NewDefaultSettings()
    local s = QuippyDB.settings
    if not s.globalCooldown then s.globalCooldown = 180 end
    if not s.toastDuration then s.toastDuration = 25 end
    if not s.partyOptInMigrated then
        s.autoSpeakInParty = false
        s.partyOptInMigrated = true
    elseif s.autoSpeakInParty == nil then
        s.autoSpeakInParty = false
    end
    if s.defaultQuipMode ~= "CUSTOM" and s.defaultQuipMode ~= "RANDOM" then s.defaultQuipMode = "RANDOM" end
    if s.customBlendMode ~= "ONLY" and s.customBlendMode ~= "BLEND" then s.customBlendMode = "BLEND" end
    if not s.triggers then
        s.triggers = { campfire = true, food = true, eatdrink = true, polymorph = true, skillup = true, levelup = true, hearthstone = true, flight = true, cannibalize = true, transport = true, sleepingbag = true, auction = true, innbind = true, partyheal = true, randobuff = true, death = true, emotes = true, gatherfail = true, questprog = true, questready = true, autorun = true, follow = true, honorkill = true, honorkillguild = false, training = true, bosskill = true, campplace = true, ghostrun = true }
        s.guildOptInMigrated = true
    else
        if s.triggers.levelup == nil then s.triggers.levelup = true end
        if s.triggers.hearthstone == nil then s.triggers.hearthstone = true end
        if s.triggers.flight == nil then s.triggers.flight = true end
        if s.triggers.cannibalize == nil then s.triggers.cannibalize = true end
        if s.triggers.transport == nil then s.triggers.transport = true end
        if s.triggers.sleepingbag == nil then s.triggers.sleepingbag = true end
        if s.triggers.auction == nil then s.triggers.auction = true end
        if s.triggers.innbind == nil then s.triggers.innbind = true end
        if s.triggers.partyheal == nil then s.triggers.partyheal = true end
        if s.triggers.randobuff == nil then s.triggers.randobuff = true end
        if s.triggers.death == nil then s.triggers.death = true end
        if s.triggers.emotes == nil then s.triggers.emotes = true end
        if s.triggers.gatherfail == nil then s.triggers.gatherfail = true end
        if s.triggers.questprog == nil then s.triggers.questprog = true end
        if s.triggers.questready == nil then s.triggers.questready = true end
        if s.triggers.autorun == nil then s.triggers.autorun = true end
        if s.triggers.follow == nil then s.triggers.follow = true end
        if s.triggers.honorkill == nil then s.triggers.honorkill = true end
        if not s.guildOptInMigrated then
            s.triggers.honorkillguild = false
            s.guildOptInMigrated = true
        elseif s.triggers.honorkillguild == nil then
            s.triggers.honorkillguild = false
        end
        if s.triggers.training == nil then s.triggers.training = true end
        if s.triggers.bosskill == nil then s.triggers.bosskill = true end
        if s.triggers.campplace == nil then s.triggers.campplace = true end
        if s.triggers.ghostrun == nil then s.triggers.ghostrun = true end
    end
    if not s.skillSteps then
        s.skillSteps = { gathering = 5, skinning = 20, combat = 5, secondary = 10, crafting = 20 }
    else
        if s.skillSteps.skinning == nil then s.skillSteps.skinning = 20 end
    end
    QuippyDB.chars = QuippyDB.chars or {}
    QuippyDB.feedback = QuippyDB.feedback or {}
    local key = ns.GetCharKey()
    if not QuippyDB.chars[key] then
        QuippyDB.chars[key] = ns.NewCareerRecord()
    end
    if not QuippyDB.chars[key].attitude then
        QuippyDB.chars[key].attitude = "AUTO"
    end
    return QuippyDB, QuippyDB.chars[key]
end

-- Save an in-game feedback note into QuippyDB.feedback (persists to SavedVariables\Quippy.lua on /reload or logout)
function ns.AddFeedbackNote(note)
    note = (note or ""):gsub("^%s*(.-)%s*$", "%1")
    if note == "" then return nil end
    local db = ns.EnsureDB()
    local rLoc = ns.SafeStr(select(1, UnitRace("player")), "")
    local cLoc = ns.SafeStr(select(1, UnitClass("player")), "")
    local lvl = ns.SafeNum(UnitLevel("player"), 0)
    local z = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    local id = string.format("%d-%d", time(), #db.feedback + 1)
    local entry = {
        id = id,
        at = date and date("%Y-%m-%d %H:%M:%S") or tostring(time()),
        char = ns.GetCharKey(),
        race = rLoc,
        class = cLoc,
        level = lvl,
        zone = z,
        attitude = ns.GetAttitudeDisplayLabel and ns.GetAttitudeDisplayLabel() or "Auto",
        lastQuip = ns.lastShownQuip or "",
        lastMode = ns.lastShownMode or "",
        lastReason = ns.lastShownReason or "",
        note = note,
    }
    db.feedback[#db.feedback + 1] = entry
    return entry
end

-- =========================================================================
-- SHARE FEEDBACK EXPORT (!QuippyFB:1!<base64>!End:QuippyFB:1!)
--   QuestieTrace-inspired copy-paste export for https://quippy.wildbrain.dev
-- =========================================================================

ns.FEEDBACK_URL = "https://quippy.wildbrain.dev/#feedback"
ns.FEEDBACK_EXPORT_PREFIX = "!QuippyFB:1!"
ns.FEEDBACK_EXPORT_SUFFIX = "!End:QuippyFB:1!"

function ns.GetAddonVersion()
    local v = nil
    if C_AddOns and C_AddOns.GetAddOnMetadata then
        local ok, res = pcall(C_AddOns.GetAddOnMetadata, "Quippy", "Version")
        if ok and res and res ~= "" then v = res end
    elseif GetAddOnMetadata then
        local ok, res = pcall(GetAddOnMetadata, "Quippy", "Version")
        if ok and res and res ~= "" then v = res end
    end
    return ns.SafeStr(v, "1.6.0")
end

local B64_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

local function base64Encode(data)
    if not data or data == "" then return "" end
    local out = {}
    local len = #data
    local i = 1
    while i <= len do
        local a = string.byte(data, i) or 0
        local b = string.byte(data, i + 1)
        local c = string.byte(data, i + 2)
        local n = a * 65536 + (b or 0) * 256 + (c or 0)
        local c1 = math.floor(n / 262144) % 64
        local c2 = math.floor(n / 4096) % 64
        local c3 = math.floor(n / 64) % 64
        local c4 = n % 64
        out[#out + 1] = string.sub(B64_ALPHABET, c1 + 1, c1 + 1)
        out[#out + 1] = string.sub(B64_ALPHABET, c2 + 1, c2 + 1)
        out[#out + 1] = b and string.sub(B64_ALPHABET, c3 + 1, c3 + 1) or "="
        out[#out + 1] = c and string.sub(B64_ALPHABET, c4 + 1, c4 + 1) or "="
        i = i + 3
    end
    return table.concat(out)
end

local function jsonEscapeStr(s)
    s = tostring(s or "")
    s = s:gsub("\\", "\\\\")
         :gsub('"', '\\"')
         :gsub("\b", "\\b")
         :gsub("\f", "\\f")
         :gsub("\n", "\\n")
         :gsub("\r", "\\r")
         :gsub("\t", "\\t")
         :gsub("[%z\1-\31]", function(ch)
             return string.format("\\u%04x", string.byte(ch))
         end)
    return '"' .. s .. '"'
end

local function jsonEncodeValue(v)
    local tv = type(v)
    if v == nil then
        return "null"
    elseif tv == "boolean" then
        return v and "true" or "false"
    elseif tv == "number" then
        if v ~= v or v == math.huge or v == -math.huge then return "0" end
        return tostring(v)
    elseif tv == "string" then
        return jsonEscapeStr(v)
    elseif tv == "table" then
        local count, maxIdx, isArr = 0, 0, true
        for k in pairs(v) do
            count = count + 1
            if type(k) == "number" and k >= 1 and math.floor(k) == k then
                if k > maxIdx then maxIdx = k end
            else
                isArr = false
            end
        end
        if isArr and count > 0 and maxIdx == count then
            local parts = {}
            for i = 1, count do
                parts[i] = jsonEncodeValue(v[i])
            end
            return "[" .. table.concat(parts, ",") .. "]"
        else
            local parts = {}
            for k, val in pairs(v) do
                if type(k) == "string" and val ~= nil then
                    parts[#parts + 1] = jsonEscapeStr(k) .. ":" .. jsonEncodeValue(val)
                end
            end
            table.sort(parts)
            return "{" .. table.concat(parts, ",") .. "}"
        end
    end
    return "null"
end

function ns.GetFeedbackCounts()
    local db = ns.EnsureDB()
    local total, unshared = 0, 0
    for i = 1, #db.feedback do
        local e = db.feedback[i]
        if type(e) == "table" and e.note and e.note ~= "" then
            total = total + 1
            if not e.submitted then
                unshared = unshared + 1
            end
        end
    end
    return unshared, total
end

function ns.BuildFeedbackExportString(includeCharName, includeAlreadySubmitted)
    local db = ns.EnsureDB()
    local addonVer = ns.GetAddonVersion()
    local notes = {}
    local includedIds = {}

    -- Collect up to 50 most recent matching feedback notes
    for i = #db.feedback, 1, -1 do
        local e = db.feedback[i]
        if type(e) == "table" and e.note and e.note ~= "" then
            if includeAlreadySubmitted or not e.submitted then
                local item = {
                    id = ns.SafeStr(e.id, string.format("%d-%d", time(), i)),
                    note = ns.SafeStr(e.note, ""),
                    at = ns.SafeStr(e.at, ""),
                    zone = ns.SafeStr(e.zone, ""),
                    race = ns.SafeStr(e.race, ""),
                    class = ns.SafeStr(e.class, ""),
                    level = ns.SafeNum(e.level, 0),
                    attitude = ns.SafeStr(e.attitude, ""),
                    lastQuip = ns.SafeStr(e.lastQuip, ""),
                    lastMode = ns.SafeStr(e.lastMode, ""),
                    lastReason = ns.SafeStr(e.lastReason, ""),
                    addonVersion = addonVer,
                }
                if includeCharName and e.char and e.char ~= "" then
                    item.char = ns.SafeStr(e.char, "")
                end
                notes[#notes + 1] = item
                includedIds[#includedIds + 1] = item.id
                if #notes >= 50 then break end
            end
        end
    end

    if #notes == 0 then
        return "", 0, includedIds
    end

    -- Reverse so notes stay chronological
    local ordered = {}
    for i = #notes, 1, -1 do
        ordered[#ordered + 1] = notes[i]
    end

    local bundle = {
        exportVersion = 1,
        addonVersion = addonVer,
        generatedAt = date and date("!%Y-%m-%dT%H:%M:%SZ") or tostring(time()),
        notes = ordered,
    }

    local jsonStr = nil
    if C_EncodingUtil and C_EncodingUtil.SerializeJSON then
        local ok, res = pcall(C_EncodingUtil.SerializeJSON, bundle)
        if ok and type(res) == "string" and res ~= "" then
            jsonStr = res
        end
    end
    if not jsonStr then
        jsonStr = jsonEncodeValue(bundle)
    end

    local payloadBytes = jsonStr
    if C_EncodingUtil and C_EncodingUtil.CompressString and Enum and Enum.CompressionMethod and Enum.CompressionMethod.Deflate then
        local level = (Enum.CompressionLevel and Enum.CompressionLevel.Default) or 1
        local ok, compressed = pcall(C_EncodingUtil.CompressString, jsonStr, Enum.CompressionMethod.Deflate, level)
        if ok and type(compressed) == "string" and compressed ~= "" then
            payloadBytes = compressed
        end
    end

    local b64 = nil
    if C_EncodingUtil and C_EncodingUtil.EncodeBase64 then
        local ok, res = pcall(C_EncodingUtil.EncodeBase64, payloadBytes)
        if ok and type(res) == "string" and res ~= "" then
            b64 = res
        end
    end
    if not b64 then
        b64 = base64Encode(payloadBytes)
    end

    local encoded = ns.FEEDBACK_EXPORT_PREFIX .. b64 .. ns.FEEDBACK_EXPORT_SUFFIX
    return encoded, #ordered, includedIds
end

function ns.MarkFeedbackSubmitted(ids)
    local db = ns.EnsureDB()
    local lookup = nil
    if type(ids) == "table" and #ids > 0 then
        lookup = {}
        for i = 1, #ids do
            lookup[ids[i]] = true
        end
    end
    local stamp = date and date("%Y-%m-%d %H:%M:%S") or tostring(time())
    local marked = 0
    for i = 1, #db.feedback do
        local e = db.feedback[i]
        if type(e) == "table" and not e.submitted then
            if not lookup or lookup[e.id] then
                e.submitted = true
                e.submittedAt = stamp
                marked = marked + 1
            end
        end
    end
    return marked
end

-- =========================================================================
-- SELECTABLE PER-CHARACTER ATTITUDES (Auto (Race), All 9 Races, & Neutral)
--   Race = WHAT you talk about; Attitude = HOW you phrase it (vocab/cadence)
-- =========================================================================

ns.ATTITUDE_ORDER = {
    "AUTO",
    "HUMAN", "ORC",
    "DWARF", "UNDEAD",
    "NIGHTELF", "TAUREN",
    "GNOME", "TROLL",
    "SKYBORNE", "NEUTRAL",
}

ns.ATTITUDE_META = {
    AUTO = {
        label = "Auto (Race)",
        shortDesc = "Automatically matches your character's own race attitude (default).",
        desc = "Automatically matches your character's own playable race voice. Race shapes WHAT you talk about; Attitude shapes HOW you phrase it.",
        example = "Defaults every playable race to its own signature voice.",
    },
    HUMAN = {
        label = "Human",
        shortDesc = "Earnest, chivalrous & plainspoken.",
        desc = "Earnest, warm, practical, and lightly chivalrous — classic hearth-and-banner cadence.",
        example = '"Fair fortune at last—my hands are steady enough to gather Briarthorn. (Herbalism 70)"',
    },
    DWARF = {
        label = "Dwarf",
        shortDesc = "Hearty, boisterous & brogue-kissed.",
        desc = "Hearty, warm-hearted, brogue-kissed bravado — cheerful hearth-and-ale vigor.",
        example = '"By the hearth, I\'ve got the knack for Briarthorn at last—keep yer feet on the ground! (Herbalism 70)"',
    },
    NIGHTELF = {
        label = "Night Elf",
        shortDesc = "Serene, poetic & starlit.",
        desc = "Measured, serene, ancient, and lyrical — calm moonlight and patient poise.",
        example = '"At last my gaze has quieted enough to recognize Briarthorn where it rests. (Herbalism 70)"',
    },
    GNOME = {
        label = "Gnome",
        shortDesc = "Chipper, clever & delightfully nerdy.",
        desc = "Enthusiastic, brisk, hyper-curious, and analytical — tinkering precision and cheerful wit.",
        example = '"Aha! Optimal grip angle calibrated—Briarthorn yields on the first try! (Herbalism 70)"',
    },
    SKYBORNE = {
        label = "Skyborne",
        shortDesc = "Haughty, aristocratic & pretentious.",
        desc = "Refined, dramatic, condescending grandeur for even the most mundane tasks.",
        example = '"Briarthorn at last. How fortunate for the wilds to be gathered by someone of taste. (Herbalism 70)"',
    },
    ORC = {
        label = "Orc",
        shortDesc = "Lovably dim, blunt & punchy.",
        desc = "Short sentences, simple words, readable phonetic charm — enthusiastic and direct.",
        example = '"Dat\'s Briarthorn? It pokes. Me pick it anyway. (Herbalism 70)"',
    },
    UNDEAD = {
        label = "Undead",
        shortDesc = "Dry, sardonic & deadpan gothic.",
        desc = "Darkly witty, morbidly understated, and calmly cynical — elegant gallows humor.",
        example = '"How charming—Briarthorn yields to my touch at last. Do try to contain your amazement. (Herbalism 70)"',
    },
    TAUREN = {
        label = "Tauren",
        shortDesc = "Calm, unhurried & pastoral.",
        desc = "Gentle, grounded, patient wisdom — deep reverence for earth, sky, and steady steps.",
        example = '"The land opens its quieter gifts when we are ready—now Briarthorn welcomes my touch. (Herbalism 70)"',
    },
    TROLL = {
        label = "Troll",
        shortDesc = "Laid-back, musical & rhythmic.",
        desc = "Relaxed, sly, warm-humored, and easygoing — rhythmic cadence and cool charm.",
        example = '"Ooh, yeah mon, my hands finally got da rhythm to gather Briarthorn widout fuss. (Herbalism 70)"',
    },
    NEUTRAL = {
        label = "Neutral",
        shortDesc = "Grounded, classic Azerothian RP.",
        desc = "Standard grounded, in-character Azerothian roleplay voice without extra accent or flourish.",
        example = '"My hands have grown steady enough at last to seek out Briarthorn. (Herbalism 70)"',
    },
}

function ns.GetAutoAttitudeForRace(raceFile, raceLoc)
    local rf = (raceFile or ""):lower():gsub("[%s%-_]+", "")
    local rl = (raceLoc or ""):lower():gsub("[%s%-_]+", "")
    if rf:find("human", 1, true) or rl:find("human", 1, true) then
        return "HUMAN"
    elseif rf:find("dwarf", 1, true) or rl:find("dwarf", 1, true) then
        return "DWARF"
    elseif rf:find("nightelf", 1, true) or rl:find("nightelf", 1, true) or rf:find("kaldorei", 1, true) then
        return "NIGHTELF"
    elseif rf:find("gnome", 1, true) or rl:find("gnome", 1, true) then
        return "GNOME"
    elseif rf:find("skyborne", 1, true) or rl:find("skyborne", 1, true) or rf:find("highborne", 1, true) or rl:find("highborne", 1, true) then
        return "SKYBORNE"
    elseif rf:find("orc", 1, true) or rl:find("orc", 1, true) then
        return "ORC"
    elseif rf:find("scourge", 1, true) or rf:find("undead", 1, true) or rl:find("undead", 1, true) or rl:find("forsaken", 1, true) then
        return "UNDEAD"
    elseif rf:find("tauren", 1, true) or rl:find("tauren", 1, true) then
        return "TAUREN"
    elseif rf:find("troll", 1, true) or rl:find("troll", 1, true) then
        return "TROLL"
    end
    return "NEUTRAL"
end

function ns.GetCharAttitude()
    local _, ch = ns.EnsureDB()
    local a = (ch and ch.attitude) or "AUTO"
    if not ns.ATTITUDE_META[a] then a = "AUTO" end
    return a
end

function ns.SetCharAttitude(att)
    att = (att or "AUTO"):upper():gsub("[%s%-_]+", "")
    if att == "FORSAKEN" or att == "SCOURGE" then att = "UNDEAD" end
    if att == "HIGHBORNE" then att = "SKYBORNE" end
    if att == "NE" or att == "NELF" or att == "KALDOREI" then att = "NIGHTELF" end
    if not ns.ATTITUDE_META[att] then return false end
    local _, ch = ns.EnsureDB()
    ch.attitude = att
    return true
end

function ns.GetEffectiveAttitude(ctx)
    local setting = ns.GetCharAttitude()
    if setting ~= "AUTO" then return setting end
    local rf = ctx and ctx.raceFile
    local rl = ctx and ctx.tokens and ctx.tokens.race
    if not rf then
        local rLoc, rFile = UnitRace("player")
        rf = ns.SafeStr(rFile, "")
        rl = ns.SafeStr(rLoc, "")
    end
    return ns.GetAutoAttitudeForRace(rf, rl)
end

function ns.GetAttitudeDisplayLabel()
    local setting = ns.GetCharAttitude()
    if setting == "AUTO" then
        local eff = ns.GetEffectiveAttitude()
        local effLbl = (ns.ATTITUDE_META[eff] and ns.ATTITUDE_META[eff].label) or "Neutral"
        return "Auto (" .. effLbl .. ")"
    end
    return (ns.ATTITUDE_META[setting] and ns.ATTITUDE_META[setting].label) or "Neutral"
end

-- All 9 playable Race Attitudes (+ Neutral) use 100% bespoke, genuinely written
-- in-character pools across every trigger — zero canned openers or programmatic
-- regex word-swaps anywhere in Quippy.

local function pickAttitudePool(att, poolKey, ctx)
    if not att or att == "NEUTRAL" then return nil end
    local A = ns.AttitudeQuips and ns.AttitudeQuips[att]
    if not A or not A[poolKey] then return nil end
    return ns.PickTemplatedLine(A[poolKey], ctx)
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
    -- Strip redundant single quotes wrapping clickable WoW quest/item hyperlinks (e.g. '[Quest]' -> [Quest])
    rendered = rendered:gsub("'(|c%x%x%x%x%x%x%x%x|H[^|]+|h%[[^%]]+%]|h|r)'", "%1")
    rendered = rendered:gsub("'(|cn[^|:]+:|H[^|]+|h%[[^%]]+%]|h|r)'", "%1")
    rendered = rendered:gsub("'(|H[^|]+|h%[[^%]]+%]|h)'", "%1")
    -- Singular grammar polish so count = 1 never reads "1 foes", "1 falls", "1 feasts", etc.
    rendered = rendered:gsub("(%f[%d]1%s+)(%a+)", function(prefix, word)
        local singulars = {
            foes = "foe", falls = "fall", feasts = "feast", herbs = "herb", ores = "ore",
            hides = "hide", skins = "skin", quests = "quest", errands = "errand",
            vials = "vial", drinks = "drink", polymorphs = "polymorph", campfires = "campfire",
            bandages = "bandage", potions = "potion", spells = "spell", invocations = "invocation",
            spoils = "spoil", lands = "land", corners = "corner", humanoids = "humanoid",
            times = "time", uses = "use", trips = "trip", deaths = "death", funerals = "funeral",
            Blinks = "Blink", Charges = "Charge", vanishes = "vanish", meals = "meal",
        }
        return prefix .. (singulars[word] or word)
    end)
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

-- Accurate Server Time-of-Day + True Zone Climate Atmosphere helper for chill moments
-- (WoW's Lua API does not expose live rain/snow precipitation, so we use exact GetGameTime + true zone biome!)
local ZONE_CLIMATE_MAP = {
    ["dun morogh"] = "SNOW", ["winterspring"] = "SNOW", ["alterac mountains"] = "SNOW", ["ironforge"] = "SNOW",
    ["tanaris"] = "DESERT", ["silithus"] = "DESERT", ["blasted lands"] = "DESERT", ["badlands"] = "DESERT",
    ["burning steppes"] = "DESERT", ["searing gorge"] = "DESERT", ["desolace"] = "DESERT",
    ["thousand needles"] = "DESERT", ["durotar"] = "DESERT", ["the barrens"] = "DESERT",
    ["duskwood"] = "SWAMP", ["swamp of sorrows"] = "SWAMP", ["dustwallow marsh"] = "SWAMP",
    ["wetlands"] = "SWAMP", ["tirisfal glades"] = "SWAMP", ["silverpine forest"] = "SWAMP",
    ["western plaguelands"] = "SWAMP", ["eastern plaguelands"] = "SWAMP", ["felwood"] = "SWAMP", ["deadwind pass"] = "SWAMP",
    ["stranglethorn vale"] = "JUNGLE", ["un'goro crater"] = "JUNGLE", ["feralas"] = "JUNGLE",
    ["westfall"] = "COAST", ["darkshore"] = "COAST", ["azshara"] = "COAST", ["hillsbrad foothills"] = "COAST",
    ["arathi highlands"] = "COAST", ["zephras isle"] = "COAST",
    ["elwynn forest"] = "FOREST", ["teldrassil"] = "FOREST", ["ashenvale"] = "FOREST", ["loch modan"] = "FOREST",
    ["redridge mountains"] = "FOREST", ["mulgore"] = "FOREST", ["the hinterlands"] = "FOREST", ["moonglade"] = "FOREST",
    ["stonetalon mountains"] = "FOREST",
}

local function tryPickAtmosphereChillLine(ctx, att, chance)
    local A = ns.AtmosphereQuips
    if not A then return nil end
    if chance and math.random() >= chance then return nil end

    local source = (att and att ~= "NEUTRAL" and A.Attitude and A.Attitude[att]) or A
    local pools = {}
    if GetGameTime then
        local ok, hr = pcall(GetGameTime)
        hr = ok and ns.SafeNum(hr, -1) or -1
        if hr >= 5 and hr <= 7 and source.DAWN then
            pools[#pools + 1] = source.DAWN
        elseif hr >= 17 and hr <= 20 and source.DUSK then
            pools[#pools + 1] = source.DUSK
        elseif (hr >= 21 or (hr >= 0 and hr <= 4)) and source.NIGHT then
            pools[#pools + 1] = source.NIGHT
        end
    end
    local zLow = (ctx and ctx.tokens and ctx.tokens.zone or ""):lower()
    local clim = ZONE_CLIMATE_MAP[zLow]
    if clim and source[clim] then
        pools[#pools + 1] = source[clim]
    end
    if #pools == 0 then return nil end
    local chosen = pools[math.random(1, #pools)]
    return ns.PickTemplatedLine(chosen, ctx)
end

-- Helper: pick a party-addressed quip when the player is currently grouped with someone!
local function tryPickPartyQuip(poolKey, ctx, att, chance)
    if not ctx or not ctx.raw or not ctx.raw.partyMember or ctx.raw.partyMember == "" then
        return nil
    end
    local P = ns.PartyQuips
    if not P then return nil end
    if chance and math.random() >= chance then return nil end

    if att and att ~= "NEUTRAL" then
        local attPool = P.Attitude and P.Attitude[att] and P.Attitude[att][poolKey]
        if poolKey == "Campfire" and P.CampfireAttitude and P.CampfireAttitude[att] then
            if attPool and math.random() < 0.65 then
                local aLine = ns.PickTemplatedLine(attPool, ctx)
                if aLine then return aLine end
            end
            local cLine = ns.PickTemplatedLine(P.CampfireAttitude[att], ctx)
            if cLine then return cLine end
        end
        if attPool then
            local aLine = ns.PickTemplatedLine(attPool, ctx)
            if aLine then return aLine end
        end
        return nil
    end

    local pool = P[poolKey]
    if not pool then return nil end
    return ns.PickTemplatedLine(pool, ctx)
end

-- Weighted campfire line picker:
--   When an Attitude is active, draws 100% from genuinely agent-written per-attitude pools!
--   When Neutral, blends party banter, atmosphere, data templates, starters, and fireside RP.
function ns.GenerateCampfireLine(forceCategory)
    local ctx = ns.BuildSpeechContext()
    if not forceCategory and ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("campfire", ctx)
        if cLine then return cLine, "campfire" end
    end
    local att = ns.GetEffectiveAttitude(ctx)
    if not forceCategory then
        local pLine = tryPickPartyQuip("Campfire", ctx, att, 0.55)
        if pLine then return pLine, "campfire" end
        local atmLine = tryPickAtmosphereChillLine(ctx, att, 0.14)
        if atmLine then return atmLine, "campfire" end
    end
    if att ~= "NEUTRAL" and forceCategory ~= "data" then
        if forceCategory == "starter" then
            local qLine = pickAttitudePool(att, "CONVERSATION_STARTER", ctx)
            if qLine then return qLine, "starter" end
        elseif not forceCategory and math.random() < 0.25 then
            local qLine = pickAttitudePool(att, "CONVERSATION_STARTER", ctx)
            if qLine then return qLine, "starter" end
        end
        local aLine = pickAttitudePool(att, "CAMPFIRE", ctx)
        if aLine then return aLine, forceCategory or "campfire" end
    end
    local roll = math.random()
    local category = forceCategory

    if not category then
        if roll < 0.45 then
            category = "data"
        elseif roll < 0.75 then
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
        local rKey = ctx.raceFile
        if rKey == "Undead" then rKey = "Scourge" end
        if rKey and rKey:lower():find("skyborne", 1, true) then rKey = "Skyborne" end
        if ns.FiresideByRace and ns.FiresideByRace[rKey] then
            for _ = 1, 2 do
                for _, v in ipairs(ns.FiresideByRace[rKey]) do pool[#pool + 1] = v end
            end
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
    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("food", ctx)
        if cLine then return cLine, "food" end
    end
    local att = ns.GetEffectiveAttitude(ctx)
    local pFood = tryPickPartyQuip("Food", ctx, att, 0.35)
    if pFood then return pFood, "food" end
    if att ~= "NEUTRAL" then
        if math.random() < 0.25 then
            local aItem = pickAttitudePool(att, "FOOD_ITEM", ctx)
            if aItem then return aItem, "food_item" end
        end
        local aFood = pickAttitudePool(att, "FOOD", ctx)
        if aFood then return aFood, "food_rp" end
    end
    local F = ns.FoodLines
    if not F then return "Good food, good company, and a sharper mind for the road.", "food_rp" end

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

-- Shared case-insensitive substring helper used by phase-aware Eat/Drink & Flight pickers
local function hasAnyKeyword(low, list)
    for i = 1, #list do
        if low:find(list[i], 1, true) then return true end
    end
    return false
end

-- Phase keyword guards so starting a meal/drink NEVER says "refreshed/restored"
-- and reaching >=90% full NEVER says "hold on / just starting"!
local EATDRINK_FULL_WORDS = {
    "refreshed", "refreshing", "restored", "full again", "back to full", "hit the spot",
    "hits the spot", "hit the mark", "much better", "good as new", "ready to march",
    "ready for the road", "back on my feet", "strength returns", "vigor returns",
    "strength is back", "brim with mana", "fresh surge", "quenched", "revived",
    "recharged", "rejuvenated", "replenished", "topped off", "clear enough", "all mended",
    "ready to press", "back in action", "fighting form", "completely revived",
}

local EATDRINK_START_WORDS = {
    "one moment", "hold on", "hold a", "hold the", "pause", "pausing", "give me a",
    "wait a", "wait up", "moment please", "taking a", "grabbing a", "quick bite",
    "quick sip", "before we", "while i", "let me", "allow me", "spare me a",
    "uncork", "unstopper", "chewing", "nibbling", "sipping", "gulping", "parched",
    "empty stomach", "dry throat", "halfway through", "mouth is full", "grant me",
}

local function pickEatDrinkPhasePool(pool, ctx, phase, requireFull)
    if not pool or #pool == 0 then return nil end
    local eligible = {}
    for i = 1, #pool do
        local rendered = ns.RenderTemplate(pool[i], ctx)
        if rendered then
            local low = rendered:lower()
            local isFull = hasAnyKeyword(low, EATDRINK_FULL_WORDS)
            local isStart = hasAnyKeyword(low, EATDRINK_START_WORDS)
            if requireFull then
                if isFull and not isStart then
                    eligible[#eligible + 1] = rendered
                end
            elseif phase == "start" then
                if not isFull then
                    eligible[#eligible + 1] = rendered
                end
            else
                -- full
                if not isStart then
                    eligible[#eligible + 1] = rendered
                end
            end
        end
    end
    return ns.PickRandom(eligible)
end

-- General Eating / Drinking anything line picker (from Data_EatDrink.lua + 9 Attitudes)
--   kind  = "eat", "drink", or nil (either)
--   phase = "start" (just sat down) | "full" (reached >=90% health/mana) | nil (preview/either)
function ns.GenerateEatDrinkLine(kind, phase)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local E = ns.EatDrinkLines
    if not phase then
        phase = (math.random() < 0.70) and "start" or "full"
    end
    local resolvedKind = kind or ((math.random() < 0.50) and "eat" or "drink")
    ns.lastEatDrinkContext = { kind = resolvedKind, phase = phase }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip(resolvedKind, ctx)
        if cLine then return cLine, resolvedKind end
    end

    -- Phase: FULL (>=90% restored / refreshed!)
    if phase == "full" then
        if att ~= "NEUTRAL" then
            local pFullKey = (resolvedKind == "drink") and "DrinkFull" or "EatFull"
            local pFull = tryPickPartyQuip(pFullKey, ctx, att, 0.40)
            if pFull then return pFull, resolvedKind end
            local aFull = pickAttitudePool(att, (resolvedKind == "drink") and "DRINK_FULL" or "EAT_FULL", ctx)
            if aFull then return aFull, resolvedKind end
        else
            if ctx.raw.partyMember and ctx.raw.partyMember ~= "" and ns.PartyQuips and ns.PartyQuips.EatDrinkFull and math.random() < 0.40 then
                local pFullPool = (resolvedKind == "drink") and ns.PartyQuips.EatDrinkFull.Drink or ns.PartyQuips.EatDrinkFull.Eat
                local pFull = ns.PickTemplatedLine(pFullPool, ctx)
                if pFull then return pFull, resolvedKind end
            end
        end
        if E then
            local fullPool = (resolvedKind == "drink") and E.DrinkFull or E.EatFull
            local fLine = ns.PickTemplatedLine(fullPool, ctx)
            if fLine then return fLine, resolvedKind end
        end
        return "Refreshed and restored—ready for the road again!", resolvedKind
    end

    -- Phase: START (just sat down to eat or drink — NEVER says "refreshed/restored"!)
    if att ~= "NEUTRAL" then
        local pStartKey = (resolvedKind == "drink") and "DrinkStart" or "EatStart"
        local pStart = tryPickPartyQuip(pStartKey, ctx, att, 0.35)
        if pStart then return pStart, resolvedKind end
        local A = ns.AttitudeQuips and ns.AttitudeQuips[att]
        local aPool = A and ((resolvedKind == "drink") and A.DRINK or A.EAT)
        local aLine = pickEatDrinkPhasePool(aPool, ctx, "start", false)
        if aLine then return aLine, resolvedKind end
    end
    if ctx.raw.partyMember and ctx.raw.partyMember ~= "" and E and math.random() < 0.35 then
        local pPool = (resolvedKind == "drink") and E.PartyDrinkTemplates or E.PartyEatTemplates
        local pStart = ns.PickTemplatedLine(pPool, ctx)
        if pStart then return pStart, resolvedKind end
    end
    if not E then return "Quick refreshment break—back in a moment!", resolvedKind end

    -- 10% draw: insert exact consumed food or drink item name if accurately known (start-safe!)
    if math.random() < 0.10 then
        local itemPool = (resolvedKind == "drink") and E.DrinkItemTemplates or E.EatItemTemplates
        if itemPool then
            local itemLine = pickEatDrinkPhasePool(itemPool, ctx, "start", false)
            if itemLine then return itemLine, "eatdrink_item" end
        end
    end

    -- 25% chance to use a templated line (with 20% of those rolling party-member / nearby-mob context)
    if math.random() < 0.25 then
        if math.random() < 0.20 then
            local ctxLine = tryRollPartyOrMobEatDrink(resolvedKind, ctx)
            if ctxLine then return ctxLine, "eatdrink_context" end
        end
        local tpl = pickEatDrinkPhasePool(E.Templates, ctx, "start", false)
        if tpl then return tpl, "eatdrink_data" end
    end

    local basePool = (resolvedKind == "drink") and E.Drink or E.Eat
    local line = pickEatDrinkPhasePool(basePool, ctx, "start", false)
    return line or "Taking a quick bite and sip—give me a moment.", resolvedKind
end

-- Polymorph quip picker (from Data_Polymorph.lua + 9 bespoke Attitudes)
function ns.GeneratePolymorphLine()
    local ctx = ns.BuildSpeechContext()
    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("polymorph", ctx)
        if cLine then return cLine, "polymorph" end
    end
    local att = ns.GetEffectiveAttitude(ctx)
    local pPoly = tryPickPartyQuip("Polymorph", ctx, att, 0.45)
    if pPoly then return pPoly, "polymorph" end
    if att ~= "NEUTRAL" then
        local aLine = pickAttitudePool(att, "POLYMORPH", ctx)
        if aLine then return aLine, "polymorph" end
    end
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
        [50]  = "Journeyman Skinning training",
        [100] = "level 20 beasts & Medium Hides",
        [125] = "Expert Skinning training",
        [150] = "level 30 beasts & Heavy Leather",
        [200] = "Artisan Skinning training",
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
        "At last my hands are steady enough to visit a trainer and learn {skillUnlock}. ({skill} {skillRank})",
        "All those long hours of practice have paid off—I am qualified to study {skillUnlock}. ({skill} {skillRank})",
        "Something clicked in my technique just now; next time I pass a trainer, I can pick up {skillUnlock}. ({skill} {skillRank})",
        "A quiet triumph of patience and craft—I have reached the rank to learn {skillUnlock}. ({skill} {skillRank})",
        "My work grows surer with every piece; time to seek out a master for {skillUnlock}. ({skill} {skillRank})",
        "I have mastered the fundamentals well enough at last to train {skillUnlock}. ({skill} {skillRank})",
        "The next tier of the craft opens before me—{skillUnlock} awaits at the trainer. ({skill} {skillRank})",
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
    return tbl[ns.SafeNum(rank, 0)]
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

-- Per-category skill-up trigger step (still gated by the global cooldown & always fires on major milestones):
--   5  : Slow world/gathering skills (Herbalism, Mining, Fishing, Lockpicking) & combat skills (Weapons, Defense)
--   10 : Gradual camp/secondary crafts (Cooking, First Aid)
--   20 : High-frequency Skinning & batch crafting professions (Alchemy, Blacksmithing, Engineering, Leatherworking, Tailoring)
ns.SkillTriggerStep = {
    HERBALISM      = 5,
    MINING         = 5,
    SKINNING       = 20,
    FISHING        = 5,
    LOCKPICKING    = 5,
    COMPREHENSION  = 5,
    ENCHANTING     = 5,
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
    SKINNING       = "skinning",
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
    rank = ns.SafeNum(rank, 0)
    if rank <= 0 then return false end
    if ns.GetSkillUnlock(skillName, rank) ~= nil then return true end
    if ns.SkillMilestones[rank] == true then return true end
    local cat = ns.ResolveSkillCategory(skillName)
    local grp = ns.SkillCadenceGroup[cat] or "crafting"
    local db = ns.EnsureDB()
    local step = (db.settings.skillSteps and db.settings.skillSteps[grp]) or ns.SkillTriggerStep[cat] or 20
    if step <= 0 then return false end -- 0 = Milestones Only
    -- Celebrate every single point only in the final 10 points of combat skills (291-300+)
    if grp == "combat" and rank >= 291 then
        return true
    end
    return (rank % step == 0)
end

-- Level-Up ("Ding!") quip generator (uses iconic milestone lines on 6, 10, 20, 30, 40, 50, 60!)
function ns.GenerateLevelUpLine(newLevel)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local safeNewLvl = ns.SafeNum(newLevel, 0)
    if safeNewLvl > 0 then
        local lvl = safeNewLvl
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
    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("levelup", ctx)
        if cLine then return cLine, "levelup" end
    end
    if att ~= "NEUTRAL" then
        if ns.LevelUpMilestones and ns.LevelUpMilestones[lvl] and (lvl ~= 6 or math.random() < 0.70) then
            local aMile = pickAttitudePool(att, "LEVEL_MILESTONE", ctx)
            if aMile then return aMile, "levelup" end
        end
        local pLvl = tryPickPartyQuip("LevelUp", ctx, att, 0.35)
        if pLvl then return pLvl, "levelup" end
        local aLine = pickAttitudePool(att, "LEVELUP", ctx)
        if aLine then return aLine, "levelup" end
    end

    -- Neutral voice: Mages hitting level 6 unlock Comprehension in WoW Forever!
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

    local pLvl = tryPickPartyQuip("LevelUp", ctx, att, 0.35)
    if pLvl then return pLvl, "levelup" end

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
--   When an Attitude is active, draws 100% from genuinely agent-written per-attitude pools!
function ns.GenerateHearthstoneLine()
    local ctx = ns.BuildSpeechContext()
    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("hearthstone", ctx)
        if cLine then return cLine, "hearthstone" end
    end
    local att = ns.GetEffectiveAttitude(ctx)

    local pHearth = tryPickPartyQuip("Hearthstone", ctx, att, 0.35)
    if pHearth then return pHearth, "hearthstone" end

    if att ~= "NEUTRAL" then
        if ctx.raw.hearthDest and ctx.raw.hearthDest ~= "" and math.random() < 0.35 then
            local aDest = pickAttitudePool(att, "HEARTHSTONE_DEST", ctx)
            if aDest then return aDest, "hearthstone" end
        end
        local aLine = pickAttitudePool(att, "HEARTHSTONE", ctx)
        if aLine then return aLine, "hearthstone" end
    end

    if ctx.raw.hearthDest and ctx.raw.hearthDest ~= "" and math.random() < 0.30 then
        if ns.HearthstoneWithDest then
            local destLine = ns.PickTemplatedLine(ns.HearthstoneWithDest, ctx)
            if destLine then return destLine, "hearthstone" end
        end
    end

    local pool = {}
    for _, v in ipairs(ns.HearthstoneStandard or {}) do
        pool[#pool + 1] = v
    end
    local rKey = ctx.raceFile
    if rKey == "Undead" then rKey = "Scourge" end
    if rKey and rKey:lower():find("skyborne", 1, true) then rKey = "Skyborne" end
    if ns.HearthstoneByRace and ns.HearthstoneByRace[rKey] then
        for _ = 1, 2 do
            for _, v in ipairs(ns.HearthstoneByRace[rKey]) do
                pool[#pool + 1] = v
            end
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

-- Detect current live travel state (taint-free & secret-safe)
function ns.GetTravelState()
    if UnitOnTaxi and UnitOnTaxi("player") then
        return "flight"
    end
    local speed = 0
    if GetUnitSpeed then
        local ok, spd = pcall(GetUnitSpeed, "player")
        if ok then speed = ns.SafeNum(spd, 0) end
    end
    if speed > 0.1 then
        if IsMounted and IsMounted() then
            return "riding"
        end
        return "running"
    end
    return nil
end

-- Phase keyword guards so takeoff never says "approaching/landing" and mid-flight stays scenic
local APPROACH_FLIGHT_WORDS = {
    "approach", "descend", "descent", "touch down", "touching down", "landing", "land gentle",
    "almost at", "almost there", "not long now", "drawing near", "peeking over", "nearly complete",
    "taking shape ahead", "alight", "perch", "last quiet moments", "come down", "stepping down",
    "stepping into", "set foot in", "right beneath our boots",
}

local TAKEOFF_FLIGHT_WORDS = {
    "takeoff", "taking off", "off the roost", "barely paid", "just left", "climbing clear",
    "leap from", "pull away", "rising out of", "departing", "farewell", "so long",
    "good-bye", "goodbye", "bye-bye", "shrinking astern", "fading astern", "left behind",
    "brisk climb", "leapt straight",
}

local function collectPhaseFilteredPool(out, pool, ctx, phase, requireApproach)
    if not pool or #pool == 0 then return end
    for i = 1, #pool do
        local rendered = ns.RenderTemplate(pool[i], ctx)
        if rendered then
            local low = rendered:lower()
            local isApp = hasAnyKeyword(low, APPROACH_FLIGHT_WORDS)
            local isTko = hasAnyKeyword(low, TAKEOFF_FLIGHT_WORDS)
            if requireApproach then
                if isApp and not isTko then
                    out[#out + 1] = rendered
                end
            elseif phase == "takeoff" then
                if not isApp then
                    out[#out + 1] = rendered
                end
            elseif phase == "midflight" then
                if not isApp and not isTko then
                    out[#out + 1] = rendered
                end
            else
                -- approach
                if not isTko then
                    out[#out + 1] = rendered
                end
            end
        end
    end
end

local function pickPhaseFilteredPool(pool, ctx, phase, requireApproach)
    if not pool or #pool == 0 then return nil end
    local eligible = {}
    collectPhaseFilteredPool(eligible, pool, ctx, phase, requireApproach)
    return ns.PickRandom(eligible)
end

-- Flight Path (Gryphon / Hippogryph / Wind Rider / Bat) RP quip generator:
--   phase = "takeoff" | "midflight" | "approach" | nil (auto-detects live flight phase!)
--   Uses live departure ({flightFrom}), destination ({flightTo}), lore-accurate beast ({flightMount}), & Attitude!
function ns.GenerateFlightLine(phase)
    local ctx = ns.BuildSpeechContext()
    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("flight", ctx)
        if cLine then return cLine, "flight" end
    end
    local att = ns.GetEffectiveAttitude(ctx)
    local F = ns.FlightQuips
    if not F then
        return "High above the dust and blades, with only strong wings and clouds for company.", "flight"
    end

    if not phase then
        phase = (ns.GetFlightPhase and ns.GetFlightPhase()) or nil
    end
    if not phase then
        -- Ground/preview mode: pick randomly across all 3 flight phases
        local phases = { "takeoff", "midflight", "approach" }
        phase = phases[math.random(1, #phases)]
    end
    ns.lastFlightContext = { phase = phase }

    local hasFrom = ctx.raw.flightFrom and ctx.raw.flightFrom ~= ""
    local hasTo = ctx.raw.flightTo and ctx.raw.flightTo ~= ""
    local mountPool = F.ByMount and F.ByMount[ctx.raw.flightMountKey]
    local A = (att ~= "NEUTRAL") and ns.AttitudeQuips and ns.AttitudeQuips[att] or nil

    -- Phase 1: APPROACH / LANDING (only when entering destination zone or previewing approach!)
    if phase == "approach" then
        if A then
            -- Combine all non-takeoff Attitude flight pools so rerolling on approach
            -- never loops on a tiny 1-2 line strict-keyword subset.
            local strictApp = {}
            local broadApp = {}
            local attExtra = F.Attitude and F.Attitude[att] or nil
            collectPhaseFilteredPool(strictApp, A.FLIGHT_ROUTE, ctx, "approach", true)
            collectPhaseFilteredPool(strictApp, A.FLIGHT, ctx, "approach", true)
            collectPhaseFilteredPool(strictApp, attExtra, ctx, "approach", true)
            collectPhaseFilteredPool(broadApp, A.FLIGHT_ROUTE, ctx, "approach", false)
            collectPhaseFilteredPool(broadApp, A.FLIGHT, ctx, "approach", false)
            collectPhaseFilteredPool(broadApp, attExtra, ctx, "approach", false)
            if #strictApp >= 6 and math.random() < 0.35 then
                local sLine = ns.PickRandom(strictApp)
                if sLine then return sLine, "flight" end
            end
            if #broadApp > 0 then
                local bLine = ns.PickRandom(broadApp)
                if bLine then return bLine, "flight" end
            end
        end
        if hasTo and F.Destination then
            local dLine = ns.PickTemplatedLine(F.Destination, ctx)
            if dLine then return dLine, "flight" end
        end
        local fallbackApp = F.General and pickPhaseFilteredPool(F.General, ctx, "approach", false)
        return fallbackApp or "Banking smoothly toward solid ground—another crossing nearly done.", "flight"
    end

    -- Phase 2: TAKEOFF / DEPARTURE (start of flight — NEVER approach/landing lines!)
    if phase == "takeoff" then
        if A then
            if hasFrom and hasTo and math.random() < 0.55 then
                local aRoute = pickPhaseFilteredPool(A.FLIGHT_ROUTE, ctx, "takeoff", false)
                if aRoute then return aRoute, "flight" end
            end
            local aFlight = pickPhaseFilteredPool(A.FLIGHT, ctx, "takeoff", false)
                or pickPhaseFilteredPool(A.FLIGHT_ROUTE, ctx, "takeoff", false)
            if aFlight then return aFlight, "flight" end
        end
        local line
        local r2 = math.random()
        if hasFrom and r2 < 0.55 and F.Departure then
            line = pickPhaseFilteredPool(F.Departure, ctx, "takeoff", false)
        elseif hasFrom and hasTo and r2 < 0.85 and F.Route then
            line = pickPhaseFilteredPool(F.Route, ctx, "takeoff", false)
        elseif mountPool then
            line = pickPhaseFilteredPool(mountPool, ctx, "takeoff", false)
        end
        if not line and F.Departure and hasFrom then
            line = pickPhaseFilteredPool(F.Departure, ctx, "takeoff", false)
        end
        if not line and F.General then
            line = pickPhaseFilteredPool(F.General, ctx, "takeoff", false)
        end
        return line or "Strong wings lift us clear of the roost and into the open wind.", "flight"
    end

    -- Phase 3: MID-FLIGHT / CRUISING (scenic sky & mount quips — NEVER takeoff or landing lines!)
    local atmFlight = tryPickAtmosphereChillLine(ctx, att, 0.14)
    if atmFlight then return atmFlight, "flight" end
    if A then
        if hasFrom and hasTo and math.random() < 0.40 then
            local aRoute = pickPhaseFilteredPool(A.FLIGHT_ROUTE, ctx, "midflight", false)
            if aRoute then return aRoute, "flight" end
        end
        local aFlight = pickPhaseFilteredPool(A.FLIGHT, ctx, "midflight", false)
            or ns.PickTemplatedLine(A.FLIGHT, ctx)
        if aFlight then return aFlight, "flight" end
    end

    local r = math.random()
    local line
    if hasFrom and hasTo and r < 0.40 and F.Route then
        line = pickPhaseFilteredPool(F.Route, ctx, "midflight", false)
    elseif r < 0.70 and mountPool then
        line = pickPhaseFilteredPool(mountPool, ctx, "midflight", false)
    elseif F.General then
        line = pickPhaseFilteredPool(F.General, ctx, "midflight", false)
    end
    if not line and F.General then
        line = pickPhaseFilteredPool(F.General, ctx, "midflight", false)
    end
    return line or "Strong wings beat steady against the high breeze.", "flight"
end

-- On-the-Road Travel RP quip generator (autorunning on foot, autoriding mounted, or flight path)
function ns.GenerateTravelLine(forceKind)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local kind = forceKind or ns.GetTravelState()
    if not kind then
        kind = (IsMounted and IsMounted()) and "riding" or "running"
    end

    if kind == "flight" then
        return ns.GenerateFlightLine()
    end

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("travel", ctx)
        if cLine then return cLine, "travel" end
    end

    local pTravel = tryPickPartyQuip("Travel", ctx, att, 0.35)
    if pTravel then return pTravel, "travel" end
    local atmTravel = tryPickAtmosphereChillLine(ctx, att, 0.15)
    if atmTravel then return atmTravel, "travel" end

    if att ~= "NEUTRAL" then
        local aKey = (kind == "riding") and "TRAVEL_RIDE" or "TRAVEL_RUN"
        local aLine = pickAttitudePool(att, aKey, ctx)
        if aLine then return aLine, "travel" end
    end

    local T = ns.TravelQuips or {}
    local pool = (kind == "riding") and T.Riding or T.Running
    local line = ns.PickTemplatedLine(pool, ctx)
    return line or "The road stretches long ahead, yet my stride holds steady.", "travel"
end

-- Forsaken Cannibalize RP quip generator
--   Preserves Cannibalize / Forsaken topic while voicing it in ANY chosen Attitude!
function ns.GenerateCannibalizeLine()
    local ctx = ns.BuildSpeechContext()
    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("cannibalize", ctx)
        if cLine then return cLine, "cannibalize" end
    end
    local att = ns.GetEffectiveAttitude(ctx)
    local pCann = tryPickPartyQuip("Cannibalize", ctx, att, 0.35)
    if pCann then return pCann, "cannibalize" end
    local C = ns.CannibalizeQuips
    if att ~= "NEUTRAL" then
        local aLine = pickAttitudePool(att, "CANNIBALIZE", ctx)
        if not aLine and C and C.Attitude and C.Attitude[att] then
            aLine = ns.PickTemplatedLine(C.Attitude[att], ctx)
        end
        if aLine then return aLine, "cannibalize" end
    end
    if not C then
        return "Waste not, want not—give me a moment to dine in peace.", "cannibalize"
    end
    local line = ns.PickTemplatedLine(C.General, ctx)
    return line or "Waste not, want not—give me a moment to dine in peace.", "cannibalize"
end

-- Zeppelin, Boat & Deeprun Tram Waiting / Riding RP quip generator
--   kind = "ZEPPELIN_WAIT" | "BOAT_WAIT" | "TRAM_WAIT" | "ZEPPELIN_RIDE" | "BOAT_RIDE" | "TRAM_RIDE" | nil
function ns.GenerateTransportLine(kind, hubName)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    if not kind and ns.GetCurrentTransportState then
        local detKind, detHub = ns.GetCurrentTransportState()
        if detKind then
            kind = detKind
            if not hubName or hubName == "" then hubName = detHub end
        end
    end
    if hubName and hubName ~= "" then
        ctx.raw.transportHub = hubName
        ctx.tokens.transportHub = hubName
    end

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("transport", ctx)
        if cLine then return cLine, "transport" end
    end

    local validKinds = {
        ZEPPELIN_WAIT = true, BOAT_WAIT = true, TRAM_WAIT = true,
        ZEPPELIN_RIDE = true, BOAT_RIDE = true, TRAM_RIDE = true,
    }
    if not kind or not validKinds[kind] then
        local fallbackKinds = { "ZEPPELIN_WAIT", "BOAT_WAIT", "TRAM_WAIT", "ZEPPELIN_RIDE", "BOAT_RIDE", "TRAM_RIDE" }
        kind = fallbackKinds[math.random(1, #fallbackKinds)]
    end
    ns.lastTransportContext = { kind = kind, hub = ctx.raw.transportHub or "" }
    local isRide = (kind:find("_RIDE", 1, true) ~= nil)

    local pTrans = tryPickPartyQuip("Transport", ctx, att, 0.35)
    if pTrans then return pTrans, "transport" end
    if not isRide then
        local atmWait = tryPickAtmosphereChillLine(ctx, att, 0.16)
        if atmWait then return atmWait, "transport" end
    end

    if att ~= "NEUTRAL" then
        local aLine = pickAttitudePool(att, isRide and "TRANSPORT_RIDE" or "TRANSPORT_WAIT", ctx)
        if aLine then return aLine, "transport" end
    end

    local T = ns.TransportQuips
    if not T then
        return "Patience is a traveler's quietest armor—the next departure will be along shortly.", "transport"
    end

    local line
    if ctx.raw.transportHub and ctx.raw.transportHub ~= "" and T.HUB_SPECIFIC and math.random() < 0.30 then
        line = ns.PickTemplatedLine(T.HUB_SPECIFIC, ctx)
    end
    if not line and T[kind] then
        line = ns.PickTemplatedLine(T[kind], ctx)
    end
    return line or "A brief pause at the landing before the next crossing carries us onward.", "transport"
end

-- Cozy Sleeping Bag RP quip generator (solo + partner-aware when sleeping with someone!)
function ns.GenerateSleepingBagLine(partnerOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local S = ns.SleepingBagQuips
    if not S then
        return "Nothing beats curling up inside a warm bedroll under open skies.", "sleepingbag"
    end

    local partner = (partnerOverride and partnerOverride ~= "") and partnerOverride or ctx.raw.sleepPartner
    if partner and partner ~= "" then
        ctx.raw.sleepPartner = partner
        ctx.tokens.sleepPartner = partner
    end
    ns.lastSleepContext = { partner = partner or "" }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("sleepingbag", ctx)
        if cLine then return cLine, "sleepingbag" end
    end

    local attTbl = (att ~= "NEUTRAL" and S.Attitude and S.Attitude[att]) or nil

    -- When sleeping WITH someone, 80% chance to speak directly to {sleepPartner}!
    if partner and partner ~= "" and math.random() < 0.80 then
        if attTbl and attTbl.Partner then
            local aPartner = ns.PickTemplatedLine(attTbl.Partner, ctx)
            if aPartner then return aPartner, "sleepingbag" end
        end
        if att == "NEUTRAL" and S.Partner then
            local pLine = ns.PickTemplatedLine(S.Partner, ctx)
            if pLine then return pLine, "sleepingbag" end
        end
    end

    -- Solo sleeping bag
    local atmBag = tryPickAtmosphereChillLine(ctx, att, 0.16)
    if atmBag then return atmBag, "sleepingbag" end
    if attTbl and attTbl.Solo then
        local aSolo = ns.PickTemplatedLine(attTbl.Solo, ctx)
        if aSolo then return aSolo, "sleepingbag" end
    end

    local pool = {}
    for _, v in ipairs(S.Solo or {}) do pool[#pool + 1] = v end
    local rKey = ctx.raceFile
    if rKey == "Undead" then rKey = "Scourge" end
    if rKey and rKey:lower():find("skyborne", 1, true) then rKey = "Skyborne" end
    if S.ByRace and S.ByRace[rKey] then
        for _ = 1, 2 do
            for _, v in ipairs(S.ByRace[rKey]) do pool[#pool + 1] = v end
        end
    end
    local line = ns.PickTemplatedLine(pool, ctx)
    return line or "Warm wool, crisp night air, and a welcome pause from the long road.", "sleepingbag"
end

-- Item-Aware Auction House Listing RP quip generator
function ns.GenerateAuctionLine(itemOverride, priceOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local A = ns.AuctionQuips
    if not A then
        return "Fresh goods on the auction ledger—may a shrewd buyer claim them swiftly!", "auction"
    end

    local item = (itemOverride and itemOverride ~= "") and itemOverride or ctx.raw.auctionItem
    local price = (priceOverride and priceOverride ~= "") and priceOverride or ctx.raw.auctionPrice
    ns.lastAuctionContext = { item = item or "", price = price or "" }
    if item and item ~= "" then
        ctx.raw.auctionItem = item
        ctx.tokens.auctionItem = ns.LookupItemLink and ns.LookupItemLink(item) or item
    end
    if price and price ~= "" then
        ctx.raw.auctionPrice = price
        ctx.tokens.auctionPrice = price
    end

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("auction", ctx)
        if cLine then return cLine, "auction" end
    end

    if att ~= "NEUTRAL" then
        if ctx.raw.auctionItem and ctx.raw.auctionItem ~= "" then
            if ctx.raw.auctionPrice and ctx.raw.auctionPrice ~= "" and A.AttitudePriced and A.AttitudePriced[att] and math.random() < 0.40 then
                local apLine = ns.PickTemplatedLine(A.AttitudePriced[att], ctx)
                if apLine then return apLine, "auction" end
            end
            if A.Attitude and A.Attitude[att] then
                local aLine = ns.PickTemplatedLine(A.Attitude[att], ctx)
                if aLine then return aLine, "auction" end
            end
        elseif A.AttitudeGeneral and A.AttitudeGeneral[att] then
            local agLine = ns.PickTemplatedLine(A.AttitudeGeneral[att], ctx)
            if agLine then return agLine, "auction" end
        elseif A.Attitude and A.Attitude[att] then
            ctx.raw.auctionItem = "fresh wares"
            ctx.tokens.auctionItem = "fresh wares"
            local aLine = ns.PickTemplatedLine(A.Attitude[att], ctx)
            if aLine then return aLine, "auction" end
        end
    end

    if ctx.raw.auctionItem and ctx.raw.auctionItem ~= "" then
        if ctx.raw.auctionPrice and ctx.raw.auctionPrice ~= "" and A.ItemPriced and math.random() < 0.30 then
            local pLine = ns.PickTemplatedLine(A.ItemPriced, ctx)
            if pLine then return pLine, "auction" end
        end
        if A.Item then
            local iLine = ns.PickTemplatedLine(A.Item, ctx)
            if iLine then return iLine, "auction" end
        end
    end

    local gLine = A.General and ns.PickTemplatedLine(A.General, ctx)
    return gLine or "Another fair offering posted to the auction ledger—let the bids begin!", "auction"
end

-- Location-Aware New Inn Home RP quip generator
local INN_HUB_PATTERNS = {
    { key = "STORMWIND",    match = { "stormwind", "trade district", "gilded rose", "pig and whistle" } },
    { key = "IRONFORGE",    match = { "ironforge", "stonefire" } },
    { key = "DARNASSUS",    match = { "darnassus", "craftsmen" } },
    { key = "ORGRIMMAR",    match = { "orgrimmar", "valley of strength" } },
    { key = "UNDERCITY",    match = { "undercity", "trade quarter" } },
    { key = "THUNDERBLUFF", match = { "thunder bluff", "spirit rise" } },
    { key = "BOOTYBAY",     match = { "booty bay", "salty sailor" } },
    { key = "GADGETZAN",    match = { "gadgetzan" } },
    { key = "RATCHET",      match = { "ratchet", "broken keel" } },
    { key = "CROSSROADS",   match = { "crossroads" } },
    { key = "GOLDSHIRE",    match = { "goldshire", "lion's pride" } },
    { key = "MENETHIL",     match = { "menethil", "deepwater" } },
    { key = "THERAMORE",    match = { "theramore" } },
    { key = "EVERLOOK",     match = { "everlook" } },
    { key = "KARGATH",      match = { "kargath" } },
    { key = "TARRENMILL",   match = { "tarren mill" } },
    { key = "ZEPHRAS",      match = { "zephras", "zephrun" } },
}

local function resolveInnHubKey(homeName, zoneName)
    local hay = ((homeName or "") .. " " .. (zoneName or "")):lower()
    for _, def in ipairs(INN_HUB_PATTERNS) do
        for _, m in ipairs(def.match) do
            if hay:find(m, 1, true) then
                return def.key
            end
        end
    end
    return nil
end

function ns.GenerateInnBindLine(homeOverride, prevOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local I = ns.InnBindQuips
    if not I then
        return "My hearthstone is newly bound—nothing beats a warm roof waiting ahead.", "innbind"
    end

    local home = (homeOverride and homeOverride ~= "") and homeOverride or ctx.raw.hearthDest
    if home and home ~= "" then
        ctx.raw.hearthDest = home
        ctx.raw.hearth = home
        ctx.tokens.hearth = home
        ctx.tokens.hearthDest = home
    end
    local prev = (prevOverride and prevOverride ~= "") and prevOverride or ctx.raw.prevHome
    if prev and prev ~= "" and home and prev:lower() ~= home:lower() then
        ctx.raw.prevHome = prev
        ctx.tokens.prevHome = prev
    else
        ctx.raw.prevHome = ""
        ctx.tokens.prevHome = ""
    end
    ns.lastInnBindContext = { home = home or "", prev = ctx.raw.prevHome or "" }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("innbind", ctx)
        if cLine then return cLine, "innbind" end
    end

    if att ~= "NEUTRAL" then
        if ctx.raw.prevHome ~= "" and I.AttitudeMoved and I.AttitudeMoved[att] and math.random() < 0.40 then
            local amLine = ns.PickTemplatedLine(I.AttitudeMoved[att], ctx)
            if amLine then return amLine, "innbind" end
        end
        if I.Attitude and I.Attitude[att] then
            local aLine = ns.PickTemplatedLine(I.Attitude[att], ctx)
            if aLine then return aLine, "innbind" end
        end
    end

    local hubKey = resolveInnHubKey(home, ctx.tokens.zone)
    if hubKey and I.ByHub and I.ByHub[hubKey] and math.random() < 0.35 then
        local hLine = ns.PickTemplatedLine(I.ByHub[hubKey], ctx)
        if hLine then return hLine, "innbind" end
    end

    if ctx.raw.prevHome ~= "" and I.MovedFrom and math.random() < 0.30 then
        local mLine = ns.PickTemplatedLine(I.MovedFrom, ctx)
        if mLine then return mLine, "innbind" end
    end

    local locLine = I.Location and ns.PickTemplatedLine(I.Location, ctx)
    return locLine or string.format("From tonight onward, %s is where my hearthstone calls home.", ctx.tokens.hearth), "innbind"
end

-- Party Member Heals You RP quip generator ({healerName}, {healSpell}, kind = "combat" | "hot" | "direct" | nil)
function ns.GeneratePartyHealLine(healerOverride, spellOverride, kind)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local H = ns.PartyHealQuips

    local healer = (healerOverride and healerOverride ~= "") and healerOverride
        or (ctx.raw.healerName and ctx.raw.healerName ~= "" and ctx.raw.healerName)
        or (ctx.raw.partyMember and ctx.raw.partyMember ~= "" and ctx.raw.partyMember)
        or "my healer"
    local spell = (spellOverride and spellOverride ~= "") and spellOverride
        or (ctx.raw.healSpell and ctx.raw.healSpell ~= "" and ctx.raw.healSpell)
        or ""

    ctx.raw.healerName = healer
    ctx.tokens.healerName = healer
    ctx.raw.healSpell = spell
    ctx.tokens.healSpell = spell
    ns.lastPartyHealContext = { healer = healer, spell = spell, kind = kind }
    if ctx.raw.partyMember == "" then
        ctx.raw.partyMember = healer
        ctx.tokens.partyMember = healer
    end

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("partyheal", ctx)
        if cLine then return cLine, "partyheal" end
    end

    if not H then
        return string.format("My thanks for the mend, %s!", healer), "partyheal"
    end

    if att ~= "NEUTRAL" and H.Attitude and H.Attitude[att] then
        local attH = H.Attitude[att]
        local subPool
        if type(attH) == "table" and (attH.Direct or attH.CombatSave or attH.ShieldOrHot) then
            if kind == "combat" and attH.CombatSave then
                subPool = attH.CombatSave
            elseif kind == "hot" and attH.ShieldOrHot then
                subPool = attH.ShieldOrHot
            else
                subPool = attH.Direct
            end
        else
            subPool = attH
        end
        local aLine = ns.PickTemplatedLine(subPool, ctx) or (type(attH) == "table" and attH.Direct and ns.PickTemplatedLine(attH.Direct, ctx))
        if aLine then return aLine, "partyheal" end
    end

    local pool
    if kind == "combat" and H.CombatSave then
        pool = H.CombatSave
    elseif kind == "hot" and H.ShieldOrHot then
        pool = H.ShieldOrHot
    else
        pool = H.Direct
    end
    local line = ns.PickTemplatedLine(pool, ctx) or ns.PickTemplatedLine(H.Direct, ctx)
    return line or string.format("My thanks for the mend, %s!", healer), "partyheal"
end

-- Map a friendly buff name to its RP family key
local function resolveRandoBuffFamily(buffName)
    local low = (buffName or ""):lower()
    if low:find("kings", 1, true) then return "KINGS" end
    if low:find("might", 1, true) then return "MIGHT" end
    if low:find("wisdom", 1, true) then return "WISDOM" end
    if low:find("intellect", 1, true) or low:find("brilliance", 1, true) then return "INTELLECT" end
    if low:find("fortitude", 1, true) then return "FORTITUDE" end
    if low:find("wild", 1, true) then return "WILD" end
    if low:find("thorns", 1, true) then return "THORNS" end
    if low:find("spirit", 1, true) or low:find("shadow protection", 1, true) or low:find("fear ward", 1, true) then return "SPIRIT_SHADOW" end
    return "UTILITY"
end

-- Stranger / Rando Drive-By Buff RP quip generator ({buffName}, optional {bufferName})
function ns.GenerateRandoBuffLine(buffOverride, bufferOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local R = ns.RandoBuffQuips

    local buff = (buffOverride and buffOverride ~= "") and buffOverride
        or (ctx.raw.buffName and ctx.raw.buffName ~= "" and ctx.raw.buffName)
        or "blessing"
    local buffer = (bufferOverride and bufferOverride ~= "") and bufferOverride
        or (ctx.raw.bufferName and ctx.raw.bufferName ~= "" and ctx.raw.bufferName)
        or ""

    ctx.raw.buffName = buff
    ctx.tokens.buffName = buff
    ctx.raw.bufferName = buffer
    ctx.tokens.bufferName = buffer
    ns.lastRandoBuffContext = { buff = buff, buffer = buffer }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("randobuff", ctx)
        if cLine then return cLine, "randobuff" end
    end

    if not R then
        return string.format("My thanks for the %s, kind stranger!", buff), "randobuff"
    end

    if att ~= "NEUTRAL" and R.Attitude and R.Attitude[att] then
        local attR = R.Attitude[att]
        if type(attR) == "table" and (attR.NamedStranger or attR.General) then
            if buffer ~= "" and attR.NamedStranger and math.random() < 0.60 then
                local nLine = ns.PickTemplatedLine(attR.NamedStranger, ctx)
                if nLine then return nLine, "randobuff" end
            end
            local aLine = attR.General and ns.PickTemplatedLine(attR.General, ctx)
            if aLine then return aLine, "randobuff" end
        else
            local aLine = ns.PickTemplatedLine(attR, ctx)
            if aLine then return aLine, "randobuff" end
        end
    end

    -- Neutral voice: named stranger or buff-specific flavor
    if buffer ~= "" and R.NamedStranger and math.random() < 0.55 then
        local nLine = ns.PickTemplatedLine(R.NamedStranger, ctx)
        if nLine then return nLine, "randobuff" end
    end

    local fam = resolveRandoBuffFamily(buff)
    if R.ByBuff and R.ByBuff[fam] and math.random() < 0.45 then
        local bLine = ns.PickTemplatedLine(R.ByBuff[fam], ctx)
        if bLine then return bLine, "randobuff" end
    end

    local line = R.General and ns.PickTemplatedLine(R.General, ctx)
    return line or string.format("My thanks for the %s, kind stranger!", buff), "randobuff"
end

-- Upon-Death RP quip generator (100+ lines per Attitude across all 10 attitudes: Neutral + 9 playable races!)
--   Circumstance-aware: killer ({killer}), fall, drown, party witness ({partyMember}), locale ({zone}/{subzone}), career deaths ({deaths})
function ns.GenerateDeathLine(killerOverride, causeOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local killer = (killerOverride ~= nil) and killerOverride or ((ns.lastDeathContext and ns.lastDeathContext.killer) or "")
    local cause = (causeOverride ~= nil and causeOverride ~= "") and causeOverride or ((ns.lastDeathContext and ns.lastDeathContext.cause) or "combat")
    ctx.raw.killer = killer
    ctx.tokens.killer = killer
    ctx.raw.deathCause = cause
    ctx.tokens.deathCause = cause
    ns.lastDeathContext = { killer = killer, cause = cause }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("death", ctx)
        if cLine then return cLine, "death" end
    end

    local DQ = ns.DeathQuips
    local D = DQ and (DQ[att] or DQ.NEUTRAL) or nil
    if not D then
        return "Tell the Spirit Healer I will be right along—just catching my breath on the ground first.", "death"
    end

    local line
    if cause == "fall" and D.Fall and math.random() < 0.72 then
        line = ns.PickTemplatedLine(D.Fall, ctx)
    elseif cause == "drown" and D.Drown and math.random() < 0.72 then
        line = ns.PickTemplatedLine(D.Drown, ctx)
    end

    if not line and ctx.raw.partyMember and ctx.raw.partyMember ~= "" and D.Party and math.random() < 0.28 then
        line = ns.PickTemplatedLine(D.Party, ctx)
    end

    if not line and killer ~= "" and D.Killer and math.random() < 0.50 then
        line = ns.PickTemplatedLine(D.Killer, ctx)
    end

    if not line and D.Locale and math.random() < 0.45 then
        line = ns.PickTemplatedLine(D.Locale, ctx)
    end

    if not line and D.General then
        line = ns.PickTemplatedLine(D.General, ctx)
    end
    if not line and D.Locale then
        line = ns.PickTemplatedLine(D.Locale, ctx)
    end

    return line or "Tell the Spirit Healer I will be right along—just catching my breath on the ground first.", "death"
end

-- Map 100+ WoW slash emote tokens to our 25 curated buckets in Data_Emotes.lua
ns.EMOTE_BUCKET_MAP = {
    FLIRT = "FLIRT",
    DANCE = "DANCE",
    SLEEP = "SLEEP", LAY = "SLEEP", LAYDOWN = "SLEEP", YAWN = "SLEEP", TIRED = "SLEEP",
    SILLY = "JOKE", JOKE = "JOKE",
    WAVE = "WAVE", HELLO = "WAVE", HI = "WAVE", GREET = "WAVE", HAIL = "WAVE", WELCOME = "WAVE",
    BYE = "BYE", FAREWELL = "BYE",
    CHEER = "CHEER", APPLAUD = "CHEER", CLAP = "CHEER", CONGRATULATE = "CHEER", GRATS = "CHEER", VICTORY = "CHEER", BRAVO = "CHEER", PRAISE = "CHEER",
    LAUGH = "LAUGH", LOL = "LAUGH", GIGGLE = "LAUGH", CHUCKLE = "LAUGH", CACKLE = "LAUGH", SNICKER = "LAUGH", GUFFAW = "LAUGH", ROFL = "LAUGH",
    THANK = "THANK", THANKS = "THANK", TY = "THANK",
    BOW = "BOW", CURTSEY = "BOW", KNEEL = "BOW", SALUTE = "BOW",
    HUG = "HUG", CUDDLE = "HUG", COMFORT = "HUG", PAT = "HUG", PET = "HUG", SOOTHE = "HUG", LOVE = "HUG",
    KISS = "KISS", BLOW = "KISS", WINK = "KISS", BLUSH = "KISS", SHY = "KISS", SEXY = "KISS",
    CRY = "CRY", SOB = "CRY", WEEP = "CRY", MOURN = "CRY", SIGH = "CRY", SAD = "CRY", PITY = "CRY", VIOLIN = "CRY",
    FLEX = "FLEX", STRONG = "FLEX", ROAR = "FLEX", GROWL = "FLEX",
    TAUNT = "TAUNT", CHICKEN = "TAUNT", RUDE = "TAUNT", MOCK = "TAUNT", INSULT = "TAUNT", SPIT = "TAUNT", THREATEN = "TAUNT", GLARE = "TAUNT", SCOWL = "TAUNT", ANGRY = "TAUNT", MAD = "TAUNT", SLAP = "TAUNT", RASPBERRY = "TAUNT",
    POKE = "POKE", BONK = "POKE", TICKLE = "POKE", TEASE = "POKE", PINCH = "POKE", TAP = "POKE", BOOP = "POKE",
    SORRY = "SORRY", APOLOGIZE = "SORRY", BEG = "SORRY", GROVEL = "SORRY", PLEAD = "SORRY", COWER = "SORRY", FEAR = "SORRY", SHIVER = "SORRY",
    PRAY = "PRAY", BLESS = "PRAY", MEDITATE = "PRAY",
    SMILE = "SMILE", GRIN = "SMILE", SMIRK = "SMILE", HAPPY = "SMILE", NOD = "SMILE", AGREE = "SMILE",
    PONDER = "PONDER", THINK = "PONDER", CURIOUS = "PONDER", SHRUG = "PONDER", CONFUSED = "PONDER", BOGGLE = "PONDER", HUH = "PONDER", SCRATCH = "PONDER",
    TOAST = "TOAST", DRUNK = "TOAST", BURP = "TOAST", HUNGRY = "TOAST", THIRSTY = "TOAST",
    POINT = "POINT", BECKON = "POINT", FOLLOWME = "POINT", CHARGE = "POINT", ATTACKTARGET = "POINT", INCOMING = "POINT", FLEE = "POINT", WAIT = "POINT", READY = "POINT", OPENFIRE = "POINT",
    TRAIN = "TRAIN", MOO = "TRAIN", BARK = "TRAIN", PURR = "TRAIN", MEOW = "TRAIN",
    NO = "NO", DISAGREE = "NO", SHAKE = "NO", FROWN = "NO", BORED = "NO", EYEBROW = "NO", EYEROLL = "NO", STARE = "NO", GLOWER = "NO",
    GASP = "SURPRISE", SURPRISED = "SURPRISE", AMAZE = "SURPRISE", AWE = "SURPRISE", WHISTLE = "SURPRISE", GOLFCLAP = "SURPRISE",
}

local EMOTE_ALL_BUCKETS = {
    "FLIRT", "DANCE", "SLEEP", "JOKE", "WAVE", "BYE", "CHEER", "LAUGH", "THANK", "BOW",
    "HUG", "KISS", "CRY", "FLEX", "TAUNT", "POKE", "SORRY", "PRAY", "SMILE", "PONDER",
    "TOAST", "POINT", "TRAIN", "NO", "SURPRISE",
}

-- Social Emote RP quip generator (Solo vs Targeted {emoteTarget}!)
function ns.GenerateEmoteLine(emoteToken, targetOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local bucket = emoteToken and ns.EMOTE_BUCKET_MAP[tostring(emoteToken):upper()] or nil
    if not bucket then
        if ns.EmoteQuips and emoteToken and ns.EmoteQuips[tostring(emoteToken):upper()] then
            bucket = tostring(emoteToken):upper()
        else
            bucket = EMOTE_ALL_BUCKETS[math.random(1, #EMOTE_ALL_BUCKETS)]
        end
    end

    local tgt = (targetOverride ~= nil) and targetOverride or ""
    if tgt == "" and UnitExists and UnitExists("target") and not (UnitIsUnit and UnitIsUnit("target", "player")) then
        local nm = UnitName and UnitName("target")
        if nm and not ns.IsSecret(nm) and type(nm) == "string" then
            tgt = nm:gsub("%-.*$", "")
        end
    end

    ctx.raw.emoteTarget = tgt
    ctx.tokens.emoteTarget = tgt
    ns.lastEmoteContext = { bucket = bucket, target = tgt }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("emotes", ctx)
        if cLine then return cLine, "emotes" end
    end

    if att ~= "NEUTRAL" and ns.EmoteQuipsAttitude and ns.EmoteQuipsAttitude[att] and ns.EmoteQuipsAttitude[att][bucket] then
        local AE = ns.EmoteQuipsAttitude[att][bucket]
        local aLine
        if tgt ~= "" and AE.Target then
            aLine = ns.PickTemplatedLine(AE.Target, ctx)
        end
        if not aLine and AE.Solo then
            aLine = ns.PickTemplatedLine(AE.Solo, ctx)
        end
        if aLine then return aLine, "emotes" end
    end

    local E = ns.EmoteQuips and ns.EmoteQuips[bucket]
    if not E then
        return "A lively moment along the roads of Azeroth!", "emotes"
    end

    local line
    if tgt ~= "" and E.Target then
        line = ns.PickTemplatedLine(E.Target, ctx)
    end
    if not line and E.Solo then
        line = ns.PickTemplatedLine(E.Solo, ctx)
    end
    return line or "A lively moment along the roads of Azeroth!", "emotes"
end

-- Can't Gather Yet (Herbalism / Mining / Skinning / Lockpicking skill too low!) RP quip generator
function ns.GenerateGatherFailLine(skillOverride, rankOverride, targetOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local reqSkill = (skillOverride and skillOverride ~= "") and skillOverride or "Herbalism"
    local reqRank = ns.SafeNum(rankOverride, 0)
    local gatherTarget = (targetOverride and targetOverride ~= "") and targetOverride or ""

    ctx.raw.reqSkill = reqSkill
    ctx.tokens.reqSkill = reqSkill
    ctx.raw.reqRank = reqRank
    ctx.tokens.reqRank = (reqRank > 0) and tostring(reqRank) or "a higher rank"
    ctx.raw.gatherTarget = gatherTarget
    ctx.tokens.gatherTarget = gatherTarget
    ns.lastGatherFailContext = { skill = reqSkill, rank = reqRank, target = gatherTarget }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("gatherfail", ctx)
        if cLine then return cLine, "gatherfail" end
    end

    local G = ns.GatherFailQuips
    if not G then
        return string.format("Not quite skilled enough for that yet—need more practice in %s!", reqSkill), "gatherfail"
    end

    if att ~= "NEUTRAL" and G.Attitude and G.Attitude[att] then
        local aLine = ns.PickTemplatedLine(G.Attitude[att], ctx)
        if aLine then return aLine, "gatherfail" end
    end

    local cat = ns.ResolveSkillCategory(reqSkill)
    local pool = G[cat] or G.General
    local line = ns.PickTemplatedLine(pool, ctx) or ns.PickTemplatedLine(G.General, ctx)
    return line or string.format("Not quite skilled enough for that yet—need more practice in %s!", reqSkill), "gatherfail"
end

-- Quest Progress (Slaying mob or Collecting item — item/mob-aware + progress-to-date!) RP quip generator
function ns.GenerateQuestProgressLine(kind, targetName, cur, max)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local qKind = (kind == "slay" or kind == "collect") and kind or "slay"
    local qTarget = (targetName and targetName ~= "") and targetName or "roadside nuisance"
    local qCur = ns.SafeNum(cur, 1)
    local qMax = math.max(qCur, ns.SafeNum(max, 8))
    local qLeft = math.max(0, qMax - qCur)
    local qProg = string.format("%d/%d", qCur, qMax)

    ctx.raw.questTarget = qTarget
    ctx.tokens.questTarget = (qKind == "collect" and ns.LookupItemLink) and ns.LookupItemLink(qTarget) or qTarget
    ctx.raw.questCur = qCur
    ctx.tokens.questCur = tostring(qCur)
    ctx.raw.questMax = qMax
    ctx.tokens.questMax = tostring(qMax)
    ctx.raw.questLeft = qLeft
    ctx.tokens.questLeft = tostring(qLeft)
    ctx.raw.questProgress = qProg
    ctx.tokens.questProgress = qProg
    ns.lastQuestProgContext = { kind = qKind, target = qTarget, cur = qCur, max = qMax, left = qLeft, progress = qProg }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("questprog", ctx)
        if cLine then return cLine, "questprog" end
    end

    local Q = ns.QuestProgressQuips
    if not Q then
        return string.format("Steady progress on %s (%s)!", qTarget, qProg), "questprog"
    end

    local isDone = (qCur >= qMax)
    if att ~= "NEUTRAL" and Q.Attitude and Q.Attitude[att] then
        local attQ = Q.Attitude[att]
        local subPool
        if type(attQ) == "table" and (attQ.Slay or attQ.Collect) then
            if qKind == "slay" then
                subPool = isDone and attQ.SlayComplete or attQ.Slay
            else
                subPool = isDone and attQ.CollectComplete or attQ.Collect
            end
        elseif not isDone then
            subPool = attQ
        end
        local aLine = subPool and ns.PickTemplatedLine(subPool, ctx)
        if aLine then return aLine, "questprog" end
    end

    local pool
    if qKind == "slay" then
        pool = isDone and Q.SlayComplete or Q.Slay
    else
        pool = isDone and Q.CollectComplete or Q.Collect
    end
    local line = ns.PickTemplatedLine(pool, ctx)
    return line or string.format("Steady progress on %s (%s)!", qTarget, qProg), "questprog"
end

-- Quest Ready to Turn In ({questTitle} as clickable Questie-style link, destination {questTurnIn}!) RP quip generator
function ns.GenerateQuestReadyLine(questTitle, turnInDest, questID, questLevel)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local qTitle = (questTitle and questTitle ~= "") and questTitle or "our latest errand"
    local qDest = (turnInDest and turnInDest ~= "") and turnInDest or ""
    local qID = ns.SafeNum(questID, 0)
    local qLvl = ns.SafeNum(questLevel, 0)

    local displayTitle = (qID > 0 and ns.BuildQuestLink) and ns.BuildQuestLink(qID, qTitle, qLvl) or qTitle
    ctx.raw.questTitle = qTitle
    ctx.tokens.questTitle = displayTitle
    ctx.raw.questTurnIn = qDest
    ctx.tokens.questTurnIn = qDest
    ns.lastQuestReadyContext = { title = qTitle, dest = qDest, id = qID, level = qLvl }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("questready", ctx)
        if cLine then return cLine, "questready" end
    end

    local QR = ns.QuestReadyQuips
    if not QR then
        return string.format("That wraps up '%s'—time to turn it in!", qTitle), "questready"
    end

    if att ~= "NEUTRAL" and QR.Attitude and QR.Attitude[att] then
        local attQR = QR.Attitude[att]
        local aLine
        if type(attQR) == "table" and (attQR.WithDest or attQR.General) then
            if qDest ~= "" and attQR.WithDest then
                aLine = ns.PickTemplatedLine(attQR.WithDest, ctx)
            end
            if not aLine and attQR.General then
                aLine = ns.PickTemplatedLine(attQR.General, ctx)
            end
        else
            aLine = ns.PickTemplatedLine(attQR, ctx)
        end
        if aLine then return aLine, "questready" end
    end

    local line
    if qDest ~= "" and QR.WithDest then
        line = ns.PickTemplatedLine(QR.WithDest, ctx)
    end
    if not line and QR.General then
        line = ns.PickTemplatedLine(QR.General, ctx)
    end
    return line or string.format("That wraps up '%s'—time to turn it in!", qTitle), "questready"
end

-- Long Autorun (>20s continuous travel) RP quip generator (OnFoot vs Mounted + Party + Atmosphere + 9 Attitudes!)
function ns.GenerateAutorunLine(mountedOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local isMounted = (mountedOverride ~= nil) and mountedOverride or (IsMounted and (IsMounted() and true or false) or false)
    ns.lastAutorunContext = { mounted = isMounted }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("autorun", ctx)
        if cLine then return cLine, "autorun" end
    end

    -- Party road banter (~25% when grouped) or Time-of-Day/Zone Atmosphere (~15%)
    local pTravel = tryPickPartyQuip("Travel", ctx, att, 0.25)
    if pTravel then return pTravel, "autorun" end
    local atmLine = tryPickAtmosphereChillLine(ctx, att, 0.15)
    if atmLine then return atmLine, "autorun" end

    local AR = ns.AutorunQuips
    if not AR then
        return ns.GenerateTravelLine(isMounted and "riding" or "running")
    end

    if att ~= "NEUTRAL" and AR.Attitude and AR.Attitude[att] then
        local aAtt = AR.Attitude[att]
        local aPool = (type(aAtt) == "table" and (isMounted and aAtt.Mounted or aAtt.OnFoot)) or aAtt
        local aLine = ns.PickTemplatedLine(aPool, ctx)
        if aLine then return aLine, "autorun" end
    end

    local pool = isMounted and AR.Mounted or AR.OnFoot
    local line = ns.PickTemplatedLine(pool, ctx)
    return line or "Mile after steady mile—my boots seem to know the road all on their own.", "autorun"
end

-- /follow RP quip generator (10 bespoke variations per playable Race Attitude + 10 Neutral, naming {followTarget}!)
function ns.GenerateFollowLine(targetOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local tgt = (targetOverride and targetOverride ~= "") and targetOverride
        or (ns.lastFollowContext and ns.lastFollowContext.target and ns.lastFollowContext.target ~= "" and ns.lastFollowContext.target)
        or (ctx.raw.partyMember and ctx.raw.partyMember ~= "" and ctx.raw.partyMember)
        or "my guide"
    tgt = tgt:gsub("%-.*$", "")

    ctx.raw.followTarget = tgt
    ctx.tokens.followTarget = tgt
    ns.lastFollowContext = { target = tgt }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("follow", ctx)
        if cLine then return cLine, "follow" end
    end

    local FQ = ns.FollowQuips
    local pool = FQ and (FQ[att] or FQ.NEUTRAL) or nil
    local line = pool and ns.PickTemplatedLine(pool, ctx) or nil
    if line then
        return line, "follow"
    end
    return string.format("Lead the way, %s—I am right on your heels!", tgt), "follow"
end

-- Honorable Kill (/yell) RP quip generator (20 bespoke battle-yells per Attitude across all 10 voices!)
function ns.GenerateHonorKillLine(victimOverride, rankOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local victim = (victimOverride ~= nil) and tostring(victimOverride) or ((ns.lastHonorKillContext and ns.lastHonorKillContext.victim) or "")
    victim = victim:gsub("%-.*$", "")
    local rank = (rankOverride ~= nil) and tostring(rankOverride) or ((ns.lastHonorKillContext and ns.lastHonorKillContext.rank) or "")

    ctx.raw.hkTarget = victim
    ctx.tokens.hkTarget = victim
    ctx.raw.hkRank = rank
    ctx.tokens.hkRank = rank
    ns.lastHonorKillContext = { victim = victim, rank = rank }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("honorkill", ctx)
        if cLine then return cLine, "honorkill" end
    end

    local HK = ns.HonorKillQuips
    local pool = HK and (HK[att] or HK.NEUTRAL) or nil
    local line = pool and ns.PickTemplatedLine(pool, ctx) or nil
    if line then
        return line, "honorkill"
    end
    if victim ~= "" then
        return string.format("Yield the field, %s—honor and steel decide this ground!", victim), "honorkill"
    end
    return "Honor and steel decide this field—who steps up next?!", "honorkill"
end

-- Click-free Guild chat Honorable Kill announcement generator (20 variations ending in [Quippy]!)
function ns.GenerateHonorKillGuildLine(victimOverride, rankOverride)
    local ctx = ns.BuildSpeechContext()
    local victim = (victimOverride ~= nil) and tostring(victimOverride) or ((ns.lastHonorKillContext and ns.lastHonorKillContext.victim) or "")
    victim = victim:gsub("%-.*$", "")
    local rank = (rankOverride ~= nil) and tostring(rankOverride) or ((ns.lastHonorKillContext and ns.lastHonorKillContext.rank) or "")

    ctx.raw.hkTarget = victim
    ctx.tokens.hkTarget = victim
    ctx.raw.hkRank = rank
    ctx.tokens.hkRank = rank

    local line = ns.HonorKillGuildQuips and ns.PickTemplatedLine(ns.HonorKillGuildQuips, ctx) or nil
    if line then
        return line
    end
    if victim ~= "" then
        return string.format("Just laid %s low in %s—for the guild! [Quippy]", victim, ctx.tokens.zone)
    end
    return string.format("Scored a clean honorable kill out in %s—for the guild! [Quippy]", ctx.tokens.zone)
end

-- Curated WoW Forever skill assortment for varied skill-up previews
local SKILL_PREVIEW_SHOWCASE = {
    { "Herbalism", 70 },      -- Briarthorn
    { "Herbalism", 125 },     -- Kingsblood
    { "Herbalism", 270 },     -- Dreamfoil
    { "Mining", 125 },        -- Iron Deposits
    { "Mining", 275 },        -- Rich Thorium
    { "Skinning", 200 },      -- Artisan Skinning
    { "Fishing", 225 },       -- Nat Pagle / Artisan
    { "Cooking", 175 },       -- Turtle Bisque & Roast Raptor
    { "Cooking", 250 },       -- Nightfin Soup
    { "First Aid", 110 },     -- Healing Potions (Forever!)
    { "First Aid", 155 },     -- Greater Healing Potions
    { "Alchemy", 60 },        -- Swiftness Potions
    { "Alchemy", 275 },       -- Transmute: Arcanite
    { "Blacksmithing", 200 }, -- Artisan Blacksmithing
    { "Engineering", 150 },   -- Explosive Sheep
    { "Enchanting", 265 },    -- Fiery Weapon
    { "Tailoring", 230 },     -- Mooncloth
    { "Leatherworking", 250 },-- Devilsaur Gauntlets
    { "Lockpicking", 175 },   -- Scarlet Monastery doors
    { "Swords", 200 },
    { "Maces", 200 },
    { "Defense", 225 },
}

local lastPreviewSkillName = nil

function ns.PickAssortedSkill(preferOwn)
    local ownSkills = {}
    local seen = {}

    local function addOwn(sName, sRank)
        if not sName or sName == "" or not sRank or sRank <= 0 then return end
        local low = sName:lower()
        -- Only keep skills that map cleanly to a real Quippy skill category (exclude languages/class/armor)
        if not ns.SkillCategories[low] then return end
        if not seen[low] then
            seen[low] = true
            ownSkills[#ownSkills + 1] = { sName, math.floor(sRank) }
        end
    end

    -- Scan live WoW skill lines (professions, secondary, weapons, defense, lockpicking, comprehension)
    if GetNumSkillLines and GetSkillLineInfo then
        local n = ns.SafeNum(GetNumSkillLines(), 0)
        for i = 1, n do
            local sName, isHeader, _, sRank = GetSkillLineInfo(i)
            if not isHeader and not ns.IsSecret(sName) and type(sName) == "string" then
                addOwn(sName, ns.SafeNum(sRank, 0))
            end
        end
    end

    -- Also include any persisted career skills
    local _, st = ns.EnsureDB()
    if st and st.skills then
        for sName, sRank in pairs(st.skills) do
            addOwn(sName, tonumber(sRank) or 0)
        end
    end

    local pool
    if preferOwn and #ownSkills > 0 then
        pool = ownSkills
    elseif #ownSkills > 0 and math.random() < 0.50 then
        pool = ownSkills
    else
        pool = SKILL_PREVIEW_SHOWCASE
    end

    -- Avoid picking the exact same skill name twice in a row
    local choice = pool[math.random(1, #pool)]
    if #pool > 1 and lastPreviewSkillName then
        for _ = 1, 8 do
            if choice[1] ~= lastPreviewSkillName then break end
            choice = pool[math.random(1, #pool)]
        end
    end
    lastPreviewSkillName = choice[1]
    return choice[1], choice[2]
end

-- Returns true if the given trigger category applies to the current character's race & class.
-- Hides race/class-exclusive triggers (Cannibalize -> Undead, Polymorph -> Mage, Pet Training -> Hunter/Warlock)
-- from characters who cannot use them.
function ns.IsTriggerEligibleForPlayer(key)
    if key == "cannibalize" then
        local rLoc, rFile
        if UnitRace then rLoc, rFile = UnitRace("player") end
        local rf = ns.SafeStr(rFile, ""):lower()
        local rl = ns.SafeStr(rLoc, ""):lower()
        return rf:find("scourge", 1, true) ~= nil
            or rf:find("undead", 1, true) ~= nil
            or rl:find("undead", 1, true) ~= nil
            or rl:find("forsaken", 1, true) ~= nil
    elseif key == "polymorph" then
        local _, cFile
        if UnitClass then _, cFile = UnitClass("player") end
        return ns.SafeStr(cFile, ""):upper() == "MAGE"
    elseif key == "pettrain" then
        local _, cFile
        if UnitClass then _, cFile = UnitClass("player") end
        local cf = ns.SafeStr(cFile, ""):upper()
        return cf == "HUNTER" or cf == "WARLOCK"
    end
    return true
end

local lastPreviewCategory = nil

-- Assorted Attitude Preview: cycles randomly across campfire, level-up, hearthstone, flight,
-- travel, transport, food, eat, drink, skill-ups (+ Cannibalize for Undead / Polymorph for Mage!)
function ns.GenerateAttitudePreview()
    local ctx = ns.BuildSpeechContext()
    local cats = {
        { mode = "campfire",    fn = function() return ns.GenerateCampfireLine() end },
        { mode = "starter",     fn = function() return ns.GenerateCampfireLine("starter") end },
        { mode = "levelup",     fn = function() return ns.GenerateLevelUpLine() end },
        { mode = "hearthstone", fn = function() return ns.GenerateHearthstoneLine() end },
        { mode = "flight",      fn = function() return ns.GenerateFlightLine() end },
        { mode = "travel",      fn = function() return ns.GenerateTravelLine() end },
        { mode = "transport",   fn = function() return ns.GenerateTransportLine() end },
        { mode = "sleepingbag", fn = function() return ns.GenerateSleepingBagLine() end },
        { mode = "auction",     fn = function() return ns.GenerateAuctionLine("Linen Cloth", "15s") end },
        { mode = "innbind",     fn = function() return ns.GenerateInnBindLine() end },
        { mode = "partyheal",   fn = function() return ns.GeneratePartyHealLine("Aldric", "Flash Heal", "direct") end },
        { mode = "randobuff",   fn = function()
            local sampleBuffs = { "Blessing of Kings", "Arcane Intellect", "Power Word: Fortitude", "Mark of the Wild", "Thorns" }
            return ns.GenerateRandoBuffLine(sampleBuffs[math.random(1, #sampleBuffs)])
        end },
        { mode = "death",       fn = function() return ns.GenerateDeathLine("Defias Pillager", "combat") end },
        { mode = "honorkill",   fn = function() return ns.GenerateHonorKillLine("Vanguard") end },
        { mode = "food",        fn = function() return ns.GenerateFoodLine() end },
        { mode = "eat",         fn = function() return ns.GenerateEatDrinkLine("eat") end },
        { mode = "drink",       fn = function() return ns.GenerateEatDrinkLine("drink") end },
        { mode = "skillup",     fn = function() local sn, sr = ns.PickAssortedSkill(false); return ns.GenerateSkillUpLine(sn, sr) end },
    }
    local rf = (ctx.raceFile or ""):lower()
    if rf:find("scourge", 1, true) or rf:find("undead", 1, true) then
        cats[#cats + 1] = { mode = "cannibalize", fn = function() return ns.GenerateCannibalizeLine() end }
    end
    if ctx.classFile == "MAGE" then
        cats[#cats + 1] = { mode = "polymorph", fn = function() return ns.GeneratePolymorphLine() end }
    end

    local pick = cats[math.random(1, #cats)]
    if #cats > 1 and lastPreviewCategory then
        for _ = 1, 8 do
            if pick.mode ~= lastPreviewCategory then break end
            pick = cats[math.random(1, #cats)]
        end
    end
    lastPreviewCategory = pick.mode
    local line = pick.fn()
    return line, pick.mode
end

-- Arbitrary quip generator for plain `/quip` when idle (avoids active eating/drinking & city-campfire incongruity!)
function ns.GenerateArbitraryLine()
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local choices = {
        function() return ns.GenerateCampfireLine("starter") end,
    }
    if att == "NEUTRAL" then
        choices[#choices + 1] = function() return ns.GenerateCampfireLine("data") end
        choices[#choices + 1] = function() return ns.GenerateCampfireLine("fireside") end
    else
        choices[#choices + 1] = function() return ns.GenerateTravelLine("running") end
        choices[#choices + 1] = function() return ns.GenerateCampfireLine("starter") end
    end
    local sName, sRank = ns.PickAssortedSkill(true)
    if sName and sName ~= "" and (sRank or 0) > 0 then
        choices[#choices + 1] = function() return ns.GenerateSkillUpLine(sName, sRank) end
    end
    local fn = choices[math.random(1, #choices)]
    local line = fn()
    return line, "arbitrary"
end

-- Skill-up quip picker (supports exact unlock callouts + 100 quips per skill category + 100 grand milestones + Attitudes)
function ns.GenerateSkillUpLine(skillName, skillRank)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    if skillName and skillName ~= "" then
        ctx.raw.skill = skillName
        ctx.tokens.skill = skillName
    end
    if skillRank and tonumber(skillRank) then
        ctx.raw.skillRank = tonumber(skillRank)
        ctx.tokens.skillRank = tostring(tonumber(skillRank))
    end
    ns.lastSkillContext = { name = ctx.raw.skill or "", rank = tonumber(ctx.raw.skillRank) or 0 }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("skillup", ctx)
        if cLine then return cLine, "skillup" end
    end

    local cat = ns.ResolveSkillCategory(ctx.tokens.skill)
    local rank = tonumber(ctx.raw.skillRank) or 0
    local unlock = ns.GetSkillUnlock(ctx.tokens.skill, rank)

    -- If this exact rank unlocks a specific herb, ore, recipe, lockbox, or tier (e.g. 70 Herbalism -> Briarthorn),
    -- explicitly celebrate what we can now get (in the character's chosen Attitude)!
    if unlock and unlock ~= "" then
        ctx.raw.skillUnlock = unlock
        ctx.tokens.skillUnlock = unlock
        local uKind
        if cat == "LOCKPICKING" then
            uKind = "LOCK"
        elseif unlock:find("training") or unlock:find("book") or unlock:find("challenge") or unlock:find("Journeyman") or unlock:find("Expert") or unlock:find("Artisan") then
            -- Trainer/book/quest tier unlocks (even for Skinning/Fishing) use trainer-ready phrasing!
            uKind = "CRAFT"
        elseif cat == "HERBALISM" or cat == "MINING" or cat == "SKINNING" or cat == "FISHING" then
            uKind = "GATHER"
        else
            uKind = "CRAFT"
        end
        if att ~= "NEUTRAL" then
            local aUnlock = pickAttitudePool(att, "SKILL_UNLOCK_" .. uKind, ctx)
            if aUnlock then return aUnlock, "skillup" end
        end
        local uLine = ns.PickTemplatedLine(ns.SkillUnlockQuips[uKind], ctx)
        if uLine then return uLine, "skillup" end
    end

    -- On Herbalism skill-ups where we know the exact herb just picked:
    --   If player ALSO has Alchemy: 35% herb+Alchemy recipe quip, 25% herb-picked quip, 40% general Herbalism pool
    --   Otherwise: 45% herb-picked quip, 55% general Herbalism pool
    if cat == "HERBALISM" and ctx.raw.pickedHerb and ctx.raw.pickedHerb ~= "" then
        local r = math.random()
        if ctx.raw.herbCraft and ctx.raw.herbCraft ~= "" then
            if r < 0.35 then
                local alchLine = (att ~= "NEUTRAL" and pickAttitudePool(att, "HERB_ALCHEMY", ctx))
                    or (att == "NEUTRAL" and ns.HerbAlchemyQuips and ns.PickTemplatedLine(ns.HerbAlchemyQuips, ctx))
                if alchLine then return alchLine, "skillup" end
            elseif r < 0.60 then
                local herbLine = (att ~= "NEUTRAL" and pickAttitudePool(att, "HERB_PICKED", ctx))
                    or (att == "NEUTRAL" and ns.HerbPickedQuips and ns.PickTemplatedLine(ns.HerbPickedQuips, ctx))
                if herbLine then return herbLine, "skillup" end
            end
        elseif r < 0.45 then
            local herbLine = (att ~= "NEUTRAL" and pickAttitudePool(att, "HERB_PICKED", ctx))
                or (att == "NEUTRAL" and ns.HerbPickedQuips and ns.PickTemplatedLine(ns.HerbPickedQuips, ctx))
            if herbLine then return herbLine, "skillup" end
        end
    end

    local isMilestone = ns.SkillMilestones[rank] == true
    local S = ns.SkillQuips or {}

    if att ~= "NEUTRAL" then
        if isMilestone and math.random() < 0.55 then
            local aMile = pickAttitudePool(att, "SKILL_MILESTONE", ctx)
            if aMile then return aMile, "skillup" end
        end
        local aKey
        if cat == "HERBALISM" or cat == "MINING" or cat == "SKINNING" or cat == "FISHING" then
            aKey = "SKILLUP_GATHER"
        elseif cat == "WEAPONS" or cat == "WANDS" or cat == "RANGED" or cat == "DEFENSE" or cat == "COMPREHENSION" or cat == "LOCKPICKING" then
            aKey = "SKILLUP_COMBAT"
        else
            aKey = "SKILLUP_CRAFT"
        end
        local aLine = pickAttitudePool(att, aKey, ctx)
        if aLine then return aLine, "skillup" end
    end

    -- Neutral voice: on major milestones (50, 75, 100, 150, 200, 225, 250, 275, 300), blend grand milestone quips (50%)
    if isMilestone and S.MILESTONES and math.random() < 0.50 then
        local mLine = ns.PickTemplatedLine(S.MILESTONES, ctx)
        if mLine then return mLine, "skillup" end
    end

    local pool = S[cat] or S.DEFENSE or S.MILESTONES
    local line = ns.PickTemplatedLine(pool, ctx)
    if not line and S.MILESTONES then
        line = ns.PickTemplatedLine(S.MILESTONES, ctx)
    end
    return line or string.format("Steadier hands and keener craft—practice always pays off. (%s %s)", ctx.tokens.skill, ctx.tokens.skillRank), "skillup"
end

-- =========================================================================
-- CLASS & PET TRAINING QUIPS (Rich Shift-Click Spell Links + 10 Attitudes)
-- =========================================================================

local ICONIC_CLASS_SPELLS = {
    WARRIOR = "Heroic Strike",
    PALADIN = "Seal of Righteousness",
    HUNTER  = "Arcane Shot",
    ROGUE   = "Sinister Strike",
    PRIEST  = "Power Word: Fortitude",
    SHAMAN  = "Lightning Bolt",
    MAGE    = "Fireball",
    WARLOCK = "Shadow Bolt",
    DRUID   = "Moonfire",
}

local ICONIC_PET_SPELLS = {
    HUNTER  = "Growl",
    WARLOCK = "Torment",
}

local function isValidSpellHyperlink(lk)
    if type(lk) ~= "string" or lk == "" then return false end
    if lk:find("^|c%x%x%x%x%x%x%x%x|Hspell:%d+[^|]*|h%[[^%]]+%]|h|r$") then return true end
    if lk:find("^|cn[^|:]+:|Hspell:%d+[^|]*|h%[[^%]]+%]|h|r$") then return true end
    if lk:find("^|Hspell:%d+[^|]*|h%[[^%]]+%]|h$") then return true end
    return false
end

local function fetchBlizzardSpellLink(idOrName, rankText)
    if not idOrName or idOrName == "" then return nil end
    if C_Spell and C_Spell.GetSpellLink then
        local ok, lk = pcall(C_Spell.GetSpellLink, idOrName)
        if ok and isValidSpellHyperlink(lk) then return lk end
    end
    if GetSpellLink then
        if rankText and rankText ~= "" and type(idOrName) == "string" then
            local ok, lk = pcall(GetSpellLink, idOrName, rankText)
            if ok and isValidSpellHyperlink(lk) then return lk end
        end
        local ok, lk = pcall(GetSpellLink, idOrName)
        if ok and isValidSpellHyperlink(lk) then return lk end
    end
    return nil
end

local function findSpellIDInSpellbook(baseName, rankText, isPet)
    if not baseName or baseName == "" then return nil end
    local wantLow = baseName:lower()
    local wantRankLow = (rankText and rankText ~= "") and rankText:lower() or nil
    local fallbackID = nil

    -- Modern C_SpellBook API (WoW Forever / 11.x+ compatible)
    if C_SpellBook and C_SpellBook.GetSpellBookItemName and C_SpellBook.GetSpellBookItemInfo then
        local bank = (isPet and Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Pet)
            or (Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player)
            or (isPet and 1 or 0)
        local maxSlots = 0
        if isPet and C_SpellBook.HasPetSpells then
            local ok, num = pcall(C_SpellBook.HasPetSpells)
            if ok and type(num) == "number" then maxSlots = num end
        elseif not isPet and C_SpellBook.GetNumSpellBookSkillLines and C_SpellBook.GetSpellBookSkillLineInfo then
            local okN, numTabs = pcall(C_SpellBook.GetNumSpellBookSkillLines)
            if okN and type(numTabs) == "number" then
                for tab = 1, numTabs do
                    local okT, info = pcall(C_SpellBook.GetSpellBookSkillLineInfo, tab)
                    if okT and type(info) == "table" and info.itemIndexOffset and info.numSpellBookItems then
                        local top = info.itemIndexOffset + info.numSpellBookItems
                        if top > maxSlots then maxSlots = top end
                    end
                end
            end
        end
        for slot = 1, maxSlots do
            local okN, sName, sSub = pcall(C_SpellBook.GetSpellBookItemName, slot, bank)
            if okN and type(sName) == "string" and sName:lower() == wantLow then
                local okI, info = pcall(C_SpellBook.GetSpellBookItemInfo, slot, bank)
                local sid = (okI and type(info) == "table") and (info.spellID or info.actionID) or nil
                if sid and sid > 0 then
                    if not wantRankLow or (type(sSub) == "string" and sSub:lower() == wantRankLow) then
                        return sid
                    end
                    fallbackID = sid
                end
            end
        end
    end

    -- Classic SpellBook API fallback
    if GetSpellBookItemName and GetSpellBookItemInfo then
        local bookType = isPet and (BOOKTYPE_PET or "pet") or (BOOKTYPE_SPELL or "spell")
        local maxSlots = 0
        if isPet and HasPetSpells then
            local ok, num = pcall(HasPetSpells)
            if ok and type(num) == "number" then maxSlots = num end
        elseif not isPet and GetNumSpellTabs and GetSpellTabInfo then
            local okN, numTabs = pcall(GetNumSpellTabs)
            if okN and type(numTabs) == "number" then
                for tab = 1, numTabs do
                    local okT, _, _, offset, numSlots = pcall(GetSpellTabInfo, tab)
                    if okT and offset and numSlots then
                        local top = offset + numSlots
                        if top > maxSlots then maxSlots = top end
                    end
                end
            end
        end
        for slot = 1, maxSlots do
            local okN, sName, sSub = pcall(GetSpellBookItemName, slot, bookType)
            if okN and type(sName) == "string" and sName:lower() == wantLow then
                local okI, stype, sid = pcall(GetSpellBookItemInfo, slot, bookType)
                if okI and (stype == "SPELL" or stype == "PETACTION") and type(sid) == "number" and sid > 0 then
                    if not wantRankLow or (type(sSub) == "string" and sSub:lower() == wantRankLow) then
                        return sid
                    end
                    fallbackID = sid
                end
            end
        end
    end
    return fallbackID
end

-- Returns a real Blizzard Shift-click spell link (|cff71d5ff|Hspell:...|h[Name]|h|r) when available,
-- or safely falls back to plain "Spell Name" without ever double-wrapping an existing hyperlink!
function ns.ResolveSpellLink(spellID, spellName, isPet)
    local rawName = ns.SafeStr(spellName, "")
    local sid = (type(spellID) == "number" and spellID > 0) and spellID or nil

    -- If caller passed a raw Blizzard hyperlink (e.g. from CHAT_MSG_SYSTEM or /quip train <shift-click>),
    -- extract its embedded spellID and plain display label instead of wrapping escape codes in [...]!
    if rawName:find("|Hspell:", 1, true) then
        if not sid then
            local embID = rawName:match("|Hspell:(%d+)")
            if embID then sid = tonumber(embID) end
        end
        local embLabel = rawName:match("|h%[([^%]]+)%]|h")
        if embLabel and embLabel ~= "" then
            rawName = embLabel
        end
    end
    local cleanName = rawName
        :gsub("|c%x%x%x%x%x%x%x%x", "")
        :gsub("|cn[^|:]+:", "")
        :gsub("|r", "")
        :gsub("|H[^|]*|h", "")
        :gsub("|h", "")
        :gsub("^%s*(.-)%s*$", "%1")
        :gsub("%.$", "")

    local baseName, rankText = cleanName:match("^(.-)%s*%(([^%)]+)%)$")
    baseName = (baseName and baseName ~= "") and baseName or cleanName

    if sid and baseName == "" then
        if C_Spell and C_Spell.GetSpellInfo then
            local ok, info = pcall(C_Spell.GetSpellInfo, sid)
            if ok and type(info) == "table" and info.name then baseName = ns.SafeStr(info.name, "") end
        elseif GetSpellInfo then
            local ok, n = pcall(GetSpellInfo, sid)
            if ok and n then baseName = ns.SafeStr(n, "") end
        end
    end
    if sid and (not rankText or rankText == "") then
        if C_Spell and C_Spell.GetSpellSubtext then
            local ok, sub = pcall(C_Spell.GetSpellSubtext, sid)
            if ok and type(sub) == "string" and sub ~= "" then rankText = sub end
        elseif GetSpellSubtext then
            local ok, sub = pcall(GetSpellSubtext, sid)
            if ok and type(sub) == "string" and sub ~= "" then rankText = sub end
        end
    end

    local link = nil
    if sid then
        link = fetchBlizzardSpellLink(sid)
    end
    if not link and baseName ~= "" then
        local bookID = findSpellIDInSpellbook(baseName, rankText, isPet)
        if bookID then
            link = fetchBlizzardSpellLink(bookID)
        end
    end
    if not link and baseName ~= "" then
        link = fetchBlizzardSpellLink(baseName, rankText)
    end

    if link then
        if rankText and rankText ~= "" and not link:lower():find(rankText:lower(), 1, true) then
            return link .. " (" .. rankText .. ")"
        end
        return link
    end

    if cleanName ~= "" then
        return cleanName
    end
    return "a new ability"
end

function ns.PickSampleTrainedSpell(isPet, classFile)
    local cls = (classFile and classFile ~= "") and classFile:upper() or select(2, UnitClass("player")) or "WARRIOR"
    -- Try picking a real known spell from the player's spellbook so /quip train renders a LIVE clickable link!
    local candidates = {}
    if GetSpellBookItemName and GetSpellBookItemInfo then
        local bookType = isPet and (BOOKTYPE_PET or "pet") or (BOOKTYPE_SPELL or "spell")
        local maxSlots = 0
        if isPet and HasPetSpells then
            local ok, num = pcall(HasPetSpells)
            if ok and type(num) == "number" then maxSlots = num end
        elseif not isPet and GetNumSpellTabs and GetSpellTabInfo then
            local okN, numTabs = pcall(GetNumSpellTabs)
            if okN and type(numTabs) == "number" then
                for tab = 2, numTabs do -- skip tab 1 (General/racial/professions) when possible
                    local okT, _, _, offset, numSlots = pcall(GetSpellTabInfo, tab)
                    if okT and offset and numSlots then
                        local top = offset + numSlots
                        if top > maxSlots then maxSlots = top end
                    end
                end
            end
        end
        for slot = 1, maxSlots do
            local okI, stype, sid = pcall(GetSpellBookItemInfo, slot, bookType)
            if okI and (stype == "SPELL" or stype == "PETACTION") and type(sid) == "number" and sid > 0 then
                local okN, sName, sSub = pcall(GetSpellBookItemName, slot, bookType)
                if okN and type(sName) == "string" and sName ~= "" then
                    local disp = (type(sSub) == "string" and sSub ~= "") and (sName .. " (" .. sSub .. ")") or sName
                    candidates[#candidates + 1] = { id = sid, name = disp }
                end
            end
        end
    end
    if #candidates > 0 then
        local pick = candidates[math.random(#candidates)]
        return ns.ResolveSpellLink(pick.id, pick.name, isPet)
    end
    local fallback = isPet
        and (ICONIC_PET_SPELLS[cls == "WARLOCK" and "WARLOCK" or "HUNTER"] or "Growl")
        or (ICONIC_CLASS_SPELLS[cls] or "Heroic Strike")
    return ns.ResolveSpellLink(nil, fallback, isPet)
end

function ns.GenerateClassTrainingLine(spellDisplay, classOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local cls = (classOverride and classOverride ~= "") and classOverride:upper() or (ctx.classFile or "WARRIOR")
    local disp = (spellDisplay and spellDisplay ~= "") and spellDisplay or ns.PickSampleTrainedSpell(false, cls)

    ctx.raw.trainedSpell = disp
    ctx.tokens.trainedSpell = disp
    ns.lastTrainingContext = { isPet = false, spell = disp, cls = cls }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("training", ctx)
        if cLine then return cLine, "training" end
    end

    local byClass = ns.ClassTrainingQuips and (ns.ClassTrainingQuips[cls] or ns.ClassTrainingQuips.WARRIOR)
    if byClass then
        local pool = byClass[att] or byClass.NEUTRAL
        local line = ns.PickTemplatedLine(pool, ctx)
        if line then return line, "training" end
    end
    return "Fresh from the trainer with " .. disp .. " ready for the road ahead.", "training"
end

function ns.GeneratePetTrainingLine(spellDisplay, petNameOverride, classOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local cls = (classOverride and classOverride ~= "") and classOverride:upper() or (ctx.classFile or "HUNTER")
    local petBucket = (cls == "WARLOCK") and "WARLOCK" or "HUNTER"
    local disp = (spellDisplay and spellDisplay ~= "") and spellDisplay or ns.PickSampleTrainedSpell(true, petBucket)
    local pName = (petNameOverride and petNameOverride ~= "") and petNameOverride
        or ((UnitExists and UnitExists("pet")) and ns.SafeStr(UnitName("pet"), "") or "")

    ctx.raw.trainedSpell = disp
    ctx.tokens.trainedSpell = disp
    ctx.raw.petName = pName
    ctx.tokens.petName = pName
    ns.lastTrainingContext = { isPet = true, spell = disp, petName = pName, cls = petBucket }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("pettrain", ctx)
        if cLine then return cLine, "pettrain" end
    end

    local byPet = ns.PetTrainingQuips and (ns.PetTrainingQuips[petBucket] or ns.PetTrainingQuips.HUNTER)
    if byPet then
        local pool = byPet[att] or byPet.NEUTRAL
        local line = ns.PickTemplatedLine(pool, ctx)
        if line then return line, "pettrain" end
    end
    if pName ~= "" then
        return pName .. " just picked up " .. disp .. "—look out, Azeroth!", "pettrain"
    end
    return "Fresh pet training locked in: " .. disp .. " is ready for the hunt!", "pettrain"
end

-- =========================================================================
-- BOSS KILL QUIPS (Dungeon, Raid & World Bosses across all 10 Attitudes)
-- =========================================================================

local SAMPLE_BOSS_NAMES = {
    "Edwin VanCleef", "Baron Rivendare", "General Drakkisath",
    "Onyxia", "Ragnaros", "Nefarian", "Hogger", "Princess Theradras",
}

function ns.GenerateBossKillLine(bossNameOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)
    local boss = ns.SafeStr(bossNameOverride, ""):gsub("^%s*(.-)%s*$", "%1")
    if boss == "" then
        boss = SAMPLE_BOSS_NAMES[math.random(#SAMPLE_BOSS_NAMES)]
    end

    ctx.raw.bossName = boss
    ctx.tokens.bossName = boss
    ns.lastBossKillContext = { boss = boss }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("bosskill", ctx)
        if cLine then return cLine, "bosskill" end
    end

    local pool = ns.BossKillQuips and (ns.BossKillQuips[att] or ns.BossKillQuips.NEUTRAL)
    local line = ns.PickTemplatedLine(pool, ctx)
    if line then return line, "bosskill" end
    return boss .. " has fallen—time to catch our breath and divide the spoils!", "bosskill"
end

-- =========================================================================
-- CAMPFIRE & CAMP FEATURE PLACEMENT QUIPS (1,700 lines across 10 Attitudes)
--   50 bespoke lines for placing a Campfire + 10 each for all 12 WoW Forever
--   profession camp features (supporting Tier 1, Tier 2 & Tier 3 upgrades!)
-- =========================================================================

ns.CAMP_FEATURE_KEYS = {
    "CAMP_TENT", "CAMP_CHAIR", "SHARPENING_WHEEL", "LODESTONE",
    "INCENSE_CANDLE", "MANA_WELL", "FIRST_AID_KIT", "FISH_BOWL",
    "ENCHANTED_LUTE", "FACTION_BANNER", "REAGENT_BOT", "COOKIES_FEAST",
}

ns.CAMP_FEATURE_DEFAULTS = {
    CAMPFIRE         = "Basic Campfire",
    CAMP_TENT        = "Camp Tent",
    CAMP_CHAIR       = "Camp Chair",
    SHARPENING_WHEEL = "Sharpening Wheel",
    LODESTONE        = "Lodestone",
    INCENSE_CANDLE   = "Incense Candle",
    MANA_WELL        = "Mana Well",
    FIRST_AID_KIT    = "First Aid Kit",
    FISH_BOWL        = "Fish Bowl",
    ENCHANTED_LUTE   = "Enchanted Lute",
    FACTION_BANNER   = "Faction Banner",
    REAGENT_BOT      = "Reagent Bot",
    COOKIES_FEAST    = "Cookie's Feast",
}

function ns.GenerateCampPlaceLine(featureKey, featureNameOverride)
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    local fKey = (type(featureKey) == "string" and featureKey ~= "") and featureKey:upper() or nil
    if not fKey or not ns.CAMP_FEATURE_DEFAULTS[fKey] then
        if math.random() < 0.45 then
            fKey = "CAMPFIRE"
        else
            fKey = ns.CAMP_FEATURE_KEYS[math.random(#ns.CAMP_FEATURE_KEYS)]
        end
    end
    local fName = (type(featureNameOverride) == "string" and featureNameOverride ~= "")
        and featureNameOverride or (ns.CAMP_FEATURE_DEFAULTS[fKey] or "Campfire")

    ctx.raw.campFeature = fName
    ctx.tokens.campFeature = fName
    ns.lastCampPlaceContext = { key = fKey, name = fName }

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("campplace", ctx)
        if cLine then return cLine, "campplace" end
    end

    local attPool = ns.CampPlaceQuips and (ns.CampPlaceQuips[att] or ns.CampPlaceQuips.NEUTRAL)
    local bucket = attPool and attPool[fKey]
    if (not bucket or #bucket == 0) and ns.CampPlaceQuips and ns.CampPlaceQuips.NEUTRAL then
        bucket = ns.CampPlaceQuips.NEUTRAL[fKey]
    end
    local line = ns.PickTemplatedLine(bucket, ctx)
    if line then return line, "campplace" end
    if fKey == "CAMPFIRE" then
        return "Fire is lit—gather round and warm your hands!", "campplace"
    end
    return fName .. " is set up by the fire—help yourselves, travelers!", "campplace"
end

-- =========================================================================
-- GHOST RUN QUIPS (500 lines: 50 Neutral + 50 per Race Attitude)
--   Fires once per death after 60s of movement in released ghost form.
-- =========================================================================

function ns.GenerateGhostRunLine()
    local ctx = ns.BuildSpeechContext()
    local att = ns.GetEffectiveAttitude(ctx)

    if ns.TryPickCustomQuip then
        local cLine = ns.TryPickCustomQuip("ghostrun", ctx)
        if cLine then return cLine, "ghostrun" end
    end

    local pool = ns.GhostRunQuips and (ns.GhostRunQuips[att] or ns.GhostRunQuips.NEUTRAL)
    if (not pool or #pool == 0) and ns.GhostRunQuips then
        pool = ns.GhostRunQuips.NEUTRAL
    end
    local line = ns.PickTemplatedLine(pool, ctx)
    if line then return line, "ghostrun" end
    return "My corpse had better appreciate the visit.", "ghostrun"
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
    total = total + countTbl(ns.AttitudeQuips)
    total = total + countTbl(ns.TravelQuips)
    total = total + countTbl(ns.FlightQuips)
    total = total + countTbl(ns.CannibalizeQuips)
    total = total + countTbl(ns.TransportQuips)
    total = total + countTbl(ns.SleepingBagQuips)
    total = total + countTbl(ns.AuctionQuips)
    total = total + countTbl(ns.InnBindQuips)
    total = total + countTbl(ns.PartyQuips)
    total = total + countTbl(ns.PartyHealQuips)
    total = total + countTbl(ns.RandoBuffQuips)
    total = total + countTbl(ns.DeathQuips)
    total = total + countTbl(ns.EmoteQuips)
    total = total + countTbl(ns.EmoteQuipsAttitude)
    total = total + countTbl(ns.GatherFailQuips)
    total = total + countTbl(ns.QuestProgressQuips)
    total = total + countTbl(ns.QuestReadyQuips)
    total = total + countTbl(ns.AtmosphereQuips)
    total = total + countTbl(ns.AutorunQuips)
    total = total + countTbl(ns.FollowQuips)
    total = total + countTbl(ns.HonorKillQuips)
    total = total + countTbl(ns.ClassTrainingQuips)
    total = total + countTbl(ns.PetTrainingQuips)
    total = total + countTbl(ns.BossKillQuips)
    total = total + countTbl(ns.CampPlaceQuips)
    total = total + countTbl(ns.GhostRunQuips)
    total = total + #(ns.HonorKillGuildQuips or {})
    if ns.CountCustomQuips then
        total = total + ns.CountCustomQuips()
    end
    return total
end

-- Safe career stat reset that preserves the character's Attitude and Custom Quips!
function ns.ResetCurrentCharStats()
    local db = ns.EnsureDB()
    local key = ns.GetCharKey()
    local old = db.chars[key]
    local fresh = ns.NewCareerRecord()
    if type(old) == "table" then
        fresh.attitude = old.attitude
        fresh.customQuips = old.customQuips
    end
    db.chars[key] = fresh
end

-- Native WoW confirmation popup so nobody ever wipes career stats with an accidental click!
function ns.ConfirmResetCurrentCharStats()
    if StaticPopupDialogs and StaticPopup_Show then
        if not StaticPopupDialogs["QUIPPY_CONFIRM_RESET_STATS"] then
            StaticPopupDialogs["QUIPPY_CONFIRM_RESET_STATS"] = {
                text = "Reset all Quippy career stats (kills, deaths, quests, herbs, etc.) to 0 for %s?\n\nYour Attitude and Custom Quips will be preserved.",
                button1 = "Reset Stats",
                button2 = CANCEL or "Cancel",
                OnAccept = function()
                    if ns.ResetCurrentCharStats then
                        ns.ResetCurrentCharStats()
                    end
                    ns.Print("Career stats reset to 0 for this character (Attitude & Custom Quips preserved).")
                end,
                timeout = 0,
                whileDead = true,
                hideOnEscape = true,
                showAlert = true,
                preferredIndex = 3,
            }
        end
        local charName = ns.SafeStr(UnitName and UnitName("player"), "this character")
        StaticPopup_Show("QUIPPY_CONFIRM_RESET_STATS", charName)
    else
        ns.Print("Type |cffffffff/quip resetstats confirm|r to reset career stats for this character.")
    end
end

-- Restore all Quippy settings to recommended defaults (preserves career stats, Attitudes & Custom Quips!)
function ns.ResetSettingsToDefaults()
    local db = ns.EnsureDB()
    db.settings = ns.NewDefaultSettings()
    if ns.RefreshOptionsPanels then
        ns.RefreshOptionsPanels()
    end
end

-- Native WoW confirmation popup before applying default settings
function ns.ConfirmResetSettingsToDefaults()
    if StaticPopupDialogs and StaticPopup_Show then
        if not StaticPopupDialogs["QUIPPY_CONFIRM_RESET_SETTINGS"] then
            StaticPopupDialogs["QUIPPY_CONFIRM_RESET_SETTINGS"] = {
                text = "Apply recommended default settings across all Quippy options (triggers, channel, auto-party, cooldowns, and skill frequencies)?\n\nYour career stats, Attitudes, and Custom Quips will NOT be touched.",
                button1 = "Apply Defaults",
                button2 = CANCEL or "Cancel",
                OnAccept = function()
                    if ns.ResetSettingsToDefaults then
                        ns.ResetSettingsToDefaults()
                    end
                    ns.Print("All Quippy settings restored to recommended defaults (career stats, Attitudes & Custom Quips preserved).")
                end,
                timeout = 0,
                whileDead = true,
                hideOnEscape = true,
                showAlert = true,
                preferredIndex = 3,
            }
        end
        StaticPopup_Show("QUIPPY_CONFIRM_RESET_SETTINGS")
    else
        ns.Print("Type |cffffffff/quip defaults confirm|r to restore recommended default settings.")
    end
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

    if cmd == "" then
        -- Context-aware plain `/quip` priority ladder:
        --   Dead -> Flight -> Sleeping Bag -> Cannibalize -> Drinking -> Eating -> Campfire ->
        --   Auction House Open -> Transport Hub/Ride -> Moving/Travel -> Default (Custom or Random)
        local isDead = UnitIsDeadOrGhost and (UnitIsDeadOrGhost("player") and true or false) or false
        local tState = ns.GetTravelState()
        local auras = ns.GetLiveQuipAuraState and ns.GetLiveQuipAuraState() or {}
        local ahOpen = (AuctionFrame and AuctionFrame.IsShown and AuctionFrame:IsShown())
            or (AuctionHouseFrame and AuctionHouseFrame.IsShown and AuctionHouseFrame:IsShown())
            or false
        local trKind, trHub
        if ns.GetCurrentTransportState then
            trKind, trHub = ns.GetCurrentTransportState()
        end

        if isDead then
            local dc = ns.lastDeathContext or {}
            local line = ns.GenerateDeathLine(dc.killer or "", dc.cause or "combat")
            ns.SpeakLine(line, true, "death")
        elseif tState == "flight" then
            local line = ns.GenerateFlightLine()
            ns.SpeakLine(line, true, "flight")
        elseif auras.sleepingBag then
            local line = ns.GenerateSleepingBagLine()
            ns.SpeakLine(line, true, "sleepingbag")
        elseif auras.cannibalize then
            local line = ns.GenerateCannibalizeLine()
            ns.SpeakLine(line, true, "cannibalize")
        elseif auras.drinking then
            local mp = ns.SafeNum(UnitPower and UnitPower("player", 0), 0)
            local maxMp = ns.SafeNum(UnitPowerMax and UnitPowerMax("player", 0), 0)
            local ph = (maxMp > 0 and (mp / maxMp) >= 0.90) and "full" or "start"
            local line = ns.GenerateEatDrinkLine("drink", ph)
            ns.SpeakLine(line, true, "drink")
        elseif auras.eating then
            local hp = ns.SafeNum(UnitHealth and UnitHealth("player"), 0)
            local maxHp = ns.SafeNum(UnitHealthMax and UnitHealthMax("player"), 0)
            local ph = (maxHp > 0 and (hp / maxHp) >= 0.90) and "full" or "start"
            local line = ns.GenerateEatDrinkLine("eat", ph)
            ns.SpeakLine(line, true, "eat")
        elseif auras.campfire then
            local line = ns.GenerateCampfireLine()
            ns.SpeakLine(line, true, "campfire")
        elseif ahOpen then
            local line = ns.GenerateAuctionLine()
            ns.SpeakLine(line, true, "auction")
        elseif trKind then
            local line = ns.GenerateTransportLine(trKind, trHub)
            ns.SpeakLine(line, true, "transport")
        elseif ns.isAutoFollowing and ns.lastFollowContext and ns.lastFollowContext.target ~= "" then
            local line = ns.GenerateFollowLine(ns.lastFollowContext.target)
            ns.SpeakLine(line, true, "follow")
        elseif tState then
            local line = ns.GenerateTravelLine(tState)
            ns.SpeakLine(line, true, "travel")
        elseif db.settings and db.settings.defaultQuipMode == "CUSTOM" and ns.GenerateCustomQuipLine then
            local cLine = ns.GenerateCustomQuipLine()
            if cLine then
                ns.SpeakLine(cLine, true, "custom")
            else
                ns.Print("Default /quip is set to Custom Quips, but none are saved yet — type |cffffffff/quip custom|r to add some! Showing a random quip.")
                local line = ns.GenerateArbitraryLine()
                ns.SpeakLine(line, true, "arbitrary")
            end
        else
            local line = ns.GenerateArbitraryLine()
            ns.SpeakLine(line, true, "arbitrary")
        end
    elseif cmd == "custom" or cmd == "customize" or cmd == "customquips" then
        local sub = (arg or ""):lower():gsub("^%s*(.-)%s*$", "%1")
        if sub == "say" or sub == "test" then
            local cLine = ns.GenerateCustomQuipLine and ns.GenerateCustomQuipLine()
            if cLine then
                ns.SpeakLine(cLine, true, "custom")
            else
                ns.Print("No custom quips saved yet! Opening Customize Quips...")
                if ns.ToggleCustomQuipsPanel then ns.ToggleCustomQuipsPanel() end
            end
        elseif ns.ToggleCustomQuipsPanel then
            ns.ToggleCustomQuipsPanel()
        end
    elseif cmd == "random" or cmd == "any" then
        local line = ns.GenerateArbitraryLine()
        ns.SpeakLine(line, true, "arbitrary")
    elseif cmd == "travel" or cmd == "road" then
        local line = ns.GenerateTravelLine()
        ns.SpeakLine(line, true, "travel")
    elseif cmd == "autorun" or cmd == "trek" or cmd == "longrun" then
        local arArg = (arg or ""):lower()
        local mountedOv = nil
        if arArg == "mount" or arArg == "mounted" or arArg == "horse" or arArg == "ride" then
            mountedOv = true
        elseif arArg == "foot" or arArg == "onfoot" or arArg == "walk" or arArg == "run" then
            mountedOv = false
        end
        local line = ns.GenerateAutorunLine(mountedOv)
        ns.SpeakLine(line, true, "autorun")
    elseif cmd == "follow" or cmd == "following" then
        local fArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateFollowLine(fArg ~= "" and fArg or nil)
        ns.SpeakLine(line, true, "follow")
    elseif cmd == "hk" or cmd == "honorkill" or cmd == "pvp" then
        local hArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateHonorKillLine(hArg ~= "" and hArg or nil)
        ns.SpeakLine(line, true, "honorkill")
    elseif cmd == "hkguild" then
        local hArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local gLine = ns.GenerateHonorKillGuildLine(hArg ~= "" and hArg or "Vanguard")
        ns.Print("Guild HK preview: |cff40ff40" .. gLine .. "|r")
    elseif cmd == "run" or cmd == "running" or cmd == "walk" then
        local line = ns.GenerateTravelLine("running")
        ns.SpeakLine(line, true, "travel")
    elseif cmd == "ride" or cmd == "riding" or cmd == "mount" then
        local line = ns.GenerateTravelLine("riding")
        ns.SpeakLine(line, true, "travel")
    elseif cmd == "flight" or cmd == "fly" or cmd == "taxi" or cmd == "gryphon" or cmd == "bat" then
        local ph = (arg or ""):lower()
        if ph == "mid" or ph == "cruise" or ph == "midflight" then ph = "midflight"
        elseif ph == "start" or ph == "depart" or ph == "takeoff" then ph = "takeoff"
        elseif ph == "end" or ph == "land" or ph == "landing" or ph == "approach" then ph = "approach"
        else ph = nil end
        local line = ns.GenerateFlightLine(ph)
        ns.SpeakLine(line, true, "flight")
    elseif cmd == "transport" or cmd == "dock" or cmd == "docks" then
        local line = ns.GenerateTransportLine()
        ns.SpeakLine(line, true, "transport")
    elseif cmd == "zep" or cmd == "zeppelin" then
        local line = ns.GenerateTransportLine(math.random() < 0.5 and "ZEPPELIN_WAIT" or "ZEPPELIN_RIDE")
        ns.SpeakLine(line, true, "transport")
    elseif cmd == "boat" or cmd == "ship" then
        local line = ns.GenerateTransportLine(math.random() < 0.5 and "BOAT_WAIT" or "BOAT_RIDE")
        ns.SpeakLine(line, true, "transport")
    elseif cmd == "tram" or cmd == "deeprun" then
        local line = ns.GenerateTransportLine(math.random() < 0.5 and "TRAM_WAIT" or "TRAM_RIDE")
        ns.SpeakLine(line, true, "transport")
    elseif cmd == "sleep" or cmd == "sleepingbag" or cmd == "bag" or cmd == "nap" then
        local partnerArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateSleepingBagLine(partnerArg ~= "" and partnerArg or nil)
        ns.SpeakLine(line, true, "sleepingbag")
    elseif cmd == "ah" or cmd == "auction" or cmd == "sell" or cmd == "list" then
        local itemArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateAuctionLine(itemArg ~= "" and itemArg or nil)
        ns.SpeakLine(line, true, "auction")
    elseif cmd == "inn" or cmd == "home" or cmd == "bind" or cmd == "innbind" then
        local homeArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateInnBindLine(homeArg ~= "" and homeArg or nil)
        ns.SpeakLine(line, true, "innbind")
    elseif cmd == "heal" or cmd == "healed" or cmd == "partyheal" then
        local hName, hSpell = (arg or ""):match("^(%S+)%s*(.*)$")
        hName = (hName and hName ~= "") and hName or nil
        hSpell = (hSpell and hSpell ~= "") and hSpell or nil
        local line = ns.GeneratePartyHealLine(hName, hSpell)
        ns.SpeakLine(line, true, "partyheal")
    elseif cmd == "buff" or cmd == "randobuff" or cmd == "strangerbuff" then
        local buffArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateRandoBuffLine(buffArg ~= "" and buffArg or "Blessing of Kings")
        ns.SpeakLine(line, true, "randobuff")
    elseif cmd == "death" or cmd == "died" or cmd == "die" or cmd == "rip" then
        local dArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local dLow = dArg:lower()
        local killerArg, causeArg = "", "combat"
        if dLow == "fall" or dLow == "falling" then
            causeArg = "fall"
        elseif dLow == "drown" or dLow == "drowning" then
            causeArg = "drown"
        elseif dArg ~= "" then
            killerArg = dArg
        end
        local line = ns.GenerateDeathLine(killerArg, causeArg)
        ns.SpeakLine(line, true, "death")
    elseif cmd == "ghost" or cmd == "ghostrun" or cmd == "corpserun" then
        local line = ns.GenerateGhostRunLine()
        ns.SpeakLine(line, true, "ghostrun")
    elseif cmd == "emote" or cmd == "flirt" or cmd == "dance" then
        local emTok, tgtArg
        if cmd == "emote" then
            emTok, tgtArg = (arg or ""):match("^(%S+)%s*(.*)$")
        else
            emTok = cmd
            tgtArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        end
        local line = ns.GenerateEmoteLine(emTok, (tgtArg and tgtArg ~= "") and tgtArg or nil)
        ns.SpeakLine(line, true, "emotes")
    elseif cmd == "gatherfail" or cmd == "toohigh" then
        local sk, rk, nd = (arg or ""):match("^(%S+)%s*(%d*)%s*(.*)$")
        local line = ns.GenerateGatherFailLine(sk ~= "" and sk or "Herbalism", tonumber(rk) or 125, nd ~= "" and nd or nil)
        ns.SpeakLine(line, true, "gatherfail")
    elseif cmd == "questprog" or cmd == "qprog" then
        local line = ns.GenerateQuestProgressLine("collect", (arg and arg ~= "") and arg or "Goretusk Snout", 4, 8)
        ns.SpeakLine(line, true, "questprog")
    elseif cmd == "questready" or cmd == "qready" or cmd == "turnin" then
        local qT, qD = (arg or ""):match("^([^|]+)|?(.*)$")
        qT = (qT and qT ~= "") and qT:gsub("^%s*(.-)%s*$", "%1") or "The Defias Brotherhood"
        qD = (qD and qD ~= "") and qD:gsub("^%s*(.-)%s*$", "%1") or "Marshal Dughan in Goldshire"
        local line = ns.GenerateQuestReadyLine(qT, qD)
        ns.SpeakLine(line, true, "questready")
    elseif cmd == "cannibalize" or cmd == "cann" or cmd == "corpse" then
        local line = ns.GenerateCannibalizeLine()
        ns.SpeakLine(line, true, "cannibalize")
    elseif cmd == "share" or cmd == "sharefeedback" or cmd == "exportfeedback" then
        if ns.ToggleShareFeedbackPanel then
            ns.ToggleShareFeedbackPanel()
        else
            ns.Print("Share Feedback UI is unavailable right now.")
        end
    elseif cmd == "feedback" or cmd == "fb" or cmd == "bug" or cmd == "note" then
        local note = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        if note == "" then
            if ns.ToggleFeedbackPanel then
                ns.ToggleFeedbackPanel()
            else
                ns.Print("Usage: /quip feedback <your note>")
            end
        elseif note:lower() == "share" or note:lower() == "export" then
            if ns.ToggleShareFeedbackPanel then
                ns.ToggleShareFeedbackPanel()
            end
        else
            local entry = ns.AddFeedbackNote(note)
            if entry then
                ns.Print("Saved feedback |cff10b981#" .. entry.id .. "|r — type |cffffffff/quip share|r anytime to send it to quippy.wildbrain.dev!")
            end
        end
    elseif cmd == "options" or cmd == "config" or cmd == "settings" then
        if ns.ToggleOptionsPanel then ns.ToggleOptionsPanel() end
    elseif cmd == "campfire" or cmd == "fire" then
        local line = ns.GenerateCampfireLine()
        ns.SpeakLine(line, true, "campfire")
    elseif cmd == "camp" or cmd == "campplace" or cmd == "placecamp" or cmd == "campfeature" then
        local a = (arg or ""):lower():gsub("^%s*(.-)%s*$", "%1")
        local fKey = nil
        if a == "fire" or a == "campfire" then fKey = "CAMPFIRE"
        elseif a:find("tent") then fKey = "CAMP_TENT"
        elseif a:find("chair") then fKey = "CAMP_CHAIR"
        elseif a:find("wheel") or a:find("sharp") or a:find("anvil") then fKey = "SHARPENING_WHEEL"
        elseif a:find("lode") or a:find("stone") then fKey = "LODESTONE"
        elseif a:find("candle") or a:find("incense") then fKey = "INCENSE_CANDLE"
        elseif a:find("mana") or a:find("well") then fKey = "MANA_WELL"
        elseif a:find("aid") or a:find("kit") then fKey = "FIRST_AID_KIT"
        elseif a:find("fish") or a:find("bowl") then fKey = "FISH_BOWL"
        elseif a:find("lute") then fKey = "ENCHANTED_LUTE"
        elseif a:find("banner") then fKey = "FACTION_BANNER"
        elseif a:find("bot") or a:find("reagent") or a:find("repair") then fKey = "REAGENT_BOT"
        elseif a:find("feast") or a:find("cookie") then fKey = "COOKIES_FEAST"
        end
        local line = ns.GenerateCampPlaceLine(fKey)
        ns.SpeakLine(line, true, "campplace")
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
        local ph = (arg or ""):lower()
        ph = (ph == "full" or ph == "done" or ph == "refreshed") and "full" or ((ph == "start") and "start" or nil)
        local line = ns.GenerateEatDrinkLine("eat", ph)
        ns.SpeakLine(line, true, "eat")
    elseif cmd == "drink" then
        local ph = (arg or ""):lower()
        ph = (ph == "full" or ph == "done" or ph == "refreshed") and "full" or ((ph == "start") and "start" or nil)
        local line = ns.GenerateEatDrinkLine("drink", ph)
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
    elseif cmd == "train" or cmd == "training" or cmd == "spell" then
        local rawArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local disp = rawArg ~= "" and ns.ResolveSpellLink(nil, rawArg, false) or nil
        local line = ns.GenerateClassTrainingLine(disp)
        ns.SpeakLine(line, true, "training")
    elseif cmd == "pettrain" or cmd == "pet" then
        local rawArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local disp = rawArg ~= "" and ns.ResolveSpellLink(nil, rawArg, true) or nil
        local line = ns.GeneratePetTrainingLine(disp)
        ns.SpeakLine(line, true, "pettrain")
    elseif cmd == "boss" or cmd == "bosskill" then
        local rawArg = (arg or ""):gsub("^%s*(.-)%s*$", "%1")
        local line = ns.GenerateBossKillLine(rawArg)
        ns.SpeakLine(line, true, "bosskill")
    elseif cmd == "hearth" or cmd == "hearthstone" or cmd == "hs" or cmd == "recall" then
        local line = ns.GenerateHearthstoneLine()
        ns.SpeakLine(line, true, "hearthstone")
    elseif cmd == "attitude" or cmd == "voice" or cmd == "att" then
        local val = (arg or ""):upper()
        if val == "" then
            if ns.ToggleAttitudePanel then
                ns.ToggleAttitudePanel()
            else
                ns.Print("Current character attitude: |cffffffff" .. ns.GetAttitudeDisplayLabel() .. "|r (Options: AUTO, HUMAN, DWARF, NIGHTELF, GNOME, SKYBORNE, ORC, UNDEAD, TAUREN, TROLL, NEUTRAL)")
            end
        elseif ns.SetCharAttitude(val) then
            ns.Print("Character attitude set to: |cffffffff" .. ns.GetAttitudeDisplayLabel() .. "|r")
            if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
        else
            ns.Print("Valid attitudes: AUTO, HUMAN, DWARF, NIGHTELF, GNOME, SKYBORNE, ORC, UNDEAD, TAUREN, TROLL, NEUTRAL (Current: " .. ns.GetAttitudeDisplayLabel() .. ")")
        end
    elseif cmd == "toast" or cmd == "show" then
        local line = ns.GenerateArbitraryLine()
        if ns.ShowToast then ns.ShowToast(line, "arbitrary") end
    elseif cmd == "stats" or cmd == "career" then
        ns.PrintCareerSummary()
    elseif cmd == "resetstats" then
        if (arg or ""):lower() == "confirm" then
            ns.ResetCurrentCharStats()
            ns.Print("Career stats reset to 0 for this character (Attitude & Custom Quips preserved).")
        else
            ns.ConfirmResetCurrentCharStats()
        end
    elseif cmd == "defaults" or cmd == "resetsettings" then
        if (arg or ""):lower() == "confirm" then
            ns.ResetSettingsToDefaults()
            ns.Print("All Quippy settings restored to recommended defaults (career stats, Attitudes & Custom Quips preserved).")
        else
            ns.ConfirmResetSettingsToDefaults()
        end
    elseif cmd == "count" then
        ns.Print("Total speech lines packed in addon: |cffffffff" .. ns.CountTotalLines() .. "|r")
    elseif cmd == "toggle" then
        db.settings.enabled = not db.settings.enabled
        ns.Print("Quippy triggers " .. (db.settings.enabled and "|cff10b981ENABLED|r" or "|cffef4444DISABLED|r"))
    elseif cmd == "autoparty" then
        db.settings.autoSpeakInParty = not db.settings.autoSpeakInParty
        if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
        ns.Print("Auto-Speak in Party (no click): " .. (db.settings.autoSpeakInParty and "|cff10b981ENABLED|r (triggers auto-send to /party when grouped)" or "|cffef4444DISABLED|r (always show click-to-say toast)"))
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
            ns.Print("Current global cooldown: " .. tostring(db.settings.globalCooldown or 180) .. "s (Usage: /quip cooldown <seconds>)")
        end
    else
        ns.Print("Commands:")
        ns.Print("  /quip               - Generate an arbitrary quip from any pool")
        ns.Print("  /quippy             - Open the Quippy Options panel")
        ns.Print("  /quip campfire|data|starter|rp|food|eat|drink|poly|hearth|travel|flight|transport|zep|boat|tram|sleep|ah|inn|heal|buff|death [killer|fall|drown]|cannibalize|skill <name> <rank>|ding <lvl>|train [spell]|pettrain [spell]|boss [name]")
        ns.Print("  /quip attitude [auto|human|dwarf|nightelf|gnome|skyborne|orc|undead|tauren|troll|neutral] - Open Attitude pane or switch voice")
        ns.Print("  /quip feedback [note] - Save feedback in-game (empty opens feedback box)")
        ns.Print("  /quip share           - Copy an export code to share feedback at quippy.wildbrain.dev")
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
