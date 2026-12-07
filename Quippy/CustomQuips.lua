local _, ns = ...

-- =========================================================================
-- CUSTOMIZE QUIPS: Per-Character & Global Custom Quips, JSON Import/Export,
-- Default /quip Mode, and Robust WoW-Style Customization UI
--
-- DISCLAIMER: Custom quips are user-authored content. Quippy is not
-- responsible for the content of custom quips users create or import.
-- =========================================================================

ns.CUSTOM_DISCLAIMER = "Notice: Custom quips are user-authored. Quippy is not responsible for the content of custom quips you create or import."

ns.CUSTOM_TRIGGER_LIST = {
    { key = "general",     label = "General (/quip)" },
    { key = "auction",     label = "Auction House" },
    { key = "autorun",     label = "Autorun (20s+)" },
    { key = "bosskill",    label = "Boss Kills" },
    { key = "campfire",    label = "Campfire" },
    { key = "gatherfail",  label = "Can't Gather Yet" },
    { key = "cannibalize", label = "Cannibalize" },
    { key = "training",    label = "Class Training (new spells)" },
    { key = "transport",   label = "Docks / Zeps / Tram" },
    { key = "drink",       label = "Drinking" },
    { key = "eat",         label = "Eating" },
    { key = "flight",      label = "Flight Path" },
    { key = "follow",      label = "Following (/follow)" },
    { key = "ghostrun",    label = "Ghost Run (60s)" },
    { key = "hearthstone", label = "Hearthstone" },
    { key = "honorkill",   label = "Honor Kills (/yell)" },
    { key = "levelup",     label = "Level-Up (Ding!)" },
    { key = "innbind",     label = "New Inn Home" },
    { key = "travel",      label = "On the Road" },
    { key = "partyheal",   label = "Party Heal" },
    { key = "pettrain",    label = "Pet Training" },
    { key = "campplace",   label = "Placing Camp / Features" },
    { key = "polymorph",   label = "Polymorph" },
    { key = "questprog",   label = "Quest Progress" },
    { key = "questready",  label = "Quest Turn-In" },
    { key = "skillup",     label = "Skill-Up" },
    { key = "sleepingbag", label = "Sleeping Bag" },
    { key = "emotes",      label = "Social Emotes" },
    { key = "randobuff",   label = "Stranger Buff" },
    { key = "death",       label = "Upon Death" },
    { key = "food",        label = "Well-Fed Feast" },
}

local VALID_TRIGGER_KEYS = {}
local TRIGGER_KEY_LABELS = {}
for _, def in ipairs(ns.CUSTOM_TRIGGER_LIST) do
    VALID_TRIGGER_KEYS[def.key] = true
    TRIGGER_KEY_LABELS[def.key] = def.label
end

local TRIGGER_ALIASES = {
    ["default"] = "general",
    ["random"] = "general",
    ["arbitrary"] = "general",
    ["quip"] = "general",
    ["fire"] = "campfire",
    ["wellfed"] = "food",
    ["feast"] = "food",
    ["snack"] = "eat",
    ["sleep"] = "sleepingbag",
    ["bag"] = "sleepingbag",
    ["nap"] = "sleepingbag",
    ["hearth"] = "hearthstone",
    ["hs"] = "hearthstone",
    ["recall"] = "hearthstone",
    ["fly"] = "flight",
    ["taxi"] = "flight",
    ["dock"] = "transport",
    ["docks"] = "transport",
    ["zep"] = "transport",
    ["zeppelin"] = "transport",
    ["boat"] = "transport",
    ["tram"] = "transport",
    ["road"] = "travel",
    ["run"] = "travel",
    ["ride"] = "travel",
    ["skill"] = "skillup",
    ["ding"] = "levelup",
    ["level"] = "levelup",
    ["poly"] = "polymorph",
    ["sheep"] = "polymorph",
    ["cann"] = "cannibalize",
    ["hk"] = "honorkill",
    ["pvp"] = "honorkill",
    ["honorkills"] = "honorkill",
    ["ah"] = "auction",
    ["sell"] = "auction",
    ["inn"] = "innbind",
    ["home"] = "innbind",
    ["bind"] = "innbind",
    ["heal"] = "partyheal",
    ["healed"] = "partyheal",
    ["healer"] = "partyheal",
    ["buff"] = "randobuff",
    ["stranger"] = "randobuff",
    ["strangerbuff"] = "randobuff",
    ["rando"] = "randobuff",
    ["die"] = "death",
    ["died"] = "death",
    ["dead"] = "death",
    ["rip"] = "death",
    ["emote"] = "emotes",
    ["flirt"] = "emotes",
    ["dance"] = "emotes",
    ["toohigh"] = "gatherfail",
    ["gather"] = "gatherfail",
    ["quest"] = "questprog",
    ["qprog"] = "questprog",
    ["turnin"] = "questready",
    ["qready"] = "questready",
    ["trek"] = "autorun",
    ["longrun"] = "autorun",
    ["following"] = "follow",
    ["camp"] = "campplace",
    ["placecamp"] = "campplace",
    ["campfeature"] = "campplace",
    ["camptent"] = "campplace",
    ["campchair"] = "campplace",
    ["ghost"] = "ghostrun",
    ["corpserun"] = "ghostrun",
}

function ns.NormalizeCustomTriggerKey(key)
    if type(key) ~= "string" then return nil end
    local low = key:lower():gsub("[%s%-%_]+", "")
    if VALID_TRIGGER_KEYS[low] then return low end
    if TRIGGER_ALIASES[low] then return TRIGGER_ALIASES[low] end
    return nil
end

local function sanitizeCustomLine(text)
    if type(text) ~= "string" then return "" end
    local s = text:gsub("[\r\n]+", " "):gsub("|", " "):gsub("^%s*(.-)%s*$", "%1")
    if #s > 240 then
        s = s:sub(1, 240)
    end
    return s
end

-- Ensure storage tables exist on QuippyDB (global) and QuippyDB.chars[charKey] (per-character)
function ns.EnsureCustomStore()
    local db, ch = ns.EnsureDB()
    db.customQuips = db.customQuips or {}
    ch.customQuips = ch.customQuips or {}
    if db.settings.defaultQuipMode ~= "CUSTOM" and db.settings.defaultQuipMode ~= "RANDOM" then
        db.settings.defaultQuipMode = "RANDOM"
    end
    if db.settings.customBlendMode ~= "ONLY" and db.settings.customBlendMode ~= "BLEND" then
        db.settings.customBlendMode = "BLEND"
    end
    return db.customQuips, ch.customQuips
end

function ns.GetCustomList(scope, triggerKey, createIfMissing)
    local gStore, cStore = ns.EnsureCustomStore()
    local store = (scope == "GLOBAL") and gStore or cStore
    local k = ns.NormalizeCustomTriggerKey(triggerKey) or "general"
    if not store[k] and createIfMissing then
        store[k] = {}
    end
    return store[k] or {}
end

function ns.AddCustomQuip(scope, triggerKey, text)
    local clean = sanitizeCustomLine(text)
    if clean == "" then return false, "Quip text cannot be empty." end
    local k = ns.NormalizeCustomTriggerKey(triggerKey)
    if not k then return false, "Unknown trigger: " .. tostring(triggerKey) end
    local list = ns.GetCustomList(scope, k, true)
    local lowNew = clean:lower()
    for i = 1, #list do
        if type(list[i]) == "string" and list[i]:lower() == lowNew then
            return false, "Duplicate quip already exists in this trigger."
        end
    end
    list[#list + 1] = clean
    return true, clean
end

function ns.UpdateCustomQuip(scope, triggerKey, index, text)
    local clean = sanitizeCustomLine(text)
    if clean == "" then return false, "Quip text cannot be empty." end
    local list = ns.GetCustomList(scope, triggerKey, false)
    if not list[index] then return false, "Entry not found." end
    list[index] = clean
    return true, clean
end

function ns.DeleteCustomQuip(scope, triggerKey, index)
    local list = ns.GetCustomList(scope, triggerKey, false)
    if not list[index] then return false end
    table.remove(list, index)
    return true
end

function ns.ClearCustomTrigger(scope, triggerKey)
    local gStore, cStore = ns.EnsureCustomStore()
    local store = (scope == "GLOBAL") and gStore or cStore
    local k = ns.NormalizeCustomTriggerKey(triggerKey) or "general"
    store[k] = {}
end

function ns.CountCustomQuips(scope)
    local gStore, cStore = ns.EnsureCustomStore()
    local function countStore(st)
        local n = 0
        for _, list in pairs(st) do
            if type(list) == "table" then
                n = n + #list
            end
        end
        return n
    end
    if scope == "GLOBAL" then return countStore(gStore) end
    if scope == "CHAR" then return countStore(cStore) end
    return countStore(gStore) + countStore(cStore)
end

-- Gather all custom quips for a given trigger across Per-Character + Global stores
function ns.GetCombinedCustomQuips(triggerKey)
    local gStore, cStore = ns.EnsureCustomStore()
    local k = ns.NormalizeCustomTriggerKey(triggerKey)
    if not k then return {} end
    local combined = {}
    local seen = {}
    local function appendFrom(list)
        if type(list) ~= "table" then return end
        for i = 1, #list do
            local s = list[i]
            if type(s) == "string" and s ~= "" then
                local low = s:lower()
                if not seen[low] then
                    seen[low] = true
                    combined[#combined + 1] = s
                end
            end
        end
    end
    appendFrom(cStore[k])
    appendFrom(gStore[k])
    return combined
end

-- Called by built-in generators: returns a rendered user-authored custom quip (verbatim, never restyled!)
-- Respects customBlendMode ("ONLY" = 100% custom when defined; "BLEND" = 50/50 mix with built-in lines).
function ns.TryPickCustomQuip(triggerKey, ctx, forceCustom)
    local pool = ns.GetCombinedCustomQuips(triggerKey)
    if #pool == 0 then return nil end
    local db = ns.EnsureDB()
    local mode = (db.settings and db.settings.customBlendMode) or "BLEND"
    if not forceCustom and mode ~= "ONLY" and math.random() >= 0.50 then
        return nil
    end
    return ns.PickTemplatedLine(pool, ctx)
end

-- Dedicated Custom Quips generator (used when default /quip output is "Custom Quips", /quip custom, or Topic: Custom Quips)
function ns.GenerateCustomQuipLine(triggerKey)
    local ctx = ns.BuildSpeechContext()
    if triggerKey and triggerKey ~= "" then
        local pool = ns.GetCombinedCustomQuips(triggerKey)
        local line = ns.PickTemplatedLine(pool, ctx)
        if line then return line, triggerKey end
    end

    -- First check "general" custom quips (Per-Character + Global)
    local genPool = ns.GetCombinedCustomQuips("general")
    if #genPool > 0 then
        local line = ns.PickTemplatedLine(genPool, ctx)
        if line then return line, "custom" end
    end

    -- Otherwise draw across ALL user custom quips from any trigger
    local gStore, cStore = ns.EnsureCustomStore()
    local allCustom = {}
    local seen = {}
    local function collect(st)
        for _, list in pairs(st) do
            if type(list) == "table" then
                for i = 1, #list do
                    local s = list[i]
                    if type(s) == "string" and s ~= "" and not seen[s:lower()] then
                        seen[s:lower()] = true
                        allCustom[#allCustom + 1] = s
                    end
                end
            end
        end
    end
    collect(cStore)
    collect(gStore)
    if #allCustom > 0 then
        local line = ns.PickTemplatedLine(allCustom, ctx)
        if line then return line, "custom" end
    end

    return nil, "custom"
end

-- =========================================================================
-- PURE-LUA JSON ENCODER & DECODER (RFC-8259 subset, zero external deps)
-- =========================================================================

local function escapeJSONString(s)
    s = tostring(s or "")
    s = s:gsub("\\", "\\\\")
    s = s:gsub('"', '\\"')
    s = s:gsub("\n", "\\n")
    s = s:gsub("\r", "\\r")
    s = s:gsub("\t", "\\t")
    return '"' .. s .. '"'
end

local function encodeTriggerMap(store, indent)
    local keys = {}
    for _, def in ipairs(ns.CUSTOM_TRIGGER_LIST) do
        local list = store[def.key]
        if type(list) == "table" and #list > 0 then
            keys[#keys + 1] = def.key
        end
    end
    if #keys == 0 then return "{}" end
    local out = { "{\n" }
    for idx, k in ipairs(keys) do
        local list = store[k]
        out[#out + 1] = indent .. "  " .. escapeJSONString(k) .. ": [\n"
        for i = 1, #list do
            out[#out + 1] = indent .. "    " .. escapeJSONString(list[i]) .. ((i < #list) and ",\n" or "\n")
        end
        out[#out + 1] = indent .. "  ]" .. ((idx < #keys) and ",\n" or "\n")
    end
    out[#out + 1] = indent .. "}"
    return table.concat(out)
end

function ns.EncodeCustomQuipsJSON(scope)
    local gStore, cStore = ns.EnsureCustomStore()
    if scope == "GLOBAL" then
        return "{\n  \"global\": " .. encodeTriggerMap(gStore, "  ") .. "\n}"
    elseif scope == "CHAR" then
        return "{\n  \"character\": " .. encodeTriggerMap(cStore, "  ") .. "\n}"
    end
    return "{\n  \"global\": " .. encodeTriggerMap(gStore, "  ") .. ",\n  \"character\": " .. encodeTriggerMap(cStore, "  ") .. "\n}"
end

local function decodeJSON(str)
    if type(str) ~= "string" then return nil, "Input is not a string." end
    local pos = 1
    local len = #str

    local function skipWS()
        while pos <= len do
            local b = str:byte(pos)
            if b == 32 or b == 9 or b == 10 or b == 13 then
                pos = pos + 1
            else
                break
            end
        end
    end

    local parseValue

    local function parseString()
        if str:byte(pos) ~= 34 then return nil, "Expected '\"' at char " .. pos end
        pos = pos + 1
        local buf = {}
        while pos <= len do
            local c = str:sub(pos, pos)
            if c == '"' then
                pos = pos + 1
                return table.concat(buf)
            elseif c == "\\" then
                pos = pos + 1
                if pos > len then return nil, "Unterminated escape sequence." end
                local esc = str:sub(pos, pos)
                if esc == '"' or esc == "\\" or esc == "/" then
                    buf[#buf + 1] = esc
                elseif esc == "n" then buf[#buf + 1] = "\n"
                elseif esc == "r" then buf[#buf + 1] = "\r"
                elseif esc == "t" then buf[#buf + 1] = "\t"
                elseif esc == "b" then buf[#buf + 1] = ""
                elseif esc == "f" then buf[#buf + 1] = ""
                elseif esc == "u" then
                    local hex = str:sub(pos + 1, pos + 4)
                    local code = tonumber(hex, 16)
                    if not code then return nil, "Invalid \\u escape at char " .. pos end
                    pos = pos + 4
                    if code < 128 then
                        buf[#buf + 1] = string.char(code)
                    elseif code == 0x2014 or code == 0x2013 then
                        buf[#buf + 1] = "—"
                    elseif code == 0x2018 or code == 0x2019 then
                        buf[#buf + 1] = "'"
                    elseif code == 0x201C or code == 0x201D then
                        buf[#buf + 1] = '"'
                    else
                        buf[#buf + 1] = " "
                    end
                else
                    buf[#buf + 1] = esc
                end
                pos = pos + 1
            else
                buf[#buf + 1] = c
                pos = pos + 1
            end
        end
        return nil, "Unterminated string."
    end

    local function parseArray()
        pos = pos + 1 -- skip '['
        local arr = {}
        skipWS()
        if str:sub(pos, pos) == "]" then
            pos = pos + 1
            return arr
        end
        while pos <= len do
            local val, err = parseValue()
            if err then return nil, err end
            arr[#arr + 1] = val
            skipWS()
            local ch = str:sub(pos, pos)
            if ch == "," then
                pos = pos + 1
                skipWS()
                -- Tolerate trailing comma gracefully
                if str:sub(pos, pos) == "]" then
                    pos = pos + 1
                    return arr
                end
            elseif ch == "]" then
                pos = pos + 1
                return arr
            else
                return nil, "Expected ',' or ']' in array at char " .. pos
            end
        end
        return nil, "Unterminated array."
    end

    local function parseObject()
        pos = pos + 1 -- skip '{'
        local obj = {}
        skipWS()
        if str:sub(pos, pos) == "}" then
            pos = pos + 1
            return obj
        end
        while pos <= len do
            skipWS()
            local key, kerr = parseString()
            if kerr then return nil, kerr end
            skipWS()
            if str:sub(pos, pos) ~= ":" then
                return nil, "Expected ':' after key '" .. tostring(key) .. "' at char " .. pos
            end
            pos = pos + 1
            local val, verr = parseValue()
            if verr then return nil, verr end
            obj[key] = val
            skipWS()
            local ch = str:sub(pos, pos)
            if ch == "," then
                pos = pos + 1
                skipWS()
                if str:sub(pos, pos) == "}" then
                    pos = pos + 1
                    return obj
                end
            elseif ch == "}" then
                pos = pos + 1
                return obj
            else
                return nil, "Expected ',' or '}' in object at char " .. pos
            end
        end
        return nil, "Unterminated object."
    end

    parseValue = function()
        skipWS()
        if pos > len then return nil, "Unexpected end of JSON." end
        local ch = str:sub(pos, pos)
        if ch == '"' then return parseString()
        elseif ch == "{" then return parseObject()
        elseif ch == "[" then return parseArray()
        elseif str:sub(pos, pos + 3) == "true" then pos = pos + 4; return true
        elseif str:sub(pos, pos + 4) == "false" then pos = pos + 5; return false
        elseif str:sub(pos, pos + 3) == "null" then pos = pos + 4; return nil
        else
            local numStr = str:match("^-?%d+%.?%d*[eE]?[+-]?%d*", pos)
            if numStr and #numStr > 0 then
                pos = pos + #numStr
                return tonumber(numStr)
            end
            return nil, "Unexpected token '" .. ch .. "' at char " .. pos
        end
    end

    local result, err = parseValue()
    if err then return nil, err end
    skipWS()
    if pos <= len then
        return nil, "Trailing characters at char " .. pos
    end
    return result, nil
end

-- Accepts 3 JSON formats:
--   1. { "global": { "campfire": [...] }, "character": { "general": [...] } }
--   2. { "campfire": [...], "flight": [...] }   (imports into defaultScope)
--   3. [ "line 1", "line 2" ]                   (imports into defaultScope + defaultTrigger)
function ns.ImportCustomQuipsJSON(jsonStr, defaultScope, defaultTrigger, replaceExisting)
    local data, err = decodeJSON(jsonStr)
    if err or type(data) ~= "table" then
        return false, "JSON Parse Error: " .. tostring(err or "Root must be a JSON object or array.")
    end

    local addedGlobal, addedChar, skippedDupes, unknownTriggers = 0, 0, 0, 0

    local function importMap(scope, mapTbl)
        if type(mapTbl) ~= "table" then return end
        for rawKey, arr in pairs(mapTbl) do
            local normKey = ns.NormalizeCustomTriggerKey(rawKey)
            if not normKey then
                unknownTriggers = unknownTriggers + 1
            else
                if replaceExisting then
                    ns.ClearCustomTrigger(scope, normKey)
                end
                if type(arr) == "string" then
                    arr = { arr }
                end
                if type(arr) == "table" then
                    for i = 1, #arr do
                        if type(arr[i]) == "string" then
                            local ok = ns.AddCustomQuip(scope, normKey, arr[i])
                            if ok then
                                if scope == "GLOBAL" then addedGlobal = addedGlobal + 1
                                else addedChar = addedChar + 1 end
                            else
                                skippedDupes = skippedDupes + 1
                            end
                        end
                    end
                end
            end
        end
    end

    -- Format 3: plain JSON array of strings -> import into active scope + active trigger
    if #data > 0 and type(data[1]) == "string" then
        local targetScope = (defaultScope == "GLOBAL") and "GLOBAL" or "CHAR"
        local targetKey = ns.NormalizeCustomTriggerKey(defaultTrigger) or "general"
        if replaceExisting then
            ns.ClearCustomTrigger(targetScope, targetKey)
        end
        for i = 1, #data do
            if type(data[i]) == "string" then
                local ok = ns.AddCustomQuip(targetScope, targetKey, data[i])
                if ok then
                    if targetScope == "GLOBAL" then addedGlobal = addedGlobal + 1
                    else addedChar = addedChar + 1 end
                else
                    skippedDupes = skippedDupes + 1
                end
            end
        end
    -- Format 1: scoped object with "global" and/or "character" (or "char")
    elseif type(data.global) == "table" or type(data.character) == "table" or type(data.char) == "table" then
        if type(data.global) == "table" then
            importMap("GLOBAL", data.global)
        end
        if type(data.character) == "table" then
            importMap("CHAR", data.character)
        elseif type(data.char) == "table" then
            importMap("CHAR", data.char)
        end
    -- Format 2: flat trigger -> array map -> import into currently selected scope
    else
        importMap((defaultScope == "GLOBAL") and "GLOBAL" or "CHAR", data)
    end

    local totalAdded = addedGlobal + addedChar
    local msg = string.format("Imported %d custom quip(s) (%d global, %d this character).", totalAdded, addedGlobal, addedChar)
    if skippedDupes > 0 then
        msg = msg .. string.format(" %d duplicate/blank skipped.", skippedDupes)
    end
    if unknownTriggers > 0 then
        msg = msg .. string.format(" %d unrecognized trigger key(s) ignored.", unknownTriggers)
    end
    return true, msg
end

-- =========================================================================
-- JSON IMPORT / EXPORT MODAL + INSTRUCTIONS (`QuippyJSONFrame`)
-- =========================================================================

local jsonFrame = nil
local customFrame = nil

local SAMPLE_JSON = [[{
  "global": {
    "general": [
      "Another glorious day wandering {zone}!",
      "Keep your boots dry and your blade sharp."
    ],
    "campfire": [
      "Pull up a log—fire feels mighty fine in {subzone}."
    ],
    "auction": [
      "Fresh {auctionItem} on the ledger—step right up!"
    ]
  },
  "character": {
    "innbind": [
      "Home sweet {hearth}—the ale better be cold!"
    ],
    "sleepingbag": [
      "Five more minutes in this bedroll, {sleepPartner}..."
    ]
  }
}]]

local function ensureJSONFrame()
    if jsonFrame then return jsonFrame end

    local f = CreateFrame("Frame", "QuippyJSONFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(610, 520)
    f:SetPoint("CENTER", UIParent, "CENTER", 30, 10)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    if f.TitleText then
        f.TitleText:SetText("Quippy — Import / Export Custom Quips (JSON)")
    end
    table.insert(UISpecialFrames, "QuippyJSONFrame")

    local leftX = 18
    local y = -34

    local disc = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    disc:SetPoint("TOPLEFT", leftX, y)
    disc:SetWidth(574)
    disc:SetJustifyH("LEFT")
    disc:SetTextColor(1.0, 0.78, 0.35)
    disc:SetText(ns.CUSTOM_DISCLAIMER)
    y = y - 28

    local guide = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    guide:SetPoint("TOPLEFT", leftX, y)
    guide:SetWidth(574)
    guide:SetJustifyH("LEFT")
    guide:SetTextColor(0.84, 0.88, 0.94)
    guide:SetText(
        "How to Import JSON:\n" ..
        "1. Paste JSON below as: (A) Scoped {\"global\":{...}, \"character\":{...}}, (B) Trigger map {\"campfire\":[\"...\"]} (uses current tab), or (C) Plain list [\"line 1\", \"line 2\"] (uses current tab & trigger).\n" ..
        "2. Valid triggers: general, campfire, food, eat, drink, sleepingbag, hearthstone, flight, transport, travel, skillup, levelup, polymorph, cannibalize, auction, innbind, partyheal, randobuff, death, emotes, gatherfail, questprog, questready, autorun, follow, honorkill.\n" ..
        "3. Dynamic tokens: {name} {zone} {subzone} {hearth} {prevHome} {level} {race} {class} {skill} {skillRank} {flightFrom} {flightTo} {sleepPartner} {auctionItem} {auctionPrice} {partyMember} {healerName} {healSpell} {buffName} {bufferName} {killer} {deaths} {emoteTarget} {reqSkill} {reqRank} {gatherTarget} {questTarget} {questProgress} {questTitle} {questTurnIn} {followTarget} {hkTarget} {hks} {nearbyMob}."
    )
    local guideH = guide.GetStringHeight and guide:GetStringHeight() or 92
    y = y - math.max(96, math.ceil(guideH) + 12)

    -- Quick export / sample loader row
    local expCurBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    expCurBtn:SetSize(166, 22)
    expCurBtn:SetPoint("TOPLEFT", leftX, y)
    expCurBtn:SetText("Export Current Scope")

    local expAllBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    expAllBtn:SetSize(146, 22)
    expAllBtn:SetPoint("LEFT", expCurBtn, "RIGHT", 8, 0)
    expAllBtn:SetText("Export All (JSON)")

    local sampleBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    sampleBtn:SetSize(130, 22)
    sampleBtn:SetPoint("LEFT", expAllBtn, "RIGHT", 8, 0)
    sampleBtn:SetText("Load Sample JSON")

    local clearBoxBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    clearBoxBtn:SetSize(96, 22)
    clearBoxBtn:SetPoint("LEFT", sampleBtn, "RIGHT", 8, 0)
    clearBoxBtn:SetText("Clear Box")
    y = y - 28

    -- Scrollable JSON text box
    local boxBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    boxBg:SetPoint("TOPLEFT", leftX, y)
    boxBg:SetSize(574, 260)
    boxBg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    boxBg:SetBackdropColor(0.05, 0.05, 0.07, 0.96)
    boxBg:SetBackdropBorderColor(0.45, 0.40, 0.30, 0.9)

    local scroll = CreateFrame("ScrollFrame", "QuippyJSONScrollFrame", boxBg, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 8, -8)
    scroll:SetPoint("BOTTOMRIGHT", -28, 8)

    local eb = CreateFrame("EditBox", "QuippyJSONEditBox", scroll)
    eb:SetMultiLine(true)
    eb:SetFontObject("ChatFontSmall")
    eb:SetWidth(530)
    eb:SetAutoFocus(false)
    eb:SetMaxLetters(0)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnTextChanged", function(self)
        scroll:UpdateScrollChildRect()
    end)
    scroll:SetScrollChild(eb)
    boxBg:EnableMouse(true)
    boxBg:SetScript("OnMouseDown", function() eb:SetFocus() end)
    f.editBox = eb

    local statusTxt = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusTxt:SetPoint("TOPLEFT", leftX, y - 268)
    statusTxt:SetWidth(574)
    statusTxt:SetJustifyH("LEFT")
    statusTxt:SetTextColor(0.65, 0.90, 0.72)
    f.statusTxt = statusTxt

    expCurBtn:SetScript("OnClick", function()
        local sc = (customFrame and customFrame.activeScope) or "CHAR"
        eb:SetText(ns.EncodeCustomQuipsJSON(sc))
        eb:HighlightText()
        eb:SetFocus()
        statusTxt:SetTextColor(0.65, 0.90, 0.72)
        statusTxt:SetText("Loaded " .. (sc == "GLOBAL" and "Global" or "Character") .. " JSON — press Ctrl+C to copy.")
    end)
    expAllBtn:SetScript("OnClick", function()
        eb:SetText(ns.EncodeCustomQuipsJSON("BOTH"))
        eb:HighlightText()
        eb:SetFocus()
        statusTxt:SetTextColor(0.65, 0.90, 0.72)
        statusTxt:SetText("Loaded Global + Character JSON — press Ctrl+C to copy.")
    end)
    sampleBtn:SetScript("OnClick", function()
        eb:SetText(SAMPLE_JSON)
        eb:SetCursorPosition(0)
        statusTxt:SetTextColor(0.95, 0.85, 0.55)
        statusTxt:SetText("Loaded sample JSON template — edit or click 'Import (Merge)' to try it out.")
    end)
    clearBoxBtn:SetScript("OnClick", function()
        eb:SetText("")
        eb:SetFocus()
        statusTxt:SetText("")
    end)

    local function doImport(replaceMode)
        local txt = eb:GetText() or ""
        local sc = (customFrame and customFrame.activeScope) or "CHAR"
        local trig = (customFrame and customFrame.activeTrigger) or "general"
        local ok, msg = ns.ImportCustomQuipsJSON(txt, sc, trig, replaceMode)
        if ok then
            statusTxt:SetTextColor(0.35, 0.95, 0.55)
            statusTxt:SetText(msg)
            ns.Print(msg)
            if customFrame and customFrame.Refresh then customFrame.Refresh() end
            if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
        else
            statusTxt:SetTextColor(1.0, 0.42, 0.42)
            statusTxt:SetText(msg)
        end
    end

    local mergeBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    mergeBtn:SetSize(148, 24)
    mergeBtn:SetPoint("BOTTOMLEFT", leftX, 14)
    mergeBtn:SetText("Import JSON (Merge)")
    mergeBtn:SetScript("OnClick", function() doImport(false) end)

    local replaceBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    replaceBtn:SetSize(164, 24)
    replaceBtn:SetPoint("LEFT", mergeBtn, "RIGHT", 8, 0)
    replaceBtn:SetText("Import JSON (Replace)")
    replaceBtn:SetScript("OnClick", function() doImport(true) end)

    local closeBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    closeBtn:SetSize(88, 24)
    closeBtn:SetPoint("BOTTOMRIGHT", -18, 14)
    closeBtn:SetText("Close")
    closeBtn:SetScript("OnClick", function() f:Hide() end)

    f:Hide()
    jsonFrame = f
    return f
end

-- =========================================================================
-- MAIN CUSTOMIZE QUIPS UI (`QuippyCustomQuipsFrame`, 740 x 566)
-- =========================================================================

local QUICK_TOKENS = { "{zone}", "{hearth}", "{name}", "{level}", "{skill}", "{auctionItem}", "{sleepPartner}" }

local function ensureCustomFrame()
    if customFrame then return customFrame end

    local f = CreateFrame("Frame", "QuippyCustomQuipsFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(740, 574)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 16)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("DIALOG")
    if f.TitleText then
        f.TitleText:SetText("Quippy — Customize Quips")
    end
    table.insert(UISpecialFrames, "QuippyCustomQuipsFrame")

    f.activeScope = "CHAR"
    f.activeTrigger = "general"
    f.editingIndex = nil
    f.clearConfirmAt = 0

    local leftX = 16
    local y = -32

    -- Prominent Content Responsibility Disclaimer Banner
    local discBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    discBg:SetPoint("TOPLEFT", leftX, y)
    discBg:SetSize(708, 26)
    discBg:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Buttons\\WHITE8X8",
        edgeSize = 1,
    })
    discBg:SetBackdropColor(0.20, 0.13, 0.05, 0.92)
    discBg:SetBackdropBorderColor(0.92, 0.62, 0.18, 0.85)
    local discTxt = discBg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    discTxt:SetPoint("LEFT", 10, 0)
    discTxt:SetPoint("RIGHT", -10, 0)
    discTxt:SetJustifyH("LEFT")
    discTxt:SetTextColor(1.0, 0.84, 0.45)
    discTxt:SetText(ns.CUSTOM_DISCLAIMER)
    y = y - 34

    -- Top Controls Row: Scope Tabs + Default /quip Mode + Blend Mode
    local charTab = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    charTab:SetSize(184, 24)
    charTab:SetPoint("TOPLEFT", leftX, y)

    local globalTab = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    globalTab:SetSize(160, 24)
    globalTab:SetPoint("LEFT", charTab, "RIGHT", 6, 0)

    local blendBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    blendBtn:SetSize(172, 24)
    blendBtn:SetPoint("LEFT", globalTab, "RIGHT", 10, 0)
    blendBtn:SetScript("OnClick", function()
        local db = ns.EnsureDB()
        db.settings.customBlendMode = (db.settings.customBlendMode == "ONLY") and "BLEND" or "ONLY"
        f.Refresh()
    end)

    local defCb = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
    defCb:SetSize(22, 22)
    defCb:SetPoint("LEFT", blendBtn, "RIGHT", 10, 0)
    local defLbl = defCb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    defLbl:SetPoint("LEFT", defCb, "RIGHT", 2, 0)
    defLbl:SetText("Default /quip = Custom")
    defCb:SetScript("OnClick", function(self)
        local db = ns.EnsureDB()
        db.settings.defaultQuipMode = self:GetChecked() and "CUSTOM" or "RANDOM"
        if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
        f.Refresh()
    end)
    defCb:SetScript("OnEnter", function(self)
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("Default /quip Output", 1.0, 0.82, 0.25)
            GameTooltip:AddLine("When checked, typing /quip outside an active trigger (like flight, sleeping bag, docks, or moving) speaks one of your Custom Quips instead of a random built-in quip.", 0.92, 0.94, 0.96, true)
            GameTooltip:Show()
        end
    end)
    defCb:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

    charTab:SetScript("OnClick", function()
        f.activeScope = "CHAR"
        f.editingIndex = nil
        f.Refresh()
    end)
    globalTab:SetScript("OnClick", function()
        f.activeScope = "GLOBAL"
        f.editingIndex = nil
        f.Refresh()
    end)

    y = y - 32

    -- Left Sidebar: Scrollable list of all Triggers
    local sideBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    sideBg:SetPoint("TOPLEFT", leftX, y)
    sideBg:SetSize(192, 424)
    sideBg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    sideBg:SetBackdropColor(0.06, 0.06, 0.09, 0.95)
    sideBg:SetBackdropBorderColor(0.35, 0.36, 0.42, 0.9)

    local sideScroll = CreateFrame("ScrollFrame", "QuippyCustomTriggerScroll", sideBg, "UIPanelScrollFrameTemplate")
    sideScroll:SetPoint("TOPLEFT", 5, -6)
    sideScroll:SetPoint("BOTTOMRIGHT", -24, 6)
    local sideChild = CreateFrame("Frame", nil, sideScroll)
    sideChild:SetSize(160, #ns.CUSTOM_TRIGGER_LIST * 23 + 8)
    sideScroll:SetScrollChild(sideChild)

    local trigBtns = {}
    for i, def in ipairs(ns.CUSTOM_TRIGGER_LIST) do
        local tb = CreateFrame("Button", nil, sideChild, "BackdropTemplate")
        tb:SetSize(158, 21)
        tb:SetPoint("TOPLEFT", 0, -(i - 1) * 23)
        tb:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })
        local lfs = tb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lfs:SetPoint("LEFT", 8, 0)
        lfs:SetText(def.label)
        local cfs = tb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        cfs:SetPoint("RIGHT", -8, 0)
        tb.labelFs = lfs
        tb.countFs = cfs
        tb.key = def.key
        tb:SetScript("OnClick", function()
            f.activeTrigger = def.key
            f.editingIndex = nil
            f.clearConfirmAt = 0
            f.Refresh()
        end)
        tb:SetScript("OnEnter", function(self)
            if f.activeTrigger ~= self.key then
                self:SetBackdropColor(0.16, 0.14, 0.20, 0.95)
            end
        end)
        tb:SetScript("OnLeave", function(self)
            if f.activeTrigger ~= self.key then
                self:SetBackdropColor(0.08, 0.08, 0.11, 0.85)
            end
        end)
        trigBtns[def.key] = tb
    end

    -- Right Panel: Header + Composer + Scrollable Quip List
    local rightX = leftX + 202
    local rightW = 506

    local rightHdr = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    rightHdr:SetPoint("TOPLEFT", rightX, y - 2)

    local testTrigBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    testTrigBtn:SetSize(108, 22)
    testTrigBtn:SetPoint("TOPRIGHT", -16, y)
    testTrigBtn:SetText("Test Trigger")
    testTrigBtn:SetScript("OnClick", function()
        local line, mode = ns.GenerateCustomQuipLine(f.activeTrigger)
        if not line then
            ns.Print("No custom quips yet for " .. (TRIGGER_KEY_LABELS[f.activeTrigger] or f.activeTrigger) .. " — add one below!")
            return
        end
        if ns.ShowToast then
            ns.ShowToast(line, mode == "general" and "custom" or mode)
        end
    end)

    -- Composer box
    local compBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    compBg:SetPoint("TOPLEFT", rightX, y - 26)
    compBg:SetSize(rightW, 64)
    compBg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    compBg:SetBackdropColor(0.05, 0.05, 0.07, 0.96)
    compBg:SetBackdropBorderColor(0.55, 0.45, 0.26, 0.92)

    local compEb = CreateFrame("EditBox", "QuippyCustomComposerBox", compBg)
    compEb:SetMultiLine(true)
    compEb:SetFontObject("ChatFontNormal")
    compEb:SetWidth(rightW - 18)
    compEb:SetPoint("TOPLEFT", 8, -8)
    compEb:SetPoint("BOTTOMRIGHT", -8, 8)
    compEb:SetAutoFocus(false)
    compEb:SetMaxLetters(240)
    compEb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    compBg:EnableMouse(true)
    compBg:SetScript("OnMouseDown", function() compEb:SetFocus() end)
    f.compEb = compEb

    local addSaveBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    addSaveBtn:SetSize(104, 22)
    addSaveBtn:SetPoint("TOPLEFT", rightX, y - 96)
    addSaveBtn:SetText("Add Quip")

    local cancelEditBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    cancelEditBtn:SetSize(88, 22)
    cancelEditBtn:SetPoint("LEFT", addSaveBtn, "RIGHT", 6, 0)
    cancelEditBtn:SetText("Cancel Edit")
    cancelEditBtn:Hide()

    local compMsg = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    compMsg:SetPoint("LEFT", cancelEditBtn, "RIGHT", 8, 0)
    compMsg:SetWidth(295)
    compMsg:SetJustifyH("LEFT")
    f.compMsg = compMsg

    -- Quick Insert Token pills
    local tokX = rightX
    local tokY = y - 124
    local tokHdr = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tokHdr:SetPoint("TOPLEFT", tokX, tokY - 3)
    tokHdr:SetTextColor(0.75, 0.78, 0.85)
    tokHdr:SetText("Tokens:")
    tokX = tokX + 48
    for _, tok in ipairs(QUICK_TOKENS) do
        local w = math.floor(#tok * 5.2) + 10
        local pb = CreateFrame("Button", nil, f, "BackdropTemplate")
        pb:SetSize(w, 18)
        pb:SetPoint("TOPLEFT", tokX, tokY)
        pb:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Buttons\\WHITE8X8",
            edgeSize = 1,
        })
        pb:SetBackdropColor(0.14, 0.12, 0.09, 0.92)
        pb:SetBackdropBorderColor(0.55, 0.42, 0.22, 0.85)
        local pfs = pb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        pfs:SetPoint("CENTER")
        pfs:SetTextColor(0.98, 0.86, 0.56)
        pfs:SetText(tok)
        pb:SetScript("OnClick", function()
            compEb:SetFocus()
            compEb:Insert(tok)
        end)
        pb:SetScript("OnEnter", function(self) self:SetBackdropColor(0.28, 0.20, 0.10, 1) end)
        pb:SetScript("OnLeave", function(self) self:SetBackdropColor(0.14, 0.12, 0.09, 0.92) end)
        tokX = tokX + w + 4
    end

    local function submitComposer()
        local txt = compEb:GetText() or ""
        local ok, res
        if f.editingIndex then
            ok, res = ns.UpdateCustomQuip(f.activeScope, f.activeTrigger, f.editingIndex, txt)
            if ok then
                f.editingIndex = nil
                compEb:SetText("")
                compMsg:SetTextColor(0.35, 0.95, 0.55)
                compMsg:SetText("Saved changes!")
            end
        else
            ok, res = ns.AddCustomQuip(f.activeScope, f.activeTrigger, txt)
            if ok then
                compEb:SetText("")
                compMsg:SetTextColor(0.35, 0.95, 0.55)
                compMsg:SetText("Added custom quip!")
            end
        end
        if not ok then
            compMsg:SetTextColor(1.0, 0.45, 0.45)
            compMsg:SetText(res or "Could not save quip.")
        else
            f.Refresh()
            if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
        end
    end

    addSaveBtn:SetScript("OnClick", submitComposer)
    compEb:SetScript("OnEnterPressed", function(self)
        if IsShiftKeyDown and IsShiftKeyDown() then
            self:Insert(" ")
        else
            submitComposer()
        end
    end)
    cancelEditBtn:SetScript("OnClick", function()
        f.editingIndex = nil
        compEb:SetText("")
        compMsg:SetText("")
        f.Refresh()
    end)

    -- Scrollable Custom Quips List
    local listBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    listBg:SetPoint("TOPLEFT", rightX, y - 148)
    listBg:SetSize(rightW, 276)
    listBg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    listBg:SetBackdropColor(0.05, 0.05, 0.08, 0.95)
    listBg:SetBackdropBorderColor(0.35, 0.36, 0.42, 0.9)

    local listScroll = CreateFrame("ScrollFrame", "QuippyCustomListScroll", listBg, "UIPanelScrollFrameTemplate")
    listScroll:SetPoint("TOPLEFT", 6, -6)
    listScroll:SetPoint("BOTTOMRIGHT", -28, 6)

    local listChild = CreateFrame("Frame", nil, listScroll)
    listChild:SetSize(rightW - 36, 260)
    listScroll:SetScrollChild(listChild)

    local emptyLbl = listChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    emptyLbl:SetPoint("TOPLEFT", 10, -14)
    emptyLbl:SetWidth(rightW - 56)
    emptyLbl:SetJustifyH("LEFT")
    emptyLbl:SetTextColor(0.68, 0.72, 0.78)
    emptyLbl:SetText("No custom quips yet for this trigger & scope.\nType one above and click 'Add Quip', or click 'Import / Export JSON' below to bulk-import a JSON pack!")

    local rowPool = {}

    local function getOrCreateRow(idx)
        if rowPool[idx] then return rowPool[idx] end
        local row = CreateFrame("Frame", nil, listChild, "BackdropTemplate")
        row:SetSize(rightW - 38, 36)
        row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })

        local txt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        txt:SetPoint("LEFT", 8, 0)
        txt:SetPoint("RIGHT", -136, 0)
        txt:SetJustifyH("LEFT")
        txt:SetWordWrap(true)
        txt:SetMaxLines(2)
        row.txt = txt

        local delBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
        delBtn:SetSize(38, 20)
        delBtn:SetPoint("RIGHT", -4, 0)
        delBtn:SetText("Del")
        row.delBtn = delBtn

        local editBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
        editBtn:SetSize(42, 20)
        editBtn:SetPoint("RIGHT", delBtn, "LEFT", -4, 0)
        editBtn:SetText("Edit")
        row.editBtn = editBtn

        local sayTestBtn = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
        sayTestBtn:SetSize(42, 20)
        sayTestBtn:SetPoint("RIGHT", editBtn, "LEFT", -4, 0)
        sayTestBtn:SetText("Test")
        row.testBtn = sayTestBtn

        rowPool[idx] = row
        return row
    end

    -- Bottom Utility Bar
    local jsonBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    jsonBtn:SetSize(164, 24)
    jsonBtn:SetPoint("BOTTOMLEFT", leftX, 14)
    jsonBtn:SetText("Import / Export JSON")
    jsonBtn:SetScript("OnClick", function()
        local jf = ensureJSONFrame()
        jf.statusTxt:SetText("")
        jf:Show()
    end)

    local clearTrigBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    clearTrigBtn:SetSize(128, 24)
    clearTrigBtn:SetPoint("LEFT", jsonBtn, "RIGHT", 10, 0)
    clearTrigBtn:SetText("Clear This Trigger")
    clearTrigBtn:SetScript("OnClick", function()
        local now = time()
        if (now - (f.clearConfirmAt or 0)) <= 5 then
            f.clearConfirmAt = 0
            ns.ClearCustomTrigger(f.activeScope, f.activeTrigger)
            f.editingIndex = nil
            compMsg:SetTextColor(0.95, 0.72, 0.35)
            compMsg:SetText("Cleared custom quips for this trigger.")
            f.Refresh()
            if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
        else
            f.clearConfirmAt = now
            compMsg:SetTextColor(1.0, 0.65, 0.35)
            compMsg:SetText("Click 'Clear This Trigger' again within 5s to confirm.")
        end
    end)

    local doneBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    doneBtn:SetSize(88, 24)
    doneBtn:SetPoint("BOTTOMRIGHT", -16, 14)
    doneBtn:SetText("Done")
    doneBtn:SetScript("OnClick", function() f:Hide() end)

    f.Refresh = function()
        local db = ns.EnsureDB()
        local pName = ns.SafeStr(UnitName("player"), "Character")
        local cCount = ns.CountCustomQuips("CHAR")
        local gCount = ns.CountCustomQuips("GLOBAL")

        charTab:SetText(string.format("%s (%d)", pName, cCount))
        globalTab:SetText(string.format("Global (%d)", gCount))
        if f.activeScope == "CHAR" then
            charTab:Disable()
            globalTab:Enable()
        else
            charTab:Enable()
            globalTab:Disable()
        end

        local blend = (db.settings and db.settings.customBlendMode) or "BLEND"
        blendBtn:SetText(blend == "ONLY" and "Mode: Custom Only" or "Mode: Mix 50/50")
        defCb:SetChecked((db.settings and db.settings.defaultQuipMode) == "CUSTOM")

        local visIdx = 0
        local activeVisible = false
        for _, def in ipairs(ns.CUSTOM_TRIGGER_LIST) do
            local tb = trigBtns[def.key]
            local lst = ns.GetCustomList(f.activeScope, def.key, false)
            local cnt = #lst
            local eligible = (f.activeScope == "GLOBAL")
                or (cnt > 0)
                or (not ns.IsTriggerEligibleForPlayer)
                or ns.IsTriggerEligibleForPlayer(def.key)
            if eligible then
                visIdx = visIdx + 1
                tb:ClearAllPoints()
                tb:SetPoint("TOPLEFT", 0, -(visIdx - 1) * 23)
                tb:Show()
                tb.countFs:SetText(cnt > 0 and ("(" .. cnt .. ")") or "")
                if f.activeTrigger == def.key then
                    activeVisible = true
                    tb:SetBackdropColor(0.24, 0.17, 0.07, 0.98)
                    tb.labelFs:SetTextColor(1.0, 0.86, 0.38)
                    tb.countFs:SetTextColor(0.45, 0.95, 0.62)
                else
                    tb:SetBackdropColor(0.08, 0.08, 0.11, 0.85)
                    tb.labelFs:SetTextColor(0.86, 0.88, 0.92)
                    tb.countFs:SetTextColor(0.65, 0.85, 0.72)
                end
            else
                tb:Hide()
            end
        end
        sideChild:SetSize(160, math.max(1, visIdx) * 23 + 8)
        if not activeVisible then
            f.activeTrigger = "general"
            local gtb = trigBtns["general"]
            if gtb then
                gtb:SetBackdropColor(0.24, 0.17, 0.07, 0.98)
                gtb.labelFs:SetTextColor(1.0, 0.86, 0.38)
                gtb.countFs:SetTextColor(0.45, 0.95, 0.62)
            end
        end

        local scopeLbl = (f.activeScope == "GLOBAL") and "Global (All Characters)" or ("This Character (" .. pName .. ")")
        local list = ns.GetCustomList(f.activeScope, f.activeTrigger, false)
        rightHdr:SetText(string.format("%s  —  %s  (%d)", TRIGGER_KEY_LABELS[f.activeTrigger] or f.activeTrigger, scopeLbl, #list))

        if f.editingIndex then
            addSaveBtn:SetText("Save Edit")
            cancelEditBtn:Show()
        else
            addSaveBtn:SetText("Add Quip")
            cancelEditBtn:Hide()
        end

        if #list == 0 then
            emptyLbl:Show()
        else
            emptyLbl:Hide()
        end

        for i = 1, #rowPool do
            rowPool[i]:Hide()
        end

        local rowH = 38
        for i = 1, #list do
            local row = getOrCreateRow(i)
            row:SetPoint("TOPLEFT", 2, -2 - (i - 1) * rowH)
            if i % 2 == 1 then
                row:SetBackdropColor(0.10, 0.10, 0.14, 0.85)
            else
                row:SetBackdropColor(0.07, 0.07, 0.10, 0.85)
            end
            if f.editingIndex == i then
                row:SetBackdropColor(0.22, 0.16, 0.06, 0.95)
            end
            row.txt:SetText(list[i])
            local lineCopy = list[i]
            local idxCopy = i
            row.editBtn:SetScript("OnClick", function()
                f.editingIndex = idxCopy
                compEb:SetText(lineCopy)
                compEb:SetFocus()
                compMsg:SetTextColor(0.95, 0.85, 0.45)
                compMsg:SetText("Editing quip #" .. idxCopy .. "...")
                f.Refresh()
            end)
            row.delBtn:SetScript("OnClick", function()
                ns.DeleteCustomQuip(f.activeScope, f.activeTrigger, idxCopy)
                if f.editingIndex == idxCopy then
                    f.editingIndex = nil
                    compEb:SetText("")
                elseif f.editingIndex and f.editingIndex > idxCopy then
                    f.editingIndex = f.editingIndex - 1
                end
                compMsg:SetTextColor(0.95, 0.72, 0.35)
                compMsg:SetText("Deleted custom quip.")
                f.Refresh()
                if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
            end)
            row.testBtn:SetScript("OnClick", function()
                local ctx = ns.BuildSpeechContext()
                local rendered = ns.RenderTemplate(lineCopy, ctx) or lineCopy
                if ns.ShowToast then
                    ns.ShowToast(rendered, (f.activeTrigger == "general") and "custom" or f.activeTrigger)
                end
            end)
            row:Show()
        end

        listChild:SetHeight(math.max(260, #list * rowH + 10))
    end

    f:SetScript("OnShow", function(self)
        self.clearConfirmAt = 0
        self.Refresh()
    end)
    f:Hide()
    customFrame = f
    return f
end

function ns.ToggleCustomQuipsPanel()
    local f = ensureCustomFrame()
    if f:IsShown() then
        f:Hide()
    else
        f:Show()
    end
end
