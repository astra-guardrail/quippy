local _, ns = ...

function ns.NewCareerRecord()
    return {
        kills = 0,
        mobKills = {},            -- mobName -> count
        deaths = 0,
        killsSinceDeath = 0,
        bestDeathlessStreak = 0,
        resurrections = 0,
        questsCompleted = 0,
        xpGained = 0,

        -- Combat & Spells
        spellsCast = 0,
        spellCounts = {},         -- spellName -> count
        totalDamage = 0,
        totalHealing = 0,
        biggestHit = 0,
        biggestHitSpell = "",
        crits = 0,
        duelsWon = 0,
        duelsLost = 0,
        honorableKills = 0,
        lastHKTarget = "",

        -- Race / Class Signature Acts
        cannibalizes = 0,
        polymorphs = 0,
        feigns = 0,
        vanishes = 0,
        blinks = 0,
        charges = 0,
        shadowmelds = 0,
        warStomps = 0,
        totemsDropped = 0,
        demonsSummoned = 0,
        shapeshifts = 0,
        healsCast = 0,
        resurrectsCast = 0,
        stealths = 0,
        bubbles = 0,
        partyHealsReceived = 0,
        randoBuffsReceived = 0,

        -- Campfire, Food & Consumables
        campfiresLit = 0,
        campfiresRested = 0,
        mealsEaten = 0,
        wellFedCount = 0,
        drinksDrunk = 0,
        potionsDrunk = 0,
        bandagesUsed = 0,
        lastFoodName = "",
        lastDrinkName = "",
        lastConsumedItem = "",
        lastConsumedAt = 0,

        -- Professions & Gathering
        fishCaught = 0,
        herbsGathered = 0,
        lastHerbPicked = "",
        lastHerbPickedAt = 0,
        oresMined = 0,
        beastsSkinned = 0,
        itemsCrafted = 0,
        lastCrafted = "",
        skillUps = 0,
        lastSkillName = "",
        lastSkillRank = 0,
        skills = {},

        -- Loot, Economy & Exploration
        itemsLooted = 0,
        grayLooted = 0,
        greenLooted = 0,
        blueLooted = 0,
        epicLooted = 0,
        goldEarnedCopper = 0,
        goldSpentCopper = 0,
        hearthstones = 0,
        jumps = 0,
        emotes = 0,
        zonesVisited = {},        -- zoneName -> visitCount
        playedHours = 0,
        firstSeenAt = time(),
    }
end

local function inc(stats, field, amount)
    stats[field] = (stats[field] or 0) + (amount or 1)
end

-- Internal/non-spell dummy casts excluded from spellCounts / topSpell
local IGNORED_SPELLS = {
    ["LOGINEFFECT"] = true,
    ["Opening - No Text"] = true,
    ["Opening"] = true,
    ["Unlocking"] = true,
    ["Food"] = true,
    ["Drink"] = true,
    ["Nutritious Food"] = true,
    ["Refreshment"] = true,
    ["Food & Drink"] = true,
    ["Restore Mana"] = true,
    ["Gadgetzan"] = true,
    ["Booty Bay"] = true,
    ["Ratchet"] = true,
    ["Everlook"] = true,
    ["Armor"] = true,
    ["Spirit"] = true,
    ["Strength"] = true,
    ["Stamina"] = true,
    ["Intellect"] = true,
    ["Agility"] = true,
}

-- Helper to find the key with the highest count in a map
local function topEntry(map, ignoreSet)
    local bestK, bestV = "", 0
    if not map then return bestK, bestV end
    for k, v in pairs(map) do
        if type(v) == "number" and v > bestV and (not ignoreSet or not ignoreSet[k]) then
            bestK, bestV = k, v
        end
    end
    return bestK, bestV
end

local function mapSize(map)
    local n = 0
    if not map then return 0 end
    for _ in pairs(map) do n = n + 1 end
    return n
end

-- Detect a random living enemy/neutral mob nearby (target, nameplates, or mouseover) — 100% taint & secret safe
function ns.FindNearbyMobName()
    local candidates = {}
    local seen = {}

    local function consider(unit)
        if not UnitExists or not UnitExists(unit) then return end
        local isPlayer = UnitIsPlayer and UnitIsPlayer(unit)
        if ns.IsSecret(isPlayer) or isPlayer then return end
        local isDead = UnitIsDeadOrGhost and UnitIsDeadOrGhost(unit)
        if ns.IsSecret(isDead) or isDead then return end
        local canAtk = UnitCanAttack and UnitCanAttack("player", unit)
        if ns.IsSecret(canAtk) or not canAtk then return end
        local nm = UnitName and UnitName(unit)
        if ns.IsSecret(nm) or type(nm) ~= "string" or nm == "" then return end
        if not seen[nm] then
            seen[nm] = true
            candidates[#candidates + 1] = nm
        end
    end

    consider("target")
    consider("mouseover")
    if C_NamePlate and C_NamePlate.GetNamePlates then
        local plates = C_NamePlate.GetNamePlates()
        if plates and not ns.IsSecret(plates) then
            for _, plate in ipairs(plates) do
                local token = plate and plate.namePlateUnitToken
                if token and not ns.IsSecret(token) then
                    consider(token)
                end
            end
        end
    else
        for i = 1, 40 do
            consider("nameplate" .. i)
        end
    end

    if #candidates == 0 then return "" end
    return candidates[math.random(1, #candidates)]
end

-- Detect a random party or raid member's name (excluding self) — 100% taint & secret safe
function ns.FindPartyMemberName()
    local candidates = {}
    local myName = ns.SafeStr(UnitName("player"), "")

    local function consider(unit)
        if not UnitExists or not UnitExists(unit) then return end
        if UnitIsUnit and UnitIsUnit(unit, "player") then return end
        local nm = UnitName and UnitName(unit)
        if ns.IsSecret(nm) or type(nm) ~= "string" or nm == "" or nm == myName then return end
        -- Strip "-Realm" suffix if present so banter sounds natural
        nm = nm:gsub("%-.*$", "")
        if nm ~= "" then
            candidates[#candidates + 1] = nm
        end
    end

    if IsInRaid and IsInRaid() then
        for i = 1, 40 do consider("raid" .. i) end
    elseif IsInGroup and IsInGroup() then
        for i = 1, 4 do consider("party" .. i) end
    end

    if #candidates == 0 then return "" end
    return candidates[math.random(1, #candidates)]
end

-- Check whether any unit currently has a Sleeping Bag buff (100% taint & secret safe)
local function isSleepingBagAuraName(name)
    if not name or name == "" then return false end
    local low = name:lower()
    return (low:find("sleeping bag", 1, true) ~= nil)
        or (low:find("cozy sleeping", 1, true) ~= nil)
        or (low:find("bedroll", 1, true) ~= nil)
end

function ns.UnitHasSleepingBagAura(unit)
    if not unit or not UnitExists or not UnitExists(unit) then return false end
    if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
        for i = 1, 40 do
            local aura = C_UnitAuras.GetAuraDataByIndex(unit, i, "HELPFUL")
            if not aura then break end
            if not ns.IsSecret(aura) then
                local nm = ns.SafeStr(aura.name, "")
                if isSleepingBagAuraName(nm) then return true end
            end
        end
    elseif UnitBuff then
        for i = 1, 40 do
            local nm = UnitBuff(unit, i)
            if not nm then break end
            if not ns.IsSecret(nm) and isSleepingBagAuraName(ns.SafeStr(nm, "")) then
                return true
            end
        end
    end
    return false
end

-- Detect a player you are sharing a Sleeping Bag / sleeping right next to (taint & secret safe)
--   Priority 1: Nearby living player who ALSO has a Sleeping Bag buff
--   Priority 2: Friendly living player right beside you (within Trade distance ~8yd) & standing still
function ns.FindSleepPartnerName()
    local bagPartners = {}
    local closePartners = {}
    local seenBag = {}
    local seenClose = {}
    local myName = ns.SafeStr(UnitName("player"), "")

    local function isClose(unit, distIdx)
        if CheckInteractDistance then
            local ok, near = pcall(CheckInteractDistance, unit, distIdx or 3)
            if ok and not ns.IsSecret(near) and near then return true end
        end
        return false
    end

    local function consider(unit)
        if not UnitExists or not UnitExists(unit) then return end
        if UnitIsUnit and UnitIsUnit(unit, "player") then return end
        local isPlayer = UnitIsPlayer and UnitIsPlayer(unit)
        if ns.IsSecret(isPlayer) or not isPlayer then return end
        local isDead = UnitIsDeadOrGhost and UnitIsDeadOrGhost(unit)
        if ns.IsSecret(isDead) or isDead then return end
        local nm = UnitName and UnitName(unit)
        if ns.IsSecret(nm) or type(nm) ~= "string" or nm == "" or nm == myName then return end
        nm = nm:gsub("%-.*$", "")
        if nm == "" then return end

        local hasBag = ns.UnitHasSleepingBagAura(unit)
        if hasBag then
            -- Confirm they're nearby (duel/trade range ~10yd, or fallback to UnitInRange)
            local near = isClose(unit, 3) or isClose(unit, 2)
            if not near and UnitInRange then
                local okR, inR = pcall(UnitInRange, unit)
                if okR and not ns.IsSecret(inR) and inR then near = true end
            end
            if near and not seenBag[nm] then
                seenBag[nm] = true
                bagPartners[#bagPartners + 1] = nm
            end
            return
        end

        -- Priority 2: friendly player resting/standing still right beside you (~8yd Trade distance)
        local isFriend = UnitIsFriend and UnitIsFriend("player", unit)
        if not ns.IsSecret(isFriend) and isFriend and isClose(unit, 2) then
            local spd = 0
            if GetUnitSpeed then
                local okS, s = pcall(GetUnitSpeed, unit)
                if okS then spd = ns.SafeNum(s, 0) end
            end
            if spd < 0.05 and not seenClose[nm] then
                seenClose[nm] = true
                closePartners[#closePartners + 1] = nm
            end
        end
    end

    consider("target")
    consider("mouseover")
    if IsInRaid and IsInRaid() then
        for i = 1, 40 do consider("raid" .. i) end
    elseif IsInGroup and IsInGroup() then
        for i = 1, 4 do consider("party" .. i) end
    end
    if C_NamePlate and C_NamePlate.GetNamePlates then
        local plates = C_NamePlate.GetNamePlates()
        if plates and not ns.IsSecret(plates) then
            for _, plate in ipairs(plates) do
                local token = plate and plate.namePlateUnitToken
                if token and not ns.IsSecret(token) then
                    consider(token)
                end
            end
        end
    else
        for i = 1, 40 do consider("nameplate" .. i) end
    end

    if #bagPartners > 0 then
        return bagPartners[math.random(1, #bagPartners)]
    end
    if #closePartners > 0 then
        return closePartners[math.random(1, #closePartners)]
    end
    return ""
end

-- Return the character's current Alchemy skill rank (0 if not learned; taint-free & secret-safe)
function ns.GetPlayerAlchemyRank()
    if GetProfessions and GetProfessionInfo then
        local p1, p2 = GetProfessions()
        for _, idx in ipairs({ p1, p2 }) do
            if idx then
                local pname, _, skillLevel = GetProfessionInfo(idx)
                if not ns.IsSecret(pname) and type(pname) == "string" and pname:lower() == "alchemy" then
                    return math.max(1, ns.SafeNum(skillLevel, 1))
                end
            end
        end
    end
    if GetNumSkillLines and GetSkillLineInfo then
        local n = ns.SafeNum(GetNumSkillLines(), 0)
        for i = 1, n do
            local sName, isHeader, _, sRank = GetSkillLineInfo(i)
            if not isHeader and not ns.IsSecret(sName) and type(sName) == "string" and sName:lower() == "alchemy" then
                return math.max(1, ns.SafeNum(sRank, 1))
            end
        end
    end
    local _, stats = ns.EnsureDB()
    if stats.skills and stats.skills["Alchemy"] and stats.skills["Alchemy"] > 0 then
        return stats.skills["Alchemy"]
    end
    return 0
end

function ns.PlayerHasAlchemy()
    return ns.GetPlayerAlchemyRank() > 0
end

-- Build the unified template context for speech rendering
function ns.BuildSpeechContext()
    local _, stats = ns.EnsureDB()
    local name = ns.SafeStr(UnitName("player"), "Adventurer")
    local level = ns.SafeNum(UnitLevel("player"), 1)
    local raceLoc, raceFile = UnitRace("player")
    local classLoc, classFile = UnitClass("player")
    raceLoc = ns.SafeStr(raceLoc, "Traveler")
    raceFile = ns.SafeStr(raceFile, "Human")
    classLoc = ns.SafeStr(classLoc, "Adventurer")
    classFile = ns.SafeStr(classFile, "WARRIOR")
    local faction = ns.SafeStr(UnitFactionGroup("player"), "Azeroth")
    local guild = ns.SafeStr(GetGuildInfo and GetGuildInfo("player"), "")
    local money = ns.SafeNum(GetMoney and GetMoney(), 0)
    local hearthRaw = ns.SafeStr(GetBindLocation and GetBindLocation(), "")
    local hearth = (hearthRaw ~= "") and hearthRaw or "the inn"
    local zone, subzone, zoneKey, dungeonKey, dungeonName = ns.ResolveZoneInfo()

    local topMob, topMobCount = topEntry(stats.mobKills)
    local topSpell, topSpellCount = topEntry(stats.spellCounts, IGNORED_SPELLS)
    local favZone, favZoneVisits = topEntry(stats.zonesVisited)
    local uniqueZones = mapSize(stats.zonesVisited)

    local hours = stats.playedHours or 0
    if hours == 0 and stats.firstSeenAt then
        hours = math.max(1, math.floor((time() - stats.firstSeenAt) / 3600))
    end

    local nearbyMob = ns.FindNearbyMobName()
    local partyMember = ns.FindPartyMemberName()

    -- Class- & level-accurate attire ("robes", "leathers", "mail", "plate") and resource capabilities
    local attire = "gear"
    if classFile == "MAGE" or classFile == "PRIEST" or classFile == "WARLOCK" then
        attire = "robes"
    elseif classFile == "ROGUE" or classFile == "DRUID" then
        attire = "leathers"
    elseif classFile == "HUNTER" or classFile == "SHAMAN" then
        attire = (level >= 40) and "mail" or "leathers"
    elseif classFile == "WARRIOR" or classFile == "PALADIN" then
        attire = (level >= 40) and "plate" or "mail"
    end

    local hasMana = (classFile ~= "WARRIOR" and classFile ~= "ROGUE") and 1 or 0
    local hasWand = (classFile == "MAGE" or classFile == "PRIEST" or classFile == "WARLOCK") and 1 or 0

    local pickedHerb = ""
    local herbCraft = ""
    if stats.lastHerbPicked and stats.lastHerbPicked ~= "" and (time() - (stats.lastHerbPickedAt or 0)) <= 12 then
        pickedHerb = stats.lastHerbPicked
        local alchRank = ns.GetPlayerAlchemyRank()
        if alchRank > 0 and ns.HerbAlchemyUses and ns.HerbAlchemyUses[pickedHerb] then
            local uses = ns.HerbAlchemyUses[pickedHerb]
            local eligible = {}
            for _, entry in ipairs(uses) do
                if type(entry) == "table" then
                    if alchRank >= (entry.min or 1) then
                        eligible[#eligible + 1] = entry.name
                    end
                elseif type(entry) == "string" then
                    eligible[#eligible + 1] = entry
                end
            end
            if #eligible > 0 then
                herbCraft = eligible[math.random(1, #eligible)]
            end
        end
    end

    local fFrom = ""
    local fTo = ""
    local fMount = "gryphon"
    local fMountKey = "GRYPHON"
    if ns.GetActiveFlightInfo then
        fFrom, fTo, fMount, fMountKey = ns.GetActiveFlightInfo(faction, subzone ~= "" and subzone or zone, zone)
    end

    local transportHub = ""
    if ns.GetCurrentTransportHub then
        transportHub = ns.GetCurrentTransportHub() or ""
    end

    local sleepPartner = ""
    if ns.FindSleepPartnerName then
        sleepPartner = ns.FindSleepPartnerName() or ""
    end

    local auctionItem = (ns.lastAuctionItem and ns.lastAuctionItem ~= "" and (time() - (ns.lastAuctionAt or 0)) <= 120) and ns.lastAuctionItem or ""
    local auctionPrice = (auctionItem ~= "" and ns.lastAuctionPrice) or ""
    local prevHome = (ns.lastPrevHome and ns.lastPrevHome ~= "" and ns.lastPrevHome:lower() ~= hearthRaw:lower()) and ns.lastPrevHome or ""

    local raw = {
        kills = stats.kills or 0,
        topMob = topMob,
        topMobCount = topMobCount,
        deaths = stats.deaths or 0,
        killsSinceDeath = stats.killsSinceDeath or 0,
        bestStreak = stats.bestDeathlessStreak or 0,
        quests = stats.questsCompleted or 0,
        spellsCast = stats.spellsCast or 0,
        topSpell = topSpell,
        topSpellCount = topSpellCount,
        totalDamage = stats.totalDamage or 0,
        totalHealing = stats.totalHealing or 0,
        biggestHit = stats.biggestHit or 0,
        biggestHitSpell = stats.biggestHitSpell or "",
        crits = stats.crits or 0,
        duelsWon = stats.duelsWon or 0,
        duelsLost = stats.duelsLost or 0,
        cannibalizes = stats.cannibalizes or 0,
        polymorphs = stats.polymorphs or 0,
        feigns = stats.feigns or 0,
        vanishes = stats.vanishes or 0,
        blinks = stats.blinks or 0,
        charges = stats.charges or 0,
        shadowmelds = stats.shadowmelds or 0,
        warStomps = stats.warStomps or 0,
        totems = stats.totemsDropped or 0,
        demons = stats.demonsSummoned or 0,
        shapeshifts = stats.shapeshifts or 0,
        stealths = stats.stealths or 0,
        bubbles = stats.bubbles or 0,
        campfiresLit = stats.campfiresLit or 0,
        campfiresRested = stats.campfiresRested or 0,
        mealsEaten = stats.mealsEaten or 0,
        wellFed = stats.wellFedCount or 0,
        drinks = stats.drinksDrunk or 0,
        potions = stats.potionsDrunk or 0,
        bandages = stats.bandagesUsed or 0,
        lastFood = stats.lastFoodName or "",
        lastDrink = stats.lastDrinkName or "",
        consumedFood = (stats.lastFoodName and stats.lastFoodName ~= "" and (time() - (stats.lastConsumedAt or 0)) <= 90) and stats.lastFoodName or "",
        consumedDrink = (stats.lastDrinkName and stats.lastDrinkName ~= "" and (time() - (stats.lastConsumedAt or 0)) <= 90) and stats.lastDrinkName or "",
        consumedItem = (stats.lastConsumedItem and stats.lastConsumedItem ~= "" and (time() - (stats.lastConsumedAt or 0)) <= 90) and stats.lastConsumedItem or "",
        fish = stats.fishCaught or 0,
        herbs = stats.herbsGathered or 0,
        ores = stats.oresMined or 0,
        skins = stats.beastsSkinned or 0,
        crafted = stats.itemsCrafted or 0,
        lastCrafted = stats.lastCrafted or "",
        skillUps = stats.skillUps or 0,
        skill = stats.lastSkillName or "",
        skillRank = stats.lastSkillRank or 0,
        skillUnlock = "",
        trainedSpell = "",
        petName = (UnitExists and UnitExists("pet")) and ns.SafeStr(UnitName("pet"), "") or "",
        bossName = "",
        nearbyMob = nearbyMob,
        partyMember = partyMember,
        attire = attire,
        hasMana = hasMana,
        hasWand = hasWand,
        pickedHerb = pickedHerb,
        herbCraft = herbCraft,
        looted = stats.itemsLooted or 0,
        grays = stats.grayLooted or 0,
        greens = stats.greenLooted or 0,
        blues = stats.blueLooted or 0,
        epics = stats.epicLooted or 0,
        goldEarned = stats.goldEarnedCopper or 0,
        goldSpent = stats.goldSpentCopper or 0,
        money = money,
        hearthstones = stats.hearthstones or 0,
        hearthDest = hearthRaw,
        hearth = hearthRaw,
        flightFrom = fFrom,
        flightTo = fTo,
        flightMount = fMount,
        flightMountKey = fMountKey,
        transportHub = transportHub,
        sleepPartner = sleepPartner,
        auctionItem = auctionItem,
        auctionPrice = auctionPrice,
        prevHome = prevHome,
        healerName = (ns.lastPartyHeal and ns.lastPartyHeal.healer) or "",
        healSpell = (ns.lastPartyHeal and ns.lastPartyHeal.spell) or "",
        buffName = (ns.lastRandoBuff and ns.lastRandoBuff.buff) or "",
        bufferName = (ns.lastRandoBuff and ns.lastRandoBuff.buffer) or "",
        killer = (ns.lastDeathContext and ns.lastDeathContext.killer) or "",
        deathCause = (ns.lastDeathContext and ns.lastDeathContext.cause) or "",
        emoteTarget = (ns.lastEmoteContext and ns.lastEmoteContext.target) or "",
        reqSkill = (ns.lastGatherFailContext and ns.lastGatherFailContext.skill) or "",
        reqRank = (ns.lastGatherFailContext and ns.lastGatherFailContext.rank) or 0,
        gatherTarget = (ns.lastGatherFailContext and ns.lastGatherFailContext.target) or "",
        questTarget = (ns.lastQuestProgContext and ns.lastQuestProgContext.target) or "",
        questCur = (ns.lastQuestProgContext and ns.lastQuestProgContext.cur) or 0,
        questMax = (ns.lastQuestProgContext and ns.lastQuestProgContext.max) or 0,
        questLeft = (ns.lastQuestProgContext and ns.lastQuestProgContext.left) or 0,
        questProgress = (ns.lastQuestProgContext and ns.lastQuestProgContext.progress) or "",
        questTitle = (ns.lastQuestReadyContext and ns.lastQuestReadyContext.title) or "",
        questTurnIn = (ns.lastQuestReadyContext and ns.lastQuestReadyContext.dest) or "",
        followTarget = (ns.lastFollowContext and ns.lastFollowContext.target) or "",
        healsReceived = stats.partyHealsReceived or 0,
        randoBuffs = stats.randoBuffsReceived or 0,
        jumps = stats.jumps or 0,
        zonesCount = uniqueZones,
        favZone = favZone,
        favZoneVisits = favZoneVisits,
        playedHours = hours,
        hks = stats.honorableKills or 0,
        hkTarget = (ns.lastHonorKillContext and ns.lastHonorKillContext.victim) or stats.lastHKTarget or "",
        level = level,
        guild = guild,
        zone = zone,
    }

    local tokens = {
        name = name,
        level = tostring(level),
        race = raceLoc,
        class = classLoc,
        faction = faction,
        guild = guild,
        zone = zone,
        subzone = subzone ~= "" and subzone or zone,
        hearth = hearth,
        hearthDest = hearthRaw,
        flightFrom = fFrom ~= "" and fFrom or (subzone ~= "" and subzone or zone),
        flightTo = fTo,
        flightMount = fMount,
        transportHub = transportHub ~= "" and transportHub or (subzone ~= "" and subzone or zone),
        sleepPartner = sleepPartner,
        auctionItem = (auctionItem ~= "" and ns.LookupItemLink) and ns.LookupItemLink(auctionItem) or auctionItem,
        auctionPrice = auctionPrice,
        prevHome = prevHome,
        healerName = (ns.lastPartyHeal and ns.lastPartyHeal.healer) or "",
        healSpell = (ns.lastPartyHeal and ns.lastPartyHeal.spell) or "",
        buffName = (ns.lastRandoBuff and ns.lastRandoBuff.buff) or "",
        bufferName = (ns.lastRandoBuff and ns.lastRandoBuff.buffer) or "",
        killer = (ns.lastDeathContext and ns.lastDeathContext.killer) or "",
        deathCause = (ns.lastDeathContext and ns.lastDeathContext.cause) or "",
        emoteTarget = (ns.lastEmoteContext and ns.lastEmoteContext.target) or "",
        reqSkill = (ns.lastGatherFailContext and ns.lastGatherFailContext.skill) or "",
        reqRank = tostring((ns.lastGatherFailContext and ns.lastGatherFailContext.rank) or 0),
        gatherTarget = (ns.lastGatherFailContext and ns.lastGatherFailContext.target) or "",
        questTarget = (ns.lastQuestProgContext and ns.lastQuestProgContext.target) or "",
        questCur = tostring((ns.lastQuestProgContext and ns.lastQuestProgContext.cur) or 0),
        questMax = tostring((ns.lastQuestProgContext and ns.lastQuestProgContext.max) or 0),
        questLeft = tostring((ns.lastQuestProgContext and ns.lastQuestProgContext.left) or 0),
        questProgress = (ns.lastQuestProgContext and ns.lastQuestProgContext.progress) or "",
        questTitle = (ns.lastQuestReadyContext and ns.lastQuestReadyContext.title) or "",
        questTurnIn = (ns.lastQuestReadyContext and ns.lastQuestReadyContext.dest) or "",
        followTarget = (ns.lastFollowContext and ns.lastFollowContext.target) or "",
        hks = ns.FormatNumber(raw.hks),
        hkTarget = raw.hkTarget,
        healsReceived = ns.FormatNumber(raw.healsReceived),
        randoBuffs = ns.FormatNumber(raw.randoBuffs),
        dungeon = dungeonName,
        gold = ns.FormatGold(money),
        goldEarned = ns.FormatGold(stats.goldEarnedCopper or 0),
        goldSpent = ns.FormatGold(stats.goldSpentCopper or 0),
        kills = ns.FormatNumber(raw.kills),
        topMob = topMob,
        topMobCount = ns.FormatNumber(topMobCount),
        deaths = ns.FormatNumber(raw.deaths),
        killsSinceDeath = ns.FormatNumber(raw.killsSinceDeath),
        bestStreak = ns.FormatNumber(raw.bestStreak),
        quests = ns.FormatNumber(raw.quests),
        spellsCast = ns.FormatNumber(raw.spellsCast),
        topSpell = topSpell,
        topSpellCount = ns.FormatNumber(topSpellCount),
        totalDamage = ns.FormatNumber(raw.totalDamage),
        totalHealing = ns.FormatNumber(raw.totalHealing),
        biggestHit = ns.FormatNumber(raw.biggestHit),
        biggestHitSpell = raw.biggestHitSpell ~= "" and raw.biggestHitSpell or "a lucky blow",
        crits = ns.FormatNumber(raw.crits),
        duelsWon = ns.FormatNumber(raw.duelsWon),
        duelsLost = ns.FormatNumber(raw.duelsLost),
        cannibalizes = ns.FormatNumber(raw.cannibalizes),
        polymorphs = ns.FormatNumber(raw.polymorphs),
        feigns = ns.FormatNumber(raw.feigns),
        vanishes = ns.FormatNumber(raw.vanishes),
        blinks = ns.FormatNumber(raw.blinks),
        charges = ns.FormatNumber(raw.charges),
        shadowmelds = ns.FormatNumber(raw.shadowmelds),
        warStomps = ns.FormatNumber(raw.warStomps),
        totems = ns.FormatNumber(raw.totems),
        demons = ns.FormatNumber(raw.demons),
        shapeshifts = ns.FormatNumber(raw.shapeshifts),
        stealths = ns.FormatNumber(raw.stealths),
        bubbles = ns.FormatNumber(raw.bubbles),
        campfiresLit = ns.FormatNumber(raw.campfiresLit),
        campfiresRested = ns.FormatNumber(raw.campfiresRested),
        mealsEaten = ns.FormatNumber(raw.mealsEaten),
        wellFed = ns.FormatNumber(raw.wellFed),
        drinks = ns.FormatNumber(raw.drinks),
        potions = ns.FormatNumber(raw.potions),
        bandages = ns.FormatNumber(raw.bandages),
        lastFood = (raw.lastFood ~= "" and ns.LookupItemLink) and ns.LookupItemLink(raw.lastFood) or raw.lastFood,
        lastDrink = (raw.lastDrink ~= "" and ns.LookupItemLink) and ns.LookupItemLink(raw.lastDrink) or raw.lastDrink,
        consumedFood = (raw.consumedFood ~= "" and ns.LookupItemLink) and ns.LookupItemLink(raw.consumedFood) or raw.consumedFood,
        consumedDrink = (raw.consumedDrink ~= "" and ns.LookupItemLink) and ns.LookupItemLink(raw.consumedDrink) or raw.consumedDrink,
        consumedItem = (raw.consumedItem ~= "" and ns.LookupItemLink) and ns.LookupItemLink(raw.consumedItem) or raw.consumedItem,
        fish = ns.FormatNumber(raw.fish),
        herbs = ns.FormatNumber(raw.herbs),
        ores = ns.FormatNumber(raw.ores),
        skins = ns.FormatNumber(raw.skins),
        crafted = ns.FormatNumber(raw.crafted),
        lastCrafted = raw.lastCrafted ~= "" and ((ns.LookupItemLink and ns.LookupItemLink(raw.lastCrafted)) or raw.lastCrafted) or "my latest handiwork",
        skillUps = ns.FormatNumber(raw.skillUps),
        skill = raw.skill ~= "" and raw.skill or "my craft",
        skillRank = tostring(raw.skillRank or 0),
        skillUnlock = raw.skillUnlock or "",
        trainedSpell = raw.trainedSpell or "",
        petName = raw.petName or "",
        bossName = raw.bossName or "",
        nearbyMob = raw.nearbyMob,
        partyMember = raw.partyMember,
        attire = attire,
        pickedHerb = (raw.pickedHerb ~= "" and ns.LookupItemLink) and ns.LookupItemLink(raw.pickedHerb) or raw.pickedHerb,
        herbCraft = raw.herbCraft,
        looted = ns.FormatNumber(raw.looted),
        grays = ns.FormatNumber(raw.grays),
        greens = ns.FormatNumber(raw.greens),
        blues = ns.FormatNumber(raw.blues),
        epics = ns.FormatNumber(raw.epics),
        hearthstones = ns.FormatNumber(raw.hearthstones),
        jumps = ns.FormatNumber(raw.jumps),
        zonesCount = ns.FormatNumber(uniqueZones),
        favZone = favZone ~= "" and favZone or zone,
        playedHours = ns.FormatNumber(hours),
    }

    return {
        raw = raw,
        tokens = tokens,
        raceFile = raceFile,
        classFile = classFile,
        zoneKey = zoneKey,
        nearestDungeonKey = dungeonKey,
    }
end

function ns.PrintCareerSummary()
    local ctx = ns.BuildSpeechContext()
    local r = ctx.raw
    ns.Print(string.format("Career Snapshot for %s (Lvl %s %s %s):", ctx.tokens.name, ctx.tokens.level, ctx.tokens.race, ctx.tokens.class))
    ns.Print(string.format("  Kills: %s (Top: %s x%s) | Deaths: %s | Streak: %s | Quests: %s",
        ctx.tokens.kills, r.topMob ~= "" and r.topMob or "none", ctx.tokens.topMobCount,
        ctx.tokens.deaths, ctx.tokens.killsSinceDeath, ctx.tokens.quests))
    ns.Print(string.format("  Spells: %s (Top: %s) | Crits: %s | Big Hit: %s | Dmg: %s",
        ctx.tokens.spellsCast, r.topSpell ~= "" and r.topSpell or "none",
        ctx.tokens.crits, ctx.tokens.biggestHit, ctx.tokens.totalDamage))
    ns.Print(string.format("  Campfires: %s rested / %s lit | Meals: %s | Well-Fed: %s | Potions: %s",
        ctx.tokens.campfiresRested, ctx.tokens.campfiresLit, ctx.tokens.mealsEaten, ctx.tokens.wellFed, ctx.tokens.potions))
    ns.Print(string.format("  Crafted: %s | Herbs: %s | Ore: %s | Skins: %s | Fish: %s | Jumps: %s",
        ctx.tokens.crafted, ctx.tokens.herbs, ctx.tokens.ores, ctx.tokens.skins, ctx.tokens.fish, ctx.tokens.jumps))
    if r.cannibalizes > 0 then
        ns.Print("  Humanoids Devoured (Cannibalize): " .. ctx.tokens.cannibalizes)
    end
    if (r.hks or 0) > 0 then
        ns.Print("  Honorable Kills: " .. ctx.tokens.hks)
    end
    if r.healsReceived > 0 or r.randoBuffs > 0 then
        ns.Print(string.format("  Social: %s party heals received | %s stranger drive-by buffs",
            ctx.tokens.healsReceived, ctx.tokens.randoBuffs))
    end
end

-- =========================================================================
-- LIVE CAREER DATA TRACKERS (All WoW Forever 16001 Secret-Value Safe!)
-- =========================================================================

local function recordKill(mobName)
    local _, stats = ns.EnsureDB()
    inc(stats, "kills", 1)
    inc(stats, "killsSinceDeath", 1)
    if stats.killsSinceDeath > (stats.bestDeathlessStreak or 0) then
        stats.bestDeathlessStreak = stats.killsSinceDeath
    end
    if mobName and mobName ~= "" and not ns.IsSecret(mobName) then
        stats.mobKills[mobName] = (stats.mobKills[mobName] or 0) + 1
    end
end

-- 1. XP Kills + Gray/Max-Level Hostile Deaths (taint-free & deduplicated!)
local inCombatNow = false
local lastCombatEndAt = 0
local lastXpKillMob = ""
local lastXpKillAt = 0

ns.RegisterEvent("PLAYER_REGEN_DISABLED", function()
    inCombatNow = true
end)

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
    inCombatNow = false
    lastCombatEndAt = GetTime and GetTime() or time()
end)

ns.RegisterEvent("CHAT_MSG_COMBAT_XP_GAIN", function(_, msg)
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local mob, xp = msg:match("^(.+) dies, you gain (%d+) experience")
    if mob then
        lastXpKillMob = mob
        lastXpKillAt = GetTime and GetTime() or time()
        recordKill(mob)
        local _, stats = ns.EnsureDB()
        inc(stats, "xpGained", tonumber(xp) or 0)
    end
end)

-- Catch gray-mob and level-60 kills that yield 0 XP (only while in combat or within 3s of combat)
ns.RegisterEvent("CHAT_MSG_COMBAT_HOSTILE_DEATH", function(_, msg)
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local mob = msg:match("^(.+) dies%.$")
    if not mob or mob == "" then return end
    local now = GetTime and GetTime() or time()
    if not inCombatNow and (now - lastCombatEndAt) > 3.0 then return end
    if mob == lastXpKillMob and (now - lastXpKillAt) <= 1.5 then return end
    recordKill(mob)
end)

-- 2. Deaths & Resurrections
ns.RegisterEvent("PLAYER_DEAD", function()
    local _, stats = ns.EnsureDB()
    inc(stats, "deaths", 1)
    stats.killsSinceDeath = 0
end)

ns.RegisterEvent("PLAYER_ALIVE", function()
    local _, stats = ns.EnsureDB()
    if not UnitIsDeadOrGhost("player") then
        inc(stats, "resurrections", 1)
    end
end)

-- 3. Quests
ns.RegisterEvent("QUEST_TURNED_IN", function(_, _, xpReward)
    local _, stats = ns.EnsureDB()
    inc(stats, "questsCompleted", 1)
    local xp = ns.SafeNum(xpReward, 0)
    if xp > 0 then inc(stats, "xpGained", xp) end
end)

-- 4. Spell Casts (captures Cannibalize, Campfire, Polymorph, Vanish, Blink, Charge, Gathering, Potions, Hearthstone, etc.)
ns.RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
    if ns.IsSecret(unit) or unit ~= "player" then return end
    local id = ns.SafeNum(spellID, 0)
    if id <= 0 then return end

    local _, stats = ns.EnsureDB()

    local sName = ""
    if C_Spell and C_Spell.GetSpellName then
        sName = ns.SafeStr(C_Spell.GetSpellName(id), "")
    elseif GetSpellInfo then
        sName = ns.SafeStr(GetSpellInfo(id), "")
    end

    if sName ~= "" then
        if not IGNORED_SPELLS[sName] then
            inc(stats, "spellsCast", 1)
            stats.spellCounts[sName] = (stats.spellCounts[sName] or 0) + 1
        end
        local low = sName:lower()

        -- Cannibalize is counted cleanly with debounce in Triggers.lua across channel/cast/aura events
        if low:find("basic campfire") or low:find("campfire") then inc(stats, "campfiresLit", 1)
        elseif low:find("polymorph") then inc(stats, "polymorphs", 1)
        elseif low == "feign death" then inc(stats, "feigns", 1)
        elseif low == "vanish" then inc(stats, "vanishes", 1)
        elseif low == "blink" then inc(stats, "blinks", 1)
        elseif low == "charge" or low == "intercept" then inc(stats, "charges", 1)
        elseif low == "shadowmeld" then inc(stats, "shadowmelds", 1)
        elseif low == "war stomp" then inc(stats, "warStomps", 1)
        elseif low:find("totem") then inc(stats, "totemsDropped", 1)
        elseif low:find("summon ") then inc(stats, "demonsSummoned", 1)
        elseif low:find(" form") then inc(stats, "shapeshifts", 1)
        elseif low == "stealth" or low == "prowl" then inc(stats, "stealths", 1)
        elseif low == "divine shield" or low == "blessing of protection" then inc(stats, "bubbles", 1)
        elseif low:find("hearthstone") or low == "astral recall" then inc(stats, "hearthstones", 1)
        elseif low == "herb gathering" or low == "herbalism" then inc(stats, "herbsGathered", 1)
        elseif low == "mining" then inc(stats, "oresMined", 1)
        elseif low == "skinning" then inc(stats, "beastsSkinned", 1)
        elseif low:find("fishing") then inc(stats, "fishCaught", 1)
        elseif low:find("bandage") or low == "first aid" then inc(stats, "bandagesUsed", 1)
        elseif low:find("potion") or low:find("elixir") or low:find("flask") then inc(stats, "potionsDrunk", 1)
        end
    end
end)

-- 5. (Combat log events intentionally omitted on WoW Forever 16001 to stay 100% taint-free)

-- =========================================================================
-- CLICKABLE ITEM & QUEST HYPERLINK CACHE (Questie / Shift-Click Style!)
-- =========================================================================
ns.itemLinkCache = ns.itemLinkCache or {}

function ns.CacheItemLink(itemName, link)
    if not itemName or type(itemName) ~= "string" or itemName == "" then return end
    if not link or ns.IsSecret(link) or type(link) ~= "string" then return end
    if link:find("|Hitem:", 1, true) and link:find("|h[", 1, true) then
        ns.itemLinkCache[itemName:lower()] = link
    end
end

local function scanBagsForItemLink(targetLow)
    if not C_Container or not C_Container.GetContainerNumSlots or not C_Container.GetContainerItemInfo then
        return nil
    end
    for bag = 0, 4 do
        local numSlots = ns.SafeNum(C_Container.GetContainerNumSlots(bag), 0)
        for slot = 1, numSlots do
            local info = C_Container.GetContainerItemInfo(bag, slot)
            if info and not ns.IsSecret(info) then
                local link = ns.SafeStr(info.hyperlink, "")
                if link ~= "" and link:find("|Hitem:", 1, true) then
                    local nm = link:match("|h%[([^%]]+)%]|h")
                    if nm and nm ~= "" then
                        local low = nm:lower()
                        ns.itemLinkCache[low] = link
                        if low == targetLow then
                            return link
                        end
                    end
                end
            end
        end
    end
    return nil
end

function ns.LookupItemLink(itemName)
    if not itemName or ns.IsSecret(itemName) or type(itemName) ~= "string" or itemName == "" then
        return itemName or ""
    end
    if itemName:find("|Hitem:", 1, true) then
        return itemName
    end
    local low = itemName:lower()
    if ns.itemLinkCache[low] then
        return ns.itemLinkCache[low]
    end
    local bagLink = scanBagsForItemLink(low)
    if bagLink then
        return bagLink
    end
    if C_Item and C_Item.GetItemInfo then
        local ok, _, link = pcall(C_Item.GetItemInfo, itemName)
        if ok and link and not ns.IsSecret(link) and type(link) == "string" and link:find("|Hitem:", 1, true) then
            ns.CacheItemLink(itemName, link)
            return link
        end
    elseif GetItemInfo then
        local ok, _, link = pcall(GetItemInfo, itemName)
        if ok and link and not ns.IsSecret(link) and type(link) == "string" and link:find("|Hitem:", 1, true) then
            ns.CacheItemLink(itemName, link)
            return link
        end
    end
    return itemName
end

function ns.BuildQuestLink(questID, title, questLevel)
    if not title or ns.IsSecret(title) or type(title) ~= "string" or title == "" then
        return title or ""
    end
    if title:find("|Hquest:", 1, true) then
        return title
    end
    local qID = ns.SafeNum(questID, 0)
    if qID > 0 then
        if GetQuestLink then
            local ok, qLink = pcall(GetQuestLink, qID)
            if ok and qLink and not ns.IsSecret(qLink) and type(qLink) == "string" and qLink:find("|Hquest:", 1, true) then
                return qLink
            end
        end
        local qLvl = ns.SafeNum(questLevel, 0)
        if qLvl <= 0 then
            qLvl = ns.SafeNum(UnitLevel and UnitLevel("player"), 1)
        end
        return string.format("|cffffff00|Hquest:%d:%d|h[%s]|h|r", qID, qLvl, title)
    end
    return title
end

-- 6. Loot & Crafts (handles both hex |cXXXXXXXX and modern named |cnIQ#: links on WoW Forever 16001)
ns.RegisterEvent("CHAT_MSG_LOOT", function(_, msg)
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local fullLink = msg:match("(|c%x%x%x%x%x%x%x%x|Hitem:[^|]+|h%[[^%]]+%]|h|r)")
        or msg:match("(|cn[^|:]+:|Hitem:[^|]+|h%[[^%]]+%]|h|r)")
        or msg:match("(|Hitem:[^|]+|h%[[^%]]+%]|h)")
    local itemIDStr, itemName = msg:match("|Hitem:(%d+)[^|]*|h%[([^%]]+)%]|h")
    if not itemName or itemName == "" then return end
    if fullLink then
        ns.CacheItemLink(itemName, fullLink)
    end
    local itemID = tonumber(itemIDStr) or 0
    local qty = tonumber(msg:match("|h|r%s*x(%d+)")) or tonumber(msg:match("|h%s*x(%d+)")) or 1
    local _, stats = ns.EnsureDB()

    if msg:find("^You create") then
        inc(stats, "itemsCrafted", qty)
        stats.lastCrafted = itemName
    elseif msg:find("^You receive loot:") or msg:find("^You receive item:") then
        inc(stats, "itemsLooted", qty)
        if ns.HerbAlchemyUses and ns.HerbAlchemyUses[itemName] then
            stats.lastHerbPicked = itemName
            stats.lastHerbPickedAt = time()
        end
        local quality = nil
        if itemID > 0 and C_Item and C_Item.GetItemQualityByID then
            quality = ns.SafeNum(C_Item.GetItemQualityByID(itemID), -1)
            if quality < 0 then quality = nil end
        end
        if quality == nil then
            local iq = msg:match("|cnIQ(%d+):")
            if iq then quality = tonumber(iq) end
        end
        if quality == 0 then inc(stats, "grayLooted", qty)
        elseif quality == 2 then inc(stats, "greenLooted", qty)
        elseif quality == 3 then inc(stats, "blueLooted", qty)
        elseif quality == 4 then inc(stats, "epicLooted", qty)
        else
            local color = msg:match("|c(%x%x%x%x%x%x%x%x)|Hitem:")
            if color then
                local c = color:lower()
                if c == "ff9d9d9d" then inc(stats, "grayLooted", qty)
                elseif c == "ff1eff00" then inc(stats, "greenLooted", qty)
                elseif c == "ff0070dd" then inc(stats, "blueLooted", qty)
                elseif c == "ffa335ee" then inc(stats, "epicLooted", qty)
                end
            end
        end
    end
end)

-- 7. Gold Earned / Spent
local prevMoney = nil
ns.RegisterEvent("PLAYER_LOGIN", function()
    prevMoney = ns.SafeNum(GetMoney and GetMoney(), 0)
    local _, stats = ns.EnsureDB()
    local z = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    if z ~= "" then
        stats.zonesVisited[z] = (stats.zonesVisited[z] or 0) + 1
    end
end)

ns.RegisterEvent("PLAYER_MONEY", function()
    local cur = ns.SafeNum(GetMoney and GetMoney(), 0)
    if prevMoney == nil then prevMoney = cur return end
    local delta = cur - prevMoney
    prevMoney = cur
    local _, stats = ns.EnsureDB()
    if delta > 0 then
        inc(stats, "goldEarnedCopper", delta)
    elseif delta < 0 then
        inc(stats, "goldSpentCopper", -delta)
    end
end)

-- 8. Zones & Played Hours
ns.RegisterEvent("ZONE_CHANGED_NEW_AREA", function()
    local _, stats = ns.EnsureDB()
    local z = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    if z ~= "" then
        stats.zonesVisited[z] = (stats.zonesVisited[z] or 0) + 1
    end
end)

ns.RegisterEvent("TIME_PLAYED_MSG", function(_, totalSec)
    local sec = ns.SafeNum(totalSec, 0)
    if sec > 0 then
        local _, stats = ns.EnsureDB()
        stats.playedHours = math.floor(sec / 3600)
    end
end)

-- 9. Duels
ns.RegisterEvent("CHAT_MSG_SYSTEM", function(_, msg)
    if ns.IsSecret(msg) or type(msg) ~= "string" then return end
    local me = ns.SafeStr(UnitName("player"), "")
    if me == "" then return end
    local _, stats = ns.EnsureDB()
    if msg:find("^" .. me .. " has defeated ") then
        inc(stats, "duelsWon", 1)
    elseif msg:find(" has defeated " .. me .. " in a duel") then
        inc(stats, "duelsLost", 1)
    end
end)

-- 10. Protected movement/emote functions (JumpOrAscendStart, DoEmote) are intentionally
-- NOT hooked to prevent Blizzard UI taint blocks on WoW Forever 16001.

-- 11. Taint-free bag consumable diff tracker: detects the exact food/drink item name
-- consumed when a bag stack decreases (no protected hooks required).
local bagSnapshot = {}
local bagSnapshotReady = false

local function getBagIDs()
    local ids = {}
    local bi = Enum and Enum.BagIndex
    if bi then
        for _, name in ipairs({ "Backpack", "Bag_1", "Bag_2", "Bag_3", "Bag_4", "ReagentBag" }) do
            if bi[name] ~= nil then ids[#ids + 1] = bi[name] end
        end
    end
    if #ids == 0 then ids = { 0, 1, 2, 3, 4 } end
    return ids
end

local BAG_IDS = getBagIDs()

local function scanConsumablesInBags()
    local counts = {}
    local names = {}
    if not C_Container or not C_Container.GetContainerNumSlots or not C_Container.GetContainerItemInfo then
        return counts, names
    end
    for _, bag in ipairs(BAG_IDS) do
        local numSlots = ns.SafeNum(C_Container.GetContainerNumSlots(bag), 0)
        for slot = 1, numSlots do
            local info = C_Container.GetContainerItemInfo(bag, slot)
            if info and not ns.IsSecret(info) then
                local id = ns.SafeNum(info.itemID, 0)
                local qty = ns.SafeNum(info.stackCount, 0)
                if id > 0 and qty > 0 then
                    local _, _, _, _, _, classID, subClassID = C_Item.GetItemInfoInstant(id)
                    -- classID 0 = Consumable (subClassID 5 = Food & Drink; also allow 0/8 generic consumables)
                    if classID == 0 and (subClassID == 5 or subClassID == 0 or subClassID == 8) then
                        counts[id] = (counts[id] or 0) + qty
                        if not names[id] then
                            local link = ns.SafeStr(info.hyperlink, "")
                            local nm = link:match("%[(.-)%]")
                            if not nm or nm == "" then
                                nm = C_Item.GetItemNameByID and ns.SafeStr(C_Item.GetItemNameByID(id), "") or ""
                            end
                            if nm and nm ~= "" then
                                names[id] = nm
                                if link ~= "" and ns.CacheItemLink then
                                    ns.CacheItemLink(nm, link)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return counts, names
end

local function isLikelyDrinkName(itemName, itemID)
    if C_Item and C_Item.GetItemSpell and itemID then
        local spName = ns.SafeStr(C_Item.GetItemSpell(itemID), ""):lower()
        if spName == "drink" or spName:find("drink", 1, true) then
            return true
        end
        if spName == "food" or spName:find("food", 1, true) then
            return false
        end
    end
    local low = (itemName or ""):lower()
    -- Exclude cooked dishes (e.g. "Beer Basted Boar Ribs", "Rumsey Rum Cake") before drink keywords
    for _, foodKw in ipairs({ "ribs", "roast", "steak", "stew", "soup", "pie", "bread", "cake", "chop", "sausage", "jerky", "cheese", "basted", "cooked", "grilled", "baked", "smoked", "spiced", "haunch", "shank", "flank", "fillet", "bisque", "omelet", "dumpling", "cookie", "muffin", "tart", "candy", "mushroom", "meat", "pork", "boar", "fish", "crab", "clam", "egg" }) do
        if low:find(foodKw, 1, true) then return false end
    end
    for _, kw in ipairs({ "water", "milk", "juice", "nectar", "tea", "ale", "beer", "wine", "mead", "rum", "grogg", "cider", "brew", "dew", "drink", "coffee", "punch", "elixir", "lager", "stout", "brandy", "whiskey", "malt" }) do
        if low:find(kw, 1, true) then return true end
    end
    return false
end

local function refreshBagConsumables(detectConsume)
    local curCounts, curNames = scanConsumablesInBags()
    if detectConsume and bagSnapshotReady then
        -- Find a consumable whose stack decreased by 1 (and wasn't at a vendor/mail/bank/trade)
        local decreasedID, decreasedName
        local diffCount = 0
        for id, prevQty in pairs(bagSnapshot.counts or {}) do
            local curQty = curCounts[id] or 0
            if prevQty - curQty == 1 then
                diffCount = diffCount + 1
                decreasedID = id
                decreasedName = curNames[id] or (bagSnapshot.names and bagSnapshot.names[id])
            end
        end
        if diffCount == 1 and decreasedName and decreasedName ~= "" then
            local _, stats = ns.EnsureDB()
            stats.lastConsumedItem = decreasedName
            stats.lastConsumedAt = time()
            if isLikelyDrinkName(decreasedName, decreasedID) then
                stats.lastDrinkName = decreasedName
            else
                stats.lastFoodName = decreasedName
            end
        end
    end
    bagSnapshot.counts = curCounts
    bagSnapshot.names = curNames
    bagSnapshotReady = true
end

ns.RegisterEvent("PLAYER_LOGIN", function()
    C_Timer.After(1.0, function() refreshBagConsumables(false) end)
end)

function ns.RefreshBagConsumablesNow()
    local busy = (MerchantFrame and MerchantFrame:IsShown())
        or (MailFrame and MailFrame:IsShown())
        or (BankFrame and BankFrame:IsShown())
        or (TradeFrame and TradeFrame:IsShown())
        or (AuctionFrame and AuctionFrame:IsShown())
        or (AuctionHouseFrame and AuctionHouseFrame:IsShown())
    refreshBagConsumables(not busy)
end

ns.RegisterEvent("BAG_UPDATE_DELAYED", function()
    ns.RefreshBagConsumablesNow()
end)

-- 12. Taint-free Flight Path (Taxi) departure, destination, phase & lore-accurate beast tracker
ns.activeFlight = {
    from = "",
    fromZone = "",
    to = "",
    toZone = "",
    mount = "gryphon",
    mountKey = "GRYPHON",
    startedAt = 0,
    dist = 0,
    isLong = false,
}

local KALIMDOR_KEYWORDS = {
    "darnassus", "rut'theran", "auberdine", "darkshore", "astranaar", "ashenvale", "talrendis", "azshara",
    "talonbranch", "felwood", "everlook", "winterspring", "moonglade", "nighthaven", "stonetalon", "desolace",
    "nijel", "feathermoon", "thalanaar", "feralas", "theramore", "dustwallow", "gadgetzan", "tanaris",
    "marshal's refuge", "un'goro", "cenarion hold", "silithus", "ratchet", "orgrimmar", "thunder bluff",
    "crossroads", "taurajo", "splintertree", "zoram", "bloodvenom", "sun rock", "shadowprey", "brackenwall",
    "freewind", "mojache", "barrens", "mulgore", "durotar", "thousand needles",
}

local FORSAKEN_BAT_KEYWORDS = {
    "undercity", "tirisfal", "sepulcher", "silverpine", "tarren mill", "hillsbrad", "hammerfall",
    "arathi", "revantusk", "hinterlands", "light's hope", "plaguelands", "brill", "bulwark",
}

local function cleanTaxiLocale(rawName)
    local s = ns.SafeStr(rawName, "")
    if s == "" then return "" end
    -- Strip ", Zone Name" suffix (e.g. "The Crossroads, The Barrens" -> "The Crossroads")
    local short = s:match("^([^,]+)")
    if short then
        short = short:gsub("^%s*(.-)%s*$", "%1")
        if short ~= "" then return short end
    end
    return s
end

local function cleanTaxiZone(rawName)
    local s = ns.SafeStr(rawName, "")
    if s == "" then return "" end
    local z = s:match(",%s*(.+)$")
    if z then
        z = z:gsub("^%s*(.-)%s*$", "%1")
        if z ~= "" then return z end
    end
    return ""
end

local function inferFlightMount(faction, fromName, zoneName)
    local hay = ((fromName or "") .. " " .. (zoneName or "")):lower()
    if faction == "Alliance" then
        for _, kw in ipairs(KALIMDOR_KEYWORDS) do
            if hay:find(kw, 1, true) then
                return "hippogryph", "HIPPOGRYPH"
            end
        end
        return "gryphon", "GRYPHON"
    elseif faction == "Horde" then
        for _, kw in ipairs(FORSAKEN_BAT_KEYWORDS) do
            if hay:find(kw, 1, true) then
                return "bat", "BAT"
            end
        end
        return "wind rider", "WINDRIDER"
    end
    return "gryphon", "GRYPHON"
end

function ns.GetActiveFlightInfo(faction, fallbackFrom, zoneName)
    local onTaxi = UnitOnTaxi and (UnitOnTaxi("player") and true or false) or false
    local af = ns.activeFlight
    if onTaxi or (af.startedAt > 0 and (time() - af.startedAt) <= 600 and af.to ~= "") then
        local fr = (af.from and af.from ~= "") and af.from or (fallbackFrom or "")
        local to = af.to or ""
        local m, mk = af.mount, af.mountKey
        if not m or m == "" then
            m, mk = inferFlightMount(faction, fr, zoneName)
        end
        return fr, to, m, mk
    end
    local m, mk = inferFlightMount(faction, fallbackFrom, zoneName)
    return fallbackFrom or "", "", m, mk
end

function ns.GetFlightPhase()
    local onTaxi = UnitOnTaxi and (UnitOnTaxi("player") and true or false) or false
    if not onTaxi then return nil end
    local af = ns.activeFlight or {}
    local elapsed = (af.startedAt and af.startedAt > 0) and (time() - af.startedAt) or 0
    if elapsed <= 22 then
        return "takeoff"
    end
    local curZone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), ""):lower()
    local curSub = ns.SafeStr(GetSubZoneText and GetSubZoneText(), ""):lower()
    local toZ = (af.toZone or ""):lower()
    local fromZ = (af.fromZone or ""):lower()
    local toLoc = (af.to or ""):lower()
    if toZ ~= "" and fromZ ~= "" and toZ ~= fromZ and curZone == toZ then
        return "approach"
    end
    if toLoc ~= "" and curSub ~= "" and curSub:find(toLoc, 1, true) then
        return "approach"
    end
    return "midflight"
end

local cachedTaxiDeparture = ""
local cachedTaxiFromZone = ""
local cachedTaxiSlot = nil
ns.RegisterEvent("TAXIMAP_OPENED", function()
    cachedTaxiDeparture = ""
    cachedTaxiFromZone = ""
    cachedTaxiSlot = nil
    if NumTaxiNodes and TaxiNodeGetType and TaxiNodeName then
        local ok, n = pcall(NumTaxiNodes)
        n = ok and ns.SafeNum(n, 0) or 0
        for i = 1, n do
            local okT, nType = pcall(TaxiNodeGetType, i)
            if okT and not ns.IsSecret(nType) and nType == "CURRENT" then
                cachedTaxiSlot = i
                local okN, nName = pcall(TaxiNodeName, i)
                if okN then
                    cachedTaxiDeparture = cleanTaxiLocale(nName)
                    cachedTaxiFromZone = cleanTaxiZone(nName)
                    break
                end
            end
        end
    end
    local z = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
    if cachedTaxiDeparture == "" then
        local sub = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
        cachedTaxiDeparture = (sub ~= "") and sub or z
    end
    if cachedTaxiFromZone == "" then
        cachedTaxiFromZone = z
    end
end)

-- Safe read-only post-hook on TakeTaxiNode to capture departure, destination, zones & map distance
if type(TakeTaxiNode) == "function" and hooksecurefunc then
    hooksecurefunc("TakeTaxiNode", function(slot)
        local okN, destRaw = pcall(TaxiNodeName, slot)
        local dest = okN and cleanTaxiLocale(destRaw) or ""
        local destZone = okN and cleanTaxiZone(destRaw) or ""
        local from = cachedTaxiDeparture
        local fromZone = cachedTaxiFromZone
        local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "")
        if not from or from == "" then
            local sub = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
            from = (sub ~= "") and sub or zone
        end
        if not fromZone or fromZone == "" then
            fromZone = zone
        end
        local dist = 0
        if TaxiNodePosition and cachedTaxiSlot and slot then
            local ok1, fx, fy = pcall(TaxiNodePosition, cachedTaxiSlot)
            local ok2, tx, ty = pcall(TaxiNodePosition, slot)
            if ok1 and ok2 and type(fx) == "number" and type(fy) == "number" and type(tx) == "number" and type(ty) == "number"
                and not ns.IsSecret(fx) and not ns.IsSecret(fy) and not ns.IsSecret(tx) and not ns.IsSecret(ty) then
                local dx, dy = tx - fx, ty - fy
                dist = math.sqrt(dx * dx + dy * dy)
            end
        end
        local faction = ns.SafeStr(UnitFactionGroup("player"), "")
        local m, mk = inferFlightMount(faction, from, zone)
        ns.activeFlight.from = from
        ns.activeFlight.fromZone = fromZone
        ns.activeFlight.to = dest
        ns.activeFlight.toZone = destZone
        ns.activeFlight.mount = m
        ns.activeFlight.mountKey = mk
        ns.activeFlight.startedAt = time()
        ns.activeFlight.dist = dist
        ns.activeFlight.isLong = (dist >= 0.30) or (destZone ~= "" and fromZone ~= "" and destZone:lower() ~= fromZone:lower() and dist == 0)
    end)
end
