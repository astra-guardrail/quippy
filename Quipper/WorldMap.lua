local _, ns = ...

-- Maps Classic / WoW Forever zones to normalized keys and their nearest iconic dungeon(s).
ns.ZoneToDungeon = {
    -- Eastern Kingdoms
    ["Elwynn Forest"]       = { key = "ELWYNN",     dungeon = "DEADMINES",  dungeonName = "the Deadmines" },
    ["Stormwind City"]      = { key = "STORMWIND",  dungeon = "STOCKADE",   dungeonName = "the Stormwind Stockade" },
    ["Westfall"]            = { key = "WESTFALL",   dungeon = "DEADMINES",  dungeonName = "the Deadmines" },
    ["Redridge Mountains"]  = { key = "REDRIDGE",   dungeon = "DEADMINES",  dungeonName = "the Deadmines" },
    ["Duskwood"]            = { key = "DUSKWOOD",   dungeon = "DEADMINES",  dungeonName = "the Deadmines" },
    ["Dun Morogh"]          = { key = "DUNMOROGH",  dungeon = "GNOMEREGAN", dungeonName = "Gnomeregan" },
    ["Ironforge"]           = { key = "IRONFORGE",  dungeon = "GNOMEREGAN", dungeonName = "Gnomeregan" },
    ["Loch Modan"]          = { key = "LOCHMODAN",  dungeon = "ULDAMAN",    dungeonName = "Uldaman" },
    ["Wetlands"]            = { key = "WETLANDS",   dungeon = "GNOMEREGAN", dungeonName = "Gnomeregan" },
    ["Badlands"]            = { key = "BADLANDS",   dungeon = "ULDAMAN",    dungeonName = "Uldaman" },
    ["Searing Gorge"]       = { key = "BLACKROCK",  dungeon = "BRD",        dungeonName = "Blackrock Depths" },
    ["Burning Steppes"]     = { key = "BLACKROCK",  dungeon = "UBRS",       dungeonName = "Blackrock Spire" },
    ["Blackrock Mountain"]  = { key = "BLACKROCK",  dungeon = "MC",         dungeonName = "Molten Core" },
    ["Tirisfal Glades"]     = { key = "TIRISFAL",   dungeon = "SM",         dungeonName = "the Scarlet Monastery" },
    ["Undercity"]           = { key = "UNDERCITY",  dungeon = "SM",         dungeonName = "the Scarlet Monastery" },
    ["Silverpine Forest"]   = { key = "SILVERPINE", dungeon = "SFK",        dungeonName = "Shadowfang Keep" },
    ["Hillsbrad Foothills"] = { key = "HILLSBRAD",  dungeon = "SFK",        dungeonName = "Shadowfang Keep" },
    ["Alterac Mountains"]   = { key = "HILLSBRAD",  dungeon = "SM",         dungeonName = "the Scarlet Monastery" },
    ["Arathi Highlands"]    = { key = "ARATHI",     dungeon = "ULDAMAN",    dungeonName = "Uldaman" },
    ["The Hinterlands"]     = { key = "HINTERLANDS",dungeon = "STRATHOLME", dungeonName = "Stratholme" },
    ["Stranglethorn Vale"]  = { key = "STV",        dungeon = "ZG",         dungeonName = "Zul'Gurub" },
    ["Swamp of Sorrows"]    = { key = "SWAMP",      dungeon = "ST",         dungeonName = "the Sunken Temple" },
    ["Blasted Lands"]       = { key = "BLASTED",    dungeon = "ST",         dungeonName = "the Sunken Temple" },
    ["Deadwind Pass"]       = { key = "DUSKWOOD",   dungeon = "ST",         dungeonName = "Karazhan's shadow" },
    ["Western Plaguelands"] = { key = "PLAGUELANDS",dungeon = "SCHOLO",     dungeonName = "Scholomance" },
    ["Eastern Plaguelands"] = { key = "PLAGUELANDS",dungeon = "STRATHOLME", dungeonName = "Stratholme" },

    -- Kalimdor
    ["Durotar"]             = { key = "DUROTAR",    dungeon = "RFC",        dungeonName = "Ragefire Chasm" },
    ["Orgrimmar"]           = { key = "ORGRIMMAR",  dungeon = "RFC",        dungeonName = "Ragefire Chasm" },
    ["Mulgore"]             = { key = "MULGORE",    dungeon = "WC",         dungeonName = "Wailing Caverns" },
    ["Thunder Bluff"]       = { key = "THUNDERBLUFF",dungeon = "WC",        dungeonName = "Wailing Caverns" },
    ["The Barrens"]         = { key = "BARRENS",    dungeon = "WC",         dungeonName = "Wailing Caverns" },
    ["Northern Barrens"]    = { key = "BARRENS",    dungeon = "WC",         dungeonName = "Wailing Caverns" },
    ["Southern Barrens"]    = { key = "BARRENS",    dungeon = "RFK",        dungeonName = "Razorfen Kraul" },
    ["Teldrassil"]          = { key = "TELDRASSIL", dungeon = "BFD",        dungeonName = "Blackfathom Deeps" },
    ["Darnassus"]           = { key = "DARNASSUS",  dungeon = "BFD",        dungeonName = "Blackfathom Deeps" },
    ["Darkshore"]           = { key = "DARKSHORE",  dungeon = "BFD",        dungeonName = "Blackfathom Deeps" },
    ["Ashenvale"]           = { key = "ASHENVALE",  dungeon = "BFD",        dungeonName = "Blackfathom Deeps" },
    ["Stonetalon Mountains"]= { key = "STONETALON", dungeon = "WC",         dungeonName = "Wailing Caverns" },
    ["Desolace"]            = { key = "DESOLACE",   dungeon = "MARAUDON",   dungeonName = "Maraudon" },
    ["Thousand Needles"]    = { key = "NEEDLES",    dungeon = "RFD",        dungeonName = "Razorfen Downs" },
    ["Dustwallow Marsh"]    = { key = "DUSTWALLOW", dungeon = "ONYXIA",     dungeonName = "Onyxia's Lair" },
    ["Feralas"]             = { key = "FERALAS",    dungeon = "DIREMAUL",   dungeonName = "Dire Maul" },
    ["Tanaris"]             = { key = "TANARIS",    dungeon = "ZF",         dungeonName = "Zul'Farrak" },
    ["Un'Goro Crater"]      = { key = "UNGORO",     dungeon = "ZF",         dungeonName = "Zul'Farrak" },
    ["Silithus"]            = { key = "SILITHUS",   dungeon = "AQ",         dungeonName = "Ahn'Qiraj" },
    ["Felwood"]             = { key = "FELWOOD",    dungeon = "DIREMAUL",   dungeonName = "Dire Maul" },
    ["Winterspring"]        = { key = "WINTERSPRING",dungeon = "DIREMAUL",  dungeonName = "Dire Maul" },
    ["Azshara"]             = { key = "AZSHARA",    dungeon = "RFC",        dungeonName = "Ragefire Chasm" },
    ["Moonglade"]           = { key = "ASHENVALE",  dungeon = "BFD",        dungeonName = "Blackfathom Deeps" },
}

function ns.ResolveZoneInfo()
    local zone = ns.SafeStr(GetRealZoneText and GetRealZoneText(), "Azeroth")
    local subzone = ns.SafeStr(GetSubZoneText and GetSubZoneText(), "")
    local info = ns.ZoneToDungeon[zone]
    if info then
        return zone, subzone, info.key, info.dungeon, info.dungeonName
    end
    return zone, subzone, "UNKNOWN", nil, "the nearest dungeon"
end
