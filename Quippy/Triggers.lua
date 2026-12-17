local _, ns = ...

local SendChat = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage

local lastAutoQuipAt = 0
local wasAtCampfire = false
local wasWellFed = false
local wasEating = false
local wasDrinking = false
local wasResting = false
local wasInSleepingBag = false

local pendingLine = nil
local pendingMode = "campfire" -- "campfire", "food", "eat", "drink", or "polymorph"
local toastFrame = nil
local toastHideTimer = nil

local CAPITAL_CITIES = {
    ["Stormwind City"] = true,
    ["Ironforge"] = true,
    ["Darnassus"] = true,
    ["Orgrimmar"] = true,
    ["Thunder Bluff"] = true,
    ["Undercity"] = true,
}

local function matchAny(str, patterns)
    local low = str:lower()
    for i = 1, #patterns do
        if low:find(patterns[i], 1, true) then
            return true
        end
    end
    return false
end

local CAMPFIRE_PATTERNS = {
    "cozy fire",
    "campfire",
    "camp fire",
    "fireside",
    "hearthfire",
    "camp tent",
    "bonfire",
    "warmth of the",
}

local SLEEPING_BAG_PATTERNS = {
    "sleeping bag",
    "cozy sleeping",
    "bedroll",
}

local WELL_FED_EXACT = {
    ["well fed"] = true,
    ["well-fed"] = true,
}

local EATING_EXACT = {
    ["food"] = true,
    ["eating"] = true,
    ["food & drink"] = true,
}

local DRINKING_EXACT = {
    ["drink"] = true,
    ["drinking"] = true,
    ["refreshment"] = true,
    ["food & drink"] = true,
}

local function isWellFedAura(name)
    local low = name:lower()
    return WELL_FED_EXACT[low] or low:find("well fed", 1, true) ~= nil
end

local function isEatingAura(name)
    local low = name:lower()
    return EATING_EXACT[low] == true
end

local function isDrinkingAura(name)
    local low = name:lower()
    return DRINKING_EXACT[low] == true
end

-- Scan player buffs safely (WoW Forever 16001 C_UnitAuras + issecretvalue guard)
local function scanPlayerAuras()
    local hasCampfire, hasWellFed, hasEating, hasDrinking, hasCannibalize, hasSleepingBag = false, false, false, false, false, false
    local wellFedName = nil

    if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
        for i = 1, 40 do
            local aura = C_UnitAuras.GetAuraDataByIndex("player", i, "HELPFUL")
            if not aura then break end
            if not ns.IsSecret(aura) then
                local name = ns.SafeStr(aura.name, "")
                local spellID = ns.SafeNum(aura.spellId, 0)
                if name ~= "" and matchAny(name, SLEEPING_BAG_PATTERNS) then
                    hasSleepingBag = true
                elseif spellID == 7353 or (name ~= "" and matchAny(name, CAMPFIRE_PATTERNS)) then
                    hasCampfire = true
                end
                if spellID == 20577 or spellID == 20578 or (name ~= "" and name:lower():find("cannibalize", 1, true)) then
                    hasCannibalize = true
                end
                if name ~= "" then
                    if isWellFedAura(name) then
                        hasWellFed = true
                        wellFedName = name
                    end
                    if isEatingAura(name) then
                        hasEating = true
                    end
                    if isDrinkingAura(name) then
                        hasDrinking = true
                    end
                end
            end
        end
    elseif UnitBuff then
        for i = 1, 40 do
            local name, _, _, _, _, _, _, _, _, spellID = UnitBuff("player", i)
            if not name then break end
            if not ns.IsSecret(name) then
                local sName = ns.SafeStr(name, "")
                local sID = ns.SafeNum(spellID, 0)
                if matchAny(sName, SLEEPING_BAG_PATTERNS) then
                    hasSleepingBag = true
                elseif sID == 7353 or matchAny(sName, CAMPFIRE_PATTERNS) then
                    hasCampfire = true
                end
                if sID == 20577 or sID == 20578 or sName:lower():find("cannibalize", 1, true) then hasCannibalize = true end
                if isWellFedAura(sName) then
                    hasWellFed = true
                    wellFedName = sName
                end
                if isEatingAura(sName) then hasEating = true end
                if isDrinkingAura(sName) then hasDrinking = true end
            end
        end
    end

    return hasCampfire, hasWellFed, hasEating, hasDrinking, wellFedName, hasCannibalize, hasSleepingBag
end

function ns.IsInSleepingBag()
    local _, _, _, _, _, _, hasBag = scanPlayerAuras()
    return hasBag
end

-- Expose full live aura state for context-aware plain `/quip`
function ns.GetLiveQuipAuraState()
    local hasCampfire, hasWellFed, hasEating, hasDrinking, _, hasCannibalize, hasSleepingBag = scanPlayerAuras()
    local outdoorCamp = false
    if not hasSleepingBag and not hasCampfire then
        local resting = IsResting and (IsResting() and true or false) or false
        if resting and not (IsIndoors and IsIndoors()) then
            local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
            local subzone = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
            local lowSub = subzone:lower()
            if not (CAPITAL_CITIES[zone] or lowSub:find("inn", 1, true) or lowSub:find("tavern", 1, true)) then
                outdoorCamp = true
            end
        end
    end
    return {
        campfire = hasCampfire or outdoorCamp,
        wellFed = hasWellFed,
        eating = hasEating,
        drinking = hasDrinking,
        cannibalize = hasCannibalize,
        sleepingBag = hasSleepingBag,
    }
end

local TRIGGER_LABELS = {
    arbitrary   = "Random",
    custom      = "Custom Quips",
    campfire    = "Campfire",
    starter     = "Question (?)",
    data        = "Career Story",
    food        = "Well-Fed",
    eat         = "Eat",
    drink       = "Drink",
    polymorph   = "Polymorph",
    skillup     = "Skill-Up",
    levelup     = "Level Up!",
    hearthstone = "Hearthstone",
    travel      = "On the Road",
    flight      = "In Flight",
    transport   = "Docks / Transport",
    sleepingbag = "Sleeping Bag",
    auction     = "Auction House",
    innbind     = "New Inn Home",
    partyheal   = "Party Heal",
    randobuff   = "Stranger Buff",
    death       = "Upon Death",
    emotes      = "Social Emote",
    gatherfail  = "Can't Gather Yet",
    questprog   = "Quest Progress",
    questready  = "Quest Turn-In",
    autorun     = "Long Trek",
    follow      = "Following",
    honorkill   = "Honorable Kill",
    training    = "Class Training",
    pettrain    = "Pet Training",
    bosskill    = "Boss Kill!",
    campplace   = "Placing Camp",
    ghostrun    = "Ghost Run",
    cannibalize = "Cannibalize",
}

local SELECTABLE_TYPES = {
    { key = "arbitrary",   label = "Random (Any)",      pinned = true },
    { key = "custom",      label = "Custom Quips",      pinned = true },
    { key = "auction",     label = "Auction House" },
    { key = "autorun",     label = "Autorun (20s+)" },
    { key = "bosskill",    label = "Boss Kill!" },
    { key = "campfire",    label = "Campfire RP" },
    { key = "gatherfail",  label = "Can't Gather Yet" },
    { key = "cannibalize", label = "Cannibalize" },
    { key = "data",        label = "Career Story" },
    { key = "training",    label = "Class Training" },
    { key = "transport",   label = "Docks / Transport" },
    { key = "drink",       label = "Drink / Rest" },
    { key = "eat",         label = "Eat / Snack" },
    { key = "follow",      label = "Following (/follow)" },
    { key = "ghostrun",    label = "Ghost Run (60s)" },
    { key = "hearthstone", label = "Hearthstone" },
    { key = "honorkill",   label = "Honor Kill (/yell)" },
    { key = "flight",      label = "In Flight" },
    { key = "levelup",     label = "Level-Up" },
    { key = "innbind",     label = "New Inn Home" },
    { key = "travel",      label = "On the Road" },
    { key = "partyheal",   label = "Party Heal" },
    { key = "pettrain",    label = "Pet Training" },
    { key = "campplace",   label = "Placing Camp / Features" },
    { key = "polymorph",   label = "Polymorph" },
    { key = "questprog",   label = "Quest Progress" },
    { key = "questready",  label = "Quest Turn-In" },
    { key = "starter",     label = "Question (?)" },
    { key = "skillup",     label = "Skill-Up" },
    { key = "sleepingbag", label = "Sleeping Bag" },
    { key = "emotes",      label = "Social Emote" },
    { key = "randobuff",   label = "Stranger Buff" },
    { key = "death",       label = "Upon Death" },
    { key = "food",        label = "Well-Fed Feast" },
}

local function generateLineForMode(mode, isReroll)
    if mode == "food" then
        return ns.GenerateFoodLine()
    elseif mode == "eat" or mode == "drink" then
        local ph = (isReroll and ns.lastEatDrinkContext and ns.lastEatDrinkContext.kind == mode)
            and ns.lastEatDrinkContext.phase or nil
        return ns.GenerateEatDrinkLine(mode, ph)
    elseif mode == "polymorph" then
        return ns.GeneratePolymorphLine()
    elseif mode == "skillup" then
        -- Reroll ALWAYS keeps the exact skill & rank that triggered the toast (changes copy, not trigger!)
        if isReroll then
            local sc = ns.lastSkillContext
            if sc and sc.name and sc.name ~= "" and (sc.rank or 0) > 0 then
                return ns.GenerateSkillUpLine(sc.name, sc.rank)
            end
            local _, st = ns.EnsureDB()
            if st and st.lastSkillName and st.lastSkillName ~= "" and (st.lastSkillRank or 0) > 0 then
                return ns.GenerateSkillUpLine(st.lastSkillName, st.lastSkillRank)
            end
        end
        local sName, sRank = ns.PickAssortedSkill(true)
        return ns.GenerateSkillUpLine(sName, sRank)
    elseif mode == "levelup" then
        return ns.GenerateLevelUpLine(ns.lastDingLevel or UnitLevel("player"))
    elseif mode == "hearthstone" then
        return ns.GenerateHearthstoneLine()
    elseif mode == "travel" then
        return ns.GenerateTravelLine()
    elseif mode == "flight" then
        local ph = (isReroll and ns.lastFlightContext) and ns.lastFlightContext.phase or nil
        return ns.GenerateFlightLine(ph)
    elseif mode == "transport" then
        local tc = isReroll and ns.lastTransportContext or nil
        return ns.GenerateTransportLine(tc and tc.kind or nil, tc and tc.hub ~= "" and tc.hub or nil)
    elseif mode == "sleepingbag" then
        local sl = isReroll and ns.lastSleepContext or nil
        return ns.GenerateSleepingBagLine(sl and sl.partner ~= "" and sl.partner or nil)
    elseif mode == "auction" then
        local ac = isReroll and ns.lastAuctionContext or nil
        return ns.GenerateAuctionLine(ac and ac.item ~= "" and ac.item or nil, ac and ac.price ~= "" and ac.price or nil)
    elseif mode == "innbind" then
        local ic = isReroll and ns.lastInnBindContext or nil
        return ns.GenerateInnBindLine(ic and ic.home ~= "" and ic.home or nil, ic and ic.prev ~= "" and ic.prev or nil)
    elseif mode == "partyheal" then
        local hc = isReroll and ns.lastPartyHealContext or nil
        return ns.GeneratePartyHealLine(hc and hc.healer or nil, hc and hc.spell or nil, hc and hc.kind or nil)
    elseif mode == "randobuff" then
        local bc = isReroll and ns.lastRandoBuffContext or nil
        return ns.GenerateRandoBuffLine(bc and bc.buff or nil, bc and bc.buffer or nil)
    elseif mode == "death" then
        local dc = isReroll and ns.lastDeathContext or nil
        return ns.GenerateDeathLine(dc and dc.killer or "", dc and dc.cause or "combat")
    elseif mode == "emotes" then
        local ec = isReroll and ns.lastEmoteContext or nil
        return ns.GenerateEmoteLine(ec and ec.bucket or nil, ec and ec.target or nil)
    elseif mode == "gatherfail" then
        local gc = isReroll and ns.lastGatherFailContext or nil
        return ns.GenerateGatherFailLine(gc and gc.skill or nil, gc and gc.rank or nil, gc and gc.target or nil)
    elseif mode == "questprog" then
        local qc = isReroll and ns.lastQuestProgContext or nil
        return ns.GenerateQuestProgressLine(qc and qc.kind or "collect", qc and qc.target or nil, qc and qc.cur or 4, qc and qc.max or 8)
    elseif mode == "questready" then
        local qr = isReroll and ns.lastQuestReadyContext or nil
        return ns.GenerateQuestReadyLine(qr and qr.title or nil, qr and qr.dest or nil, qr and qr.id or nil, qr and qr.level or nil)
    elseif mode == "autorun" then
        local ar = isReroll and ns.lastAutorunContext or nil
        local mountedOv = (ar ~= nil) and ar.mounted or nil
        return ns.GenerateAutorunLine(mountedOv)
    elseif mode == "follow" then
        local fc = isReroll and ns.lastFollowContext or nil
        return ns.GenerateFollowLine(fc and fc.target or nil)
    elseif mode == "honorkill" then
        local hc = isReroll and ns.lastHonorKillContext or nil
        return ns.GenerateHonorKillLine(hc and hc.victim or nil, hc and hc.rank or nil)
    elseif mode == "training" then
        local tc = (isReroll and ns.lastTrainingContext and not ns.lastTrainingContext.isPet) and ns.lastTrainingContext or nil
        return ns.GenerateClassTrainingLine(tc and tc.spell or nil, tc and tc.cls or nil)
    elseif mode == "pettrain" then
        local tc = (isReroll and ns.lastTrainingContext and ns.lastTrainingContext.isPet) and ns.lastTrainingContext or nil
        return ns.GeneratePetTrainingLine(tc and tc.spell or nil, tc and tc.petName or nil, tc and tc.cls or nil)
    elseif mode == "bosskill" then
        local bc = isReroll and ns.lastBossKillContext or nil
        return ns.GenerateBossKillLine(bc and bc.boss or nil)
    elseif mode == "campplace" then
        local cc = isReroll and ns.lastCampPlaceContext or nil
        return ns.GenerateCampPlaceLine(cc and cc.key or nil, cc and cc.name or nil)
    elseif mode == "ghostrun" then
        return ns.GenerateGhostRunLine()
    elseif mode == "cannibalize" then
        return ns.GenerateCannibalizeLine()
    elseif mode == "starter" then
        return ns.GenerateCampfireLine("starter")
    elseif mode == "data" then
        return ns.GenerateCampfireLine("data")
    elseif mode == "campfire" then
        return ns.GenerateCampfireLine()
    elseif mode == "arbitrary" then
        return ns.GenerateArbitraryLine()
    elseif mode == "custom" then
        local cLine = ns.GenerateCustomQuipLine and ns.GenerateCustomQuipLine()
        return cLine or "No custom quips saved yet—type /quip custom to create your own!"
    end
    return ns.GenerateCampfireLine()
end

-- Preserve valid WoW item & quest hyperlinks (Questie / shift-click style!) while stripping stray pipes/newlines
-- and enforcing WoW's 255-byte chat limit so a link is never truncated mid-escape.
local function sanitizeChatLine(line)
    local s = tostring(line or ""):gsub("[\r\n]+", " ")
    -- Unwrap accidental outer [...] around a valid hyperlink (double-bracketed links corrupt WoW's chat parser!)
    s = s:gsub("%[(|c%x%x%x%x%x%x%x%x|H[^|]+|h%[[^%]]+%]|h|r)%]", "%1")
    s = s:gsub("%[(|cn[^|:]+:|H[^|]+|h%[[^%]]+%]|h|r)%]", "%1")
    s = s:gsub("%[(|H[^|]+|h%[[^%]]+%]|h)%]", "%1")
    local links = {}
    local function stash(lk)
        links[#links + 1] = lk
        return "\1QPLK" .. #links .. "\2"
    end
    s = s:gsub("|c%x%x%x%x%x%x%x%x|Hitem:[^|]+|h%[[^%]]+%]|h|r", stash)
    s = s:gsub("|cn[^|:]+:|Hitem:[^|]+|h%[[^%]]+%]|h|r", stash)
    s = s:gsub("|c%x%x%x%x%x%x%x%x|Hquest:[^|]+|h%[[^%]]+%]|h|r", stash)
    s = s:gsub("|c%x%x%x%x%x%x%x%x|Hspell:[^|]+|h%[[^%]]+%]|h|r", stash)
    s = s:gsub("|cn[^|:]+:|Hspell:[^|]+|h%[[^%]]+%]|h|r", stash)
    s = s:gsub("|Hitem:[^|]+|h%[[^%]]+%]|h", stash)
    s = s:gsub("|Hquest:[^|]+|h%[[^%]]+%]|h", stash)
    s = s:gsub("|Hspell:[^|]+|h%[[^%]]+%]|h", stash)
    -- Strip any remaining unmatched/stray pipes so WoW never rejects the message
    s = s:gsub("|", " ")
    local restored = s:gsub("\1QPLK(%d+)\2", function(idx)
        return links[tonumber(idx)] or ""
    end)
    -- If hyperlink byte overhead would exceed WoW's 255-byte chat limit, gracefully unwrap links to [Display Name]
    if #restored > 250 and #links > 0 then
        restored = s:gsub("\1QPLK(%d+)\2", function(idx)
            local lk = links[tonumber(idx)] or ""
            return lk:match("|h(%[[^%]]+%])|h") or ""
        end)
    end
    return restored
end

local function applySecureMacro(btn, line)
    if not btn or InCombatLockdown() then return end
    local db = ns.EnsureDB()
    local ch = (db.settings and db.settings.channel) or "SAY"
    local clean = sanitizeChatLine(line)
    local isDead = UnitIsDeadOrGhost and (UnitIsDeadOrGhost("player") and true or false) or false

    -- WoW blocks /s, /y, and /e while dead: use /ra or /p in a group, or local echo when solo
    local partyFallbackToSay = (ch == "PARTY") and not (ns.IsInStandardParty and ns.IsInStandardParty())
    if isDead and (ch == "SAY" or ch == "EMOTE" or partyFallbackToSay or pendingMode == "honorkill" or pendingMode == "randobuff") then
        if IsInRaid and IsInRaid() then
            btn:SetAttribute("type", "macro")
            btn:SetAttribute("macrotext", "/ra " .. clean)
            btn.deadEchoMode = false
            if btn.label then btn.label:SetText("Raid") end
            return
        elseif ns.IsInStandardParty and ns.IsInStandardParty() then
            btn:SetAttribute("type", "macro")
            btn:SetAttribute("macrotext", "/p " .. clean)
            btn.deadEchoMode = false
            if btn.label then btn.label:SetText("Party") end
            return
        else
            btn:SetAttribute("type", nil)
            btn:SetAttribute("macrotext", nil)
            btn.deadEchoMode = true
            if btn.label then btn.label:SetText("Echo") end
            return
        end
    end

    btn.deadEchoMode = false
    -- Honorable kills and passing-stranger buff thanks ALWAYS use /yell (never party/guild!) unless Local Only
    if (pendingMode == "honorkill" or pendingMode == "randobuff") and ch ~= "SELF" then
        btn:SetAttribute("type", "macro")
        btn:SetAttribute("macrotext", "/y " .. clean)
        if btn.label then btn.label:SetText("Yell") end
        return
    end
    if ch == "SAY" then
        btn:SetAttribute("type", "macro")
        btn:SetAttribute("macrotext", "/s " .. clean)
        if btn.label then btn.label:SetText("Say") end
    elseif ch == "EMOTE" then
        btn:SetAttribute("type", "macro")
        btn:SetAttribute("macrotext", "/e " .. clean)
        if btn.label then btn.label:SetText("Emote") end
    elseif ch == "PARTY" then
        if ns.IsInStandardParty and ns.IsInStandardParty() then
            btn:SetAttribute("type", "macro")
            btn:SetAttribute("macrotext", "/p " .. clean)
            if btn.label then btn.label:SetText("Party") end
        else
            btn:SetAttribute("type", "macro")
            btn:SetAttribute("macrotext", "/s " .. clean)
            if btn.label then btn.label:SetText("Say") end
        end
    else
        btn:SetAttribute("type", nil)
        btn:SetAttribute("macrotext", nil)
        if btn.label then btn.label:SetText("Print") end
    end
end

local MENU_CHANNELS = {
    { key = "SAY",     label = "Say (/s)",      slash = "/s "  },
    { key = "PARTY",   label = "Party (/p)",    slash = "/p "  },
    { key = "GUILD",   label = "Guild (/g)",    slash = "/g "  },
    { key = "RAID",    label = "Raid (/ra)",    slash = "/ra " },
    { key = "YELL",    label = "Yell (/y)",     slash = "/y "  },
    { key = "EMOTE",   label = "Emote (/e)",    slash = "/e "  },
    { key = "GENERAL", label = "General (/1)",  slash = "/1 "  },
    { key = "SELF",    label = "Local Only",    slash = nil    },
}

local function updateToastButtons(f, line)
    if not f or InCombatLockdown() then return end
    applySecureMacro(f.sayBtn, line)
    local clean = sanitizeChatLine(line)
    if f.channelMenuBtns then
        for _, entry in ipairs(f.channelMenuBtns) do
            if entry.slash then
                entry.btn:SetAttribute("type", "macro")
                entry.btn:SetAttribute("macrotext", entry.slash .. clean)
            else
                entry.btn:SetAttribute("type", nil)
                entry.btn:SetAttribute("macrotext", nil)
            end
        end
    end
end

local function isInteractingWithToast(f)
    if not f or not f:IsShown() or f.hideAfterCombat then return false end
    if f.isDragging then return true end
    if f.IsMouseOver and f:IsMouseOver() then return true end
    if f.channelMenu and f.channelMenu:IsShown() then return true end
    if f.typeMenu and f.typeMenu:IsShown() then return true end
    return false
end

local function cancelToastHideTimer()
    if toastHideTimer then
        toastHideTimer:Cancel()
        toastHideTimer = nil
    end
end

local function resetToastHideTimer(f, delayOverride)
    cancelToastHideTimer()
    if not f or not f:IsShown() or f.hideAfterCombat then return end
    local db = ns.EnsureDB()
    local hideSec = delayOverride or (db.settings and db.settings.toastDuration) or 25
    toastHideTimer = C_Timer.NewTimer(hideSec, function()
        toastHideTimer = nil
        if not f:IsShown() then return end
        -- Never auto-dismiss while the user is hovering, dragging, clicking, or has a menu open!
        if isInteractingWithToast(f) then
            resetToastHideTimer(f, 2)
            return
        end
        if InCombatLockdown() then
            f.hideAfterCombat = true
            f:SetAlpha(0)
        else
            if f.channelMenu then f.channelMenu:Hide() end
            if f.typeMenu then f.typeMenu:Hide() end
            f:SetAlpha(1)
            f:Hide()
        end
    end)
end

local function dismissToast(f)
    f = f or toastFrame
    pendingLine = nil
    cancelToastHideTimer()
    if not f then return end
    if InCombatLockdown() then
        -- If our secure PostClick wrapper already hid the toast in combat, we're done;
        -- otherwise fade it immediately to alpha 0 and finish :Hide() when combat ends.
        if f:IsShown() then
            f.hideAfterCombat = true
            f:SetAlpha(0)
        else
            f.hideAfterCombat = false
        end
    else
        f.hideAfterCombat = false
        if f.channelMenu then f.channelMenu:Hide() end
        if f.typeMenu then f.typeMenu:Hide() end
        f:SetAlpha(1)
        f:Hide()
    end
end

-- Auto-dismiss the toast the instant our pending quip actually lands in chat
-- (handles ActionButtonUseKeyDown=1, keybinds, or mouse drifting off Say before mouse-up!)
local function onOwnChatSpoken(_, msg, sender)
    if not pendingLine or not toastFrame or not toastFrame:IsShown() then return end
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local me = ns.SafeStr(UnitName("player"), "")
    if sender and not ns.IsSecret(sender) and type(sender) == "string" and me ~= "" then
        local shortSender = sender:gsub("%-.*$", "")
        if shortSender ~= me then return end
    end
    local cleanPending = sanitizeChatLine(pendingLine)
    if msg == cleanPending or msg == pendingLine then
        dismissToast(toastFrame)
    end
end

for _, ev in ipairs({
    "CHAT_MSG_SAY",
    "CHAT_MSG_YELL",
    "CHAT_MSG_EMOTE",
    "CHAT_MSG_PARTY",
    "CHAT_MSG_PARTY_LEADER",
    "CHAT_MSG_GUILD",
    "CHAT_MSG_RAID",
    "CHAT_MSG_RAID_LEADER",
    "CHAT_MSG_CHANNEL",
}) do
    ns.RegisterEvent(ev, onOwnChatSpoken)
end

-- Cozy floating toast banner:
-- Uses SecureActionButtonTemplate with RegisterForClicks("AnyDown", "AnyUp") + useOnKeyDown=false
-- so Blizzard's native /s macro engine speaks the line cleanly AND PostClick hides the modal on mouse-up.
local function ensureToastFrame()
    if toastFrame then return toastFrame end

    local f = CreateFrame("Frame", "QuippyToast", UIParent, "BackdropTemplate")
    f:SetSize(460, 98)
    f:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 170)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self)
        self.isDragging = true
        cancelToastHideTimer()
        self:StartMoving()
    end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        self.isDragging = false
        resetToastHideTimer(self)
    end)
    f:SetScript("OnEnter", function(self)
        cancelToastHideTimer()
    end)
    f:SetScript("OnLeave", function(self)
        if not isInteractingWithToast(self) then
            resetToastHideTimer(self)
        end
    end)
    f:SetScript("OnMouseDown", function(self)
        resetToastHideTimer(self)
    end)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("DIALOG")
    if f.SetBackdrop then
        f:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Buttons\\WHITE8X8",
            edgeSize = 1,
        })
        f:SetBackdropColor(0.08, 0.06, 0.05, 0.94)
        f:SetBackdropBorderColor(0.95, 0.58, 0.14, 0.95)
    end

    local header = f:CreateFontString(nil, "OVERLAY")
    header:SetFont("Fonts\\FRIZQT__.TTF", 10, "")
    header:SetPoint("TOPLEFT", 10, -8)
    header:SetTextColor(0.98, 0.68, 0.22, 1)
    f.header = header

    -- Restricted-environment secure header so clicking Say / Channel / Dismiss / X
    -- genuinely hides QuippyToast immediately EVEN DURING COMBAT LOCKDOWN (zero taint!).
    local secHeader = nil
    pcall(function()
        if SecureHandlerWrapScript then
            secHeader = CreateFrame("Frame", "QuippySecureToastHeader", f, "SecureHandlerBaseTemplate")
            secHeader:SetFrameRef("toast", f)
        end
    end)

    local function wrapSecureHideAfterAction(btn)
        if not secHeader or not SecureHandlerWrapScript then return end
        pcall(SecureHandlerWrapScript, btn, "OnClick", secHeader,
            [[ return nil, (not down) and "hide" or nil ]],
            [[ if message == "hide" then local t = owner:GetFrameRef("toast"); if t then t:Hide() end end ]]
        )
    end

    local function wrapSecureHideOnClick(btn)
        if not secHeader or not SecureHandlerWrapScript then return end
        pcall(SecureHandlerWrapScript, btn, "OnClick", secHeader,
            [[ local t = owner:GetFrameRef("toast"); if t then t:Hide() end ]],
            nil
        )
    end

    local closeX = CreateFrame("Button", "QuippyToastCloseX", f)
    closeX:SetSize(20, 20)
    closeX:SetPoint("TOPRIGHT", -6, -5)
    local closeTxt = closeX:CreateFontString(nil, "OVERLAY")
    closeTxt:SetFont("Fonts\\FRIZQT__.TTF", 11, "")
    closeTxt:SetPoint("CENTER")
    closeTxt:SetTextColor(0.75, 0.68, 0.58, 1)
    closeTxt:SetText("X")
    closeX:SetScript("OnClick", function()
        dismissToast(f)
    end)
    wrapSecureHideOnClick(closeX)

    -- Auto-trigger info "?" badge (shown only when Quippy pops up automatically)
    local infoBtn = CreateFrame("Button", "QuippyTriggerInfoBtn", f, "BackdropTemplate")
    infoBtn:SetSize(18, 18)
    infoBtn:SetPoint("RIGHT", closeX, "LEFT", -4, 0)
    if infoBtn.SetBackdrop then
        infoBtn:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Buttons\\WHITE8X8",
            edgeSize = 1,
        })
        infoBtn:SetBackdropColor(0.18, 0.13, 0.07, 0.95)
        infoBtn:SetBackdropBorderColor(0.95, 0.58, 0.14, 0.85)
    end
    local infoTxt = infoBtn:CreateFontString(nil, "OVERLAY")
    infoTxt:SetFont("Fonts\\FRIZQT__.TTF", 11, "OUTLINE")
    infoTxt:SetPoint("CENTER", 0, 0)
    infoTxt:SetTextColor(1, 0.86, 0.45, 1)
    infoTxt:SetText("?")
    infoBtn:SetScript("OnEnter", function(self)
        self:SetBackdropColor(0.32, 0.21, 0.10, 1)
        cancelToastHideTimer()
        if GameTooltip and f.triggerReason then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("Quippy Auto-Trigger", 1.0, 0.82, 0.25)
            GameTooltip:AddLine(f.triggerReason, 0.96, 0.94, 0.90, true)
            if ns.GetAttitudeDisplayLabel then
                GameTooltip:AddLine("Attitude: " .. ns.GetAttitudeDisplayLabel(), 0.72, 0.78, 0.86)
            end
            GameTooltip:Show()
        end
    end)
    infoBtn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(0.18, 0.13, 0.07, 0.95)
        if GameTooltip then GameTooltip:Hide() end
        if not isInteractingWithToast(f) then
            resetToastHideTimer(f)
        end
    end)
    infoBtn:Hide()
    f.infoBtn = infoBtn

    local text = f:CreateFontString(nil, "OVERLAY")
    text:SetFont("Fonts\\FRIZQT__.TTF", 12, "")
    text:SetPoint("TOPLEFT", 10, -24)
    text:SetPoint("TOPRIGHT", -10, -24)
    text:SetJustifyH("LEFT")
    text:SetJustifyV("TOP")
    text:SetWordWrap(true)
    text:SetTextColor(0.96, 0.94, 0.90, 1)
    f.text = text

    local function styleBtn(b, label, w)
        b:SetSize(w, 22)
        if b.SetBackdrop then
            b:SetBackdrop({
                bgFile = "Interface\\Buttons\\WHITE8X8",
                edgeFile = "Interface\\Buttons\\WHITE8X8",
                edgeSize = 1,
            })
            b:SetBackdropColor(0.20, 0.14, 0.08, 1)
            b:SetBackdropBorderColor(0.95, 0.58, 0.14, 0.85)
        end
        local fs = b:CreateFontString(nil, "OVERLAY")
        fs:SetFont("Fonts\\FRIZQT__.TTF", 11, "")
        fs:SetPoint("CENTER")
        fs:SetTextColor(1, 0.88, 0.65, 1)
        fs:SetText(label)
        b.label = fs
        b:SetScript("OnEnter", function(self)
            self:SetBackdropColor(0.32, 0.21, 0.10, 1)
            cancelToastHideTimer()
        end)
        b:SetScript("OnLeave", function(self)
            self:SetBackdropColor(0.20, 0.14, 0.08, 1)
            if not isInteractingWithToast(f) then
                resetToastHideTimer(f)
            end
        end)
    end

    local function mkBtn(label, w, onClick)
        local b = CreateFrame("Button", nil, f, "BackdropTemplate")
        styleBtn(b, label, w)
        b:SetScript("OnClick", onClick)
        return b
    end

    -- 1. "Say" button (SecureActionButtonTemplate + useOnKeyDown=false + AnyDown/AnyUp)
    local sayBtn = CreateFrame("Button", "QuippySayBtn", f, "SecureActionButtonTemplate,BackdropTemplate")
    styleBtn(sayBtn, "Say", 78)
    sayBtn:RegisterForClicks("AnyDown", "AnyUp")
    sayBtn:SetAttribute("useOnKeyDown", false)
    sayBtn:SetScript("PostClick", function(self, _, down)
        if down then return end
        local db = ns.EnsureDB()
        if ((db.settings and db.settings.channel == "SELF") or self.deadEchoMode) and pendingLine then
            ns.Print('"' .. pendingLine .. '"')
        end
        dismissToast(f)
    end)
    wrapSecureHideAfterAction(sayBtn)
    sayBtn:SetPoint("BOTTOMLEFT", 10, 8)
    f.sayBtn = sayBtn

    -- 1b. Hamburger channel menu button (drawn with 3 crisp bars so it never renders missing glyphs)
    local menuBtn = CreateFrame("Button", "QuippyChannelMenuBtn", f, "BackdropTemplate")
    styleBtn(menuBtn, "", 26)
    for idx = -1, 1 do
        local bar = menuBtn:CreateTexture(nil, "OVERLAY")
        bar:SetTexture("Interface\\Buttons\\WHITE8X8")
        bar:SetSize(12, 2)
        bar:SetVertexColor(1, 0.85, 0.55, 1)
        bar:SetPoint("CENTER", menuBtn, "CENTER", 0, idx * 4)
    end
    menuBtn:SetPoint("LEFT", sayBtn, "RIGHT", 4, 0)

    -- Popup channel menu frame (opens UPWARD so it never clips off the bottom of the screen!)
    local menu = CreateFrame("Frame", "QuippyChannelMenu", f, "BackdropTemplate")
    menu:SetSize(134, #MENU_CHANNELS * 22 + 10)
    menu:SetPoint("BOTTOMLEFT", menuBtn, "TOPLEFT", 0, 4)
    menu:SetFrameStrata("TOOLTIP")
    if menu.SetBackdrop then
        menu:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Buttons\\WHITE8X8",
            edgeSize = 1,
        })
        menu:SetBackdropColor(0.07, 0.06, 0.05, 0.97)
        menu:SetBackdropBorderColor(0.95, 0.58, 0.14, 0.95)
    end
    menu:Hide()
    f.channelMenu = menu
    f.channelMenuBtns = {}

    for i, chDef in ipairs(MENU_CHANNELS) do
        local cb = CreateFrame("Button", "QuippyChanBtn" .. i, menu, "SecureActionButtonTemplate,BackdropTemplate")
        cb:SetSize(124, 20)
        cb:SetPoint("TOPLEFT", 5, -5 - (i - 1) * 22)
        if cb.SetBackdrop then
            cb:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })
            cb:SetBackdropColor(0.14, 0.10, 0.07, 0.85)
        end
        local fs = cb:CreateFontString(nil, "OVERLAY")
        fs:SetFont("Fonts\\FRIZQT__.TTF", 11, "")
        fs:SetPoint("LEFT", 8, 0)
        fs:SetTextColor(1, 0.90, 0.72, 1)
        fs:SetText(chDef.label)
        cb:SetScript("OnEnter", function(self) self:SetBackdropColor(0.32, 0.21, 0.10, 1) end)
        cb:SetScript("OnLeave", function(self) self:SetBackdropColor(0.14, 0.10, 0.07, 0.85) end)
        cb:RegisterForClicks("AnyDown", "AnyUp")
        cb:SetAttribute("useOnKeyDown", false)
        cb:SetScript("PostClick", function(_, _, down)
            if down then return end
            if chDef.key == "SELF" and pendingLine then
                ns.Print('"' .. pendingLine .. '"')
            end
            dismissToast(f)
        end)
        wrapSecureHideAfterAction(cb)
        f.channelMenuBtns[#f.channelMenuBtns + 1] = { btn = cb, slash = chDef.slash, key = chDef.key }
    end

    menuBtn:SetScript("OnClick", function()
        if InCombatLockdown() then return end
        if menu:IsShown() then
            menu:Hide()
        else
            if f.typeMenu then f.typeMenu:Hide() end
            menu:Show()
            resetToastHideTimer(f)
        end
    end)

    -- Dynamic toast height helper so 3-4 line quips never overlap bottom buttons
    local function resizeToastForText(frame)
        if not frame or not frame.text or InCombatLockdown() then return end
        local th = frame.text.GetStringHeight and frame.text:GetStringHeight() or 36
        local h = math.max(98, math.min(186, math.ceil(th) + 64))
        frame:SetHeight(h)
    end
    f.resizeForText = resizeToastForText

    -- 2. "Reroll" button (keeps the exact same trigger & context, retries to guarantee fresh copy!)
    local rerollBtn = mkBtn("Reroll", 72, function()
        if InCombatLockdown() then return end
        local prev = pendingLine
        local newLine = generateLineForMode(pendingMode, true)
        for _ = 1, 6 do
            if newLine ~= prev then break end
            newLine = generateLineForMode(pendingMode, true)
        end
        pendingLine = newLine
        ns.lastShownQuip = newLine
        f.text:SetText('"' .. newLine .. '"')
        resizeToastForText(f)
        updateToastButtons(f, newLine)
        resetToastHideTimer(f)
    end)
    rerollBtn:SetPoint("LEFT", menuBtn, "RIGHT", 8, 0)

    -- 2b. Trigger Type selector button + compact 2-column UPWARD popup menu (never clips off-screen!)
    local typeBtn = CreateFrame("Button", "QuippyTypeMenuBtn", f, "BackdropTemplate")
    styleBtn(typeBtn, "Type: Random", 148)
    typeBtn:SetPoint("LEFT", rerollBtn, "RIGHT", 8, 0)
    f.typeBtn = typeBtn

    local typeCols = 2
    local pinnedTypes, alphaTypes = {}, {}
    for _, tDef in ipairs(SELECTABLE_TYPES) do
        if tDef.pinned then
            pinnedTypes[#pinnedTypes + 1] = tDef
        elseif (not ns.IsTriggerEligibleForPlayer) or ns.IsTriggerEligibleForPlayer(tDef.key) then
            alphaTypes[#alphaTypes + 1] = tDef
        end
    end
    table.sort(alphaTypes, function(a, b) return a.label:lower() < b.label:lower() end)

    local pinnedRows = math.ceil(#pinnedTypes / typeCols)
    local alphaRows = math.ceil(#alphaTypes / typeCols)
    local typeRows = pinnedRows + alphaRows
    local typeMenu = CreateFrame("Frame", "QuippyTypeMenu", f, "BackdropTemplate")
    typeMenu:SetSize(308, typeRows * 22 + 10)
    typeMenu:SetPoint("BOTTOMLEFT", typeBtn, "TOPLEFT", -40, 4)
    typeMenu:SetFrameStrata("TOOLTIP")
    if typeMenu.SetBackdrop then
        typeMenu:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Buttons\\WHITE8X8",
            edgeSize = 1,
        })
        typeMenu:SetBackdropColor(0.08, 0.06, 0.05, 0.97)
        typeMenu:SetBackdropBorderColor(0.95, 0.58, 0.14, 0.95)
    end
    typeMenu:Hide()
    f.typeMenu = typeMenu

    local typeMenuBtns = {}
    local function addTypeBtn(idx, tDef, col, row)
        local tb = CreateFrame("Button", "QuippyTypeBtn" .. idx, typeMenu, "BackdropTemplate")
        tb:SetSize(146, 20)
        tb:SetPoint("TOPLEFT", 5 + col * 152, -5 - row * 22)
        if tb.SetBackdrop then
            tb:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8" })
            tb:SetBackdropColor(0.14, 0.10, 0.06, 0.9)
        end
        local tfs = tb:CreateFontString(nil, "OVERLAY")
        tfs:SetFont("Fonts\\FRIZQT__.TTF", 11, "")
        tfs:SetPoint("LEFT", 8, 0)
        tfs:SetTextColor(1, 0.90, 0.70, 1)
        tfs:SetText(tDef.label)
        tb.label = tfs
        tb.key = tDef.key
        tb:SetScript("OnEnter", function(self) self:SetBackdropColor(0.32, 0.21, 0.10, 1) end)
        tb:SetScript("OnLeave", function(self)
            if pendingMode == self.key then
                self:SetBackdropColor(0.24, 0.16, 0.07, 1)
            else
                self:SetBackdropColor(0.14, 0.10, 0.06, 0.9)
            end
        end)
        tb:SetScript("OnClick", function()
            if InCombatLockdown() then return end
            pendingMode = tDef.key
            local label = (TRIGGER_LABELS[pendingMode] or "Campfire"):upper()
            f.header:SetText("QUIPPY  //  " .. label .. " QUIP")
            if f.typeBtn and f.typeBtn.label then
                f.typeBtn.label:SetText("Topic: " .. (TRIGGER_LABELS[pendingMode] or "Random"))
            end
            local newLine = generateLineForMode(pendingMode)
            pendingLine = newLine
            ns.lastShownQuip = newLine
            f.text:SetText('"' .. newLine .. '"')
            resizeToastForText(f)
            updateToastButtons(f, newLine)
            typeMenu:Hide()
            resetToastHideTimer(f)
        end)
        typeMenuBtns[#typeMenuBtns + 1] = tb
    end

    local btnCounter = 0
    for i, tDef in ipairs(pinnedTypes) do
        btnCounter = btnCounter + 1
        addTypeBtn(btnCounter, tDef, (i - 1) % typeCols, math.floor((i - 1) / typeCols))
    end
    for i, tDef in ipairs(alphaTypes) do
        btnCounter = btnCounter + 1
        local col = (i <= alphaRows) and 0 or 1
        local row = pinnedRows + ((i <= alphaRows) and (i - 1) or (i - alphaRows - 1))
        addTypeBtn(btnCounter, tDef, col, row)
    end

    typeBtn:SetScript("OnClick", function()
        if InCombatLockdown() then return end
        if typeMenu:IsShown() then
            typeMenu:Hide()
        else
            menu:Hide()
            for _, tb in ipairs(typeMenuBtns) do
                if pendingMode == tb.key then
                    tb:SetBackdropColor(0.24, 0.16, 0.07, 1)
                    tb.label:SetTextColor(1, 0.85, 0.35, 1)
                else
                    tb:SetBackdropColor(0.14, 0.10, 0.06, 0.9)
                    tb.label:SetTextColor(1, 0.90, 0.70, 1)
                end
            end
            typeMenu:Show()
            resetToastHideTimer(f)
        end
    end)

    local dismissBtn = mkBtn("Dismiss", 76, function()
        dismissToast(f)
    end)
    wrapSecureHideOnClick(dismissBtn)
    dismissBtn:SetPoint("BOTTOMRIGHT", -10, 8)

    f:Hide()
    toastFrame = f
    return f
end

local function showToast(line, mode, triggerReason)
    if InCombatLockdown() then return end
    local f = ensureToastFrame()
    pendingLine = line
    pendingMode = mode or "campfire"
    ns.lastShownQuip = line
    ns.lastShownMode = pendingMode
    ns.lastShownReason = triggerReason or ""

    local label = (TRIGGER_LABELS[pendingMode] or "Campfire"):upper()
    f.header:SetText("QUIPPY  //  " .. label .. " QUIP")
    if f.typeBtn and f.typeBtn.label then
        f.typeBtn.label:SetText("Topic: " .. (TRIGGER_LABELS[pendingMode] or "Random"))
    end
    f.triggerReason = triggerReason
    if f.infoBtn then
        if triggerReason and triggerReason ~= "" then
            f.infoBtn:Show()
        else
            f.infoBtn:Hide()
        end
    end
    f.text:SetText('"' .. line .. '"')
    if f.resizeForText then f.resizeForText(f) end
    f.hideAfterCombat = false
    f:SetAlpha(1)
    if f.channelMenu then f.channelMenu:Hide() end
    if f.typeMenu then f.typeMenu:Hide() end
    updateToastButtons(f, line)
    f:Show()
    resetToastHideTimer(f)
end

ns.ShowToast = showToast

-- Prompts via click-to-say toast on open-world /say (per Blizzard hardware-event rules),
-- OR auto-speaks straight to /party with zero click when "Auto-Speak in Party" is enabled!
function ns.SpeakLine(line, fromHardwareEvent, mode, triggerReason)
    if not line or line == "" then return end
    local db = ns.EnsureDB()
    local ch = (db.settings and db.settings.channel) or "SAY"

    if fromHardwareEvent and not InCombatLockdown() then
        if ch == "SELF" then
            ns.Print('"' .. line .. '"')
            return
        end
        -- Honorable Kills & Stranger Drive-By Buffs always use the 1-click /yell toast so the world hears them
        if mode == "honorkill" or mode == "randobuff" then
            showToast(line, mode, nil)
            return
        end
        -- If channel is PARTY but player is not in a real party, fall back cleanly to the /say toast
        if ch == "PARTY" and not (ns.IsInStandardParty and ns.IsInStandardParty()) then
            showToast(line, mode or "campfire", nil)
            return
        end
        -- For manual slash commands on SAY, open the toast so 1 click uses Blizzard's native /s macro
        if ch == "SAY" or ch == "EMOTE" then
            showToast(line, mode or "campfire", nil)
            return
        end
        if SendChat then
            SendChat(sanitizeChatLine(line), ch)
            return
        end
    end

    -- Optional opt-in Auto-Speak in Party (OFF by default — only sends if user explicitly turns it on!)
    -- Keeps passing-stranger buffs and honorable kills on the /yell toast so the world hears them!
    if not fromHardwareEvent and db.settings and db.settings.autoSpeakInParty == true and ch ~= "SELF" and mode ~= "randobuff" and mode ~= "honorkill" and SendChat then
        local inParty = ns.IsInStandardParty and ns.IsInStandardParty()
        if inParty then
            local ok = pcall(SendChat, sanitizeChatLine(line), "PARTY")
            if ok then
                ns.lastShownQuip = line
                ns.lastShownMode = mode or "campfire"
                ns.lastShownReason = triggerReason or ""
                return
            end
        end
    end

    showToast(line, mode or "campfire", triggerReason)
end

-- Shared global internal cooldown across automatic triggers (default 180s).
local function isGlobalCooldownReady()
    local db = ns.EnsureDB()
    if not db.settings.enabled then return false end
    local cd = (db.settings and db.settings.globalCooldown) or 180
    return (time() - lastAutoQuipAt) >= cd
end

-- If the cooldown isn't ready, returns false and skips silently.
local function tryConsumeGlobalCooldown()
    if not isGlobalCooldownReady() then
        return false
    end
    lastAutoQuipAt = time()
    return true
end

local function isTriggerEnabled(key)
    local db = ns.EnsureDB()
    if not db.settings.enabled then return false end
    if key == "honorkillguild" then
        return (db.settings.triggers and db.settings.triggers.honorkillguild == true) or false
    end
    if db.settings.triggers and db.settings.triggers[key] == false then return false end
    return true
end

local pendingAfterCombatSkill = nil
local pendingAfterCombatLevel = nil
local pendingAfterCombatHK = nil
local HK = {
    lastQuipAt = 0,
    lastGuildAt = 0,
    lastEventAt = 0,
    lastSessionHKs = nil,
    lastEnemyPlayer = "",
    lastEnemyAt = 0,
}

local function fireHonorKillYell(victim, rank, wasQueued, isHonorAward)
    if not isTriggerEnabled("honorkill") then return end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        pendingAfterCombatHK = { victim = victim or "", rank = rank or "", isAward = isHonorAward and true or false, at = time() }
        return
    end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return end
    local now = time()
    if (now - HK.lastQuipAt) < 15 then return end
    HK.lastQuipAt = now
    lastAutoQuipAt = now
    local line = ns.GenerateHonorKillLine(victim or "", rank or "")
    local reason
    if victim and victim ~= "" then
        reason = string.format("Honorable Kill: %s%s (/yell)", victim, wasQueued and " — after combat" or "")
    elseif isHonorAward then
        reason = string.format("Honor Points Earned!%s (/yell)", wasQueued and " — after combat" or "")
    else
        reason = string.format("Honorable Kill!%s (/yell)", wasQueued and " — after combat" or "")
    end
    ns.SpeakLine(line, false, "honorkill", reason)
end

local function handleHonorGain(victim, rank, isHonorAward, countAsHK)
    local now = time()
    -- Deduplicate back-to-back CHAT_MSG_COMBAT_HONOR_GAIN + PLAYER_PVP_KILLS_CHANGED within 3s
    if (now - HK.lastEventAt) < 3 then
        -- If a queued HK had no victim yet and this second event brings a real victim name, upgrade it!
        if pendingAfterCombatHK and pendingAfterCombatHK.victim == "" and victim and victim ~= "" then
            pendingAfterCombatHK.victim = victim
            pendingAfterCombatHK.rank = rank or ""
        end
        return
    end
    HK.lastEventAt = now

    if (not victim or victim == "") and HK.lastEnemyPlayer ~= "" and (now - HK.lastEnemyAt) <= 20 then
        victim = HK.lastEnemyPlayer
    end

    local _, stats = ns.EnsureDB()
    if countAsHK then
        stats.honorableKills = (stats.honorableKills or 0) + 1
    end
    if victim and victim ~= "" then stats.lastHKTarget = victim end

    -- 1. Opt-in Guild chat announcement (OFF by default; only sends if user explicitly enables it)
    local db = ns.EnsureDB()
    local ch = (db.settings and db.settings.channel) or "SAY"
    if isTriggerEnabled("honorkillguild") and ch ~= "SELF" and IsInGuild and IsInGuild() and SendChat then
        local guildCD = math.max(120, (db.settings and db.settings.globalCooldown) or 180)
        if (now - HK.lastGuildAt) >= guildCD then
            HK.lastGuildAt = now
            local gLine = ns.GenerateHonorKillGuildLine and ns.GenerateHonorKillGuildLine(victim or "", rank or "")
            if gLine and gLine ~= "" then
                pcall(SendChat, sanitizeChatLine(gLine), "GUILD")
            end
        end
    end

    -- 2. Battlefield /yell toast (queued cleanly until combat drops + short delay!)
    if not isTriggerEnabled("honorkill") then return end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        pendingAfterCombatHK = { victim = victim or "", rank = rank or "", isAward = isHonorAward and true or false, at = now }
        return
    end
    C_Timer.After(0.6, function()
        fireHonorKillYell(victim or "", rank or "", false, isHonorAward)
    end)
end

-- Track hostile player targets so even secret-wrapped HK messages know {hkTarget}
ns.RegisterEvent("PLAYER_TARGET_CHANGED", function()
    if not UnitExists or not UnitExists("target") then return end
    if UnitIsPlayer and UnitIsPlayer("target") and UnitIsEnemy and UnitIsEnemy("player", "target") then
        local n = ns.SafeStr(UnitName("target"), "")
        if n ~= "" then
            HK.lastEnemyPlayer = n:gsub("%-.*$", "")
            HK.lastEnemyAt = time()
        end
    end
end)

-- Snapshot PvP session HK count on login/zone so PLAYER_PVP_KILLS_CHANGED catches HKs even if chat text is secret!
local function snapshotSessionHKs()
    if GetPVPSessionStats then
        local ok, hks = pcall(GetPVPSessionStats)
        if ok and type(hks) == "number" then
            HK.lastSessionHKs = hks
        end
    end
end
ns.RegisterEvent("PLAYER_ENTERING_WORLD", snapshotSessionHKs)
ns.RegisterEvent("PLAYER_PVP_KILLS_CHANGED", function()
    if not GetPVPSessionStats then return end
    local ok, hks = pcall(GetPVPSessionStats)
    if not ok or type(hks) ~= "number" then return end
    local prev = HK.lastSessionHKs
    HK.lastSessionHKs = hks
    if prev ~= nil and hks > prev then
        handleHonorGain("", "", false, true)
    end
end)

-- Honorable Kill & Honor Points trigger (100% taint-free via CHAT_MSG_COMBAT_HONOR_GAIN):
--   1. Auto-posts click-free to Guild chat (/g) ending in [Quippy] (works even in combat!)
--   2. Pops the 1-click /yell battle-cry toast (after a clean delay OOC, or queued until combat drops!)
ns.RegisterEvent("CHAT_MSG_COMBAT_HONOR_GAIN", function(_, msg)
    if ns.IsSecret(msg) then
        -- Even if WoW Forever marks combat honor text as secret in combat, still trigger cleanly!
        handleHonorGain("", "", false, true)
        return
    end
    if type(msg) ~= "string" or msg == "" then return end
    local low = msg:lower()
    -- Skip Dishonorable Kills
    if low:find("dishonorable", 1, true) then return end

    local isHK = low:find("honorable kill", 1, true) ~= nil or low:find(" dies", 1, true) ~= nil
    local isHonorAward = (not isHK) and (low:find("honor", 1, true) ~= nil)
    if not isHK and not isHonorAward then return end

    local victim = msg:match("^([^,%s]+)%s+dies") or ""
    victim = victim:gsub("%-.*$", "")
    local rank = msg:match("Rank:%s*([^%(]+)") or ""
    rank = rank:gsub("^%s*(.-)%s*$", "%1")

    handleHonorGain(victim, rank, isHonorAward, isHK)
end)

-- Cleanly hide any expired toast once combat ends, and fire any queued combat level-up, HK yell, or skill-up milestone
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
    if toastFrame and toastFrame.hideAfterCombat and not InCombatLockdown() then
        toastFrame.hideAfterCombat = false
        toastFrame:SetAlpha(1)
        toastFrame:Hide()
    end
    if pendingAfterCombatLevel and not InCombatLockdown() then
        local lvl = pendingAfterCombatLevel
        pendingAfterCombatLevel = nil
        pendingAfterCombatSkill = nil -- level-up takes priority over a simultaneous weapon skill-up
        lastAutoQuipAt = time()
        local line = ns.GenerateLevelUpLine(lvl)
        ns.SpeakLine(line, false, "levelup", string.format("Reached Level %d (queued during combat)", lvl))
    elseif pendingAfterCombatHK and not InCombatLockdown() then
        local hk = pendingAfterCombatHK
        pendingAfterCombatHK = nil
        -- Wait 0.8s after combat ends so brief PvP combat-flicker settles; re-queue if combat resumes!
        C_Timer.After(0.8, function()
            if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
                pendingAfterCombatHK = hk
                return
            end
            if (time() - (hk.at or 0)) <= 180 then
                fireHonorKillYell(hk.victim, hk.rank, true, hk.isAward)
            end
        end)
    elseif pendingAfterCombatSkill and not InCombatLockdown() then
        local sk = pendingAfterCombatSkill
        pendingAfterCombatSkill = nil
        if tryConsumeGlobalCooldown() then
            local line = ns.GenerateSkillUpLine(sk.name, sk.rank)
            local unlock = ns.GetSkillUnlock(sk.name, sk.rank)
            local reason = string.format("Skill-Up: %s increased to %d (queued during combat)", sk.name, sk.rank)
            if unlock then reason = reason .. " — Unlocked: " .. unlock end
            ns.SpeakLine(line, false, "skillup", reason)
        end
    end
end)

function ns.SpeakPendingOrNew()
    if pendingLine then
        local l = pendingLine
        pendingLine = nil
        if toastFrame then
            if InCombatLockdown() then
                toastFrame.hideAfterCombat = true
            else
                toastFrame:Hide()
            end
        end
        ns.SpeakLine(l, true)
    else
        local line = ns.GenerateCampfireLine()
        ns.SpeakLine(line, true)
    end
end

local lastCampfireCountAt = 0
local lastWellFedCountAt = 0
local lastMealCountAt = 0
local lastDrinkCountAt = 0

local function onCampfireRestTriggered(sourceReason)
    local now = time()
    local _, stats = ns.EnsureDB()
    if now - lastCampfireCountAt >= 10 then
        lastCampfireCountAt = now
        stats.campfiresRested = (stats.campfiresRested or 0) + 1
    end
    if not isTriggerEnabled("campfire") then return end
    if not tryConsumeGlobalCooldown() then return end

    local line = ns.GenerateCampfireLine()
    ns.SpeakLine(line, false, "campfire", sourceReason or "Campfire resting aura detected")
end

-- Campfire posture guard: wait until the player actually sits or lies down near a campfire
-- (prevents drive-by triggers from 15+ yards away while walking or riding past!)
local isPlayerSeated = false
local campfireQuipFiredThisVisit = false
local campfireSitTimer = nil

local SIT_OR_LIE_EMOTES = {
    SIT = true,
    SLEEP = true,
    LAY = true,
    LAYDOWN = true,
    KNEEL = true,
}

local function cancelCampfireSitTimer()
    if campfireSitTimer then
        campfireSitTimer:Cancel()
        campfireSitTimer = nil
    end
end

local function isPlayerStationaryUnmounted()
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return false end
    if IsMounted and IsMounted() then return false end
    if IsSwimming and IsSwimming() then return false end
    if IsFlying and IsFlying() then return false end
    if UnitOnTaxi and UnitOnTaxi("player") then return false end
    if GetUnitSpeed then
        local ok, spd = pcall(GetUnitSpeed, "player")
        if ok and ns.SafeNum(spd, 0) > 0.1 then return false end
    end
    return true
end

local function isOutdoorNonCityResting()
    local resting = IsResting and (IsResting() and true or false) or false
    if not resting then return false end
    if IsIndoors and IsIndoors() then return false end
    local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    local subzone = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
    local lowSub = subzone:lower()
    if CAPITAL_CITIES[zone] or lowSub:find("inn", 1, true) or lowSub:find("tavern", 1, true) then
        return false
    end
    return true
end

local function isAtCampfireRightNow()
    local hasCampfire, _, _, _, _, _, hasSleepingBag = scanPlayerAuras()
    if hasSleepingBag or wasInSleepingBag then return false, false end
    if hasCampfire then return true, true end
    if isOutdoorNonCityResting() then return true, false end
    return false, false
end

local function scheduleCampfireQuipIfSeated(reason)
    if campfireQuipFiredThisVisit then return end
    if not isPlayerSeated then return end
    if not isPlayerStationaryUnmounted() then return end
    local atFire = isAtCampfireRightNow()
    if not atFire then return end

    cancelCampfireSitTimer()
    campfireSitTimer = C_Timer.NewTimer(0.6, function()
        campfireSitTimer = nil
        if campfireQuipFiredThisVisit or not isPlayerSeated then return end
        if not isPlayerStationaryUnmounted() then return end
        local stillAtFire, viaAura = isAtCampfireRightNow()
        if not stillAtFire then return end
        campfireQuipFiredThisVisit = true
        local r = reason or (viaAura and "Sat down beside a campfire (Cozy Fire)" or "Sat down at an outdoor camp")
        onCampfireRestTriggered(r)
    end)
end

local function resetCampfireVisitIfLeft()
    local atFire = isAtCampfireRightNow()
    if not atFire then
        campfireQuipFiredThisVisit = false
        cancelCampfireSitTimer()
    end
end

-- Taint-free hooks for sitting/lying down (X keybind, /sit, /sleep, /lay, /lie, /kneel)
if hooksecurefunc and type(SitStandOrDescendStart) == "function" then
    hooksecurefunc("SitStandOrDescendStart", function()
        if not isPlayerStationaryUnmounted() then return end
        isPlayerSeated = not isPlayerSeated
        if isPlayerSeated then
            scheduleCampfireQuipIfSeated("Sat down beside a campfire")
        else
            cancelCampfireSitTimer()
        end
    end)
end

local lastEmoteQuipAt = 0

if hooksecurefunc and type(DoEmote) == "function" then
    hooksecurefunc("DoEmote", function(emote, targetArg)
        if ns.IsSecret(emote) or type(emote) ~= "string" then return end
        local up = emote:upper()
        local handledByCampfire = false
        if SIT_OR_LIE_EMOTES[up] then
            if isPlayerStationaryUnmounted() then
                isPlayerSeated = true
                local atFire = isAtCampfireRightNow()
                if atFire then
                    handledByCampfire = true
                    local label = (up == "SLEEP" or up == "LAY" or up == "LAYDOWN")
                        and "Lay down beside a campfire"
                        or "Sat down beside a campfire"
                    scheduleCampfireQuipIfSeated(label)
                end
            end
        elseif up == "STAND" then
            isPlayerSeated = false
            cancelCampfireSitTimer()
            return
        end

        -- Social Emote quip trigger (/flirt, /dance, /sleep, /wave, /cheer, /laugh, /hug, /bow, /taunt, etc.)
        if handledByCampfire then return end
        if not isTriggerEnabled("emotes") then return end
        if InCombatLockdown() then return end
        local bucket = ns.EMOTE_BUCKET_MAP and ns.EMOTE_BUCKET_MAP[up]
        if not bucket then return end
        local now = time()
        if (now - lastEmoteQuipAt) < 10 then return end
        lastEmoteQuipAt = now

        local tgt = ""
        if targetArg and not ns.IsSecret(targetArg) and type(targetArg) == "string" and targetArg ~= "" and targetArg ~= "none" then
            tgt = targetArg:gsub("%-.*$", "")
        elseif UnitExists and UnitExists("target") and not (UnitIsUnit and UnitIsUnit("target", "player")) then
            local nm = UnitName and UnitName("target")
            if nm and not ns.IsSecret(nm) and type(nm) == "string" then
                tgt = nm:gsub("%-.*$", "")
            end
        end

        local line = ns.GenerateEmoteLine(bucket, tgt)
        local reason = "Emote /" .. up:lower() .. (tgt ~= "" and (" -> " .. tgt) or "")
        ns.SpeakLine(line, false, "emotes", reason)
    end)
end

ns.RegisterEvent("PLAYER_STARTED_MOVING", function()
    isPlayerSeated = false
    cancelCampfireSitTimer()
end)

ns.RegisterEvent("PLAYER_REGEN_DISABLED", function()
    isPlayerSeated = false
    cancelCampfireSitTimer()
end)

ns.RegisterEvent("PLAYER_DEAD", function()
    isPlayerSeated = false
    cancelCampfireSitTimer()
end)

ns.RegisterEvent("UNIT_SPELLCAST_START", function(_, unit)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    isPlayerSeated = false
    cancelCampfireSitTimer()
end)

local function onWellFedTriggered(auraName)
    if ns.RefreshBagConsumablesNow then ns.RefreshBagConsumablesNow() end
    local now = time()
    local _, stats = ns.EnsureDB()
    if now - lastWellFedCountAt >= 10 then
        lastWellFedCountAt = now
        stats.wellFedCount = (stats.wellFedCount or 0) + 1
    end
    if not isTriggerEnabled("food") then return end
    if not tryConsumeGlobalCooldown() then return end

    local line = ns.GenerateFoodLine()
    local reason = "Gained aura: " .. (auraName and auraName ~= "" and auraName or "Well Fed")
    if stats.lastConsumedItem and stats.lastConsumedItem ~= "" and (now - (stats.lastConsumedAt or 0)) <= 20 then
        reason = reason .. " (Item: " .. stats.lastConsumedItem .. ")"
    end
    ns.SpeakLine(line, false, "food", reason)
end

local eatDrinkSessionFired = false
local pendingFullEatDrink = nil -- "eat" or "drink" when waiting to reach >=90% HP/Mana

local function getEatDrinkFillRatio(kind)
    if kind == "drink" then
        local cur = UnitPower and ns.SafeNum(UnitPower("player", 0), 0) or 0
        local max = UnitPowerMax and ns.SafeNum(UnitPowerMax("player", 0), 0) or 0
        if max <= 0 then return 1.0 end
        return cur / max
    else
        local cur = UnitHealth and ns.SafeNum(UnitHealth("player"), 0) or 0
        local max = UnitHealthMax and ns.SafeNum(UnitHealthMax("player"), 0) or 0
        if max <= 0 then return 1.0 end
        return cur / max
    end
end

local function fireEatDrinkQuip(kind, phase, extraReason)
    if not isTriggerEnabled("eatdrink") then return false end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return false end
    if not tryConsumeGlobalCooldown() then return false end

    local now = time()
    local _, stats = ns.EnsureDB()
    local line = ns.GenerateEatDrinkLine(kind, phase)
    local reason = extraReason or ((kind == "drink") and "Started drinking" or "Started eating")
    if stats.lastConsumedItem and stats.lastConsumedItem ~= "" and (now - (stats.lastConsumedAt or 0)) <= 25 then
        reason = reason .. " (Item: " .. stats.lastConsumedItem .. ")"
    end
    eatDrinkSessionFired = true
    pendingFullEatDrink = nil
    ns.SpeakLine(line, false, kind, reason)
    return true
end

local function checkPendingEatDrinkFull(kind)
    if not pendingFullEatDrink or pendingFullEatDrink ~= kind or eatDrinkSessionFired then return end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        pendingFullEatDrink = nil
        return
    end
    -- Confirm the player is still actually eating/drinking
    if (kind == "drink" and not wasDrinking) or (kind == "eat" and not wasEating) then
        pendingFullEatDrink = nil
        return
    end
    if getEatDrinkFillRatio(kind) >= 0.90 then
        local reason = (kind == "drink") and "Finished drinking (>=90% mana)" or "Finished eating (>=90% health)"
        fireEatDrinkQuip(kind, "full", reason)
    end
end

ns.RegisterEvent("UNIT_POWER_UPDATE", function(_, unit, powerType)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    if pendingFullEatDrink == "drink" then
        checkPendingEatDrinkFull("drink")
    end
end)

ns.RegisterEvent("UNIT_HEALTH", function(_, unit)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    if pendingFullEatDrink == "eat" then
        checkPendingEatDrinkFull("eat")
    end
end)

ns.RegisterEvent("PLAYER_REGEN_DISABLED", function()
    pendingFullEatDrink = nil
    eatDrinkSessionFired = false
end)

local function onEatDrinkTriggered(kind)
    if ns.RefreshBagConsumablesNow then ns.RefreshBagConsumablesNow() end
    local now = time()
    local _, stats = ns.EnsureDB()
    if kind == "drink" then
        if now - lastDrinkCountAt >= 5 then
            lastDrinkCountAt = now
            stats.drinksDrunk = (stats.drinksDrunk or 0) + 1
        end
    else
        if now - lastMealCountAt >= 5 then
            lastMealCountAt = now
            stats.mealsEaten = (stats.mealsEaten or 0) + 1
        end
    end

    -- Only ever trigger AT MOST ONE eat/drink quip per sit session (either Start OR >=90% Full, never both!)
    if eatDrinkSessionFired or pendingFullEatDrink then return end
    if not isTriggerEnabled("eatdrink") then return end

    local ratio = getEatDrinkFillRatio(kind)
    -- If starting below 88% HP/Mana, 50% wait for >=90% Refreshed quip, 50% speak Start quip now;
    -- if already >=88% full (or non-mana class drinking), only Start makes sense.
    if ratio < 0.88 and math.random() < 0.50 then
        pendingFullEatDrink = kind
        return
    end

    local reason = (kind == "drink") and "Started drinking" or "Started eating"
    fireEatDrinkQuip(kind, "start", reason)
end

local POLY_SPELL_IDS = {
    [118] = true, [12824] = true, [12825] = true, [12826] = true,
    [28271] = true, [28272] = true,
}
local lastPolymorphQuipAt = 0

local function onPolymorphTriggered(spellName)
    if not isTriggerEnabled("polymorph") then return end
    if InCombatLockdown() then return end
    local now = time()
    if (now - lastPolymorphQuipAt) < 20 then return end
    if not tryConsumeGlobalCooldown() then return end
    lastPolymorphQuipAt = now

    local line = ns.GeneratePolymorphLine()
    ns.SpeakLine(line, false, "polymorph", "Cast " .. (spellName and spellName ~= "" and spellName or "Polymorph"))
end

local function onSkillUpTriggered(skillName, skillRank)
    local _, stats = ns.EnsureDB()
    stats.skillUps = (stats.skillUps or 0) + 1
    stats.lastSkillName = skillName
    stats.lastSkillRank = skillRank
    stats.skills = stats.skills or {}
    stats.skills[skillName] = skillRank

    if not isTriggerEnabled("skillup") then return end
    -- Trigger according to per-skill cadence (5 for world gathering & weapons/defense,
    -- 10 for cooking/first aid, 20 for skinning & batch crafting) plus all major milestones
    if not ns.IsSkillTriggerRank(skillName, skillRank) then return end
    if InCombatLockdown() then
        -- Queue combat skill-ups (e.g. Swords/Defense hitting 200 or 300) until combat ends so no taint occurs
        pendingAfterCombatSkill = { name = skillName, rank = skillRank }
        return
    end

    local function buildSkillReason()
        local unlock = ns.GetSkillUnlock(skillName, skillRank)
        local r = string.format("Skill-Up: %s increased to %d", skillName, skillRank)
        if unlock then
            r = r .. " — Unlocked: " .. unlock
        elseif skillName:lower() == "herbalism" and stats.lastHerbPicked and stats.lastHerbPicked ~= "" and (time() - (stats.lastHerbPickedAt or 0)) <= 12 then
            r = r .. " (Picked: " .. stats.lastHerbPicked .. ")"
        elseif ns.SkillMilestones[skillRank] then
            r = r .. " (Milestone)"
        end
        return r
    end

    -- For Herbalism, wait 0.25s so CHAT_MSG_LOOT finishes recording the exact herb just picked (consume CD inside timer!)
    if skillName:lower() == "herbalism" then
        C_Timer.After(0.25, function()
            if InCombatLockdown() then return end
            if not tryConsumeGlobalCooldown() then return end
            local line = ns.GenerateSkillUpLine(skillName, skillRank)
            ns.SpeakLine(line, false, "skillup", buildSkillReason())
        end)
        return
    end

    if not tryConsumeGlobalCooldown() then return end
    local line = ns.GenerateSkillUpLine(skillName, skillRank)
    ns.SpeakLine(line, false, "skillup", buildSkillReason())
end

-- Skill-up chat trigger (CHAT_MSG_SKILL: "Your skill in <Skill> has increased to <Rank>.")
ns.RegisterEvent("CHAT_MSG_SKILL", function(_, msg)
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local skillName, rankStr = msg:match("Your skill in (.+) has increased to (%d+)")
    if skillName and rankStr then
        local rank = tonumber(rankStr)
        if rank then
            onSkillUpTriggered(skillName, rank)
        end
    end
end)

-- Level-up trigger (PLAYER_LEVEL_UP): always celebrates a ding, bypassing the 60s global cooldown!
ns.RegisterEvent("PLAYER_LEVEL_UP", function(_, newLevel)
    if not isTriggerEnabled("levelup") then return end
    local lvl = ns.SafeNum(newLevel, ns.SafeNum(UnitLevel("player"), 1))
    if InCombatLockdown() then
        pendingAfterCombatLevel = lvl
        return
    end
    lastAutoQuipAt = time()
    local line = ns.GenerateLevelUpLine(lvl)
    ns.SpeakLine(line, false, "levelup", string.format("Reached Level %d", lvl))
end)

-- Hearthstone / Astral Recall & Polymorph cast-start trigger:
-- Pops while still out of combat (before Hearthstone teleports or Polymorph pulls combat lockdown!)
local lastHearthQuipAt = 0
ns.RegisterEvent("UNIT_SPELLCAST_START", function(_, unit, _, spellID)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    if InCombatLockdown() then return end

    local id = ns.SafeNum(spellID, 0)
    local sName = ""
    if id > 0 then
        if C_Spell and C_Spell.GetSpellName then
            sName = ns.SafeStr(C_Spell.GetSpellName(id), "")
        elseif GetSpellInfo then
            sName = ns.SafeStr(GetSpellInfo(id), "")
        end
    end
    local low = sName:lower()

    -- Polymorph cast start (fires while OOC before landing Polymorph triggers combat lockdown!)
    if POLY_SPELL_IDS[id] or (low ~= "" and low:find("polymorph", 1, true)) then
        onPolymorphTriggered(sName ~= "" and sName or "Polymorph")
        return
    end

    if not isTriggerEnabled("hearthstone") then return end
    local isHearth = (id == 8690) or (id == 556)
        or (low:find("hearthstone", 1, true) ~= nil)
        or (low == "astral recall")
    if not isHearth then return end

    local now = time()
    if (now - lastHearthQuipAt) < 12 then return end
    lastHearthQuipAt = now
    lastAutoQuipAt = now

    local line = ns.GenerateHearthstoneLine()
    local bindLoc = ns.SafeStr(GetBindLocation and GetBindLocation(), "")
    local reason = "Started casting " .. (sName ~= "" and sName or "Hearthstone")
    if bindLoc ~= "" then reason = reason .. " (Bound to: " .. bindLoc .. ")" end
    ns.SpeakLine(line, false, "hearthstone", reason)
end)

-- Cannibalize trigger (Forsaken racial — channeled 10s spell, gated by global CD)
local lastCannibalizeAt = 0
local lastCannibalizeCountAt = 0
local function onCannibalizeTriggered(source)
    local now = time()
    local _, stats = ns.EnsureDB()
    if (now - lastCannibalizeCountAt) >= 12 then
        lastCannibalizeCountAt = now
        stats.cannibalizes = (stats.cannibalizes or 0) + 1
    end
    if not isTriggerEnabled("cannibalize") then return end
    if InCombatLockdown() then return end
    if (now - lastCannibalizeAt) < 15 then return end
    if not tryConsumeGlobalCooldown() then return end
    lastCannibalizeAt = now

    local line = ns.GenerateCannibalizeLine()
    local reason = "Channeled Cannibalize"
    if source and source ~= "" then
        reason = reason .. " (" .. source .. ")"
    end
    if (stats.cannibalizes or 0) > 0 then
        reason = reason .. string.format(" — Humanoids devoured: %d", stats.cannibalizes)
    end
    ns.SpeakLine(line, false, "cannibalize", reason)
end

ns.RegisterEvent("UNIT_SPELLCAST_CHANNEL_START", function(_, unit, _, spellID)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    local id = ns.SafeNum(spellID, 0)
    local sName = ""
    if id > 0 then
        if C_Spell and C_Spell.GetSpellName then
            sName = ns.SafeStr(C_Spell.GetSpellName(id), "")
        elseif GetSpellInfo then
            sName = ns.SafeStr(GetSpellInfo(id), "")
        end
    end
    if id == 20577 or (sName ~= "" and sName:lower():find("cannibalize", 1, true)) then
        onCannibalizeTriggered("Channel started")
    end
end)

-- Polymorph & Cannibalize cast trigger
ns.RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    local id = ns.SafeNum(spellID, 0)
    if id <= 0 then return end
    local sName = ""
    if C_Spell and C_Spell.GetSpellName then
        sName = ns.SafeStr(C_Spell.GetSpellName(id), "")
    elseif GetSpellInfo then
        sName = ns.SafeStr(GetSpellInfo(id), "")
    end
    local low = sName:lower()
    if id == 20577 or (low ~= "" and low:find("cannibalize", 1, true)) then
        onCannibalizeTriggered("Cast started")
    elseif POLY_SPELL_IDS[id] or (low ~= "" and low:find("polymorph", 1, true)) then
        onPolymorphTriggered(sName ~= "" and sName or "Polymorph")
    end
end)

-- Aura watcher for Cozy Fire / Campfire / Sleeping Bag (20s) / Well Fed / Eating / Drinking / Cannibalize
local wasCannibalizing = false
local sleepingBagTimer = nil
local lastSleepingBagQuipAt = 0

local function cancelSleepingBagTimer()
    if sleepingBagTimer then
        sleepingBagTimer:Cancel()
        sleepingBagTimer = nil
    end
end

ns.RegisterEvent("PLAYER_REGEN_DISABLED", cancelSleepingBagTimer)

ns.RegisterEvent("UNIT_AURA", function(_, unit)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    if UnitAffectingCombat and UnitAffectingCombat("player") then return end

    local hasCampfire, hasWellFed, hasEating, hasDrinking, wellFedName, hasCannibalize, hasSleepingBag = scanPlayerAuras()

    -- Dedicated 20-second Sleeping Bag trigger (with sleep-partner detection!)
    if hasSleepingBag and not wasInSleepingBag then
        cancelSleepingBagTimer()
        sleepingBagTimer = C_Timer.NewTimer(20, function()
            sleepingBagTimer = nil
            if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end
            if not (ns.IsInSleepingBag and ns.IsInSleepingBag()) then return end
            if not isTriggerEnabled("sleepingbag") then return end
            local now = time()
            if (now - lastSleepingBagQuipAt) < 90 then return end
            lastSleepingBagQuipAt = now
            lastAutoQuipAt = now

            local partner = ns.FindSleepPartnerName and ns.FindSleepPartnerName() or ""
            local line = ns.GenerateSleepingBagLine(partner)
            local reason = (partner ~= "")
                and ("Sharing a Sleeping Bag with " .. partner .. " (20s)")
                or "Resting in a Sleeping Bag (20s)"
            ns.SpeakLine(line, false, "sleepingbag", reason)
        end)
    elseif not hasSleepingBag and wasInSleepingBag then
        cancelSleepingBagTimer()
    end
    wasInSleepingBag = hasSleepingBag

    if hasCannibalize and not wasCannibalizing then
        onCannibalizeTriggered("Cannibalize aura detected")
    end
    wasCannibalizing = hasCannibalize

    if hasCampfire and not hasSleepingBag then
        if isPlayerSeated then
            scheduleCampfireQuipIfSeated("Resting seated beside a campfire")
        end
    elseif not hasCampfire and wasAtCampfire then
        resetCampfireVisitIfLeft()
    end
    wasAtCampfire = hasCampfire

    if hasWellFed and not wasWellFed then
        pendingFullEatDrink = nil
        eatDrinkSessionFired = true
        onWellFedTriggered(wellFedName)
    elseif hasDrinking and not wasDrinking then
        onEatDrinkTriggered("drink")
    elseif hasEating and not wasEating then
        onEatDrinkTriggered("eat")
    end
    wasWellFed = hasWellFed
    wasEating = hasEating
    wasDrinking = hasDrinking

    -- Reset eat/drink session state once the player stops both eating and drinking
    if not hasEating and not hasDrinking then
        pendingFullEatDrink = nil
        eatDrinkSessionFired = false
    elseif pendingFullEatDrink then
        checkPendingEatDrinkFull(pendingFullEatDrink)
    end
end)

-- Flight Path 3-phase auto-triggers (Takeoff -> Mid-flight on long flights -> Approach on destination zone entry)
local wasOnTaxi = false
local lastFlightQuipAt = 0
local midFlightTimer = nil
local approachFiredForFlight = false

local function cancelMidFlightTimer()
    if midFlightTimer then
        midFlightTimer:Cancel()
        midFlightTimer = nil
    end
end

ns.RegisterEvent("PLAYER_CONTROL_LOST", function()
    C_Timer.After(1.2, function()
        local onTaxi = UnitOnTaxi and (UnitOnTaxi("player") and true or false) or false
        if onTaxi and not wasOnTaxi then
            wasOnTaxi = true
            approachFiredForFlight = false
            cancelMidFlightTimer()
            if not isTriggerEnabled("flight") then return end
            if InCombatLockdown() then return end
            local now = time()
            if (now - lastFlightQuipAt) < 15 then return end
            lastFlightQuipAt = now
            lastAutoQuipAt = now

            local af = ns.activeFlight or {}
            local line = ns.GenerateFlightLine("takeoff")
            local mountName = (af.mount and af.mount ~= "") and af.mount or "flight mount"
            local reason = "Takeoff on a " .. mountName
            if af.from and af.from ~= "" and af.to and af.to ~= "" then
                reason = string.format("Takeoff (%s): %s -> %s", mountName, af.from, af.to)
            elseif af.to and af.to ~= "" then
                reason = string.format("Takeoff (%s) bound for %s", mountName, af.to)
            elseif af.from and af.from ~= "" then
                reason = string.format("Takeoff (%s) from %s", mountName, af.from)
            end
            ns.SpeakLine(line, false, "flight", reason)

            -- On very long flights, schedule one relaxed mid-flight quip around 75s in (cancelled on landing/approach)
            if af.isLong then
                midFlightTimer = C_Timer.NewTimer(75, function()
                    midFlightTimer = nil
                    if not (UnitOnTaxi and UnitOnTaxi("player")) then return end
                    if approachFiredForFlight then return end
                    if not isTriggerEnabled("flight") or InCombatLockdown() then return end
                    -- Skip if we already crossed into the destination zone
                    local curZ = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
                    local toZ = af.toZone or ""
                    local fromZ = af.fromZone or ""
                    if toZ ~= "" and fromZ ~= "" and toZ:lower() ~= fromZ:lower() and curZ:lower() == toZ:lower() then
                        return
                    end
                    local mLine = ns.GenerateFlightLine("midflight")
                    local mReason = "Mid-flight over " .. (curZ ~= "" and curZ or "Azeroth")
                    if af.from and af.from ~= "" and af.to and af.to ~= "" then
                        mReason = string.format("Mid-flight over %s (%s -> %s)", curZ ~= "" and curZ or "Azeroth", af.from, af.to)
                    end
                    lastFlightQuipAt = time()
                    lastAutoQuipAt = lastFlightQuipAt
                    ns.SpeakLine(mLine, false, "flight", mReason)
                end)
            end
        end
    end)
end)

-- Fire an Approach quip only when we actually cross into the destination zone / subzone after >= 25s airborne!
local function checkFlightApproach()
    if not wasOnTaxi or approachFiredForFlight then return end
    if not (UnitOnTaxi and UnitOnTaxi("player")) then return end
    if not isTriggerEnabled("flight") or InCombatLockdown() then return end
    local af = ns.activeFlight or {}
    local elapsed = (af.startedAt and af.startedAt > 0) and (time() - af.startedAt) or 0
    if elapsed < 25 then return end

    local curZ = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    local curSub = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
    local toZ = af.toZone or ""
    local fromZ = af.fromZone or ""
    local toLoc = af.to or ""

    local enteredDestZone = (toZ ~= "" and fromZ ~= "" and toZ:lower() ~= fromZ:lower() and curZ:lower() == toZ:lower())
    local enteredDestSub = (toLoc ~= "" and curSub ~= "" and curSub:lower():find(toLoc:lower(), 1, true) ~= nil)
    if not enteredDestZone and not enteredDestSub then return end

    approachFiredForFlight = true
    cancelMidFlightTimer()
    lastFlightQuipAt = time()
    lastAutoQuipAt = lastFlightQuipAt

    local line = ns.GenerateFlightLine("approach")
    local destLabel = (toLoc ~= "" and toLoc) or (toZ ~= "" and toZ) or curZ
    local reason = "Approaching " .. destLabel
    if toZ ~= "" and toLoc ~= "" and toZ:lower() ~= toLoc:lower() then
        reason = string.format("Approaching %s (%s)", toLoc, toZ)
    end
    ns.SpeakLine(line, false, "flight", reason)
end

ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", checkFlightApproach)
ns.RegisterEvent("ZONE_CHANGED", checkFlightApproach)

ns.RegisterEvent("PLAYER_CONTROL_GAINED", function()
    if not (UnitOnTaxi and UnitOnTaxi("player")) then
        wasOnTaxi = false
        approachFiredForFlight = false
        cancelMidFlightTimer()
    end
end)

-- =========================================================================
-- LOW-OVERHEAD ZONE-GATED TRANSPORT DETECTOR (Zeppelins, Boats & Deeprun Tram)
--   Runs ZERO timers outside transport zones or during combat.
--   Inside a known transport zone, a lightweight 2.5s ticker checks dock/tower
--   proximity + standing still (>= 4s waiting, or moving while speed==0 = riding!).
-- =========================================================================

local TRANSPORT_ZONES = {
    ["durotar"] = {
        { x = 0.508, y = 0.138, r = 0.014, kind = "ZEPPELIN", name = "Orgrimmar Zeppelin Tower" },
    },
    ["orgrimmar"] = {
        { x = 0.508, y = 0.138, r = 0.014, kind = "ZEPPELIN", name = "Orgrimmar Zeppelin Tower" },
    },
    ["tirisfal glades"] = {
        { x = 0.612, y = 0.590, r = 0.015, kind = "ZEPPELIN", name = "Undercity Zeppelin Tower" },
    },
    ["undercity"] = {
        { x = 0.612, y = 0.590, r = 0.015, kind = "ZEPPELIN", name = "Undercity Zeppelin Tower" },
    },
    ["stranglethorn vale"] = {
        { x = 0.314, y = 0.298, r = 0.014, kind = "ZEPPELIN", name = "Grom'gol Zeppelin Tower" },
        { x = 0.258, y = 0.731, r = 0.010, kind = "BOAT",     name = "Booty Bay Docks" },
    },
    ["the barrens"] = {
        { x = 0.638, y = 0.386, r = 0.008, kind = "BOAT",     name = "Ratchet Pier" },
    },
    ["wetlands"] = {
        { x = 0.050, y = 0.635, r = 0.012, kind = "BOAT",     name = "Menethil Harbor Docks" },
        { x = 0.048, y = 0.575, r = 0.012, kind = "BOAT",     name = "Menethil Harbor Docks" },
    },
    ["darkshore"] = {
        { x = 0.324, y = 0.438, r = 0.014, kind = "BOAT",     name = "Auberdine Docks" },
    },
    ["dustwallow marsh"] = {
        { x = 0.716, y = 0.564, r = 0.014, kind = "BOAT",     name = "Theramore Harbor" },
    },
    ["teldrassil"] = {
        { x = 0.548, y = 0.946, r = 0.014, kind = "BOAT",     name = "Rut'theran Village Pier" },
    },
    ["deeprun tram"] = {
        { any = true, kind = "TRAM", name = "Deeprun Tram" },
    },
    ["zephras isle"] = {
        { subzoneMatch = "dock", kind = "BOAT", name = "Zephras Isle Docks" },
        { subzoneMatch = "harbor", kind = "BOAT", name = "Zephras Isle Docks" },
        { subzoneMatch = "pier", kind = "BOAT", name = "Zephras Isle Docks" },
        { subzoneMatch = "port", kind = "BOAT", name = "Zephras Isle Docks" },
        { subzoneMatch = "wharf", kind = "BOAT", name = "Zephrun Wharf" },
    },
}

local transportTicker = nil
local currentTransportHub = ""
local currentTransportKind = nil
local transportStillTicks = 0
local transportLastX, transportLastY = nil, nil
local transportHubCooldowns = {}

function ns.GetCurrentTransportHub()
    return currentTransportHub or ""
end

function ns.GetCurrentTransportState()
    if currentTransportKind and currentTransportHub ~= "" then
        return currentTransportKind, currentTransportHub
    end
    return nil, ""
end

local function getPlayerMapCoords()
    if not C_Map or not C_Map.GetBestMapForUnit or not C_Map.GetPlayerMapPosition then
        return nil, nil
    end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or not mapID or ns.IsSecret(mapID) then return nil, nil end
    local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos or not pos or ns.IsSecret(pos) or not pos.GetXY then return nil, nil end
    local x, y = pos:GetXY()
    if ns.IsSecret(x) or ns.IsSecret(y) or type(x) ~= "number" or type(y) ~= "number" then
        return nil, nil
    end
    return x, y
end

local function matchTransportHub(zoneLow, subLow, px, py)
    local hubs = TRANSPORT_ZONES[zoneLow]
    if not hubs then return nil end
    for _, h in ipairs(hubs) do
        if h.any then
            return h
        elseif h.subzoneMatch and subLow ~= "" and subLow:find(h.subzoneMatch, 1, true) then
            return h
        elseif h.x and h.y and px and py then
            local dx = px - h.x
            local dy = py - h.y
            if (dx * dx + dy * dy) <= (h.r * h.r) then
                return h
            end
        end
    end
    return nil
end

local function stopTransportTicker()
    if transportTicker then
        transportTicker:Cancel()
        transportTicker = nil
    end
    transportStillTicks = 0
    transportLastX, transportLastY = nil, nil
    currentTransportHub = ""
    currentTransportKind = nil
end

local function onTransportTick()
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        stopTransportTicker()
        return
    end
    if UnitOnTaxi and UnitOnTaxi("player") then
        currentTransportHub = ""
        currentTransportKind = nil
        transportStillTicks = 0
        return
    end

    local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    local subzone = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
    local zoneLow = zone:lower()
    local subLow = subzone:lower()

    if not TRANSPORT_ZONES[zoneLow] then
        stopTransportTicker()
        return
    end

    local speed = 0
    if GetUnitSpeed then
        local ok, spd = pcall(GetUnitSpeed, "player")
        if ok then speed = ns.SafeNum(spd, 0) end
    end
    local px, py = getPlayerMapCoords()
    local hub = matchTransportHub(zoneLow, subLow, px, py)

    -- Check riding transport: player speed == 0 (standing on deck/car) while map coordinates shift!
    local isRidingShift = false
    if speed < 0.05 and px and py and transportLastX and transportLastY then
        local dx = px - transportLastX
        local dy = py - transportLastY
        local distSq = dx * dx + dy * dy
        if distSq > 0.000016 and distSq < 0.04 then -- > ~0.004 map units shift while standing still
            isRidingShift = true
        end
    end
    transportLastX, transportLastY = px, py

    if not hub then
        if isRidingShift and currentTransportHub ~= "" and currentTransportKind then
            -- Still aboard a moving boat/zeppelin after leaving the dock bounding box!
            local baseKind = currentTransportKind:match("^([A-Z]+)_") or "BOAT"
            currentTransportKind = baseKind .. "_RIDE"
        else
            currentTransportHub = ""
            currentTransportKind = nil
            transportStillTicks = 0
        end
        return
    end

    -- Never fire open-air dock / zeppelin waiting quips while indoors (e.g. Ratchet Inn, Booty Bay Inn, Menethil Inn)!
    if hub.kind ~= "TRAM" and IsIndoors and IsIndoors() then
        currentTransportHub = ""
        currentTransportKind = nil
        transportStillTicks = 0
        return
    end

    currentTransportHub = hub.name
    local detectedKind = hub.kind .. (isRidingShift and "_RIDE" or "_WAIT")
    currentTransportKind = detectedKind

    if speed < 0.05 then
        transportStillTicks = transportStillTicks + 1
    else
        transportStillTicks = 0
        return
    end

    -- Wait at least 2 ticks (~4-5 seconds) standing still at the dock/tower/tram (or 1 tick when riding shift detected)
    if (not isRidingShift and transportStillTicks < 2) then
        return
    end

    if not isTriggerEnabled("transport") then return end

    local now = time()
    local cdKey = hub.name .. ":" .. detectedKind
    if (now - (transportHubCooldowns[cdKey] or 0)) < 90 then
        return
    end
    if not tryConsumeGlobalCooldown() then return end

    transportHubCooldowns[cdKey] = now
    local line = ns.GenerateTransportLine(detectedKind, hub.name)
    local verb = isRidingShift and "Riding transport from " or "Waiting at "
    if hub.kind == "TRAM" then
        verb = isRidingShift and "Riding the " or "Waiting at the "
    end
    ns.SpeakLine(line, false, "transport", verb .. hub.name)
end

local function evaluateTransportZone()
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        stopTransportTicker()
        return
    end
    local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    local zoneLow = zone:lower()
    if TRANSPORT_ZONES[zoneLow] then
        if not transportTicker then
            transportStillTicks = 0
            transportLastX, transportLastY = getPlayerMapCoords()
            transportTicker = C_Timer.NewTicker(2.5, onTransportTick)
        end
    else
        stopTransportTicker()
    end
end

ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", evaluateTransportZone)
ns.RegisterEvent("ZONE_CHANGED", evaluateTransportZone)
ns.RegisterEvent("ZONE_CHANGED_INDOORS", evaluateTransportZone)
ns.RegisterEvent("PLAYER_ENTERING_WORLD", evaluateTransportZone)
ns.RegisterEvent("PLAYER_REGEN_DISABLED", stopTransportTicker)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", evaluateTransportZone)

-- Catch WoW Forever campfire/tent resting outside capital cities (only once seated/lying down!)
ns.RegisterEvent("PLAYER_UPDATE_RESTING", function()
    local resting = IsResting and (IsResting() and true or false) or false
    if resting and not wasResting then
        -- Do not fire an immediate campfire quip if resting via Sleeping Bag (handled by 20s Sleeping Bag trigger!)
        if wasInSleepingBag or (ns.IsInSleepingBag and ns.IsInSleepingBag()) then
            wasResting = resting
            return
        end
        if isOutdoorNonCityResting() and isPlayerSeated then
            local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
            local subzone = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
            local loc = (subzone ~= "") and subzone or (zone ~= "" and zone or "outdoors")
            scheduleCampfireQuipIfSeated("Sat down at an outdoor camp in " .. loc)
        end
    elseif not resting and wasResting then
        resetCampfireVisitIfLeft()
    end
    wasResting = resting
end)

-- =========================================================================
-- ITEM-AWARE AUCTION HOUSE LISTING DETECTOR (Classic + Modern 16001)
-- =========================================================================

local lastAuctionQuipAt = 0

local function captureAuctionListing(itemName, copperPrice)
    if itemName and not ns.IsSecret(itemName) and type(itemName) == "string" and itemName ~= "" then
        ns.lastAuctionItem = itemName
        ns.lastAuctionAt = time()
    end
    if copperPrice and not ns.IsSecret(copperPrice) and type(copperPrice) == "number" and copperPrice > 0 then
        ns.lastAuctionPrice = ns.FormatGold(copperPrice)
    elseif itemName and itemName ~= "" then
        ns.lastAuctionPrice = ""
    end
end

local function captureClassicSellSlot(buyoutFallback)
    if type(GetAuctionSellItemInfo) ~= "function" then return end
    local ok, name, _, _, _, _, _, _, _, _, buyoutPrice = pcall(GetAuctionSellItemInfo)
    if ok and name and not ns.IsSecret(name) and type(name) == "string" and name ~= "" then
        if type(GetAuctionSellItemLink) == "function" and ns.CacheItemLink then
            local okL, lk = pcall(GetAuctionSellItemLink)
            if okL and lk then ns.CacheItemLink(name, lk) end
        end
        local fb = ns.SafeNum(buyoutFallback, 0)
        local bp = ns.SafeNum(buyoutPrice, 0)
        local price = (fb > 0) and fb or (bp > 0 and bp) or 0
        captureAuctionListing(name, price)
    end
end

ns.RegisterEvent("NEW_AUCTION_UPDATE", function()
    captureClassicSellSlot(nil)
end)

if hooksecurefunc then
    if type(PostAuction) == "function" then
        hooksecurefunc("PostAuction", function(minBid, buyoutPrice)
            local bp = ns.SafeNum(buyoutPrice, 0)
            local mb = ns.SafeNum(minBid, 0)
            captureClassicSellSlot(bp > 0 and bp or mb)
        end)
    end
    if type(StartAuction) == "function" then
        hooksecurefunc("StartAuction", function(minBid, buyoutPrice)
            local bp = ns.SafeNum(buyoutPrice, 0)
            local mb = ns.SafeNum(minBid, 0)
            captureClassicSellSlot(bp > 0 and bp or mb)
        end)
    end
    if C_AuctionHouse then
        if type(C_AuctionHouse.PostItem) == "function" then
            hooksecurefunc(C_AuctionHouse, "PostItem", function(itemLocation, _, _, bid, buyout)
                local nm = ""
                if itemLocation and C_Item then
                    if C_Item.GetItemName then
                        local ok, n = pcall(C_Item.GetItemName, itemLocation)
                        if ok then nm = ns.SafeStr(n, "") end
                    end
                    if nm ~= "" and C_Item.GetItemLink and ns.CacheItemLink then
                        local okL, lk = pcall(C_Item.GetItemLink, itemLocation)
                        if okL and lk then ns.CacheItemLink(nm, lk) end
                    end
                end
                local bp = ns.SafeNum(buyout, 0)
                local bd = ns.SafeNum(bid, 0)
                captureAuctionListing(nm, bp > 0 and bp or bd)
            end)
        end
        if type(C_AuctionHouse.PostCommodity) == "function" then
            hooksecurefunc(C_AuctionHouse, "PostCommodity", function(itemLocation, _, _, unitPrice)
                local nm = ""
                if itemLocation and C_Item then
                    if C_Item.GetItemName then
                        local ok, n = pcall(C_Item.GetItemName, itemLocation)
                        if ok then nm = ns.SafeStr(n, "") end
                    end
                    if nm ~= "" and C_Item.GetItemLink and ns.CacheItemLink then
                        local okL, lk = pcall(C_Item.GetItemLink, itemLocation)
                        if okL and lk then ns.CacheItemLink(nm, lk) end
                    end
                end
                captureAuctionListing(nm, unitPrice)
            end)
        end
    end
end

local function onAuctionCreatedTriggered()
    if not isTriggerEnabled("auction") then return end
    if InCombatLockdown() then return end
    local now = time()
    if (now - lastAuctionQuipAt) < 5 then return end -- dedupe dual events
    if not tryConsumeGlobalCooldown() then return end
    lastAuctionQuipAt = now

    local item = (ns.lastAuctionItem and (now - (ns.lastAuctionAt or 0)) <= 60) and ns.lastAuctionItem or ""
    local price = (item ~= "" and ns.lastAuctionPrice) or ""
    local line = ns.GenerateAuctionLine(item, price)
    local reason = "Listed an item on the Auction House"
    if item ~= "" and price ~= "" then
        reason = string.format("Listed on Auction House: %s (%s)", item, price)
    elseif item ~= "" then
        reason = "Listed on Auction House: " .. item
    end
    ns.SpeakLine(line, false, "auction", reason)
end

ns.RegisterEvent("AUCTION_HOUSE_AUCTION_CREATED", onAuctionCreatedTriggered)

-- =========================================================================
-- LOCATION-AWARE NEW INN HOME DETECTOR (Triple-Redundant)
-- =========================================================================

local lastInnBindQuipAt = 0

local function snapshotPrevHome()
    local cur = ns.SafeStr(GetBindLocation and GetBindLocation(), "")
    if cur ~= "" then
        ns.lastKnownHome = cur
    end
end

ns.RegisterEvent("CONFIRM_BINDER", snapshotPrevHome)
if hooksecurefunc and type(ConfirmBinder) == "function" then
    hooksecurefunc("ConfirmBinder", snapshotPrevHome)
end

local function onInnBoundTriggered(newHomeName)
    local newHome = (newHomeName and newHomeName ~= "") and newHomeName or ns.SafeStr(GetBindLocation and GetBindLocation(), "")
    if newHome == "" then return end

    local prevHome = ns.lastKnownHome or ""
    if prevHome ~= "" and prevHome:lower() ~= newHome:lower() then
        ns.lastPrevHome = prevHome
    end
    ns.lastKnownHome = newHome

    if not isTriggerEnabled("innbind") then return end
    if InCombatLockdown() then return end
    local now = time()
    if (now - lastInnBindQuipAt) < 15 then return end
    lastInnBindQuipAt = now
    lastAutoQuipAt = now -- deliberate milestone: bypasses 60s global CD

    local line = ns.GenerateInnBindLine(newHome, (prevHome ~= "" and prevHome:lower() ~= newHome:lower()) and prevHome or nil)
    local reason = "Set Hearthstone home to " .. newHome
    if prevHome ~= "" and prevHome:lower() ~= newHome:lower() then
        reason = string.format("Moved Hearthstone home: %s -> %s", prevHome, newHome)
    end
    ns.SpeakLine(line, false, "innbind", reason)
end

ns.RegisterEvent("HEARTHSTONE_BOUND", function()
    onInnBoundTriggered(ns.SafeStr(GetBindLocation and GetBindLocation(), ""))
end)

-- =========================================================================
-- CLASS & PET TRAINING DETECTOR (Rich Shift-Click Links + Burst Coalescing)
-- =========================================================================
do
    local T = {
        trainerOpen = false,
        trainerIsTradeskill = false,
        trainerIsPet = false,
        trainerClosedAt = 0,
        pendingBatch = nil,
        pendingTimer = nil,
        lastFiredAt = 0,
        lastSeenKey = "",
        lastSeenAt = 0,
    }

    local function detectTrainerType()
        T.trainerIsTradeskill = (IsTradeskillTrainer and IsTradeskillTrainer()) and true or false
        T.trainerIsPet = false
        local npcName = ns.SafeStr(UnitName and UnitName("npc"), ""):lower()
        local greet = ns.SafeStr(GetTrainerGreetingText and GetTrainerGreetingText(), ""):lower()
        if npcName:find("pet trainer", 1, true) or npcName:find("demon trainer", 1, true)
            or greet:find("train your pet", 1, true) or greet:find("your companion", 1, true) then
            T.trainerIsPet = true
        end
        if not T.trainerIsPet and GetTrainerServiceSkillLine and GetNumTrainerServices then
            local okN, n = pcall(GetNumTrainerServices)
            if okN and type(n) == "number" and n > 0 then
                for i = 1, math.min(n, 6) do
                    local okS, skillLine = pcall(GetTrainerServiceSkillLine, i)
                    if okS and type(skillLine) == "string" then
                        local sl = skillLine:lower()
                        if sl:find("pet", 1, true) or sl:find("beast training", 1, true) or sl:find("demon", 1, true) then
                            T.trainerIsPet = true
                            break
                        end
                    end
                end
            end
        end
    end

    ns.RegisterEvent("TRAINER_SHOW", function()
        T.trainerOpen = true
        detectTrainerType()
    end)

    ns.RegisterEvent("TRAINER_CLOSED", function()
        T.trainerOpen = false
        T.trainerClosedAt = GetTime and GetTime() or time()
    end)

    local function isWithinTrainerWindow()
        if T.trainerOpen then return true end
        local now = GetTime and GetTime() or time()
        return (now - T.trainerClosedAt) <= 1.5
    end

    local function flushPendingTraining()
        T.pendingTimer = nil
        local batch = T.pendingBatch
        T.pendingBatch = nil
        if not batch then return end

        local db = ns.EnsureDB()
        if not db.settings.enabled or not isTriggerEnabled("training") then return end
        if InCombatLockdown() then return end

        local now = time()
        if (now - T.lastFiredAt) < 8 then return end
        T.lastFiredAt = now

        local disp = ns.ResolveSpellLink(batch.spellID, batch.spellName, batch.isPet)
        local suffix = (batch.count > 1) and string.format(" (+%d more trained)", batch.count - 1) or ""
        if batch.isPet then
            local line = ns.GeneratePetTrainingLine(disp)
            ns.SpeakLine(line, false, "pettrain", "Pet trained: " .. batch.spellName .. suffix)
        else
            local line = ns.GenerateClassTrainingLine(disp)
            ns.SpeakLine(line, false, "training", "Class trained: " .. batch.spellName .. suffix)
        end
    end

    local function queueTrainingEvent(isPet, spellID, rawSpellName)
        local db = ns.EnsureDB()
        if not db.settings.enabled or not isTriggerEnabled("training") then return end
        if not ns.isReadyForLiveEvents then return end

        local rawStr = ns.SafeStr(rawSpellName, "")
        if (type(spellID) ~= "number" or spellID <= 0) and rawStr ~= "" then
            local embID = rawStr:match("|Hspell:(%d+)")
            if embID then spellID = tonumber(embID) end
        end
        local embLabel = rawStr:match("|h%[([^%]]+)%]|h")
        local cleanName = (embLabel and embLabel ~= "") and embLabel or rawStr
        cleanName = cleanName
            :gsub("|c%x%x%x%x%x%x%x%x", "")
            :gsub("|cn[^|:]+:", "")
            :gsub("|r", "")
            :gsub("|H[^|]*|h", "")
            :gsub("|h", "")
            :gsub("^%s*(.-)%s*$", "%1")
            :gsub("%.$", "")
        if cleanName == "" and type(spellID) == "number" and spellID > 0 then
            if C_Spell and C_Spell.GetSpellInfo then
                local ok, info = pcall(C_Spell.GetSpellInfo, spellID)
                if ok and type(info) == "table" and info.name then cleanName = ns.SafeStr(info.name, "") end
            elseif GetSpellInfo then
                local ok, n = pcall(GetSpellInfo, spellID)
                if ok and n then cleanName = ns.SafeStr(n, "") end
            end
            local sub = nil
            if C_Spell and C_Spell.GetSpellSubtext then
                local ok, s = pcall(C_Spell.GetSpellSubtext, spellID)
                if ok and type(s) == "string" and s ~= "" then sub = s end
            elseif GetSpellSubtext then
                local ok, s = pcall(GetSpellSubtext, spellID)
                if ok and type(s) == "string" and s ~= "" then sub = s end
            end
            if cleanName ~= "" and sub and sub ~= "" then
                cleanName = cleanName .. " (" .. sub .. ")"
            end
        end
        if cleanName == "" then return end

        local baseKey = cleanName:gsub("%s*%([^%)]+%)$", ""):lower()
        local nowT = GetTime and GetTime() or time()
        local isDup = (baseKey == T.lastSeenKey) and ((nowT - T.lastSeenAt) < 2.0)
        T.lastSeenKey = baseKey
        T.lastSeenAt = nowT

        if not T.pendingBatch then
            T.pendingBatch = {
                isPet = isPet and true or false,
                spellID = (type(spellID) == "number" and spellID > 0) and spellID or nil,
                spellName = cleanName,
                count = 1,
            }
        else
            if isDup then
                if (not T.pendingBatch.spellID) and type(spellID) == "number" and spellID > 0 then
                    T.pendingBatch.spellID = spellID
                end
                if isPet then T.pendingBatch.isPet = true end
            else
                T.pendingBatch.isPet = isPet and true or false
                T.pendingBatch.spellID = (type(spellID) == "number" and spellID > 0) and spellID or nil
                T.pendingBatch.spellName = cleanName
                T.pendingBatch.count = T.pendingBatch.count + 1
            end
        end

        if T.pendingTimer and T.pendingTimer.Cancel then
            T.pendingTimer:Cancel()
        end
        if C_Timer and C_Timer.NewTimer then
            T.pendingTimer = C_Timer.NewTimer(0.65, flushPendingTraining)
        elseif C_Timer and C_Timer.After then
            T.pendingTimer = true
            C_Timer.After(0.65, flushPendingTraining)
        else
            flushPendingTraining()
        end
    end

    local function onLearnedSpellEvent(_, spellID)
        if type(spellID) ~= "number" or spellID <= 0 then return end
        if isWithinTrainerWindow() and T.trainerIsTradeskill and not T.trainerIsPet then return end
        local isPet = isWithinTrainerWindow() and T.trainerIsPet
        queueTrainingEvent(isPet, spellID, "")
    end

    ns.RegisterEvent("LEARNED_SPELL_IN_TAB", onLearnedSpellEvent)
    ns.RegisterEvent("LEARNED_SPELL_IN_SKILL_LINE", onLearnedSpellEvent)

    -- Catch Classic/Forever system messages for Auction Created, New Inn Home, and Class/Pet Training!
    ns.RegisterEvent("CHAT_MSG_SYSTEM", function(_, msg)
        if ns.IsSecret(msg) or type(msg) ~= "string" then return end
        local low = msg:lower()
        if low == "auction created." or low:find("auction created", 1, true) then
            onAuctionCreatedTriggered()
            return
        end
        local newHome = msg:match("^(.+) is now your home%.?$")
        if newHome and newHome ~= "" then
            onInnBoundTriggered(newHome)
            return
        end
        -- Ignore crafting recipes and unlearning spells
        if low:find("how to create a new item", 1, true) or low:find("unlearned", 1, true) then
            return
        end
        -- Pet training ("Your pet has learned a new spell/ability: Growl (Rank 3).")
        local petLearned = msg:match("^Your pet has learned a new spell:%s*(.-)%.?$")
            or msg:match("^Your pet has learned a new ability:%s*(.-)%.?$")
        if petLearned and petLearned ~= "" then
            queueTrainingEvent(true, nil, petLearned)
            return
        end
        -- Class training ("You have learned a new spell/ability/passive effect: Heroic Strike (Rank 4).")
        local clsLearned = msg:match("^You have learned a new spell:%s*(.-)%.?$")
            or msg:match("^You have learned a new ability:%s*(.-)%.?$")
            or msg:match("^You have learned a new passive effect:%s*(.-)%.?$")
        if clsLearned and clsLearned ~= "" then
            if isWithinTrainerWindow() and T.trainerIsTradeskill and not T.trainerIsPet then
                return
            end
            queueTrainingEvent(isWithinTrainerWindow() and T.trainerIsPet, nil, clsLearned)
        end
    end)
end

-- =========================================================================
-- BOSS KILL DETECTOR (Taint-Safe: BOSS_KILL + ENCOUNTER_END + Skull Fallback)
-- =========================================================================
do
    local B = {
        trackedName = nil,
        trackedSeenAt = 0,
        lastFiredName = "",
        lastFiredAt = 0,
        pendingBoss = nil,
    }

    local function fireBossKill(bossName, sourceLabel)
        local clean = ns.SafeStr(bossName, ""):gsub("^%s*(.-)%s*$", "%1")
        if clean == "" then return end

        local db = ns.EnsureDB()
        if not db.settings.enabled or not isTriggerEnabled("bosskill") then return end

        local now = time()
        if clean:lower() == B.lastFiredName and (now - B.lastFiredAt) < 15 then
            return
        end
        if (now - B.lastFiredAt) < 10 then
            return
        end

        if InCombatLockdown() then
            B.pendingBoss = { name = clean, source = sourceLabel or "Boss defeated" }
            return
        end

        B.lastFiredName = clean:lower()
        B.lastFiredAt = now
        B.pendingBoss = nil
        B.trackedName = nil

        local line = ns.GenerateBossKillLine(clean)
        ns.SpeakLine(line, false, "bosskill", (sourceLabel or "Boss defeated") .. ": " .. clean)
    end

    local function inspectUnitForBoss(unit)
        if not UnitExists or not UnitExists(unit) then return end
        if UnitIsPlayer and UnitIsPlayer(unit) then return end
        if UnitIsFriend and UnitIsFriend("player", unit) then return end

        local cls = UnitClassification and ns.SafeStr(UnitClassification(unit), "") or ""
        local lvl = UnitLevel and ns.SafeNum(UnitLevel(unit), 0) or 0
        local isBossUnit = (cls == "worldboss") or (lvl == -1)
        if not isBossUnit then return end

        local uName = UnitName and ns.SafeStr(UnitName(unit), "") or ""
        if uName == "" then return end

        if UnitIsDead and UnitIsDead(unit) then
            if B.trackedName and B.trackedName:lower() == uName:lower() then
                fireBossKill(uName, "Defeated boss")
            end
        elseif UnitAffectingCombat and UnitAffectingCombat(unit) then
            B.trackedName = uName
            B.trackedSeenAt = GetTime and GetTime() or time()
        end
    end

    ns.RegisterEvent("BOSS_KILL", function(_, _, encounterName)
        fireBossKill(encounterName, "Boss defeated")
    end)

    ns.RegisterEvent("ENCOUNTER_END", function(_, _, encounterName, _, _, success)
        if success == 1 or success == true then
            fireBossKill(encounterName, "Encounter cleared")
        end
    end)

    ns.RegisterEvent("PLAYER_TARGET_CHANGED", function()
        inspectUnitForBoss("target")
    end)

    ns.RegisterEvent("UNIT_HEALTH", function(_, unit)
        if unit == "target" or unit == "boss1" or unit == "boss2" or unit == "boss3" or unit == "boss4" then
            inspectUnitForBoss(unit)
        end
    end)

    ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
        if B.pendingBoss then
            local pb = B.pendingBoss
            B.pendingBoss = nil
            C_Timer.After(0.4, function()
                if not InCombatLockdown() then
                    fireBossKill(pb.name, pb.source)
                end
            end)
            return
        end
        if B.trackedName and UnitExists and UnitExists("target") then
            inspectUnitForBoss("target")
        end
        local nowT = GetTime and GetTime() or time()
        if B.trackedName and (nowT - B.trackedSeenAt) > 120 then
            B.trackedName = nil
        end
    end)
end

-- =========================================================================
-- PARTY HEAL & STRANGER DRIVE-BY BUFF DETECTORS (100% Taint & Secret Safe)
-- =========================================================================

local PARTY_HEAL_PATTERNS = {
    "lesser heal", "greater heal", "flash heal", "prayer of healing", "power word: shield",
    "renew", "desperate prayer", "circle of healing", "penance", "binding heal",
    "holy light", "flash of light", "lay on hands", "holy shock", "word of glory",
    "healing wave", "lesser healing wave", "chain heal", "riptide", "healing rain",
    "healing touch", "regrowth", "rejuvenation", "swiftmend", "tranquility", "wild growth", "lifebloom",
    "bandage", "first aid", "heal",
}

local HOT_OR_SHIELD_PATTERNS = {
    "renew", "rejuvenation", "regrowth", "power word: shield", "lifebloom", "riptide",
}

local RANDO_BUFF_EXACT = {
    -- Long-duration helpful buffs ONLY (no short utility buffs, shields, or HoTs)
    ["blessing of kings"] = true,
    ["greater blessing of kings"] = true,
    ["blessing of might"] = true,
    ["greater blessing of might"] = true,
    ["blessing of wisdom"] = true,
    ["greater blessing of wisdom"] = true,
    ["blessing of sanctuary"] = true,
    ["greater blessing of sanctuary"] = true,
    ["blessing of light"] = true,
    ["greater blessing of light"] = true,
    ["blessing of salvation"] = true,
    ["greater blessing of salvation"] = true,
    ["arcane intellect"] = true,
    ["arcane brilliance"] = true,
    ["dampen magic"] = true,
    ["amplify magic"] = true,
    ["power word: fortitude"] = true,
    ["prayer of fortitude"] = true,
    ["divine spirit"] = true,
    ["prayer of spirit"] = true,
    ["shadow protection"] = true,
    ["prayer of shadow protection"] = true,
    ["fear ward"] = true,
    ["mark of the wild"] = true,
    ["gift of the wild"] = true,
    ["thorns"] = true,
    ["unending breath"] = true,
    ["detect invisibility"] = true,
    ["detect lesser invisibility"] = true,
    ["detect greater invisibility"] = true,
    ["water breathing"] = true,
    ["water walking"] = true,
    ["soulstone resurrection"] = true,
}

local function isPartyHealSpellName(low)
    if not low or low == "" then return false end
    if low == "healthstone" or low:find("potion", 1, true) then return false end
    for i = 1, #PARTY_HEAL_PATTERNS do
        if low:find(PARTY_HEAL_PATTERNS[i], 1, true) then return true end
    end
    return false
end

local function isHotOrShieldName(low)
    if not low or low == "" then return false end
    for i = 1, #HOT_OR_SHIELD_PATTERNS do
        if low:find(HOT_OR_SHIELD_PATTERNS[i], 1, true) then return true end
    end
    return false
end

local function isRandoBuffName(low)
    if not low or low == "" then return false end
    if RANDO_BUFF_EXACT[low] then return true end
    if low:find("blessing of ", 1, true) or low:find("arcane intellect", 1, true)
        or low:find("power word: fortitude", 1, true) or low:find("mark of the wild", 1, true) then
        return true
    end
    return false
end

local function isGroupUnitToken(unit)
    if not unit or type(unit) ~= "string" then return false end
    if unit:match("^party%d+$") or unit:match("^raid%d+$") then return true end
    if UnitInParty then
        local ok, inP = pcall(UnitInParty, unit)
        if ok and not ns.IsSecret(inP) and inP then return true end
    end
    if UnitInRaid then
        local ok, inR = pcall(UnitInRaid, unit)
        if ok and not ns.IsSecret(inR) and inR then return true end
    end
    return false
end

local function cleanUnitName(unit)
    if not unit or not UnitExists or not UnitExists(unit) then return "" end
    local nm = UnitName and UnitName(unit)
    if ns.IsSecret(nm) or type(nm) ~= "string" or nm == "" then return "" end
    return nm:gsub("%-.*$", "")
end

local knownHelpfulAuras = {}
local auraWarmupUntil = 0
local lastPlayerSpellCastAt = 0
local lastPlayerSpellCastLow = ""
local recentPartyBuffCasts = {}
local recentPartyHealCast = nil
local lastHealDetectAt = 0
local lastHealCountAt = 0
local lastPartyHealQuipAt = 0
local pendingCombatHeal = nil

local lastRandoBuffCountAt = 0
local lastRandoBuffQuipAt = 0
local pendingRandoBuff = nil
local randoBuffDebounceTimer = nil

local prevPlayerHP = 0
local prevPlayerMaxHP = 0

local function snapshotCurrentHelpfulAuras()
    knownHelpfulAuras = {}
    if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
        for i = 1, 40 do
            local aura = C_UnitAuras.GetAuraDataByIndex("player", i, "HELPFUL")
            if not aura then break end
            if not ns.IsSecret(aura) then
                local aid = ns.SafeNum(aura.auraInstanceID, 0)
                local nm = ns.SafeStr(aura.name, ""):lower()
                local sid = ns.SafeNum(aura.spellId, 0)
                local k = (aid > 0) and ("id:" .. aid) or (sid .. ":" .. nm)
                knownHelpfulAuras[k] = true
            end
        end
    elseif UnitBuff then
        for i = 1, 40 do
            local nm, _, _, _, _, _, _, _, _, sid = UnitBuff("player", i)
            if not nm then break end
            if not ns.IsSecret(nm) then
                local k = ns.SafeNum(sid, 0) .. ":" .. ns.SafeStr(nm, ""):lower()
                knownHelpfulAuras[k] = true
            end
        end
    end
end

-- Silently record party/raid heals for career stats only (never auto-quip on party heals!)
local function onPartyHealDetected(healerName, spellName, kind)
    if not healerName or healerName == "" then return end
    local myName = ns.SafeStr(UnitName("player"), ""):gsub("%-.*$", "")
    if myName ~= "" and healerName == myName then return end

    local gt = GetTime and GetTime() or time()
    if (gt - lastHealDetectAt) < 2.0 then return end
    lastHealDetectAt = gt

    local now = time()
    ns.lastPartyHeal = { healer = healerName, spell = spellName or "" }
    if (now - lastHealCountAt) >= 3 then
        lastHealCountAt = now
        local _, stats = ns.EnsureDB()
        stats.partyHealsReceived = (stats.partyHealsReceived or 0) + 1
    end
end

local function fireRandoBuffQuip(buffName, bufferName, kind)
    if not isTriggerEnabled("randobuff") then return end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end
    local now = time()
    if (now - lastRandoBuffQuipAt) < 45 then return end
    lastRandoBuffQuipAt = now
    lastAutoQuipAt = now

    local line
    if kind == "heal" and bufferName and bufferName ~= "" then
        line = ns.GeneratePartyHealLine(bufferName, buffName, "direct")
    else
        line = ns.GenerateRandoBuffLine(buffName, bufferName)
    end
    local prefix = (kind == "heal") and "Stranger heal: " or "Drive-by buff: "
    local reason = prefix .. (buffName or "Blessing")
    if bufferName and bufferName ~= "" then
        reason = reason .. " from " .. bufferName
    else
        reason = reason .. " from a passing stranger"
    end
    ns.SpeakLine(line, false, "randobuff", reason)
end

local function onRandoBuffDetected(buffName, bufferName, kind)
    if not buffName or buffName == "" then return end
    local now = time()
    ns.lastRandoBuff = { buff = buffName, buffer = bufferName or "", kind = kind or "buff" }
    if (now - lastRandoBuffCountAt) >= 4 then
        lastRandoBuffCountAt = now
        local _, stats = ns.EnsureDB()
        stats.randoBuffsReceived = (stats.randoBuffsReceived or 0) + 1
    end

    if not isTriggerEnabled("randobuff") then return end

    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        pendingRandoBuff = { buff = buffName, buffer = bufferName or "", kind = kind or "buff", at = now }
        return
    end

    if (now - lastRandoBuffQuipAt) < 45 then return end
    -- Brief 1.2s debounce so multi-buff chains (Fortitude + Spirit) pop ONCE cleanly
    if randoBuffDebounceTimer then return end
    local capBuff, capBuffer, capKind = buffName, bufferName or "", kind or "buff"
    randoBuffDebounceTimer = C_Timer.NewTimer(1.2, function()
        randoBuffDebounceTimer = nil
        fireRandoBuffQuip(capBuff, capBuffer, capKind)
    end)
end

-- Track self-casts + party/raid casts (to suppress group spam) + non-party stranger direct heals!
local function handleUnitSpellCast(_, unit, _, spellID)
    if ns.IsSecret(unit) or type(unit) ~= "string" then return end
    local id = ns.SafeNum(spellID, 0)
    if id <= 0 then return end
    local sName = ""
    if C_Spell and C_Spell.GetSpellName then
        sName = ns.SafeStr(C_Spell.GetSpellName(id), "")
    elseif GetSpellInfo then
        sName = ns.SafeStr(GetSpellInfo(id), "")
    end
    if sName == "" then return end
    local low = sName:lower()
    local gt = GetTime and GetTime() or time()

    if unit == "player" then
        lastPlayerSpellCastAt = gt
        lastPlayerSpellCastLow = low
        return
    end
    if UnitIsUnit and UnitIsUnit(unit, "player") then return end

    -- Party / Raid member: record cast timestamp so their buffs/HoTs NEVER trigger stranger thanks,
    -- and track party heals silently for career stats without auto-quipping!
    if unit:match("^party%d+$") or unit:match("^raid%d+$") or isGroupUnitToken(unit) then
        if isRandoBuffName(low) or isHotOrShieldName(low) then
            recentPartyBuffCasts[low] = gt
        end
        if isPartyHealSpellName(low) then
            local casterName = cleanUnitName(unit)
            if casterName ~= "" then
                local isHot = isHotOrShieldName(low)
                recentPartyHealCast = { healer = casterName, spell = sName, isHot = isHot, at = gt }
                local tgt = unit .. "target"
                if UnitExists and UnitExists(tgt) and UnitIsUnit and UnitIsUnit(tgt, "player") then
                    onPartyHealDetected(casterName, sName, isHot and "hot" or "direct")
                end
            end
        end
        return
    end

    -- Non-party friendly player casting a direct heal on us (target / mouseover / nameplate)!
    if isPartyHealSpellName(low) and UnitIsPlayer and UnitIsFriend then
        local okP, isPl = pcall(UnitIsPlayer, unit)
        local okF, isFr = pcall(UnitIsFriend, "player", unit)
        if okP and okF and not ns.IsSecret(isPl) and not ns.IsSecret(isFr) and isPl and isFr then
            local tgt = unit .. "target"
            if UnitExists and UnitExists(tgt) and UnitIsUnit and UnitIsUnit(tgt, "player") then
                onRandoBuffDetected(sName, cleanUnitName(unit), "heal")
            end
        end
    end
end

ns.RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", handleUnitSpellCast)
ns.RegisterEvent("UNIT_SPELLCAST_CHANNEL_START", handleUnitSpellCast)

-- Merged UNIT_HEALTH watcher (handles BOTH party-heal HP jump AND hostile-attacker/fall tracking BEFORE updating prevPlayerHP!)
local lastHostileAttacker = { name = "", at = 0 }
local lastFallingAt = 0

local function recordHostileAttackerFromUnits()
    local gt = GetTime and GetTime() or time()
    for i = 1, 20 do
        local np = "nameplate" .. i
        if UnitExists and UnitExists(np) and UnitCanAttack and UnitCanAttack("player", np)
            and not (UnitIsDead and UnitIsDead(np)) then
            local npTgt = np .. "target"
            if UnitExists(npTgt) and UnitIsUnit and UnitIsUnit(npTgt, "player") then
                local nm = cleanUnitName(np)
                if nm ~= "" then
                    lastHostileAttacker = { name = nm, at = gt }
                    return
                end
            end
        end
    end
    if UnitExists and UnitExists("target") and UnitCanAttack and UnitCanAttack("player", "target")
        and not (UnitIsDead and UnitIsDead("target")) then
        local nm = cleanUnitName("target")
        if nm ~= "" then
            lastHostileAttacker = { name = nm, at = gt }
            return
        end
    end
    if IsInGroup and IsInGroup() then
        for i = 1, 4 do
            local pt = "party" .. i .. "target"
            if UnitExists and UnitExists(pt) and UnitCanAttack and UnitCanAttack("player", pt)
                and not (UnitIsDead and UnitIsDead(pt)) then
                local nm = cleanUnitName(pt)
                if nm ~= "" then
                    lastHostileAttacker = { name = nm, at = gt }
                    return
                end
            end
        end
    end
end

ns.RegisterEvent("UNIT_HEALTH", function(_, unit)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    local hp = ns.SafeNum(UnitHealth and UnitHealth("player"), 0)
    local maxHP = ns.SafeNum(UnitHealthMax and UnitHealthMax("player"), 0)
    local gt = GetTime and GetTime() or time()
    if IsFalling and IsFalling() then
        lastFallingAt = gt
    end
    if prevPlayerMaxHP > 0 and hp > prevPlayerHP and (prevPlayerHP / prevPlayerMaxHP) < 0.96 then
        if recentPartyHealCast and (gt - recentPartyHealCast.at) <= 0.65
            and (gt - lastPlayerSpellCastAt) > 1.0
            and not wasEating and not wasDrinking then
            onPartyHealDetected(recentPartyHealCast.healer, recentPartyHealCast.spell, recentPartyHealCast.isHot and "hot" or "direct")
        end
    elseif prevPlayerHP > 0 and hp < prevPlayerHP then
        recordHostileAttackerFromUnits()
    end
    prevPlayerHP = hp
    prevPlayerMaxHP = maxHP
end)

-- Lightweight player buff diff watcher (works in & out of combat; queues combat heals/buffs cleanly!)
ns.RegisterEvent("UNIT_AURA", function(_, unit)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    local gt = GetTime and GetTime() or time()
    local nextKeys = {}

    local function inspectAura(key, name, src)
        nextKeys[key] = true
        if knownHelpfulAuras[key] then return end
        if gt < auraWarmupUntil then return end
        if not name or name == "" then return end

        local low = name:lower()
        local isHot = isHotOrShieldName(low)
        local isBuff = isRandoBuffName(low)
        if not isHot and not isBuff then return end

        -- Ignore self-cast auras
        if src and not ns.IsSecret(src) then
            if src == "player" or (UnitIsUnit and UnitIsUnit(src, "player")) then
                return
            end
        end
        if (gt - lastPlayerSpellCastAt) < 2.0 and lastPlayerSpellCastLow == low then
            return
        end

        -- Party / Raid member source? Never auto-quip on party heals or party buffs!
        local srcSafe = (src and not ns.IsSecret(src) and type(src) == "string") and src or nil
        if srcSafe and isGroupUnitToken(srcSafe) then
            if isHot then
                local hName = cleanUnitName(srcSafe)
                if hName ~= "" then
                    onPartyHealDetected(hName, name, "hot")
                end
            end
            return
        end

        -- Even when sourceUnit is nil, skip if a party/raid member just cast this buff or HoT
        if IsInGroup and IsInGroup() and recentPartyBuffCasts[low] and (gt - recentPartyBuffCasts[low]) <= 3.0 then
            return
        end

        local bufferName = ""
        if srcSafe and UnitIsPlayer then
            local okP, isPl = pcall(UnitIsPlayer, srcSafe)
            if okP and not ns.IsSecret(isPl) and isPl then
                bufferName = cleanUnitName(srcSafe)
            end
        end

        -- Genuine passing stranger (non-party) LONG buff!
        if isBuff then
            onRandoBuffDetected(name, bufferName, "buff")
        -- Passing stranger (non-party) HoT/shield heal!
        -- When grouped, only fire if we explicitly know the caster is outside our party/raid (never guess on nil source in a group!).
        elseif isHot then
            local inGroup = IsInGroup and IsInGroup()
            if (not inGroup) or (srcSafe ~= nil) then
                onRandoBuffDetected(name, bufferName, "heal")
            end
        end
    end

    if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
        for i = 1, 40 do
            local aura = C_UnitAuras.GetAuraDataByIndex("player", i, "HELPFUL")
            if not aura then break end
            if not ns.IsSecret(aura) then
                local aid = ns.SafeNum(aura.auraInstanceID, 0)
                local nm = ns.SafeStr(aura.name, "")
                local sid = ns.SafeNum(aura.spellId, 0)
                local key = (aid > 0) and ("id:" .. aid) or (sid .. ":" .. nm:lower())
                inspectAura(key, nm, aura.sourceUnit)
            end
        end
    elseif UnitBuff then
        for i = 1, 40 do
            local nm, _, _, _, _, _, unitCaster, _, _, sid = UnitBuff("player", i)
            if not nm then break end
            if not ns.IsSecret(nm) then
                local sName = ns.SafeStr(nm, "")
                local key = ns.SafeNum(sid, 0) .. ":" .. sName:lower()
                inspectAura(key, sName, unitCaster)
            end
        end
    end

    knownHelpfulAuras = nextKeys
end)

-- Deliver queued post-combat Party Heal / Rando Buff thank-you once fight ends safely
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
    if not pendingCombatHeal and not pendingRandoBuff then return end
    C_Timer.After(1.5, function()
        if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end
        if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
            pendingCombatHeal = nil
            pendingRandoBuff = nil
            return
        end
        local now = time()
        -- Do not overwrite a higher-priority post-combat toast (Level-Up / HK / Quest Ready) that just popped!
        if (now - lastAutoQuipAt) < 5 or (toastFrame and toastFrame:IsShown() and not toastFrame.hideAfterCombat) then
            pendingCombatHeal = nil
            pendingRandoBuff = nil
            return
        end
        if pendingRandoBuff then
            local rb = pendingRandoBuff
            pendingRandoBuff = nil
            if (now - rb.at) <= 45 then
                fireRandoBuffQuip(rb.buff, rb.buffer, rb.kind)
            end
        end
    end)
end)

-- =========================================================================
-- UPON-DEATH KILLER / FALL / DROWN DETECTOR (100% Taint & Secret Safe)
-- =========================================================================

local drownTimerActive = false
local lastDeathQuipAt = 0
local pendingDeathQuip = nil

ns.RegisterEvent("PLAYER_REGEN_DISABLED", recordHostileAttackerFromUnits)

ns.RegisterEvent("MIRROR_TIMER_START", function(_, timerName)
    if ns.IsSecret(timerName) or type(timerName) ~= "string" then return end
    local up = timerName:upper()
    if up == "BREATH" or up == "FATIGUE" or up == "EXHAUSTION" then
        drownTimerActive = true
    end
end)

ns.RegisterEvent("MIRROR_TIMER_STOP", function(_, timerName)
    if ns.IsSecret(timerName) or type(timerName) ~= "string" then return end
    local up = timerName:upper()
    if up == "BREATH" or up == "FATIGUE" or up == "EXHAUSTION" then
        drownTimerActive = false
    end
end)

local function deliverDeathQuip(killer, cause)
    if not isTriggerEnabled("death") then return end
    if InCombatLockdown() then
        pendingDeathQuip = { killer = killer, cause = cause, at = time() }
        return
    end
    local now = time()
    if (now - lastDeathQuipAt) < 10 then return end
    lastDeathQuipAt = now
    lastAutoQuipAt = now

    local line = ns.GenerateDeathLine(killer, cause)
    local zone = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
    if zone == "" then zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "Azeroth") end
    local reason
    if cause == "fall" then
        reason = "Fell to your death in " .. zone
    elseif cause == "drown" then
        reason = "Drowned in " .. zone
    elseif killer and killer ~= "" then
        reason = "Slain by " .. killer .. " in " .. zone
    else
        reason = "Fell in " .. zone
    end
    ns.SpeakLine(line, false, "death", reason)
end

ns.RegisterEvent("PLAYER_DEAD", function()
    if not isTriggerEnabled("death") then return end
    local gt = GetTime and GetTime() or time()
    local isFallingNow = IsFalling and (IsFalling() and true or false) or false
    local isSwimmingNow = IsSwimming and (IsSwimming() and true or false) or false

    local recentHostile = (lastHostileAttacker.name ~= "" and (gt - lastHostileAttacker.at) <= 12.0)
    local cause = "combat"
    local killer = ""

    if isFallingNow or ((gt - lastFallingAt) <= 1.8 and not (recentHostile and (gt - lastHostileAttacker.at) <= 2.0)) then
        cause = "fall"
    elseif isSwimmingNow and (drownTimerActive or not recentHostile) then
        cause = "drown"
    elseif recentHostile then
        cause = "combat"
        killer = lastHostileAttacker.name
    end

    -- Wait briefly for combat lockdown to clear upon death before showing the toast
    C_Timer.After(0.6, function()
        deliverDeathQuip(killer, cause)
    end)
end)

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
    if not pendingDeathQuip then return end
    local pd = pendingDeathQuip
    pendingDeathQuip = nil
    if (time() - pd.at) <= 20 then
        C_Timer.After(0.3, function()
            deliverDeathQuip(pd.killer, pd.cause)
        end)
    end
end)

-- Restore Say (/s) button immediately if the player revives while a death toast is still visible
local function refreshToastOnRevive()
    if toastFrame and toastFrame:IsShown() and pendingLine and not InCombatLockdown() then
        updateToastButtons(toastFrame, pendingLine)
    end
end
ns.RegisterEvent("PLAYER_ALIVE", refreshToastOnRevive)
ns.RegisterEvent("PLAYER_UNGHOST", refreshToastOnRevive)

-- =========================================================================
-- CAN'T GATHER YET DETECTOR (Herbalism / Mining / Skinning / Lockpicking)
-- =========================================================================

local GATHER_FAIL_SKILLS = {
    herbalism = "Herbalism",
    mining = "Mining",
    skinning = "Skinning",
    lockpicking = "Lockpicking",
    fishing = "Fishing",
}

local lastGatherFailQuipAt = 0

local function detectGatherTargetName(skillName)
    local low = (skillName or ""):lower()
    if low == "skinning" then
        local nm = cleanUnitName("mouseover")
        if nm == "" then nm = cleanUnitName("target") end
        if nm ~= "" then return nm end
    end
    if GameTooltipTextLeft1 and GameTooltipTextLeft1.GetText then
        local ok, txt = pcall(GameTooltipTextLeft1.GetText, GameTooltipTextLeft1)
        if ok and txt and not ns.IsSecret(txt) and type(txt) == "string" and txt ~= "" and #txt <= 48 then
            return txt
        end
    end
    return ""
end

ns.RegisterEvent("UI_ERROR_MESSAGE", function(_, _, msg)
    if ns.IsSecret(msg) or type(msg) ~= "string" or msg == "" then return end
    if not isTriggerEnabled("gatherfail") then return end
    if InCombatLockdown() then return end

    local reqSkill, reqRankStr = msg:match("[Rr]equires%s+([%a%s]-)%s*%((%d+)%)")
    if not reqSkill then
        reqSkill = msg:match("Your skill in ([%a%s]-) is not high enough")
    end
    if not reqSkill then return end

    reqSkill = reqSkill:gsub("^%s*(.-)%s*$", "%1")
    local canonical = GATHER_FAIL_SKILLS[reqSkill:lower()]
    if not canonical then return end

    local now = time()
    if (now - lastGatherFailQuipAt) < 45 then return end
    if not tryConsumeGlobalCooldown() then return end
    lastGatherFailQuipAt = now

    local rankNum = tonumber(reqRankStr) or 0
    local nodeName = detectGatherTargetName(canonical)
    local line = ns.GenerateGatherFailLine(canonical, rankNum, nodeName)
    local reason = string.format("Skill too low: Requires %s (%s)", canonical, rankNum > 0 and tostring(rankNum) or "higher")
    if nodeName ~= "" then
        reason = reason .. " — " .. nodeName
    end
    ns.SpeakLine(line, false, "gatherfail", reason)
end)

-- =========================================================================
-- QUEST PROGRESS (SLAYING & COLLECTION) + QUEST READY TO TURN IN DETECTORS
-- =========================================================================

local lastQuestProgQuipAt = 0
local lastQuestReadyQuipAt = 0
local pendingQuestProg = nil
local pendingQuestReady = nil
local knownQuestComplete = {}
local questWarmupUntil = 0

local function parseTurnInDestination(compText)
    if not compText or type(compText) ~= "string" or compText == "" then return "" end
    local clean = compText:gsub("[\r\n]+", " "):gsub("%s+", " ")
    local patterns = {
        "[Rr]eturn to ([^%.!?;]+)",
        "[Bb]ring .- to ([^%.!?;]+)",
        "[Dd]eliver .- to ([^%.!?;]+)",
        "[Ss]peak with ([^%.!?;]+)",
        "[Ss]peak to ([^%.!?;]+)",
        "[Rr]eport back to ([^%.!?;]+)",
        "[Rr]eport to ([^%.!?;]+)",
        "[Tt]alk to ([^%.!?;]+)",
        "[Tt]ake .- to ([^%.!?;]+)",
        "[Gg]ive .- to ([^%.!?;]+)",
    }
    for _, pat in ipairs(patterns) do
        local dest = clean:match(pat)
        if dest and dest ~= "" then
            dest = dest:gsub("^%s*(.-)%s*$", "%1")
            dest = dest:gsub("%s+for your reward.*$", ""):gsub("%s+to claim.*$", ""):gsub("%s+when you.*$", "")
            if #dest >= 3 and #dest <= 54 then
                return dest
            end
        end
    end
    return ""
end

local function scanQuestLogEntries()
    local entries = {}
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
        local okN, n = pcall(C_QuestLog.GetNumQuestLogEntries)
        n = okN and ns.SafeNum(n, 0) or 0
        for i = 1, n do
            local okI, info = pcall(C_QuestLog.GetInfo, i)
            if okI and info and not ns.IsSecret(info) and not info.isHeader and not info.isHidden then
                local qID = ns.SafeNum(info.questID, 0)
                local title = ns.SafeStr(info.title, "")
                if qID > 0 and title ~= "" then
                    local isComp = false
                    if C_QuestLog.IsComplete then
                        local okC, c = pcall(C_QuestLog.IsComplete, qID)
                        if okC and not ns.IsSecret(c) and c then isComp = true end
                    end
                    local qLvl = ns.SafeNum(info.level, 0)
                    entries[#entries + 1] = { id = qID, index = i, title = title, level = qLvl, complete = isComp }
                end
            end
        end
    elseif GetNumQuestLogEntries and GetQuestLogTitle then
        local okN, n = pcall(GetNumQuestLogEntries)
        n = okN and ns.SafeNum(n, 0) or 0
        for i = 1, n do
            local okT, title, qLvlRaw, _, isHeader, _, isComplete, _, questID = pcall(GetQuestLogTitle, i)
            if okT and not isHeader and title and not ns.IsSecret(title) and type(title) == "string" and title ~= "" then
                local qID = ns.SafeNum(questID, 0)
                local key = (qID > 0) and qID or title
                local comp = (not ns.IsSecret(isComplete)) and (isComplete == 1 or isComplete == true) or false
                entries[#entries + 1] = { id = key, questID = qID, index = i, title = title, level = ns.SafeNum(qLvlRaw, 0), complete = comp }
            end
        end
    end
    return entries
end

local function lookupQuestTurnInDest(entry)
    -- 1. Modern next-waypoint text if available
    if C_QuestLog and C_QuestLog.GetNextWaypointText and type(entry.id) == "number" and entry.id > 0 then
        local okW, wp = pcall(C_QuestLog.GetNextWaypointText, entry.id)
        if okW and wp and not ns.IsSecret(wp) and type(wp) == "string" and wp ~= "" and #wp <= 54 then
            return wp
        end
    end
    -- 2. Classic / Forever completion text ("Return to Marshal Dughan in Goldshire.")
    if GetQuestLogCompletionText and entry.index then
        local okC, compText = pcall(GetQuestLogCompletionText, entry.index)
        if okC and compText and not ns.IsSecret(compText) and type(compText) == "string" and compText ~= "" then
            local dest = parseTurnInDestination(compText)
            if dest ~= "" then return dest end
        end
    end
    return ""
end

local function fireQuestReadyQuip(title, dest, questID, questLevel)
    if not isTriggerEnabled("questready") then return end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        if isGlobalCooldownReady() then
            pendingQuestReady = { title = title, dest = dest, id = questID, level = questLevel, at = time() }
            pendingQuestProg = nil -- Quest Ready supersedes the final objective progress line!
        end
        return
    end
    local now = time()
    if (now - lastQuestReadyQuipAt) < 30 then return end
    if not tryConsumeGlobalCooldown() then return end
    lastQuestReadyQuipAt = now
    pendingQuestProg = nil -- Quest Ready supersedes the final objective progress line!

    local line = ns.GenerateQuestReadyLine(title, dest, questID, questLevel)
    local reason = "Quest ready to turn in: " .. title
    if dest and dest ~= "" then
        reason = reason .. " -> " .. dest
    end
    ns.SpeakLine(line, false, "questready", reason)
end

local function snapshotQuestCompletion()
    knownQuestComplete = {}
    local entries = scanQuestLogEntries()
    for _, e in ipairs(entries) do
        knownQuestComplete[e.id] = e.complete
    end
end

ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
    questWarmupUntil = (GetTime and GetTime() or 0) + 4.0
    snapshotQuestCompletion()
end)

ns.RegisterEvent("QUEST_LOG_UPDATE", function()
    local gt = GetTime and GetTime() or time()
    local entries = scanQuestLogEntries()
    local newlyReady = nil
    local nextMap = {}
    for _, e in ipairs(entries) do
        nextMap[e.id] = e.complete
        if gt >= questWarmupUntil and e.complete and knownQuestComplete[e.id] == false and not newlyReady then
            newlyReady = e
        end
    end
    knownQuestComplete = nextMap

    if newlyReady and isTriggerEnabled("questready") then
        local dest = lookupQuestTurnInDest(newlyReady)
        local qID = (type(newlyReady.id) == "number") and newlyReady.id or (newlyReady.questID or 0)
        fireQuestReadyQuip(newlyReady.title, dest, qID, newlyReady.level or 0)
    end
end)

-- Quest progress objective watcher (Slaying & Collection!)
local function fireQuestProgressQuip(kind, targetName, cur, max)
    if not isTriggerEnabled("questprog") then return false end
    local now = time()
    -- Do not double-fire right after a Quest Ready to Turn In toast
    if (now - lastQuestReadyQuipAt) < 30 then return false end
    local db = ns.EnsureDB()
    local cd = (db.settings and db.settings.globalCooldown) or 180
    if (now - lastQuestProgQuipAt) < math.max(60, cd) then return false end
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then
        if not isGlobalCooldownReady() then return false end
        pendingQuestProg = { kind = kind, target = targetName, cur = cur, max = max, at = now }
        return true
    end
    if not tryConsumeGlobalCooldown() then return false end
    lastQuestProgQuipAt = now

    local line = ns.GenerateQuestProgressLine(kind, targetName, cur, max)
    local reason = string.format("Quest %s: %s (%d/%d)", (kind == "slay") and "Slaying" or "Collection", targetName, cur, max)
    ns.SpeakLine(line, false, "questprog", reason)
    return true
end

;(function()
    local prevObjCounts = {}
    local initialized = false

    local function normalizeQuestTargetKey(name)
        local s = (name or ""):lower():gsub("[^%w%s]", ""):gsub("%s+", " "):gsub("^%s*(.-)%s*$", "%1")
        if #s > 4 and s:sub(-1) == "s" and s:sub(-2) ~= "ss" then
            s = s:sub(1, -2)
        end
        return s
    end

    local function makeQuestObjKey(kind, targetName, max)
        return kind .. ":" .. normalizeQuestTargetKey(targetName) .. ":" .. tostring(max)
    end

    local function handleQuestObjectiveMilestone(kind, targetName, cur, max)
        if not isTriggerEnabled("questprog") then return end
        if not kind or not targetName or targetName == "" then return end
        if cur <= 0 or max <= 0 or cur >= max then return end
        local gt = GetTime and GetTime() or time()
        if gt < questWarmupUntil then return end

        ns._questHalfwayFired = ns._questHalfwayFired or {}
        ns._questLastSeenCur = ns._questLastSeenCur or {}
        local objKey = makeQuestObjKey(kind, targetName, max)

        -- Dedupe between UI_INFO_MESSAGE and QUEST_LOG_UPDATE for the same (objective, count)
        if (ns._questLastSeenCur[objKey] or 0) >= cur then
            return
        end
        ns._questLastSeenCur[objKey] = cur
        if cur == 1 then
            ns._questHalfwayFired[objKey] = nil
        end

        -- Anti-spam pacing for kill & collection quests:
        --   * Skip short objectives (< 6 required) — Quest Ready to Turn In handles them.
        --   * Fire at most ONCE per objective: only when crossing halfway (ceil(N/2)), never at 1/N or (N-1)/N.
        --   * Always gated by the Global Internal Cooldown (never spams across overlapping quests).
        if max < 6 then return end
        local halfway = math.ceil(max / 2)
        if cur < halfway or ns._questHalfwayFired[objKey] then
            return
        end

        -- Mark halfway as handled on the first crossing so a cooldown-skipped objective
        -- does not keep retrying on every subsequent kill or loot drop.
        ns._questHalfwayFired[objKey] = true
        fireQuestProgressQuip(kind, targetName, cur, max)
    end

    local function parseQuestProgressText(msg)
        if type(msg) ~= "string" or msg == "" then return nil, nil, 0, 0 end
        local targetName, curStr, maxStr
        -- Format A: "Wastewander Bandit slain: 6/10"
        targetName, curStr, maxStr = msg:match("^(.+)%s+[Ss]lain:%s*(%d+)%s*/%s*(%d+)")
        if targetName then return "slay", targetName:gsub("^%s*(.-)%s*$", "%1"), tonumber(curStr) or 0, tonumber(maxStr) or 0 end
        -- Format B: "6/10 Wastewander Bandits slain"
        curStr, maxStr, targetName = msg:match("^(%d+)%s*/%s*(%d+)%s+(.+)%s+[Ss]lain%s*$")
        if targetName then return "slay", targetName:gsub("^%s*(.-)%s*$", "%1"), tonumber(curStr) or 0, tonumber(maxStr) or 0 end
        -- Format C: "Goretusk Snout: 6/10"
        targetName, curStr, maxStr = msg:match("^(.+):%s*(%d+)%s*/%s*(%d+)")
        if targetName then return "collect", targetName:gsub("^%s*(.-)%s*$", "%1"), tonumber(curStr) or 0, tonumber(maxStr) or 0 end
        -- Format D: "6/10 Goretusk Snout"
        curStr, maxStr, targetName = msg:match("^(%d+)%s*/%s*(%d+)%s+(.+)$")
        if targetName then return "collect", targetName:gsub("^%s*(.-)%s*$", "%1"), tonumber(curStr) or 0, tonumber(maxStr) or 0 end
        return nil, nil, 0, 0
    end

    ns.RegisterEvent("UI_INFO_MESSAGE", function(_, _, msg)
        if ns.IsSecret(msg) or type(msg) ~= "string" or msg == "" then return end
        if not isTriggerEnabled("questprog") then return end
        local kind, targetName, cur, max = parseQuestProgressText(msg)
        if kind and targetName and cur > 0 and max > 0 then
            handleQuestObjectiveMilestone(kind, targetName, cur, max)
        end
    end)

    -- Also diff quest objectives on QUEST_LOG_UPDATE so collection quests that don't emit UI_INFO_MESSAGE still trigger!
    local function scanAllObjectives(fireOnIncrease)
        ns._questHalfwayFired = ns._questHalfwayFired or {}
        ns._questLastSeenCur = ns._questLastSeenCur or {}
        local nextCounts = {}
        local entries = scanQuestLogEntries()
        for _, e in ipairs(entries) do
            local qID = (type(e.id) == "number" and e.id > 0) and e.id or (e.questID or 0)
            if C_QuestLog and C_QuestLog.GetQuestObjectives and qID > 0 then
                local okO, objs = pcall(C_QuestLog.GetQuestObjectives, qID)
                if okO and type(objs) == "table" and not ns.IsSecret(objs) then
                    for idx, o in ipairs(objs) do
                        if type(o) == "table" and not ns.IsSecret(o) then
                            local text = ns.SafeStr(o.text, "")
                            local cur = ns.SafeNum(o.numFulfilled, 0)
                            local max = ns.SafeNum(o.numRequired, 0)
                            local oType = ns.SafeStr(o.type, ""):lower()
                            if text ~= "" and max >= 2 then
                                local kind, tName, pCur, pMax = parseQuestProgressText(text)
                                if not kind then
                                    kind = (oType == "monster") and "slay" or "collect"
                                    tName = text:gsub(":%s*%d+%s*/%s*%d+.*$", ""):gsub("^%d+%s*/%s*%d+%s*", ""):gsub("%s+[Ss]lain%s*$", ""):gsub("^%s*(.-)%s*$", "%1")
                                end
                                if cur <= 0 then cur = pCur end
                                if max <= 0 then max = pMax end
                                local key = tostring(qID) .. ":" .. tostring(idx)
                                nextCounts[key] = cur
                                if tName ~= "" and max > 0 then
                                    local objKey = makeQuestObjKey(kind, tName, max)
                                    if not fireOnIncrease then
                                        ns._questLastSeenCur[objKey] = cur
                                        if max >= 6 and cur >= math.ceil(max / 2) then
                                            ns._questHalfwayFired[objKey] = true
                                        end
                                    else
                                        if cur < (ns._questLastSeenCur[objKey] or 0) then
                                            ns._questLastSeenCur[objKey] = cur
                                            ns._questHalfwayFired[objKey] = nil
                                        end
                                        if initialized and cur > (prevObjCounts[key] or 0) and cur < max then
                                            handleQuestObjectiveMilestone(kind, tName, cur, max)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        prevObjCounts = nextCounts
        initialized = true
    end

    ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
        C_Timer.After(2.0, function() scanAllObjectives(false) end)
    end)

    ns.RegisterEvent("QUEST_LOG_UPDATE", function()
        local gt = GetTime and GetTime() or time()
        if not initialized or gt < questWarmupUntil then
            scanAllObjectives(false)
        else
            scanAllObjectives(true)
        end
    end)
end)()

-- Deliver queued post-combat Quest Ready / Quest Progress once combat ends safely
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
    if not pendingQuestReady and not pendingQuestProg then return end
    C_Timer.After(1.3, function()
        if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end
        if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
            pendingQuestReady = nil
            pendingQuestProg = nil
            return
        end
        local now = time()
        -- Do not overwrite a higher-priority post-combat toast (Level-Up / HK) that just popped!
        if (now - lastAutoQuipAt) < 5 or (toastFrame and toastFrame:IsShown() and not toastFrame.hideAfterCombat) then
            pendingQuestReady = nil
            pendingQuestProg = nil
            return
        end
        if pendingQuestReady then
            local qr = pendingQuestReady
            pendingQuestReady = nil
            pendingQuestProg = nil
            if (now - qr.at) <= 45 then
                fireQuestReadyQuip(qr.title, qr.dest, qr.id, qr.level)
            end
            return
        end
        if pendingQuestProg then
            local qp = pendingQuestProg
            pendingQuestProg = nil
            if (now - qp.at) <= 35 then
                fireQuestProgressQuip(qp.kind, qp.target, qp.cur, qp.max)
            end
        end
    end)
end)

-- =========================================================================
-- LONG AUTORUN / CONTINUOUS ROAD TREK (>20s, 1-in-10 chance!) DETECTOR
-- =========================================================================

local autorunTicker = nil
local autorunStartedAt = 0
local autorunViaToggle = false
local lastAutorunQuipAt = 0
local lastAutorunRollAt = 0

local function cancelAutorunTimer()
    if autorunTicker then
        autorunTicker:Cancel()
        autorunTicker = nil
    end
    autorunStartedAt = 0
    autorunViaToggle = false
end

local function isActivelyMovingOnGround()
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return false end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return false end
    if UnitOnTaxi and UnitOnTaxi("player") then return false end
    if IsSwimming and IsSwimming() then return false end
    if ns.isAutoFollowing then return false end
    if ns.IsInSleepingBag and ns.IsInSleepingBag() then return false end
    if GetUnitSpeed then
        local ok, spd = pcall(GetUnitSpeed, "player")
        if ok and ns.SafeNum(spd, 0) > 0.1 then
            return true
        end
    end
    return false
end

local function armAutorunTimer(viaAutoRunToggle, forceReset)
    if not isTriggerEnabled("autorun") then return end
    local now = time()
    if (now - lastAutorunQuipAt) < 180 then return end
    if (now - lastAutorunRollAt) < 60 then return end

    if forceReset then
        cancelAutorunTimer()
    elseif autorunTicker then
        return
    end

    autorunStartedAt = GetTime and GetTime() or now
    autorunViaToggle = viaAutoRunToggle and true or false

    -- Verify uninterrupted movement every 2s until a full 20s has actually elapsed (zero polling when idle!)
    autorunTicker = C_Timer.NewTicker(2.0, function()
        if not isTriggerEnabled("autorun") or not isActivelyMovingOnGround() then
            cancelAutorunTimer()
            return
        end
        local gt = GetTime and GetTime() or time()
        if autorunStartedAt <= 0 or (gt - autorunStartedAt) < 20.0 then
            return
        end

        local viaTgl = autorunViaToggle
        cancelAutorunTimer()

        local tNow = time()
        if (tNow - lastAutorunQuipAt) < 180 or (tNow - lastAutorunRollAt) < 60 then return end
        lastAutorunRollAt = tNow

        -- Fire only 1 in 10 qualifying 20s+ autorun/trek opportunities!
        if math.random() >= 0.10 then return end
        if not tryConsumeGlobalCooldown() then return end
        lastAutorunQuipAt = tNow

        local isMounted = IsMounted and (IsMounted() and true or false) or false
        local line = ns.GenerateAutorunLine(isMounted)
        local z = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "Azeroth")
        local modeVerb = isMounted and "Riding" or (viaTgl and "Autorunning" or "Running")
        ns.SpeakLine(line, false, "autorun", string.format("%s steadily for 20s+ across %s", modeVerb, z))
    end)
end

if hooksecurefunc and type(ToggleAutoRun) == "function" then
    hooksecurefunc("ToggleAutoRun", function()
        C_Timer.After(0.15, function()
            if isActivelyMovingOnGround() then
                armAutorunTimer(true, true)
            else
                cancelAutorunTimer()
            end
        end)
    end)
end

ns.RegisterEvent("PLAYER_STARTED_MOVING", function()
    if isActivelyMovingOnGround() then
        armAutorunTimer(false, false)
    end
end)

ns.RegisterEvent("PLAYER_STOPPED_MOVING", cancelAutorunTimer)
ns.RegisterEvent("PLAYER_REGEN_DISABLED", cancelAutorunTimer)
ns.RegisterEvent("PLAYER_DEAD", cancelAutorunTimer)
ns.RegisterEvent("PLAYER_CONTROL_LOST", cancelAutorunTimer)

-- =========================================================================
-- FOLLOWING SOMEONE (/follow -> AUTOFOLLOW_BEGIN / AUTOFOLLOW_END)
-- =========================================================================

local lastFollowQuipAt = 0

ns.RegisterEvent("AUTOFOLLOW_BEGIN", function(_, unitName)
    local tgt = ""
    if unitName and not ns.IsSecret(unitName) and type(unitName) == "string" and unitName ~= "" then
        tgt = unitName:gsub("%-.*$", "")
    elseif UnitExists and UnitExists("target") and not (UnitIsUnit and UnitIsUnit("target", "player")) then
        tgt = cleanUnitName("target")
    end
    ns.isAutoFollowing = true
    if tgt ~= "" then
        ns.lastFollowContext = { target = tgt }
    end
    cancelAutorunTimer() -- Following already has its own dedicated quip

    if not isTriggerEnabled("follow") then return end
    if InCombatLockdown() then return end
    local now = time()
    if (now - lastFollowQuipAt) < 30 then return end
    lastFollowQuipAt = now
    lastAutoQuipAt = now

    local line = ns.GenerateFollowLine(tgt ~= "" and tgt or nil)
    local reason = (tgt ~= "") and ("Started following " .. tgt) or "Started following a companion"
    ns.SpeakLine(line, false, "follow", reason)
end)

ns.RegisterEvent("AUTOFOLLOW_END", function()
    ns.isAutoFollowing = false
end)

-- Snapshot buffs & HP silently on login/reload/zone-in so existing buffs never falsely fire
ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
    auraWarmupUntil = (GetTime and GetTime() or 0) + 4.0
    snapshotCurrentHelpfulAuras()
    prevPlayerHP = ns.SafeNum(UnitHealth and UnitHealth("player"), 0)
    prevPlayerMaxHP = ns.SafeNum(UnitHealthMax and UnitHealthMax("player"), 0)
end)

-- =========================================================================
-- WOW-STYLE OPTIONS PANEL (`/quippy` + Blizzard Options -> AddOns -> Quippy)
-- =========================================================================

local optionsFrame = nil
local STEP_CYCLE = { 1, 5, 10, 20, 0 }

local function stepLabel(v)
    if v == 0 then return "Milestones only" end
    if v == 1 then return "Every skill-up" end
    return "Every " .. tostring(v) .. " + milestones"
end

local function nextStep(cur)
    for i = 1, #STEP_CYCLE do
        if STEP_CYCLE[i] == cur then
            return STEP_CYCLE[(i % #STEP_CYCLE) + 1]
        end
    end
    return 20
end

local function buildOptionsContents(parent, isStandalone)
    local y = isStandalone and -36 or -16
    local leftX = 20

    local title = parent:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", leftX, y)
    title:SetText("Quippy Settings")
    y = y - 22

    local subtitle = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subtitle:SetPoint("TOPLEFT", leftX, y)
    subtitle:SetWidth(460)
    subtitle:SetJustifyH("LEFT")
    subtitle:SetTextColor(0.75, 0.78, 0.84)
    parent.subtitle = subtitle
    y = y - 22

    local refreshFns = {}

    local function addCheckbox(label, getFn, setFn, x, yy)
        local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
        cb:SetPoint("TOPLEFT", x, yy)
        cb:SetSize(24, 24)
        local txt = cb:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        txt:SetPoint("LEFT", cb, "RIGHT", 4, 0)
        txt:SetText(label)
        cb:SetScript("OnClick", function(self)
            setFn(self:GetChecked() and true or false)
        end)
        refreshFns[#refreshFns + 1] = function()
            cb:SetChecked(getFn() and true or false)
        end
        return cb
    end

    -- Master toggle + Attitude button (opens dedicated per-character Attitude pane)
    addCheckbox("Enable automatic Quippy prompts",
        function() return ns.EnsureDB().settings.enabled end,
        function(v) ns.EnsureDB().settings.enabled = v end,
        leftX, y)

    local attBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    attBtn:SetSize(190, 24)
    attBtn:SetPoint("TOPLEFT", leftX + 270, y)
    attBtn:SetScript("OnClick", function()
        if ns.ToggleAttitudePanel then
            ns.ToggleAttitudePanel()
        end
    end)
    refreshFns[#refreshFns + 1] = function()
        attBtn:SetText("Attitude: " .. ns.GetAttitudeDisplayLabel())
    end
    y = y - 30

    -- Default /quip output selector + Customize Quips button
    local defModeBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    defModeBtn:SetSize(222, 24)
    defModeBtn:SetPoint("TOPLEFT", leftX, y)
    defModeBtn:SetScript("OnClick", function()
        local db = ns.EnsureDB()
        db.settings.defaultQuipMode = (db.settings.defaultQuipMode == "CUSTOM") and "RANDOM" or "CUSTOM"
        if parent.Refresh then parent.Refresh() end
        if ns.RefreshOptionsPanels then ns.RefreshOptionsPanels() end
    end)
    refreshFns[#refreshFns + 1] = function()
        local isCust = (ns.EnsureDB().settings.defaultQuipMode == "CUSTOM")
        defModeBtn:SetText(isCust and "Default /quip: Custom Quips" or "Default /quip: Random")
    end

    local customBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    customBtn:SetSize(190, 24)
    customBtn:SetPoint("TOPLEFT", leftX + 270, y)
    customBtn:SetScript("OnClick", function()
        if ns.ToggleCustomQuipsPanel then
            ns.ToggleCustomQuipsPanel()
        end
    end)
    refreshFns[#refreshFns + 1] = function()
        local cnt = ns.CountCustomQuips and ns.CountCustomQuips() or 0
        customBtn:SetText(cnt > 0 and ("Customize Quips (" .. cnt .. ")") or "Customize Quips...")
    end
    y = y - 34

    -- Output Channel selector
    local chHeader = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    chHeader:SetPoint("TOPLEFT", leftX, y)
    chHeader:SetText("Output Channel")
    y = y - 20

    local chButtons = {}
    local channels = { "SAY", "EMOTE", "PARTY", "SELF" }
    for i, ch in ipairs(channels) do
        local btn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
        btn:SetSize(84, 22)
        btn:SetPoint("TOPLEFT", leftX + (i - 1) * 94, y)
        btn:SetText(ch)
        btn:SetScript("OnClick", function()
            ns.EnsureDB().settings.channel = ch
            if parent.Refresh then parent.Refresh() end
        end)
        chButtons[ch] = btn
    end
    refreshFns[#refreshFns + 1] = function()
        local cur = ns.EnsureDB().settings.channel or "SAY"
        for ch, btn in pairs(chButtons) do
            if ch == cur then
                btn:Disable()
            else
                btn:Enable()
            end
        end
    end
    y = y - 28

    local autoPartyCb = addCheckbox("Auto-speak triggers in Party (opt-in, no click)",
        function() return ns.EnsureDB().settings.autoSpeakInParty == true end,
        function(v) ns.EnsureDB().settings.autoSpeakInParty = v and true or false end,
        leftX, y)
    autoPartyCb:SetScript("OnEnter", function(self)
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText("Auto-Speak in Party (Off by Default)", 1, 0.85, 0.35)
            GameTooltip:AddLine("Off by default so Quippy never auto-posts to /party unless you turn this on.", 1, 1, 1, true)
            GameTooltip:AddLine("When enabled in a 2-5 player party, automatically sends triggered quips straight to /party without needing a click.", 0.8, 0.85, 0.9, true)
            GameTooltip:Show()
        end
    end)
    autoPartyCb:SetScript("OnLeave", function()
        if GameTooltip then GameTooltip:Hide() end
    end)
    y = y - 30

    -- Sliders helper (native WoW slider look)
    local sliderIdx = 0
    local function addSlider(label, minV, maxV, stepV, unitSuffix, getFn, setFn)
        sliderIdx = sliderIdx + 1
        local hdr = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        hdr:SetPoint("TOPLEFT", leftX, y)
        local valTxt = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        valTxt:SetPoint("LEFT", hdr, "RIGHT", 8, 0)
        hdr:SetText(label .. ":")
        y = y - 18

        local sl = CreateFrame("Slider", "QuippyOptSlider" .. (isStandalone and "S" or "B") .. sliderIdx, parent, "OptionsSliderTemplate")
        sl:SetPoint("TOPLEFT", leftX + 4, y)
        sl:SetSize(320, 16)
        sl:SetMinMaxValues(minV, maxV)
        sl:SetValueStep(stepV)
        sl:SetObeyStepOnDrag(true)
        if sl.Low then sl.Low:SetText(tostring(minV) .. unitSuffix) end
        if sl.High then sl.High:SetText(tostring(maxV) .. unitSuffix) end
        if sl.Text then sl.Text:SetText("") end
        sl:SetScript("OnValueChanged", function(_, v)
            v = math.floor(v / stepV + 0.5) * stepV
            setFn(v)
            valTxt:SetText(tostring(v) .. unitSuffix)
        end)
        refreshFns[#refreshFns + 1] = function()
            local v = getFn()
            sl:SetValue(v)
            valTxt:SetText(tostring(v) .. unitSuffix)
        end
        y = y - 32
    end

    addSlider("Global Internal Cooldown", 5, 600, 5, "s",
        function() return ns.EnsureDB().settings.globalCooldown or 180 end,
        function(v) ns.EnsureDB().settings.globalCooldown = v end)

    addSlider("Toast Auto-Dismiss Time", 5, 60, 5, "s",
        function() return ns.EnsureDB().settings.toastDuration or 25 end,
        function(v) ns.EnsureDB().settings.toastDuration = v end)

    -- Triggers section (two wide columns inside 500px frame)
    local trigHeader = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    trigHeader:SetPoint("TOPLEFT", leftX, y)
    trigHeader:SetText("Active Triggers")
    y = y - 20

    local hasPets = ns.IsTriggerEligibleForPlayer and ns.IsTriggerEligibleForPlayer("pettrain")
    local _, pClassFile = UnitClass and UnitClass("player")
    local isShaman = ns.SafeStr(pClassFile, ""):upper() == "SHAMAN"

    local allTrigDefs = {
        { key = "auction",        label = "Auction House Listings" },
        { key = "autorun",        label = "Autorun / Long Trek (20s)" },
        { key = "bosskill",       label = "Boss Kills (Dungeon / Raid)" },
        { key = "campfire",       label = "Campfire (Sit / Lie Down)" },
        { key = "gatherfail",     label = "Can't Gather Yet (Low Rank)" },
        { key = "cannibalize",    label = "Cannibalize (Forsaken)" },
        { key = "training",       label = hasPets and "Class & Pet Training" or "Class Training" },
        { key = "transport",      label = "Docks / Zeps / Tram" },
        { key = "eatdrink",       label = "Eat / Drink Anything" },
        { key = "flight",         label = "Flight Paths" },
        { key = "follow",         label = "Following (/follow)" },
        { key = "ghostrun",       label = "Ghost Run (60s Corpse Walk)" },
        { key = "hearthstone",    label = isShaman and "Hearthstone / Recall" or "Hearthstone" },
        { key = "honorkill",      label = "Honor Kills (/yell)" },
        { key = "honorkillguild", label = "Honor Kills: Guild (opt-in)" },
        { key = "levelup",        label = "Level-Ups (Ding!)" },
        { key = "innbind",        label = "New Inn Home (Bind)" },
        { key = "campplace",      label = "Placing Campfire & Features" },
        { key = "polymorph",      label = "Polymorph Casts" },
        { key = "questready",     label = "Quest Ready to Turn In" },
        { key = "questprog",      label = "Quest Slay / Collect" },
        { key = "skillup",        label = "Skill-Ups & Milestones" },
        { key = "sleepingbag",    label = "Sleeping Bag (20s)" },
        { key = "emotes",         label = "Social Emotes (/dance...)" },
        { key = "randobuff",      label = "Stranger Buffs & Heals (/yell)" },
        { key = "death",          label = "Upon Death (1,000+ lines)" },
        { key = "food",           label = "Well-Fed (+5% XP) Feast" },
    }
    local trigDefs = {}
    for _, td in ipairs(allTrigDefs) do
        if (not ns.IsTriggerEligibleForPlayer) or ns.IsTriggerEligibleForPlayer(td.key) then
            trigDefs[#trigDefs + 1] = td
        end
    end
    table.sort(trigDefs, function(a, b) return a.label:lower() < b.label:lower() end)

    local trigRows = math.ceil(#trigDefs / 2)
    for i, td in ipairs(trigDefs) do
        local col = (i <= trigRows) and 0 or 1
        local row = (i <= trigRows) and (i - 1) or (i - trigRows - 1)
        addCheckbox(td.label,
            function()
                local t = ns.EnsureDB().settings.triggers
                if td.key == "honorkillguild" then
                    return t[td.key] == true
                end
                return t[td.key] ~= false
            end,
            function(v)
                ns.EnsureDB().settings.triggers[td.key] = v
            end,
            leftX + col * 236, y - row * 24)
    end
    y = y - (trigRows * 24 + 10)

    -- Skill-up Cadence section
    local cadHeader = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    cadHeader:SetPoint("TOPLEFT", leftX, y)
    cadHeader:SetText("Skill-Up Quip Frequency (click to cycle)")
    y = y - 22

    local cadDefs = {
        { key = "gathering", label = "Herb / Mining / Fish / Lock / Ench" },
        { key = "skinning",  label = "Skinning" },
        { key = "combat",    label = "Weapons & Defense (291+: every 1)" },
        { key = "secondary", label = "Cooking & First Aid" },
        { key = "crafting",  label = "Batch Crafting Professions" },
    }
    for _, cd in ipairs(cadDefs) do
        local lbl = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lbl:SetPoint("TOPLEFT", leftX, y - 4)
        lbl:SetText(cd.label)

        local btn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
        btn:SetSize(176, 20)
        btn:SetPoint("TOPLEFT", leftX + 278, y)
        btn:SetScript("OnClick", function()
            local steps = ns.EnsureDB().settings.skillSteps
            steps[cd.key] = nextStep(steps[cd.key] or 20)
            if parent.Refresh then parent.Refresh() end
        end)
        refreshFns[#refreshFns + 1] = function()
            local steps = ns.EnsureDB().settings.skillSteps
            btn:SetText(stepLabel(steps[cd.key] ~= nil and steps[cd.key] or 20))
        end
        y = y - 24
    end
    y = y - 12

    -- Everyday action buttons row (neatly separated from destructive/reset actions below!)
    local testBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    testBtn:SetSize(140, 24)
    testBtn:SetPoint("TOPLEFT", leftX, y)
    testBtn:SetText("Test Quip")
    testBtn:SetScript("OnClick", function()
        local line = ns.GenerateArbitraryLine()
        showToast(line, "arbitrary")
    end)

    local statsBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    statsBtn:SetSize(110, 24)
    statsBtn:SetPoint("LEFT", testBtn, "RIGHT", 12, 0)
    statsBtn:SetText("View Stats")
    statsBtn:SetScript("OnClick", function()
        ns.PrintCareerSummary()
    end)

    local fbBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    fbBtn:SetSize(140, 24)
    fbBtn:SetPoint("LEFT", statsBtn, "RIGHT", 12, 0)
    fbBtn:SetText("Send Feedback")
    fbBtn:SetScript("OnClick", function()
        if ns.ToggleFeedbackPanel then
            ns.ToggleFeedbackPanel()
        end
    end)
    y = y - 32

    -- Separate bottom safety row (both buttons require native WoW confirmation popups!)
    local defaultsBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    defaultsBtn:SetSize(164, 24)
    defaultsBtn:SetPoint("TOPLEFT", leftX, y)
    defaultsBtn:SetText("Apply Default Settings")
    defaultsBtn:SetScript("OnClick", function()
        if ns.ConfirmResetSettingsToDefaults then
            ns.ConfirmResetSettingsToDefaults()
        end
    end)

    local resetBtn = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    resetBtn:SetSize(124, 24)
    resetBtn:SetPoint("LEFT", defaultsBtn, "RIGHT", 12, 0)
    resetBtn:SetText("Reset Stats")
    resetBtn:SetScript("OnClick", function()
        if ns.ConfirmResetCurrentCharStats then
            ns.ConfirmResetCurrentCharStats()
        end
    end)

    parent.Refresh = function()
        if parent.subtitle then
            parent.subtitle:SetText(string.format("%d unique quips loaded  |  Use /quip for a random quip anytime", ns.CountTotalLines()))
        end
        for i = 1, #refreshFns do
            refreshFns[i]()
        end
    end
    return math.abs(y) + 46
end

local function ensureOptionsFrame()
    if optionsFrame then return optionsFrame end

    local f = CreateFrame("Frame", "QuippyOptionsFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(500, 882)
    f:SetPoint("CENTER")
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("HIGH")
    if f.TitleText then
        f.TitleText:SetText("Quippy Options")
    end
    table.insert(UISpecialFrames, "QuippyOptionsFrame")

    local contentH = buildOptionsContents(f, true)
    if contentH and contentH > 600 then
        f:SetSize(500, contentH)
    end
    f:SetScript("OnShow", function(self)
        if self.Refresh then self.Refresh() end
    end)
    f:Hide()
    optionsFrame = f
    return f
end

local blizzOptionsPanel = nil
local attitudeFrame = nil
local feedbackFrame = nil
local shareFeedbackFrame = nil

local function ensureFeedbackFrame()
    if feedbackFrame then return feedbackFrame end

    local f = CreateFrame("Frame", "QuippyFeedbackFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(460, 208)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("DIALOG")
    if f.TitleText then
        f.TitleText:SetText("Quippy Feedback")
    end
    table.insert(UISpecialFrames, "QuippyFeedbackFrame")

    local prompt = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    prompt:SetPoint("TOPLEFT", 18, -34)
    prompt:SetWidth(424)
    prompt:SetJustifyH("LEFT")
    prompt:SetTextColor(0.84, 0.86, 0.90)
    prompt:SetText("Type a bug report, quip tweak, or idea (auto-attaches your last quip & character context). Click 'Share Online...' to send your notes to quippy.wildbrain.dev.")

    local boxBg = CreateFrame("Frame", nil, f, "BackdropTemplate")
    boxBg:SetPoint("TOPLEFT", 18, -74)
    boxBg:SetSize(424, 74)
    boxBg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    boxBg:SetBackdropColor(0.05, 0.05, 0.07, 0.95)
    boxBg:SetBackdropBorderColor(0.45, 0.40, 0.30, 0.9)

    local eb = CreateFrame("EditBox", "QuippyFeedbackEditBox", boxBg)
    eb:SetMultiLine(true)
    eb:SetFontObject("ChatFontNormal")
    eb:SetWidth(408)
    eb:SetPoint("TOPLEFT", 8, -8)
    eb:SetPoint("BOTTOMRIGHT", -8, 8)
    eb:SetAutoFocus(true)
    eb:SetMaxLetters(500)
    f.editBox = eb

    local shareBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    shareBtn:SetSize(148, 24)

    local function updateShareBtnLabel()
        local unshared = ns.GetFeedbackCounts and ns.GetFeedbackCounts() or 0
        if unshared > 0 then
            shareBtn:SetText(string.format("Share Online (%d)...", unshared))
        else
            shareBtn:SetText("Share Online...")
        end
    end

    local function submitNote(openShareAfter)
        local txt = (eb:GetText() or ""):gsub("^%s*(.-)%s*$", "%1")
        if txt ~= "" then
            local entry = ns.AddFeedbackNote(txt)
            if entry then
                eb:SetText("")
                ns.Print("Saved feedback |cff10b981#" .. entry.id .. "|r — click |cffffffffShare Online|r or type |cffffffff/quip share|r to send it to quippy.wildbrain.dev!")
            end
        elseif not openShareAfter then
            ns.Print("Please type a feedback note before saving.")
            return
        end
        updateShareBtnLabel()
        if openShareAfter then
            f:Hide()
            if ns.ToggleShareFeedbackPanel then
                ns.ToggleShareFeedbackPanel(true)
            end
        else
            f:Hide()
        end
    end

    eb:SetScript("OnEscapePressed", function() f:Hide() end)
    eb:SetScript("OnEnterPressed", function(self)
        if IsShiftKeyDown and IsShiftKeyDown() then
            self:Insert("\n")
        else
            submitNote(false)
        end
    end)

    local saveBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    saveBtn:SetSize(120, 24)
    saveBtn:SetPoint("BOTTOMLEFT", 18, 14)
    saveBtn:SetText("Save Note")
    saveBtn:SetScript("OnClick", function() submitNote(false) end)

    shareBtn:SetPoint("LEFT", saveBtn, "RIGHT", 10, 0)
    shareBtn:SetScript("OnClick", function() submitNote(true) end)

    local cancelBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    cancelBtn:SetSize(84, 24)
    cancelBtn:SetPoint("BOTTOMRIGHT", -18, 14)
    cancelBtn:SetText("Close")
    cancelBtn:SetScript("OnClick", function() f:Hide() end)

    f.Refresh = updateShareBtnLabel
    f:SetScript("OnShow", function()
        updateShareBtnLabel()
        eb:SetFocus()
    end)
    f:Hide()
    feedbackFrame = f
    return f
end

function ns.ToggleFeedbackPanel()
    local f = ensureFeedbackFrame()
    if f:IsShown() then
        f:Hide()
    else
        f:Show()
    end
end

local function makeReadOnlyCopyBox(parent, name, width, height)
    local bg = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    bg:SetSize(width, height)
    bg:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    bg:SetBackdropColor(0.05, 0.05, 0.08, 0.96)
    bg:SetBackdropBorderColor(0.55, 0.47, 0.30, 0.92)

    local eb = CreateFrame("EditBox", name, bg)
    eb:SetFontObject("ChatFontNormal")
    eb:SetAutoFocus(false)
    eb:SetMultiLine(false)
    eb:SetMaxLetters(0)
    eb:SetPoint("LEFT", 8, 0)
    eb:SetPoint("RIGHT", -8, 0)
    eb:SetHeight(height - 8)

    eb.lockedText = ""
    eb.SetLockedText = function(self, text)
        self.lockedText = text or ""
        self:SetText(self.lockedText)
        self:SetCursorPosition(0)
    end
    eb:SetScript("OnTextChanged", function(self, userInput)
        if userInput and self:GetText() ~= self.lockedText then
            self:SetText(self.lockedText)
            self:HighlightText()
        end
    end)
    eb:SetScript("OnEditFocusGained", function(self)
        self:HighlightText()
    end)
    eb:SetScript("OnMouseUp", function(self)
        self:HighlightText()
    end)
    eb:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
        parent:Hide()
    end)
    return bg, eb
end

local function ensureShareFeedbackFrame()
    if shareFeedbackFrame then return shareFeedbackFrame end

    local f = CreateFrame("Frame", "QuippyShareFeedbackFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(490, 294)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 30)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("DIALOG")
    if f.TitleText then
        f.TitleText:SetText("Quippy — Share Feedback Online")
    end
    table.insert(UISpecialFrames, "QuippyShareFeedbackFrame")

    local intro = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    intro:SetPoint("TOPLEFT", 18, -34)
    intro:SetWidth(454)
    intro:SetJustifyH("LEFT")
    intro:SetTextColor(0.86, 0.88, 0.92)
    intro:SetText("1. Open the website below in your browser.\n2. Click the Feedback Code box, press Ctrl+C, and paste it on the page.\n3. After submitting, click 'I Submitted This' so those notes aren't re-sent.")

    local urlLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    urlLabel:SetPoint("TOPLEFT", 18, -82)
    urlLabel:SetText("Step 1 — Website URL (Ctrl+C to copy):")

    local urlBg, urlBox = makeReadOnlyCopyBox(f, "QuippyShareFeedbackURLBox", 454, 28)
    urlBg:SetPoint("TOPLEFT", 18, -98)
    urlBox:SetLockedText(ns.FEEDBACK_URL or "https://quippy.wildbrain.dev/#feedback")

    local codeLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    codeLabel:SetPoint("TOPLEFT", 18, -134)
    codeLabel:SetText("Step 2 — Feedback Code (click box & press Ctrl+C):")

    local codeBg, codeBox = makeReadOnlyCopyBox(f, "QuippyShareFeedbackCodeBox", 454, 30)
    codeBg:SetPoint("TOPLEFT", 18, -150)

    local statusText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusText:SetPoint("TOPLEFT", 18, -186)
    statusText:SetWidth(454)
    statusText:SetJustifyH("LEFT")

    local charChk = CreateFrame("CheckButton", "QuippyShareIncludeCharCheck", f, "UICheckButtonTemplate")
    charChk:SetSize(22, 22)
    charChk:SetPoint("TOPLEFT", 16, -206)
    charChk:SetChecked(false)
    local charLbl = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    charLbl:SetPoint("LEFT", charChk, "RIGHT", 4, 0)
    charLbl:SetText("Include character & realm name (optional)")

    local oldChk = CreateFrame("CheckButton", "QuippyShareIncludeOldCheck", f, "UICheckButtonTemplate")
    oldChk:SetSize(22, 22)
    oldChk:SetPoint("TOPLEFT", 16, -228)
    oldChk:SetChecked(false)
    local oldLbl = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    oldLbl:SetPoint("LEFT", oldChk, "RIGHT", 4, 0)
    oldLbl:SetText("Include previously submitted notes")

    local markBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    markBtn:SetSize(144, 24)
    markBtn:SetPoint("BOTTOMLEFT", 18, 14)
    markBtn:SetText("I Submitted This")

    local addBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    addBtn:SetSize(112, 24)
    addBtn:SetPoint("LEFT", markBtn, "RIGHT", 10, 0)
    addBtn:SetText("Add Note...")

    local closeBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    closeBtn:SetSize(84, 24)
    closeBtn:SetPoint("BOTTOMRIGHT", -18, 14)
    closeBtn:SetText("Close")
    closeBtn:SetScript("OnClick", function() f:Hide() end)

    f.exportedIds = {}

    local function refreshPayload(focusCode)
        local includeChar = charChk:GetChecked() and true or false
        local includeOld = oldChk:GetChecked() and true or false
        local encoded, count, ids = ns.BuildFeedbackExportString(includeChar, includeOld)
        local unshared, total = ns.GetFeedbackCounts()
        f.exportedIds = ids or {}

        if count > 0 then
            codeBox:SetLockedText(encoded)
            statusText:SetTextColor(0.35, 0.88, 0.62)
            statusText:SetText(string.format("Packed %d feedback note(s) (%d chars) — ready to paste at quippy.wildbrain.dev!", count, #encoded))
            if unshared > 0 then
                markBtn:Enable()
            else
                markBtn:Disable()
            end
            if focusCode then
                codeBox:SetFocus()
                codeBox:HighlightText()
            end
        else
            codeBox:SetLockedText("")
            statusText:SetTextColor(0.95, 0.78, 0.35)
            if total > 0 then
                statusText:SetText(string.format("All %d saved note(s) are already marked submitted. Check the box below to re-export.", total))
            else
                statusText:SetText("No saved feedback notes yet — click 'Add Note...' or type /quip feedback <note> first!")
            end
            markBtn:Disable()
        end
    end

    charChk:SetScript("OnClick", function() refreshPayload(true) end)
    oldChk:SetScript("OnClick", function() refreshPayload(true) end)

    markBtn:SetScript("OnClick", function()
        local marked = ns.MarkFeedbackSubmitted(f.exportedIds)
        if marked > 0 then
            ns.Print(string.format("Marked |cff10b981%d|r feedback note(s) as submitted. Thank you for helping improve Quippy!", marked))
        end
        refreshPayload(false)
        if feedbackFrame and feedbackFrame.Refresh then
            feedbackFrame.Refresh()
        end
    end)

    addBtn:SetScript("OnClick", function()
        f:Hide()
        if ns.ToggleFeedbackPanel then
            ns.ToggleFeedbackPanel()
        end
    end)

    f.Refresh = refreshPayload
    f:SetScript("OnShow", function()
        refreshPayload(true)
    end)
    f:Hide()
    shareFeedbackFrame = f
    return f
end

function ns.ToggleShareFeedbackPanel(forceShow)
    local f = ensureShareFeedbackFrame()
    if f:IsShown() and not forceShow then
        f:Hide()
    else
        f:Show()
    end
end

function ns.RefreshOptionsPanels()
    if optionsFrame and optionsFrame.Refresh then
        optionsFrame.Refresh()
    end
    if blizzOptionsPanel and blizzOptionsPanel.Refresh then
        blizzOptionsPanel.Refresh()
    end
    if attitudeFrame and attitudeFrame.Refresh then
        attitudeFrame.Refresh()
    end
    if QuippyCustomQuipsFrame and QuippyCustomQuipsFrame.Refresh and QuippyCustomQuipsFrame:IsShown() then
        QuippyCustomQuipsFrame.Refresh()
    end
end

-- Dedicated per-character Attitude selection pane (Auto (Race) + All 9 Playable Races + Neutral)
local function ensureAttitudeFrame()
    if attitudeFrame then return attitudeFrame end

    local f = CreateFrame("Frame", "QuippyAttitudeFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(560, 504)
    f:SetPoint("CENTER", UIParent, "CENTER", 40, 20)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("DIALOG")
    if f.TitleText then
        f.TitleText:SetText("Quippy Attitude — Voice & Phrasing")
    end
    table.insert(UISpecialFrames, "QuippyAttitudeFrame")

    local leftX = 18
    local y = -36

    local heading = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    heading:SetPoint("TOPLEFT", leftX, y)
    heading:SetText("Character Attitude (All 9 Races)")
    y = y - 19

    local charSub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    charSub:SetPoint("TOPLEFT", leftX, y)
    charSub:SetWidth(524)
    charSub:SetJustifyH("LEFT")
    charSub:SetTextColor(0.78, 0.82, 0.88)
    y = y - 16

    local hintSub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hintSub:SetPoint("TOPLEFT", leftX, y)
    hintSub:SetWidth(524)
    hintSub:SetJustifyH("LEFT")
    hintSub:SetTextColor(0.95, 0.82, 0.48)
    hintSub:SetText("Race shapes WHAT you talk about; Attitude shapes HOW you phrase it. Hover any voice for a sample!")
    y = y - 22

    local cards = {}

    local function createAttitudeCard(key, w, h, xPos, yPos, isFull)
        local meta = ns.ATTITUDE_META[key]
        local card = CreateFrame("Button", nil, f, "BackdropTemplate")
        card:SetSize(w, h)
        card:SetPoint("TOPLEFT", xPos, yPos)
        card:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true, tileSize = 16, edgeSize = 12,
            insets = { left = 3, right = 3, top = 3, bottom = 3 },
        })

        local nameTxt = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        nameTxt:SetPoint("TOPLEFT", 11, -8)
        card.nameTxt = nameTxt

        local badgeTxt = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        badgeTxt:SetPoint("TOPRIGHT", -10, -9)
        card.badgeTxt = badgeTxt

        local descTxt = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        descTxt:SetPoint("TOPLEFT", 11, -25)
        descTxt:SetWidth(w - 22)
        descTxt:SetJustifyH("LEFT")
        descTxt:SetTextColor(0.84, 0.86, 0.90)
        descTxt:SetText(isFull and meta.desc or (meta.shortDesc or meta.desc))
        card.descTxt = descTxt

        card:SetScript("OnClick", function()
            ns.SetCharAttitude(key)
            ns.RefreshOptionsPanels()
            ns.Print("Attitude for this character set to: |cffffffff" .. ns.GetAttitudeDisplayLabel() .. "|r")
        end)
        card:SetScript("OnEnter", function(self)
            if ns.GetCharAttitude() ~= key then
                self:SetBackdropColor(0.15, 0.14, 0.19, 0.96)
            end
            if GameTooltip then
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:ClearLines()
                GameTooltip:AddLine(meta.label .. " Attitude", 1.0, 0.82, 0.25)
                GameTooltip:AddLine(meta.desc, 0.92, 0.94, 0.96, true)
                if meta.example and meta.example ~= "" then
                    GameTooltip:AddLine(" ")
                    GameTooltip:AddLine("Sample:", 0.72, 0.78, 0.86)
                    GameTooltip:AddLine(meta.example, 0.98, 0.86, 0.52, true)
                end
                GameTooltip:Show()
            end
        end)
        card:SetScript("OnLeave", function(self)
            if ns.GetCharAttitude() ~= key then
                self:SetBackdropColor(0.08, 0.08, 0.11, 0.90)
            end
            if GameTooltip then GameTooltip:Hide() end
        end)

        cards[key] = card
    end

    -- Top full-width card: Auto (Race)
    createAttitudeCard("AUTO", 524, 54, leftX, y, true)
    y = y - 62

    -- 2-column x 5-row grid for all 9 playable races + Neutral
    local gridIdx = 0
    for _, key in ipairs(ns.ATTITUDE_ORDER) do
        if key ~= "AUTO" then
            local col = gridIdx % 2
            local row = math.floor(gridIdx / 2)
            local xPos = leftX + col * 268
            local yPos = y - row * 60
            createAttitudeCard(key, 256, 54, xPos, yPos, false)
            gridIdx = gridIdx + 1
        end
    end

    local previewBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    previewBtn:SetSize(160, 24)
    previewBtn:SetPoint("BOTTOMLEFT", leftX, 14)
    previewBtn:SetText("Preview Attitude Quip")
    previewBtn:SetScript("OnClick", function()
        local line, mode = ns.GenerateAttitudePreview()
        showToast(line, mode or "campfire")
    end)

    local previewSkillBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    previewSkillBtn:SetSize(150, 24)
    previewSkillBtn:SetPoint("LEFT", previewBtn, "RIGHT", 8, 0)
    previewSkillBtn:SetText("Preview Skill-Up")
    previewSkillBtn:SetScript("OnClick", function()
        local sName, sRank = ns.PickAssortedSkill(false)
        local line = ns.GenerateSkillUpLine(sName, sRank)
        showToast(line, "skillup")
    end)

    local closeBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    closeBtn:SetSize(84, 24)
    closeBtn:SetPoint("BOTTOMRIGHT", -18, 14)
    closeBtn:SetText("Done")
    closeBtn:SetScript("OnClick", function() f:Hide() end)

    f.Refresh = function()
        local pName = ns.SafeStr(UnitName("player"), "Adventurer")
        local rLoc, rFile = UnitRace("player")
        rLoc = ns.SafeStr(rLoc, "Unknown")
        rFile = ns.SafeStr(rFile, "")
        local autoTarget = ns.GetAutoAttitudeForRace(rFile, rLoc)
        local autoLbl = (ns.ATTITUDE_META[autoTarget] and ns.ATTITUDE_META[autoTarget].label) or "Neutral"
        charSub:SetText(string.format("Saved per character for %s (%s)  |  Active: %s", pName, rLoc, ns.GetAttitudeDisplayLabel()))

        local cur = ns.GetCharAttitude()
        for _, key in ipairs(ns.ATTITUDE_ORDER) do
            local card = cards[key]
            local meta = ns.ATTITUDE_META[key]
            if card and meta then
                local selected = (cur == key)
                local title = meta.label
                if key == "AUTO" then
                    title = "Auto (Race)  —  currently " .. autoLbl
                end
                card.nameTxt:SetText(title)
                if selected then
                    card:SetBackdropColor(0.20, 0.15, 0.06, 0.96)
                    card:SetBackdropBorderColor(0.95, 0.72, 0.22, 1)
                    card.nameTxt:SetTextColor(1.0, 0.85, 0.35)
                    card.badgeTxt:SetText("|cff10b981ACTIVE|r")
                else
                    card:SetBackdropColor(0.08, 0.08, 0.11, 0.90)
                    card:SetBackdropBorderColor(0.32, 0.34, 0.40, 0.85)
                    card.nameTxt:SetTextColor(0.90, 0.90, 0.92)
                    card.badgeTxt:SetText("")
                end
            end
        end
    end

    f:SetScript("OnShow", function(self)
        if self.Refresh then self.Refresh() end
    end)
    f:Hide()
    attitudeFrame = f
    return f
end

function ns.ToggleAttitudePanel()
    local f = ensureAttitudeFrame()
    if f:IsShown() then
        f:Hide()
    else
        f:Show()
    end
end

function ns.ToggleOptionsPanel()
    local f = ensureOptionsFrame()
    if f:IsShown() then
        f:Hide()
    else
        f:Show()
    end
end

-- Register native Blizzard Options -> AddOns -> Quippy panel (scrollable so nothing clips!)
local function registerBlizzardOptions()
    if not Settings or not Settings.RegisterCanvasLayoutCategory then return end
    local panel = CreateFrame("Frame", "QuippyBlizzOptionsPanel")
    local scroll = CreateFrame("ScrollFrame", "QuippyBlizzOptionsScroll", panel, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 4, -4)
    scroll:SetPoint("BOTTOMRIGHT", -26, 4)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(500, 848)
    scroll:SetScrollChild(content)
    buildOptionsContents(content, false)
    panel.Refresh = function()
        if content.Refresh then content.Refresh() end
    end
    panel:SetScript("OnShow", function(self)
        if self.Refresh then self.Refresh() end
    end)
    local category = Settings.RegisterCanvasLayoutCategory(panel, "Quippy")
    Settings.RegisterAddOnCategory(category)
    ns.SettingsCategoryID = category:GetID()
    blizzOptionsPanel = panel
end

-- =========================================================================
-- PEER-TO-PEER VERSION CHECKER (Questie-style hidden addon comm: QUIPPY_VER)
-- Silently compares versions with guildmates & group members and reminds
-- players to grab the newest version from CurseForge when a newer release exists!
-- =========================================================================

local VER_PREFIX = "QUIPPY_VER"
local notifiedOutdatedThisSession = false
local lastVerBroadcastAt = {}
local lastVerWhisperReplyAt = {}

local function getInstalledVersion()
    local v
    if C_AddOns and C_AddOns.GetAddOnMetadata then
        local ok, res = pcall(C_AddOns.GetAddOnMetadata, "Quippy", "Version")
        if ok and not ns.IsSecret(res) and type(res) == "string" and res ~= "" then v = res end
    elseif GetAddOnMetadata then
        local ok, res = pcall(GetAddOnMetadata, "Quippy", "Version")
        if ok and not ns.IsSecret(res) and type(res) == "string" and res ~= "" then v = res end
    end
    return v or "1.8.2"
end

local function parseSemVer(str)
    if type(str) ~= "string" then return 0, 0, 0 end
    local maj, min, pat = str:match("(%d+)%.(%d+)%.(%d+)")
    if not maj then
        maj, min = str:match("(%d+)%.(%d+)")
        pat = 0
    end
    return tonumber(maj) or 0, tonumber(min) or 0, tonumber(pat) or 0
end

local function isVersionNewer(candidate, current)
    local c1, c2, c3 = parseSemVer(candidate)
    local u1, u2, u3 = parseSemVer(current)
    if c1 ~= u1 then return c1 > u1 end
    if c2 ~= u2 then return c2 > u2 end
    return c3 > u3
end

local function notifyNewerVersionAvailable(newVer)
    if notifiedOutdatedThisSession then return end
    notifiedOutdatedThisSession = true
    ns.Print(string.format(
        "|cff38bdf8A newer version of Quippy (|cffffffffv%s|cff38bdf8) is available!|r Grab the latest version from |cffffffffCurseForge|r when you get a chance.",
        tostring(newVer)
    ))
end

local function sendVersionPing(channel, target)
    if InCombatLockdown() then return end
    local sendFn = (C_ChatInfo and C_ChatInfo.SendAddonMessage) or SendAddonMessage
    if type(sendFn) ~= "function" then return end
    local now = time()
    local throttleKey = target and ("W:" .. target) or channel
    local minGap = target and 300 or 180
    if lastVerBroadcastAt[throttleKey] and (now - lastVerBroadcastAt[throttleKey]) < minGap then
        return
    end
    lastVerBroadcastAt[throttleKey] = now
    local payload = "V:" .. getInstalledVersion()
    pcall(sendFn, VER_PREFIX, payload, channel, target)
end

local function broadcastVersionToPeers()
    if IsInGuild and IsInGuild() then
        sendVersionPing("GUILD")
    end
    if IsInGroup and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
        sendVersionPing("INSTANCE_CHAT")
    elseif IsInRaid and IsInRaid() then
        sendVersionPing("RAID")
    elseif ns.IsInStandardParty and ns.IsInStandardParty() then
        sendVersionPing("PARTY")
    end
end

ns.RegisterEvent("CHAT_MSG_ADDON", function(_, prefix, msg, _, sender)
    if ns.IsSecret(prefix) or prefix ~= VER_PREFIX then return end
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local peerVer = msg:match("^V:(%d+%.%d+%.?%d*)$")
    if not peerVer then return end

    local myName = ns.SafeStr(UnitName and UnitName("player"), ""):gsub("%-.*$", "")
    local senderClean = (not ns.IsSecret(sender) and type(sender) == "string") and sender:gsub("%-.*$", "") or ""
    if myName ~= "" and senderClean == myName then return end

    local myVer = getInstalledVersion()
    if isVersionNewer(peerVer, myVer) then
        local db = ns.EnsureDB()
        if not db.latestKnownVersion or isVersionNewer(peerVer, db.latestKnownVersion) then
            db.latestKnownVersion = peerVer
        end
        notifyNewerVersionAvailable(db.latestKnownVersion)
    elseif isVersionNewer(myVer, peerVer) and sender and not ns.IsSecret(sender) and type(sender) == "string" and sender ~= "" then
        local now = time()
        if not lastVerWhisperReplyAt[sender] or (now - lastVerWhisperReplyAt[sender]) >= 300 then
            lastVerWhisperReplyAt[sender] = now
            sendVersionPing("WHISPER", sender)
        end
    end
end)

local wasInPartyMode = nil
local lastPartyJoinAnnounceAt = 0

-- True only when in a non-raid party with at least ONE other player actually in the group
-- (never fires for a solo 1-person pending invite before anyone accepts).
function ns.IsInStandardParty()
    if not (IsInGroup and IsInGroup()) then return false end
    if IsInRaid and IsInRaid() then return false end
    if GetNumSubgroupMembers then
        local others = GetNumSubgroupMembers()
        if not ns.IsSecret(others) and type(others) == "number" and others >= 1 then
            return true
        end
    end
    if GetNumGroupMembers then
        local total = GetNumGroupMembers()
        if not ns.IsSecret(total) and type(total) == "number" and total >= 2 then
            return true
        end
    end
    if UnitExists then
        local exists = UnitExists("party1")
        if not ns.IsSecret(exists) and exists then
            return true
        end
    end
    return false
end

ns.RegisterEvent("GROUP_ROSTER_UPDATE", function()
    local inParty = ns.IsInStandardParty()
    if wasInPartyMode == false and inParty then
        local db = ns.EnsureDB()
        local ch = (db.settings and db.settings.channel) or "SAY"
        if db.settings and db.settings.enabled and db.settings.autoSpeakInParty == true and ch ~= "SELF" and SendChat then
            local now = time()
            if (now - lastPartyJoinAnnounceAt) >= 15 then
                lastPartyJoinAnnounceAt = now
                C_Timer.After(1.2, function()
                    if not ns.IsInStandardParty() then return end
                    local curDb = ns.EnsureDB()
                    if not (curDb.settings and curDb.settings.enabled and curDb.settings.autoSpeakInParty == true) then return end
                    pcall(SendChat, "[Quippy AddOn: Party-mode role-playing engaged]", "PARTY")
                end)
            end
        end
    end
    wasInPartyMode = inParty
    if toastFrame and toastFrame:IsShown() and pendingLine and not InCombatLockdown() then
        updateToastButtons(toastFrame, pendingLine)
    end

    if not inParty and not (IsInRaid and IsInRaid()) then return end
    C_Timer.After(3.0, broadcastVersionToPeers)
end)

-- =========================================================================
-- CAMPFIRE & CAMP FEATURE PLACEMENT DETECTOR (100% taint-free, zero CLEU!)
--   Detects placing Basic/Journeyman/Expert Campfire + all 12 WoW Forever
--   profession camp features (Tier 1, Tier 2 & Tier 3 upgrades).
--   Guards against false triggers when batch-crafting kits at a profession UI!
-- =========================================================================
;(function()
    local C = {
        lastCraftAt = 0,
        lastFiredByKey = {},
        -- Known WoW Forever crafting recipe spellIDs (crafting the kit, NOT placing it!)
        craftRecipeIDs = {
            [1229737] = true, -- craft Basic Campfire Kit
            [1229432] = true, -- craft Camp Tent
            [1229517] = true, -- craft Camp Chair
            [1230117] = true, -- craft First Aid Kit
            [1229705] = true, -- craft Incense Candle
            [1230161] = true, -- craft Lodestone
            [1230564] = true, -- craft Mana Well
            [1230171] = true, -- craft Sharpening Wheel
        },
    }

    local function classifyCampPlacement(spellName, spellID)
        if spellID == 818 then
            return "CAMPFIRE", "Basic Campfire"
        end
        if type(spellName) ~= "string" or spellName == "" then return nil, nil end
        local low = spellName:lower()

        -- Clean display name (strip leading "Place " / "Build " / "Set Up " / "Deploy " / "Light ")
        local cleanName = spellName
            :gsub("^[Pp]lace%s+", "")
            :gsub("^[Bb]uild%s+", "")
            :gsub("^[Ss]et%s+[Uu]p%s+", "")
            :gsub("^[Dd]eploy%s+", "")
            :gsub("^[Ll]ight%s+", "")
            :gsub("%s+[Kk]it$", "")

        -- 1. Campfire itself (Basic / Journeyman / Expert / Cooking Fire)
        if low:find("campfire", 1, true) or low:find("cooking fire", 1, true) then
            return "CAMPFIRE", cleanName ~= "" and cleanName or "Campfire"
        end
        -- 2. Leatherworking: Camp Tent / Tanning Rack / Sewing Machine
        if low:find("camp tent", 1, true) or low:find("tanning rack", 1, true) or low:find("sewing machine", 1, true) then
            return "CAMP_TENT", cleanName
        end
        -- 3. Skinning: Camp Chair / Field Guide / Trapper's Workbench
        if low:find("camp chair", 1, true) or low:find("trapper's workbench", 1, true) or low:find("trappers workbench", 1, true) or low:find("field guide", 1, true) then
            return "CAMP_CHAIR", cleanName
        end
        -- 4. Blacksmithing: Sharpening Wheel / Camp Anvil / Portable Anvil
        if low:find("sharpening wheel", 1, true) or low:find("camp anvil", 1, true) or low:find("portable anvil", 1, true) or low == "anvil" or low == "place anvil" then
            return "SHARPENING_WHEEL", cleanName
        end
        -- 5. Mining: Lodestone / Rock Garden / Molten Foundry
        if low:find("lodestone", 1, true) or low:find("rock garden", 1, true) or low:find("molten foundry", 1, true) then
            return "LODESTONE", cleanName
        end
        -- 6. Herbalism: Incense Candle / Greenhouse / Seed Hybridizer
        if low:find("incense candle", 1, true) or low:find("greenhouse", 1, true) or low:find("seed hybridizer", 1, true) then
            return "INCENSE_CANDLE", cleanName
        end
        -- 7. Alchemy: Mana Well / Fermenter / Alchemy Lab
        if low:find("mana well", 1, true) or low:find("fermenter", 1, true) or low:find("alchemy lab", 1, true) then
            return "MANA_WELL", cleanName
        end
        -- 8. First Aid: First Aid Kit / Toxin Study / Toxicology Paper / Plague Doctor's Laboratory
        if low:find("first aid kit", 1, true) or low:find("toxin study", 1, true) or low:find("toxicology", 1, true) or low:find("plague doctor", 1, true) then
            return "FIRST_AID_KIT", cleanName
        end
        -- 9. Fishing: Fish Bowl / Fishing Bowl / Fishing Rack / Fishing Hut
        if low:find("fish bowl", 1, true) or low:find("fishing bowl", 1, true) or low:find("fishing rack", 1, true) or low:find("fishing hut", 1, true) then
            return "FISH_BOWL", cleanName
        end
        -- 10. Enchanting: Enchanted Lute / Arcane Salvager / Arcane Forge
        if low:find("enchanted lute", 1, true) or low:find("arcane salvager", 1, true) or low:find("arcane forge", 1, true) then
            return "ENCHANTED_LUTE", cleanName
        end
        -- 11. Tailoring: Faction Banner / Horde Banner / Alliance Banner / Spinning Wheel / Camp Loom
        if low:find("faction banner", 1, true) or low:find("horde banner", 1, true) or low:find("alliance banner", 1, true)
            or low:find("spinning wheel", 1, true) or low:find("camp loom", 1, true) or low == "loom" or low == "place loom" then
            return "FACTION_BANNER", cleanName
        end
        -- 12. Engineering: Reagent Bot / Repair Bot / Anarchist's Workbench
        if low:find("reagent bot", 1, true) or low:find("repair bot", 1, true) or low:find("anarchist's workbench", 1, true) or low:find("anarchists workbench", 1, true) then
            return "REAGENT_BOT", cleanName
        end
        -- 13. Cooking: Cookie's Feast / Camp Feast
        if low:find("cookie's feast", 1, true) or low:find("cookies feast", 1, true) or low:find("camp feast", 1, true) then
            return "COOKIES_FEAST", cleanName
        end
        return nil, nil
    end

    ns.RegisterEvent("CHAT_MSG_LOOT", function(_, msg)
        if ns.IsSecret(msg) or type(msg) ~= "string" then return end
        local low = msg:lower()
        if low:find("you create:", 1, true) or low:find("you receive item:", 1, true) then
            C.lastCraftAt = GetTime and GetTime() or time()
        end
    end)

    ns.RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
        if not ns.isReadyForLiveEvents then return end
        if ns.IsSecret(unit) or unit ~= "player" then return end
        local id = ns.SafeNum(spellID, 0)
        if id > 0 and C.craftRecipeIDs[id] then return end

        local sName = ""
        if id > 0 then
            if C_Spell and C_Spell.GetSpellName then
                sName = ns.SafeStr(C_Spell.GetSpellName(id), "")
            elseif GetSpellInfo then
                sName = ns.SafeStr(GetSpellInfo(id), "")
            end
        end
        local fKey, fName = classifyCampPlacement(sName, id)
        if not fKey then return end
        if not isTriggerEnabled("campplace") then return end

        local castAt = GetTime and GetTime() or time()
        local capKey, capName = fKey, fName
        C_Timer.After(0.28, function()
            -- Abort if a crafting loot line ("You create:") arrived for this cast!
            if (C.lastCraftAt >= (castAt - 0.15)) and (C.lastCraftAt <= (castAt + 0.55)) then
                return
            end
            if not isTriggerEnabled("campplace") then return end
            if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end

            local now = time()
            if C.lastFiredByKey[capKey] and (now - C.lastFiredByKey[capKey]) < 8 then
                return
            end
            C.lastFiredByKey[capKey] = now
            lastAutoQuipAt = now

            local line = ns.GenerateCampPlaceLine(capKey, capName)
            local reason = (capKey == "CAMPFIRE")
                and ("Placed " .. (capName or "Campfire"))
                or ("Placed camp feature: " .. (capName or "Camp Feature"))
            ns.SpeakLine(line, false, "campplace", reason)
        end)
    end)
end)()

-- =========================================================================
-- GHOST RUN (60s MOVEMENT IN RELEASED GHOST FORM) DETECTOR
--   Counts active movement time ONLY while UnitIsGhost("player") is true.
--   Fires once per death after 60s of ghost movement, respecting global
--   cooldown & Attitude (waits while still running as a ghost if blocked by
--   cooldown; resets cleanly on resurrection or leaving ghost form!).
-- =========================================================================
;(function()
    local G = {
        ticker = nil,
        movedSec = 0,
        lastTickAt = nil,
        firedThisDeath = false,
    }

    local function resetGhostState()
        if G.ticker then
            G.ticker:Cancel()
            G.ticker = nil
        end
        G.movedSec = 0
        G.lastTickAt = nil
        G.firedThisDeath = false
    end

    local function isReleasedGhost()
        return (UnitIsGhost and UnitIsGhost("player")) and true or false
    end

    local function tickGhostRun()
        if not isReleasedGhost() then
            resetGhostState()
            return
        end
        local nowGt = GetTime and GetTime() or time()
        local dt = G.lastTickAt and (nowGt - G.lastTickAt) or 1.0
        if dt < 0 then dt = 0 elseif dt > 2.5 then dt = 2.5 end
        G.lastTickAt = nowGt

        local spd = (GetUnitSpeed and GetUnitSpeed("player")) or 0
        if ns.IsSecret(spd) or type(spd) ~= "number" then spd = 0 end
        if spd > 0 then
            G.movedSec = G.movedSec + dt
        end

        if G.firedThisDeath then return end
        if G.movedSec < 60 then return end
        if spd <= 0 then return end -- wait while actively running as a ghost
        if not isTriggerEnabled("ghostrun") then return end
        if InCombatLockdown() then return end

        -- Respect global quip cooldown; if blocked at 60s, wait until eligible while still running as a ghost!
        if not tryConsumeGlobalCooldown() then return end

        G.firedThisDeath = true
        local line = ns.GenerateGhostRunLine()
        ns.SpeakLine(line, false, "ghostrun", "60s ghost corpse run")
    end

    local function syncGhostWatcher()
        if isReleasedGhost() then
            if not G.ticker then
                G.lastTickAt = GetTime and GetTime() or time()
                G.ticker = C_Timer.NewTicker(1.0, tickGhostRun)
            end
        else
            resetGhostState()
        end
    end

    ns.RegisterEvent("PLAYER_DEAD", function()
        -- Fresh death: reset movement counter and check once player releases spirit
        resetGhostState()
    end)
    ns.RegisterEvent("PLAYER_ALIVE", syncGhostWatcher)
    ns.RegisterEvent("PLAYER_UNGHOST", resetGhostState)
    ns.RegisterEvent("PLAYER_ENTERING_WORLD", syncGhostWatcher)
    ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", syncGhostWatcher)
end)()

-- Startup status + peer version check registration
ns.RegisterEvent("PLAYER_LOGIN", function()
    local regFn = (C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix) or RegisterAddonMessagePrefix
    if type(regFn) == "function" then
        pcall(regFn, VER_PREFIX)
    end

    wasInPartyMode = ns.IsInStandardParty()
    wasAtCampfire, wasWellFed, wasEating, wasDrinking, _, _, wasInSleepingBag = scanPlayerAuras()
    wasResting = IsResting and (IsResting() and true or false) or false
    snapshotPrevHome()
    pcall(registerBlizzardOptions)

    local myVer = getInstalledVersion()
    local db = ns.EnsureDB()
    if db.latestKnownVersion and not isVersionNewer(db.latestKnownVersion, myVer) then
        db.latestKnownVersion = nil
    end

    C_Timer.After(2.0, function()
        ns.isReadyForLiveEvents = true
        ns.Print(string.format("Loaded |cffffffffv%s|r with |cffffffff%d|r quips! Type |cffffffff/quip|r for a context-aware quip or |cffffffff/quippy|r for options.", myVer, ns.CountTotalLines()))
        if db.latestKnownVersion and isVersionNewer(db.latestKnownVersion, myVer) then
            notifyNewerVersionAvailable(db.latestKnownVersion)
        end
    end)

    C_Timer.After(5.0, broadcastVersionToPeers)
end)
