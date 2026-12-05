local _, ns = ...

-- Alliance Attitudes (HUMAN, DWARF, NIGHTELF, GNOME, SKYBORNE): 1,475 bespoke Party, Heal, Buff, FieldCraft, Atmosphere, Eat/Drink Full, Starter & Milestone quips
-- 100% agent-written in authentic voice; zero programmatic openers or regex swaps.

-- =========================================================================
-- ATTITUDE PACK: HUMAN
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.HUMAN = {
    Campfire = {
        "Pull up a log, {partyMember}—good embers make even {zone} feel half like home.",
        "Nothing mends a weary march quite like bright flames and steady company, {partyMember}.",
        "Set your pack down beside the sparks, {partyMember}; we've earned a quiet breath in {subzone}.",
        "Firelight keeps the chill at bay and the dark honest, wouldn't you say, {partyMember}?",
        "Toss another dry branch on, {partyMember}—a proper blaze does wonders for morale.",
        "Between the warmth and the company, {partyMember}, this clearing beats half the inns on the frontier.",
        "Take the leeward side of the smoke, {partyMember}; I'll keep an eye on the treeline.",
        "Roads out through {zone} test a traveler's mettle, so savor these coals while they glow, {partyMember}.",
        "Crackling pine and honest allies—hard to ask more of a night's camp, {partyMember}.",
        "Warm your boots by the hearth-ring, {partyMember}; tomorrow's miles can wait their turn.",
        "Funny how a humble ring of stones turns wild country into a safe haven, eh, {partyMember}?",
        "Share the firelight a spell, {partyMember}; good fellowship burns brighter than any torch.",
    },
    Food = {
        "Much obliged for the provisions, {partyMember}—no soldier marches far on air and valor alone.",
        "Honest fare tastes twice as rich after a hard skirmish, {partyMember}; you've my thanks.",
        "You keep this company well fed, {partyMember}, and I'll see the favor repaid at the next tavern.",
        "Sharing bread on the trail binds allies tighter than any parchment oath, {partyMember}.",
        "Hearty rations are worth their weight in silver out here, {partyMember}—glad you packed plenty.",
        "Pass the crust over, {partyMember}; a full belly steadies the sword-arm better than any speech.",
        "Thoughtful of you to lay out a spread, {partyMember}; decent hospitality is rare on rough roads.",
        "From campfire jerky to fresh loaf, {partyMember}, I'll never turn down a companion's kindness.",
    },
    EatStart = {
        "Give me a moment with these rations, {partyMember}—empty stomachs make sloppy work.",
        "Breaking bread for a brief spell, {partyMember}; holler if trouble wanders into view.",
        "Unwrapping a bit of trail fare, {partyMember}—I'll be right behind you in a minute.",
        "Taking a quick seat to chew through some provisions, {partyMember}; don't march off without me.",
        "Hold the line a heartbeat, {partyMember}, while I tuck into this travel loaf.",
        "Time for a bite before the next dust-up, {partyMember}; watch the flank while I eat.",
    },
    DrinkStart = {
        "Uncorking the waterskin for a spell, {partyMember}—my throat's dry as summer gravel.",
        "Spare me a moment for a long draught, {partyMember}; focus runs dry faster than canteens.",
        "Taking a quiet pull from my flask, {partyMember}—keep watch while I wet my whistle.",
        "Pausing to drink a cup or two, {partyMember}; I'll catch up as soon as the well's back.",
        "Dry air and hard work call for a steady sip, {partyMember}—bear with me a moment.",
        "Settling down for a quick drink, {partyMember}; give me a breath before we press forward.",
    },
    EatFull = {
        "Provisions are stowed and my strength's returned, {partyMember}—point the way.",
        "That meal hit the mark, {partyMember}; I'm back on my feet and ready for whatever waits.",
        "Full belly, steady stance, and sharp spirits—lead on whenever you're set, {partyMember}.",
        "Finished the last crumb, {partyMember}, and feeling right as rain; let's claim the road.",
        "All patched up and fed, {partyMember}—my shield-arm's eager for the next test.",
        "Nothing left on the trencher and vigor's right back where it belongs, {partyMember}; onward.",
    },
    DrinkFull = {
        "Waterskin's corked and my head's clear as springwater, {partyMember}—ready to move.",
        "Mind's sharp and reserves are brimming again, {partyMember}; say the word and we advance.",
        "That draught did the trick, {partyMember}—steady, focused, and back at your shoulder.",
        "Last drop's down and the fog's lifted, {partyMember}; I'm primed for the next fight.",
        "Canteen's buckled tight and clarity's returned, {partyMember}—let's see what lies ahead.",
        "Refreshed down to the last spark, {partyMember}; no more waiting on my account.",
    },
    LevelUp = {
        "Did you feel that surge, {partyMember}? Every mile we've fought through just paid its due. (Level {level})",
        "Hard trials sharpen good steel, {partyMember}, and I'm standing taller for it. (Level {level})",
        "Another stride forward on the long road, {partyMember}—glad you're here to witness it. (Level {level})",
        "Feels like the armor sits lighter and the grip holds truer today, {partyMember}. (Level {level})",
        "Fighting beside steady allies brings out a soldier's best, {partyMember}. (Level {level})",
        "Mark this milestone down, {partyMember}—I'm tougher than I was an hour ago. (Level {level})",
        "Practice, grit, and good company carry a traveler far, {partyMember}. (Level {level})",
        "Not a bad bit of seasoning earned on this march, eh, {partyMember}? (Level {level})",
    },
    Travel = {
        "Keep a brisk pace, {partyMember}—the roads across {zone} reward those who stay alert.",
        "Good boots and better company make any stretch of {zone} feel half as long, {partyMember}.",
        "Watch the ridgelines as we ride, {partyMember}; frontier trails rarely stay quiet for long.",
        "Side by side down the main track, {partyMember}—no bandit wants a piece of two resolute travelers.",
        "Nothing clears a cluttered mind like open sky and miles passing underfoot, {partyMember}.",
        "Set the bearing and I'll match your stride, {partyMember}; daylight's meant for covering ground.",
        "Always easier facing strange country with a trusted ally at my flank, {partyMember}.",
        "Keep your cloak tight and eyes forward, {partyMember}—there's plenty of road left before dusk.",
    },
    Transport = {
        "Keep your footing near the rail, {partyMember}—these moorings shift when you least expect it.",
        "Nothing beats letting timber, wind, or iron carry the load for a change, {partyMember}.",
        "Check your gear straps before we cast off, {partyMember}; the sea never returns what it borrows.",
        "A brief respite between ports suits me fine, {partyMember}—let's enjoy the breeze while it lasts.",
        "Step aboard sharp, {partyMember}, or we'll be waving at the stern from the pier.",
        "Fair crossings and calm passages to us both, {partyMember}; next stop awaits.",
    },
    Hearthstone = {
        "The hearthstone's warming up, {partyMember}—fair trails until our banners meet again.",
        "Time I answered the call of a warm inn, {partyMember}; keep your blade keen and spirits high.",
        "Parting ways for now, {partyMember}, though I'd gladly ride at your side any day.",
        "Safe roads and dry boots to you, {partyMember}—the stone's pulling me homeward.",
        "It's been an honor sharing the march, {partyMember}; save a seat at the tavern next time.",
        "Hearthlight's beckoning, {partyMember}—watch your flanks until we cross paths again.",
    },
    Polymorph = {
        "Hold your swings near that woolly nuisance, {partyMember}—it's far friendlier as mutton.",
        "Leave the grazing one alone, {partyMember}; one stray blow and we've got a blade back in our face.",
        "Keep steel well clear of the sheep, {partyMember}—let it nibble clover while we finish the rest.",
        "Steer wide of our newly fleeced guest, {partyMember}, unless you're eager to wake its temper.",
        "No poking the pasture-bound foe, {partyMember}; quiet livestock makes for an easier fight.",
        "Mind your aim around the white wool, {partyMember}—that spell only holds if nobody disturbs it.",
    },
    Cannibalize = {
        "No judgment from me on a rough campaign, {partyMember}—take what keeps you standing.",
        "Battlefields aren't polite places anyway, {partyMember}; I'll simply look toward the horizon.",
        "An acquired palate, {partyMember}, though I can't fault a comrade who packs light.",
        "Whatever mends you for the next clash, {partyMember}—just don't ask me to share the platter.",
        "Waste not, want not, I suppose, {partyMember}; I'll stick to dry bread and salt pork myself.",
        "Every veteran has their own way of recovering, {partyMember}—I'll keep watch while you dine.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.HUMAN = {
    Direct = {
        "Much obliged for the mending, {healerName}—felt that warmth right away.",
        "Steady work as always, {healerName}; you keep this company upright.",
        "My thanks, {healerName}—that light stitched the worst of it clean shut.",
        "Right on cue, {healerName}; a good mender is worth three shields on the front line.",
        "Owe you an ale at the next inn for that patch-up, {healerName}.",
        "Your timing never wavers, {healerName}—back in fighting trim already.",
        "Bless your quick hands, {healerName}; I can press the line without flinching now.",
        "Clean work, {healerName}—nothing steadies a soldier faster than knowing you're behind them.",
    },
    CombatSave = {
        "You pulled me right back from the brink there, {healerName}—I won't forget that debt.",
        "Thought I was about to meet the dirt for sure, {healerName}; you've my deepest gratitude.",
        "That save was pure valor, {healerName}—the next three rounds at the tavern are on my coin.",
        "Standing upright solely thanks to your grit, {healerName}; a finer ally never walked Azeroth.",
        "Close call and brilliant rescue, {healerName}—you held the line when it mattered most.",
        "If I'm still drawing breath after that scrap, {healerName}, every bit of credit belongs to you.",
    },
    ShieldOrHot = {
        "Appreciate the ward, {healerName}—feels good stepping forward with extra steel around me.",
        "That steady mending takes the sting right out of the fray, {healerName}.",
        "Fine barrier, {healerName}; let them beat against it all they please.",
        "Your blessing settles smooth as mail over my shoulders, {healerName}—much obliged.",
        "Nothing emboldens a vanguard like your protective craft, {healerName}.",
        "Grateful for the watchful ward, {healerName}; I'll put it to sturdy use.",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.HUMAN = {
    NamedStranger = {
        "Fair winds to you, {bufferName}—much obliged for {buffName} on the road.",
        "A generous gift from a passing ally! My thanks for {buffName}, {bufferName}.",
        "Good folk still walk these trails—grateful for {buffName}, {bufferName}.",
        "You've lightened my march with {buffName}, {bufferName}; may fortune guard your path.",
        "Well met and kindly done, {bufferName}! {buffName} will serve me well ahead.",
        "Rare courtesy out in wild country, {bufferName}—thank you kindly for {buffName}.",
        "Tip of the helm to you, {bufferName}; {buffName} is welcome aid on any frontier.",
        "Honor to your house, {bufferName}—I'll put {buffName} to noble use before it fades.",
    },
    General = {
        "Much obliged for {buffName}, traveler—safe roads and steady steel to you.",
        "A passing kindness like {buffName} reminds a soldier what we're out here defending.",
        "Thank you kindly for {buffName}; may your own pack stay light and your campfires warm.",
        "Nothing lifts the spirits like an unexpected {buffName} along a dusty trail.",
        "Grateful for {buffName}, friend—chivalry is alive and well on this road.",
        "Well bestowed! {buffName} will make short work of the miles ahead.",
        "My sincere thanks for {buffName}—may the Light and fair weather follow your heels.",
        "Always heartening to meet generous folk; {buffName} is deeply appreciated.",
        "I'll carry {buffName} with gratitude, stranger—good fortune on your errands.",
        "Fine timing with {buffName}; you've earned a veteran's salute today.",
        "Generous craft, that {buffName}—here's hoping our paths cross by a tavern hearth.",
        "Much appreciated for {buffName}; decent manners never go out of fashion.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.HUMAN = {
    "Too stubborn for my current craft—needs a steadier hand at {reqSkill} ({reqRank}).",
    "Won't budge without proper mastery; looks like a job for {reqSkill} {reqRank}.",
    "Better to leave it intact than botch it—I'll return once my {reqSkill} hits {reqRank}.",
    "Honest craftsmanship takes patience; this calls for {reqSkill} at {reqRank}.",
    "No sense ruining good material—I need {reqSkill} {reqRank} before I try that again.",
    "My tools aren't quite schooled for this yet; {reqSkill} {reqRank} is the mark to reach.",
    "Respect the trade and know your limits—this demands {reqSkill} ({reqRank}).",
    "A humbling reminder to keep practicing; I'm shy of {reqSkill} {reqRank}.",
    "Tried my best, came up short—nothing for it but training {reqSkill} up to {reqRank}.",
    "Marked it in memory for later; once {reqSkill} reaches {reqRank}, it's mine.",
    { req = "gatherTarget", t = "That {gatherTarget} demands finer {reqSkill} ({reqRank}) than I can muster today." },
    { req = "gatherTarget", t = "Not touching {gatherTarget} until my {reqSkill} stands at {reqRank}—no point spoiling it." },
    { req = "gatherTarget", t = "{gatherTarget} got the better of me; looks like I need {reqSkill} {reqRank} first." },
    { req = "gatherTarget", t = "I'll come back for {gatherTarget} once honest practice brings my {reqSkill} to {reqRank}." },
    { req = "gatherTarget", t = "Stubborn {gatherTarget}—clearly a prize meant for {reqSkill} at {reqRank}." },
    { req = "gatherTarget", t = "Best leave {gatherTarget} where it rests until I've earned {reqSkill} ({reqRank})." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.HUMAN = {
    Slay = {
        "Another {questTarget} put to rest—the roads grow a shade safer already.",
        "Clean strike on that {questTarget}; steady work wins every campaign.",
        "Down goes {questTarget}, and our duty moves one sure pace forward.",
        "One less {questTarget} troubling decent folk along this frontier.",
        "Tally stands at {questCur}/{questMax} on {questTarget}—keep the blade moving.",
        "Marked {questCur}/{questMax} for {questTarget}; patience and iron see the job through.",
        "Only {questLeft} left to settle with {questTarget} before this charge is done.",
        "Making solid headway on {questTarget}—just {questLeft} remaining on the ledger.",
    },
    Collect = {
        "Stowed another {questTarget} safe in the satchel; slow and thorough does it.",
        "Fine find—{questTarget} tucked away neat and accounted for.",
        "Pack's getting heavier with {questTarget}, which means the errand's going well.",
        "Secured a good piece of {questTarget}; every bit brings us closer to home.",
        "Count's up to {questCur}/{questMax} on {questTarget}—steady progress.",
        "Bundle reads {questCur}/{questMax} for {questTarget}; nearly filled the requisition.",
        "Just {questLeft} more {questTarget} to gather and we can call it square.",
        "Down to {questLeft} remaining on {questTarget}—keep sharp eyes on the ground.",
    },
    SlayComplete = {
        "That settles the last {questTarget}—the watch can breathe easier tonight.",
        "Final {questTarget} defeated; our oath on this charge stands fulfilled.",
        "Every last {questTarget} accounted for—time to sheath steel and report in.",
        "No more {questTarget} left on our ledger; clean work from start to finish.",
        "The tally on {questTarget} is closed—honor kept and the trail cleared.",
        "Last of {questTarget} has fallen; let's bring word of a job well done.",
    },
    CollectComplete = {
        "Got the final {questTarget} strapped tight—pack's full and the task is done.",
        "Last piece of {questTarget} secured; nothing left now but the return march.",
        "Every {questTarget} we promised is in hand—time to deliver the goods.",
        "Requisition for {questTarget} is complete down to the last scrap.",
        "That rounds out our haul of {questTarget}; tidy work and worth the sweat.",
        "Final {questTarget} stowed away—let's head back before the daylight slips.",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.HUMAN = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is wrapped up neat—time to report back to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Our word on '{questTitle}' is kept; {questTurnIn} will want to hear the news." },
        { req = { "questTitle", "questTurnIn" }, t = "Finished with '{questTitle}'—let's set a course for {questTurnIn} and settle accounts." },
        { req = { "questTitle", "questTurnIn" }, t = "Good honest work on '{questTitle}'; best bring word straight to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' stands complete—{questTurnIn} shouldn't be kept waiting." },
        { req = { "questTitle", "questTurnIn" }, t = "Everything asked for '{questTitle}' is done; onward to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "That closes the book on '{questTitle}'—time to trade dust for thanks from {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Duty fulfilled on '{questTitle}'; let's deliver our report to {questTurnIn}." },
    },
    General = {
        { req = "questTitle", t = "'{questTitle}' is finished and squared away—time to collect our due." },
        { req = "questTitle", t = "Clean finish on '{questTitle}'; nothing beats crossing a promise off the list." },
        { req = "questTitle", t = "All obligations for '{questTitle}' are met—ready to turn in the proof." },
        { req = "questTitle", t = "That puts '{questTitle}' neatly behind us; well earned and cleanly fought." },
        { req = "questTitle", t = "'{questTitle}' is ready to report—feels right seeing an errand through to the end." },
        { req = "questTitle", t = "Pack's sorted and '{questTitle}' is complete; let's claim a quiet mug afterward." },
        { req = "questTitle", t = "Another honest charge done—'{questTitle}' can be marked fulfilled." },
        { req = "questTitle", t = "No loose ends left on '{questTitle}'; time to head back and give word." },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.HUMAN = {
    DAWN = {
        "First light over {zone}—fresh air, clear roads, and a new day's duty waiting.",
        "Dawn breaks gold along the ridge; best hour to buckle armor and claim the trail.",
        "Morning mist lifting off the grass always makes a weary traveler feel ten years younger.",
    },
    DUSK = {
        "Long shadows stretching across {zone}—time to light lanterns and mind the flanks.",
        "Amber skies at sundown remind a soldier how sweet a warm hearth tastes after miles of dust.",
        "Evening settles quiet over the frontier; stay sharp while the daylight fades.",
    },
    NIGHT = {
        "Stars burn crisp above {zone}—keep your lantern trimmed and your wits closer still.",
        "Night roads test a watchman's resolve, yet there's a quiet peace beneath the moons.",
        "Cool dark air and distant crickets; good weather for steady nerves and tight cloaks.",
    },
    SNOW = {
        "Biting wind off the drifts in {zone}—keep moving and the frost won't catch your boots.",
        "Crisp snow crunches honest underfoot, though I'd gladly trade a drift for spiced cider.",
        "White peaks and cold steel make stern companions; bundle tight and press on.",
    },
    DESERT = {
        "Sun hammers hard over {zone}—guard your waterskin like it's minted gold.",
        "Heat shimmers off the dunes, reminding every traveler that grit outlasts comfort.",
        "Dry grit in every buckle and endless sky above; steady pace beats reckless haste out here.",
    },
    SWAMP = {
        "Mire and mist across {zone}—check every foothold before you trust your weight to it.",
        "Damp air clings to leather like a bad rumor, yet even bogs yield to patient marching.",
        "Watch the dark water and keep dry socks stowed deep; swamps have no mercy on the careless.",
    },
    JUNGLE = {
        "Thick canopy overhead in {zone}—keep a keen blade ready and eyes on the brush.",
        "Green shadows hum with hidden life; loud steps and loose straps don't last long here.",
        "Steamy air and tangled vines make every yard hard-won, so mind your footing.",
    },
    COAST = {
        "Salt spray blowing in over {zone}—nothing scours road-dust away like a sea breeze.",
        "Rolling surf and crying gulls make a fine escort along the shoreline.",
        "Brine on the wind and open water ahead; hard not to feel hopeful by the tide.",
    },
    FOREST = {
        "Tall timber stands sentry across {zone}—quiet boughs, cool shade, and old trails.",
        "Pine scent and dappled sunlight turn even a patrol into something worth savoring.",
        "Under deep boughs, a steady ear hears trouble long before the eye spots it.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.HUMAN = ns.AttitudeQuips.HUMAN or {}

ns.AttitudeQuips.HUMAN.EAT_FULL = {
    "Bread's finished and strength's back in my stride—ready for whatever waits down the road.",
    "Nothing restores a soldier's grit like an honest meal; back to the march.",
    "Trencher's clean and vigor's returned—time to shoulder the pack again.",
    "Hearty fare did its job well; feeling steady, fed, and eager for the next league.",
    "Wiped the last crumbs off my cloak—strength's topped off and spirits are high.",
    "Good rations turn weary miles into manageable ones; I'm back in fighting trim.",
    "Belly full and resolve firm—let's see what trouble the frontier has cooked up.",
    "That meal patched me up better than an hour's rest; onward without delay.",
    "Provisions stowed and vigor fully mended—no road looks too steep now.",
    "Settled, nourished, and ready to draw steel at a moment's notice.",
    "Simple food, solid cheer, and a fresh reserve of stamina—back to duty.",
    "Last bite's down and my step feels light again; time to break camp.",
}

ns.AttitudeQuips.HUMAN.DRINK_FULL = {
    "Canteen's buckled tight and my mind's clear as springwater—ready to press on.",
    "That long draught cleared the cobwebs right out; sharp, steady, and restored.",
    "Focus is back at full tide—no fog left in my head and no hesitation in my step.",
    "Waterskin's corked and reserves are brimming; let's answer the road.",
    "Cool water works small miracles on a dry march—feeling completely renewed.",
    "Thirst quenched, thoughts ordered, and spirit steady—back into the thick of it.",
    "Every drop counted; my wits are keen and my energy's wholly restored.",
    "Flask's stowed at my belt and clarity's returned—ready for whatever comes next.",
    "Calm breath, clear brow, and full strength once more; onward.",
    "That sip brought my focus straight back into line—time to move.",
    "Refreshed from crown to boots and ready to meet the next challenge head-on.",
    "Well's full again and my bearings are sharp—no more lingering by the roadside.",
}

ns.AttitudeQuips.HUMAN.CONVERSATION_STARTER = {
    "What's the finest tavern stew you've ever tasted between marches?",
    "If you could hang up your gear tomorrow, where would you build a quiet hearth?",
    "Ever run across a road in {zone} that gave you a proper chill down the spine?",
    "Do you trust a sharp blade more, or a clever word before steel leaves the scabbard?",
    "What keeps your boots moving when the rain won't quit and the rations run thin?",
    "Who taught you the first hard lesson that actually kept you alive out here?",
    "Best campfire song you know—or are you strictly a quiet-watch sort of traveler?",
    "If a bard wrote a ballad about our travels through {zone}, what title would you pick?",
    "Travel light and swift, or pack for every storm under the sun—where do you land?",
    "Tell me the oddest trinket you've ever hauled back from an old ruin—still carry it?",
    "Ever meet a stranger on a lonely highway who turned out to be worth their weight in gold?",
    "Morning march or midnight watch—which hour suits your temperament best?",
    "Is there an old promise you still mean to keep before your campaigning days are done?",
    "Ale, cider, or spiced wine when the dust is finally washed off at sundown?",
    "Have you ever seen a sunrise in {zone} that made you stop dead in your tracks?",
    "Care to share the narrowest scrape you've walked away from with your pride mostly intact?",
    "Would you rather sail an uncharted sea or scout an unmapped mountain pass?",
    "Which piece of worn gear in your pack could you never bring yourself to sell?",
    "Between grand halls and muddy roads, where would you say true honor is forged?",
    "When the road forks into the unknown, what tells you which track to trust?",
}

ns.AttitudeQuips.HUMAN.SKILL_MILESTONE = {
    "Steady practice never lies—another honest step mastered. ({skill} {skillRank})",
    "Hands grow surer with every hour put into the craft. ({skill} {skillRank})",
    "Patience and sweat beat shortcuts every single time. ({skill} {skillRank})",
    "A worthy mark of progress—any guildmaster would nod at that work. ({skill} {skillRank})",
    "Slow, true improvement is the backbone of any real trade. ({skill} {skillRank})",
    "Calluses well earned and lessons firmly learned today. ({skill} {skillRank})",
    "Feels good seeing hard-won skill take sharper shape. ({skill} {skillRank})",
    "One more rung climbed through grit and plain diligence. ({skill} {skillRank})",
    "Craftsmanship rewards those who respect the basics. ({skill} {skillRank})",
    "Not a bad day's schooling—the tools feel more natural already. ({skill} {skillRank})",
    "Every trial teaches something useful if you're willing to listen. ({skill} {skillRank})",
    "Proud of that stride forward; honest labor always leaves its mark. ({skill} {skillRank})",
}

ns.AttitudeQuips.HUMAN.LEVEL_MILESTONE = {
    "Another milestone earned the honest way—through grit, dust, and steady steel. (Level {level})",
    "Every scar and hard-won mile has tempered my resolve further. (Level {level})",
    "Standing taller today than yesterday; the road makes sturdy soldiers of us all. (Level {level})",
    "Feels like a fresh wind at my back and new strength in my stance. (Level {level})",
    "No shortcuts taken, no duty shirked—just steady growth on the frontier. (Level {level})",
    "Hard trials have a way of forging sharper mettle when you refuse to yield. (Level {level})",
    "Glad for the allies, lessons, and long leagues that brought me here. (Level {level})",
    "The weight of the armor feels lighter, and the horizon looks wider. (Level {level})",
    "Another chapter written in mud, firelight, and perseverance. (Level {level})",
    "Ready for stiffer foes and steeper roads—strength's come along nicely. (Level {level})",
    "Honor kept, lessons learned, and one sure step further along the path. (Level {level})",
    "Here's to the road behind and the challenges waiting ahead. (Level {level})",
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.HUMAN = {
    { req = { "auctionItem", "auctionPrice" }, t = "Fair trade for {auctionItem} at {auctionPrice}—may it serve its new owner well." },
    { req = { "auctionItem", "auctionPrice" }, t = "{auctionItem} fetched an honest {auctionPrice}; coin well earned on the market floor." },
    { req = { "auctionItem", "auctionPrice" }, t = "Sold {auctionItem} for {auctionPrice}—good commerce keeps the frontier moving." },
    { req = { "auctionItem", "auctionPrice" }, t = "Glad {auctionItem} found a buyer at {auctionPrice}; plenty to fund rations and repairs." },
    { req = { "auctionItem", "auctionPrice" }, t = "Clean bargain on {auctionItem} for {auctionPrice}—both sides walk away content." },
    { req = { "auctionItem", "auctionPrice" }, t = "A tidy {auctionPrice} in hand for {auctionItem}; beats letting good stock gather dust." },
    { req = { "auctionItem", "auctionPrice" }, t = "{auctionItem} cleared the ledger at {auctionPrice}—next tavern round's safely covered." },
    { req = { "auctionItem", "auctionPrice" }, t = "Pleased to see {auctionItem} bring {auctionPrice}; solid wares always find their mark." },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.HUMAN = {
    { req = { "hearth", "prevHome" }, t = "Leaving {prevHome} behind for now—{hearth} has a warm fire and a sturdy roof." },
    { req = { "hearth", "prevHome" }, t = "Trade one good inn for another: farewell to {prevHome}, and well met to {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Set my hearthstone to {hearth}; {prevHome} treated me kindly, though duty calls onward." },
    { req = { "hearth", "prevHome" }, t = "Goodbye to the familiar rafters of {prevHome}—{hearth} will serve as home base awhile." },
    { req = { "hearth", "prevHome" }, t = "New lodging at {hearth}, with fond memories packed away from {prevHome}." },
    { req = { "hearth", "prevHome" }, t = "My boots have carried me from {prevHome} to {hearth}, and the welcome here feels right." },
    { req = { "hearth", "prevHome" }, t = "Bound for {hearth} whenever the road grows rough; my thanks to the folk back at {prevHome}." },
    { req = { "hearth", "prevHome" }, t = "From {prevHome} to {hearth}—so long as the hearth burns bright, a traveler's never far from home." },
}

-- =========================================================================
-- ATTITUDE PACK: DWARF
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}

ns.PartyQuips.Attitude.DWARF = {
    Campfire = {
        "Pull up a log, {partyMember} — a cracklin' blaze in {zone} makes any road feel half as long.",
        "Nothing beats the snap of dry timber and good company out here in {subzone}, {partyMember}.",
        "Hold yer hands to the embers, {partyMember}; we'll thaw the trail chill right out of our joints.",
        "Here's a proper hearth away from home, {partyMember} — sturdy sparks and stout hearts all around.",
        "Smell that woodsmoke, {partyMember}? Beats a damp march through {zone} ten times over.",
        "Settle in beside the flames, {partyMember}, and let's trade a yarn before the coals die low.",
        "A bright fire keeps the shadows polite and the company cheerful, wouldn't ye say, {partyMember}?",
        "Kick off the road grime, {partyMember} — even {subzone} looks friendlier by firelight.",
        "Pass the tin cups near the blaze, {partyMember}; warm bellies make for steady blades.",
        "Good blaze ye've got us gathered round, {partyMember} — stout enough to roast a boar whole.",
        "Let the wind howl across {zone} all it likes, {partyMember}; it's got no business near this fire.",
        "Warm coals, dry boots, and {partyMember} at the fire — I've paid gold in inns for worse than this.",
    },
    Food = {
        "Bread broken together binds a company tighter than iron rivets, {partyMember}.",
        "Don't be shy with the provisions, {partyMember} — an empty belly swings a clumsy weapon.",
        "Fine spread ye've got there, {partyMember}; almost makes me forget the miles behind us.",
        "Save a crust for the road, {partyMember}, though I'll not blame ye if it vanishes first.",
        "A hearty bite turns a grumbling march into a grand expedition, eh {partyMember}?",
        "That smells better than half the stewpots I've met along the highway, {partyMember}.",
        "Tuck in proper, {partyMember} — glory's grand, but supper keeps a body upright.",
        "Fair feast ye've laid out, {partyMember}; nothing lifts the spirits like honest rations.",
    },
    EatStart = {
        "Dig in, {partyMember} — I'll keep an eye on the bend while ye take the first few bites.",
        "Unwrap that parcel, {partyMember}, and don't let anyone rush yer chewing.",
        "Time to silence that rumbling gut, {partyMember}; take yer seat and get started.",
        "Grab a fork and go to work, {partyMember} — the road's not running off without us.",
        "Sit yerself down and break into those rations, {partyMember}; I've got the watch.",
        "Take the first bite easy, {partyMember}, there's no prize for bolting good victuals.",
    },
    DrinkStart = {
        "Tip the flask back, {partyMember} — a parched throat makes poor company on the march.",
        "Uncork that canteen and take a long pull, {partyMember}; I'll mind the trail.",
        "Wet yer whistle proper, {partyMember}, we've got a minute before the next stretch.",
        "Pour yerself a generous draught, {partyMember} — dust settles fast on a dry tongue.",
        "Have a steady sip, {partyMember}; no sense marching onward with grit on yer tongue.",
        "Crack open the good jug, {partyMember}, and savor the first cold swallow.",
    },
    EatFull = {
        "Look at that color back in yer cheeks, {partyMember} — fed, stout, and ready to roll!",
        "Bellies full and packs strapped tight, {partyMember}; lead on and let's make trouble.",
        "That meal put the iron right back in yer stride, {partyMember} — onward!",
        "All stoked and hearty again, {partyMember}; whatever's ahead better mind its manners.",
        "Nothing like a finished plate to put spring in our boots, eh {partyMember}? Let's move!",
        "Refreshed from crown to heel, {partyMember} — point the way and I'm right behind ye.",
    },
    DrinkFull = {
        "Clear-eyed and steady as bedrock, {partyMember} — ready for the next scrap?",
        "That draught did the trick, {partyMember}; yer wits look sharp as a fresh-honed axe.",
        "Flask corked and head clear, {partyMember} — we're fit to tackle the whole frontier!",
        "Good drink settles the mind and steels the nerve, {partyMember}; let's press on.",
        "Thirst quenched and spirits high, {partyMember} — show me what's waiting up the road.",
        "Back in fine fettle, {partyMember}! Lead the march while our minds are bright.",
    },
    LevelUp = {
        "Raise a mug to {partyMember} — growing fiercer by the mile! (Level {level})",
        "Look at the stride on {partyMember} now! That's hard-won grit shining through. (Level {level})",
        "Another notch on the belt for {partyMember}, and the next round's on me! (Level {level})",
        "Hear that? Even the stones are cheering for {partyMember} today! (Level {level})",
        "Stouter, sharper, and twice the trouble for our foes — well earned, {partyMember}! (Level {level})",
        "Toast to {partyMember}! Every scar and league just paid off in pure gold. (Level {level})",
        "Fine work tempering yer craft, {partyMember} — ye wear that new strength grandly! (Level {level})",
        "Mark this milepost for {partyMember}! They'll be singing of yer deeds at the tavern yet. (Level {level})",
    },
    Travel = {
        "Boots laced and packs squared, {partyMember} — {zone} won't explore itself!",
        "Step lively, {partyMember}, the open road's calling and there's ale at the far end.",
        "Long leagues ahead through {zone}, {partyMember}, and I wouldn't trade my walking mate.",
        "Keep a brisk pace, {partyMember} — sunshine's wasting and there's glory down the path.",
        "Shoulders back and eyes up, {partyMember}; every hill in {zone} hides a story.",
        "Good ground under our soles today, {partyMember} — let's eat up the miles together.",
        "Trail's wide and our hearts are stout, {partyMember}; let's see what lies past the ridge.",
        "Nothing clears the cobwebs like a brisk march through {zone} alongside {partyMember}.",
    },
    Transport = {
        "Hold onto yer hat, {partyMember} — planks, rails, or rigging, I'll trust this rig till it groans.",
        "All aboard, {partyMember}! Let's claim a spot by the rail and watch the shoreline shrink.",
        "Mind the gangplank, {partyMember}; a soaked pack makes for a mighty grumpy voyage.",
        "Fine craft to spare our boots a week of slogging, wouldn't ye say, {partyMember}?",
        "Grab a beam if the deck pitches, {partyMember} — stout legs beat sea legs any day.",
        "Nothing like letting wind, steam, or tide do the heavy hauling for us, eh {partyMember}?",
    },
    Hearthstone = {
        "Safe passage home, {partyMember} — save me a stool by the taproom fire!",
        "Off in a flash of warm light, {partyMember}? Mind ye drink a pint in my honor!",
        "Fair winds back to the inn, {partyMember}; we'll cross paths and clink mugs soon.",
        "Give the innkeeper my regards, {partyMember}, and keep yer boots dry till next time!",
        "That stone's calling ye homeward, {partyMember} — travel easy and rest well, friend.",
        "Parting's never sweet, {partyMember}, unless there's a warm hearth waiting at the far side.",
    },
    Polymorph = {
        "Hands off the wooly rascal, {partyMember}! Let that sheep graze till we're ready for it.",
        "Ha! Turned a fierce nuisance into mutton on four legs — don't poke it yet, {partyMember}!",
        "Mind yer swings near the fluffy one, {partyMember}; wake it early and it'll bite back.",
        "Grand bit of mischief, {partyMember}! Leave the bleating menace in peace for a spell.",
        "Keep the steel away from that sheep, {partyMember} — it's far politer in wool than fangs.",
        "Don't bruise the wool, {partyMember}; let our newly fleeced friend wander while we clear the rest.",
    },
    Cannibalize = {
        "Blimey, {partyMember}, I've known hungry campaigners, but that's a bold way to pack light.",
        "Each to their own rations, {partyMember} — just don't expect me to ask for a bite.",
        "Stout stomach ye've got there, {partyMember}; saves coin at the butcher, I suppose!",
        "Never let it be said {partyMember} wastes the spoils of a hard-fought scrap.",
        "I'll stick to roasted ribs and dark ale, {partyMember}, but ye keep yer strength up however ye must.",
        "That's one way to clean up a battlefield, {partyMember} — grim appetite, grand efficiency.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}

ns.PartyHealQuips.Attitude.DWARF = {
    Direct = {
        "Much obliged, {healerName} — patched me up tighter than a freshly caulked barrel!",
        "That mending hit like a warm dram on a frosty night, {healerName}!",
        "Grand handiwork, {healerName}; feels like I never took a scratch!",
        "Owe ye a tall flagon at the next tavern, {healerName} — good as new!",
        "Steady hands and a generous spirit, {healerName}; ye've put the vigor right back in me.",
        "Bless yer craft, {healerName}! Knitted those bruises up before they could even complain.",
        "That's the finest patch job I've felt all season, {healerName} — back into the fray!",
        "Ye mend a battered friend faster than a smith mends a kettle, {healerName}!",
    },
    CombatSave = {
        "Pulled me straight back from the brink, {healerName}! Drinks are on my purse tonight!",
        "Thought I heard the tavern bell tolling my name till ye stepped in, {healerName}!",
        "Stout timing, {healerName} — another heartbeat and I'd have been inspecting the dirt!",
        "Ye snatched me out of the fire by the collar, {healerName}! Never doubted ye for a second!",
        "What a rescue, {healerName}! My ribs are still singing yer praises!",
        "Not today, doom — {healerName} just slammed the door right in its face!",
    },
    ShieldOrHot = {
        "Warmth wrapping round me like a wool cloak — fine ward, {healerName}!",
        "That gentle grace of yers keeps the bruises at bay, {healerName}; much appreciated!",
        "Feels like an extra coat of tempered plate over my shoulders, {healerName}!",
        "Steady blessing ye've laid on me, {healerName} — lets me wade right in without a flinch.",
        "I can feel yer charm humming along, {healerName}; nothing's rattling me now.",
        "Kindred craft at its finest, {healerName} — bolstered, shielded, and itching for a scuffle!",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}

ns.RandoBuffQuips.Attitude.DWARF = {
    NamedStranger = {
        "Hearty thanks for the {buffName}, {bufferName}! May yer mug never run dry.",
        "That {buffName} puts extra thunder in my boots — cheers to ye, {bufferName}!",
        "Mighty neighborly of ye, {bufferName}! I'll put this {buffName} to honest work.",
        "Fine blessing, {bufferName} — {buffName} makes the road ahead look twice as bright!",
        "Good fortune follow ye, {bufferName}; that {buffName} is worth its weight in stout ale.",
        "Kindred courtesy on the open trail! Much obliged for the {buffName}, {bufferName}.",
        "Feels like a fresh forge-wind at my back — grand {buffName}, {bufferName}!",
        "Next time our roads cross in a taproom, {bufferName}, that {buffName} earns ye a pint!",
    },
    General = {
        "Cheers for the {buffName}! Nothing warms the trail like a passerby's kindness.",
        "That {buffName} hit like sunshine through storm clouds — much obliged, friend!",
        "Always room in my stride for a generous {buffName}; safe roads to ye!",
        "Stout boon! With {buffName} humming in my veins, I could shoulder a boulder.",
        "Good spirits walk these roads — thanks kindly for the {buffName}!",
        "A fine gift of {buffName} to brighten the march! May yer purse stay heavy.",
        "That's proper traveler's grace right there — grateful for the {buffName}!",
        "Put a spring in my step with that {buffName}! Fair winds and full tankards to ye.",
        "Never turn down a hearty {buffName} from a generous hand — cheers!",
        "My thanks for the {buffName}! I'll carry that goodwill straight into the next scrap.",
        "Warm blessing on a long road — that {buffName} is mighty welcome indeed.",
        "Grand charm! With {buffName} backing me up, the miles will fly right past.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}

ns.GatherFailQuips.Attitude.DWARF = {
    "Stubborn prize — needs {reqSkill} at {reqRank} before it'll yield to my hands.",
    "Not quite seasoned enough for this haul yet; I'll need {reqSkill} honed to {reqRank}.",
    "This beauty laughs at green fingers — come back when my {reqSkill} hits {reqRank}.",
    "Steady on! Rushing this without {reqSkill} at {reqRank} would only spoil the goods.",
    "A finer touch is called for here — {reqSkill} {reqRank} or better, by my reckoning.",
    "Tried my luck, got a lesson instead: this wants {reqSkill} sharpened to {reqRank}.",
    "Too tough a nut for today's grip; once my {reqSkill} reaches {reqRank}, it's mine.",
    "Respect the craft — this won't budge shy of {reqSkill} {reqRank}.",
    "Needs a steadier hand and {reqSkill} at {reqRank}; I'll mark the spot for later.",
    "Almost had a go at it, but my sense says wait till {reqSkill} stands at {reqRank}.",
    { req = "gatherTarget", t = "Stubborn bit of {gatherTarget} — won't part with its riches shy of {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Fine {gatherTarget}, stubborn as bedrock — wants {reqSkill} up to {reqRank}." },
    { req = "gatherTarget", t = "Leaving this {gatherTarget} intact till my {reqSkill} climbs to {reqRank}." },
    { req = "gatherTarget", t = "A proper harvest of {gatherTarget} demands {reqSkill} {reqRank}; I'll earn it yet." },
    { req = "gatherTarget", t = "No sense mangling good {gatherTarget} — I'll return with {reqSkill} at {reqRank}." },
    { req = "gatherTarget", t = "Tempting bit of {gatherTarget} there, but it's holding out for {reqSkill} {reqRank}." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}

ns.QuestProgressQuips.Attitude.DWARF = {
    Slay = {
        "Down goes another {questTarget} — the trail's looking cleaner already!",
        "That {questTarget} picked the wrong day to block our path.",
        "One less {questTarget} making a nuisance of itself out here!",
        "Solid strike on that {questTarget}; keep the rhythm rolling!",
        "Tally's climbing nicely — {questCur}/{questMax} {questTarget} settled and accounted for.",
        "Only {questLeft} more {questTarget} standing between us and a cold mug!",
        "Mark {questCur}/{questMax} on the slate for {questTarget}; good honest work.",
        "Chipping away at {questTarget} — just {questLeft} left to send packing.",
    },
    Collect = {
        "Tucked another {questTarget} safe into the pack — fine find!",
        "That {questTarget} goes straight in the satchel; every bit counts.",
        "Found a prime piece of {questTarget} — luck's smiling on us today.",
        "Stashed that {questTarget} snug and dry; onward to the next!",
        "Count stands at {questCur}/{questMax} for {questTarget} — satchel's getting heavier!",
        "Just {questLeft} more {questTarget} to gather and we can call this haul square.",
        "Chalk up {questCur}/{questMax} {questTarget}; steady hands fill the sack.",
        "Almost got the lot — only {questLeft} {questTarget} shy of a full tally.",
    },
    SlayComplete = {
        "That's the last of the {questTarget} sorted! Time to wipe the dust off our sleeves.",
        "Every last {questTarget} accounted for — clean work from start to finish!",
        "Tally's full on {questTarget}! Couldn't have carved a tidier finish myself.",
        "Done and dusted with {questTarget} — the road can breathe easy again.",
        "Not another {questTarget} needed! Let's head back and collect our due.",
        "Job's squared on {questTarget}; that calls for a celebratory stretch and a hearty grin!",
    },
    CollectComplete = {
        "Pack's brimful of {questTarget} — every last piece gathered and accounted for!",
        "Got the whole bundle of {questTarget}! Not a single bit missing.",
        "That's the final {questTarget} tucked away — tidy haul if ever I saw one.",
        "Full count of {questTarget} secured! Time to haul this lot back in triumph.",
        "Satchel's singing with a complete set of {questTarget} — job well done!",
        "All the {questTarget} we were asked for, wrapped up neat as a tavern tab paid in full.",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}

ns.QuestReadyQuips.Attitude.DWARF = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "Wrapped up '{questTitle}' neat and tidy — time to report back to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is in the bag; {questTurnIn} will be mighty glad to see us." },
        { req = { "questTitle", "questTurnIn" }, t = "Square work on '{questTitle}'! Let's bring the good word to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Nothing left to do on '{questTitle}' but collect our coin from {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Finished '{questTitle}' without a hitch — onward to {questTurnIn} for a handshake and a reward!" },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is settled; let's stride over to {questTurnIn} before our boots cool off." },
        { req = { "questTitle", "questTurnIn" }, t = "Mark '{questTitle}' complete! {questTurnIn} owes us a fair cheer for this one." },
        { req = { "questTitle", "questTurnIn" }, t = "That puts the lid on '{questTitle}' — let's haul the news straight to {questTurnIn}." },
    },
    General = {
        { req = "questTitle", t = "That's '{questTitle}' squared away — honest labor and a clean finish!" },
        { req = "questTitle", t = "Done and dusted with '{questTitle}'! Ready to turn this charge in." },
        { req = "questTitle", t = "Check '{questTitle}' off the ledger; we earned our supper on that one." },
        { req = "questTitle", t = "'{questTitle}' is wrapped up tighter than a keg lid — time to claim our reward!" },
        { req = "questTitle", t = "Grand work seeing '{questTitle}' through! Let's head back and settle accounts." },
        { req = "questTitle", t = "Nothing left hanging on '{questTitle}' — chalk up another fine day's work." },
        { req = "questTitle", t = "'{questTitle}' is finished and fair; my purse is already humming for the payout." },
        { req = "questTitle", t = "Put a proud stamp on '{questTitle}' — now let's go collect what's owed!" },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}

ns.AtmosphereQuips.Attitude.DWARF = {
    DAWN = {
        "Crisp morning light spilling over {zone} — smells like fresh bread and honest adventure!",
        "Sunrise hits the hills like gold from a smelter; grand morning to stretch the legs.",
        "First light's breaking bright and clear — the early boot catches the best road!",
    },
    DUSK = {
        "Amber sky settling over {zone}; just the hour a tavern lantern starts looking mighty friendly.",
        "Long shadows and cooling air — the finest time of day to wind down a stout march.",
        "Sun's tucking itself behind the ridge; feels like time for warm stew and tall tales.",
    },
    NIGHT = {
        "Bright stars overhead and quiet trails across {zone} — keep yer wits sharp and yer cloak snug.",
        "Night air's got a lively bite to it; good thing stout company keeps the chill away.",
        "Moonlight turns every ridge into silver — grand hour for a watch or a quiet song.",
    },
    SNOW = {
        "Crisp frost and crunching snow in {zone} — nothing wakes the blood up faster!",
        "Let the flurries blow! A brisk winter wind only makes the tavern fire sweeter later.",
        "White drifts as far as the eye can see; lace yer boots tight and enjoy the chill!",
    },
    DESERT = {
        "Blistering sun over {zone} — I'd trade half my pack for a cellar-cold tankard right now.",
        "Dry grit in every seam and heat shimmering off the dunes; keep yer canteen close!",
        "Sand's honest in its own fierce way, though a shady rock wouldn't go amiss.",
    },
    SWAMP = {
        "Muck up to the ankles in {zone}, and the air's thick enough to chew — press on!",
        "Squishy ground and croaking reeds; I'll need a stiff brush for these boots tonight.",
        "Fog hangs low over the mire, yet there's a wild grit to this bog all the same.",
    },
    JUNGLE = {
        "Steaming vines and chattering canopies in {zone} — loud as a crowded feast hall!",
        "Thick green everywhere ye look; keep a keen eye where the branches sway.",
        "Air's warm as a baker's oven under these leaves, and twice as lively!",
    },
    COAST = {
        "Salt spray and wheeling gulls along {zone} — clears the lungs right out!",
        "Listen to that surf hammering the shore; steady rhythm as a smithy hammer.",
        "Brisk sea breeze off the waves makes a body crave grilled fish and a hearty pint.",
    },
    FOREST = {
        "Tall timber and dappled shade through {zone} — grand country for a long stride.",
        "Pine needles underfoot and birdsong overhead; feels peaceful enough to whistle along.",
        "Deep woods smell of resin and rich earth — stout shelter from sun and wind alike.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}

ns.AttitudeQuips.DWARF = {
    EAT_FULL = {
        "Stomach's singing a happy tune — fed, warm, and fit for another ten leagues!",
        "That hit the spot square in the center! Ready to shoulder whatever comes next.",
        "Nothing restores a body's cheer quite like a proper meal eaten unhurried.",
        "Full belly, steady hands, and bright spirits — point me at the next hillside!",
        "Cleaned the plate down to the glaze; I've got the vigor of a fresh-stoked furnace now.",
        "Good victuals turn hard miles into easy strides — let's get moving!",
        "Warmth right down to my toes; that feast put fresh iron in my backbone.",
        "No more grumbling from the midsection — I'm braced and ready for rough company.",
        "Hearty fare well savored! I could lift a wagon axle after a spread like that.",
        "Rations did their honest duty; feeling stout enough to march till sundown.",
        "That's the grandest fuel a traveler can ask for — refreshed and raring to go!",
        "Every crumb accounted for and every ounce of grit restored — onward!",
    },
    DRINK_FULL = {
        "Thirst banished and mind sharp as flint — back in fine form!",
        "A cool draught clears the head faster than a mountain breeze.",
        "Wits bright, throat eased, and spirit brimful — ready for the next stretch!",
        "Cork the flask! That drink set my bearings straight and steady.",
        "Feels like fresh spring water running through my veins — clear-headed and keen!",
        "Nothing beats a proper sip to steady the hand and lift the outlook.",
        "Refreshed and sharp-eyed again; let's see what mischief waits up the bend.",
        "Parched no longer — my head's clear as a ringing anvil bell.",
        "Good drink restores the spark without weighing down the boots; onward!",
        "Every drop counted; feeling crisp, calm, and ready to trade blows or banter.",
        "That settled the road dust for good — spirits high and focus razor-sharp!",
        "Well-watered and wide awake! Bring on whatever the trail's hiding.",
    },
    CONVERSATION_STARTER = {
        "If we struck a vein of pure gold tomorrow, what's the first foolish thing ye'd buy?",
        "What's the finest tavern stew ye've ever eaten, and how many miles would ye walk for another bowl?",
        "Ever met a monster so loud ye felt tempted to buy it a drink just to hear its story?",
        "What song gets yer boots tapping fastest when the road stretches past sunset?",
        "Would ye rather camp under a starry frost or squeeze into a noisy inn with a leaky roof?",
        "What's the stubbornest scar ye carry, and is the tale behind it worth a round of ale?",
        "If ye could trade all this marching for one quiet craft, what trade would ye pick up?",
        "Have ye ever crossed a bridge that creaked loud enough to make ye reconsider yer life's choices?",
        "Which tastes sweeter after a long day: roasted meat over embers, or a cold mug in a warm hall?",
        "What's the strangest trinket ye've ever hauled back from the wilds and refused to sell?",
        "Do ye trust a smooth-talking merchant with clean boots, or a muddy tracker who barely speaks?",
        "If someone carved a statue of our company, what heroic pose would ye insist on?",
        "What's the closest scrape ye've ever laughed about once the dust settled?",
        "Dark stout, crisp cider, or spiced mead — what's yer honest pick when the work's done?",
        "Ever wandered into a region just to see what lay behind the next ridge?",
        "What's one bit of road advice ye'd pass along to a green recruit setting out today?",
        "Would ye rather outsmart a dragon over a riddle or outlast a blizzard beside a tiny blaze?",
        "Who taught ye the finest trick ye use when things get hairy out in the wilds?",
        "What's the grandest sunrise ye've watched from a camp rolled out in the dirt?",
        "If we opened a wayside inn together someday, what grand name would ye hang over the door?",
    },
    SKILL_MILESTONE = {
        "Steady practice pays off every time — feels grand getting sharper! ({skill} {skillRank})",
        "Look at that clean handiwork! Hard grit turns rough tries into fine craft. ({skill} {skillRank})",
        "Another honest rung climbed on the ladder of mastery! ({skill} {skillRank})",
        "My hands are learning tricks they didn't know at dawn — cheers to progress! ({skill} {skillRank})",
        "That's the rhythm! Every spark and sweat-drop counts toward a finer trade. ({skill} {skillRank})",
        "Not half bad, if I may boast a wee bit — craft's coming along stoutly! ({skill} {skillRank})",
        "Patience and elbow grease never steer a body wrong. ({skill} {skillRank})",
        "Getting smoother with every try; soon I'll be putting the old masters on notice! ({skill} {skillRank})",
        "Mark another stride in the workshop ledger — solid improvement! ({skill} {skillRank})",
        "A true craft takes time to temper, and this edge is gleaming nicely now. ({skill} {skillRank})",
        "Feel that click of real know-how settling into place! ({skill} {skillRank})",
        "Honest work rewarded with honest skill — I'll drink to that tonight! ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "Stouter, sharper, and ready for bigger tales to tell at the taproom! (Level {level})",
        "Hear that ring of seasoned grit? Every league behind me just paid its dividend! (Level {level})",
        "Another milestone hammered home — feeling twice as hearty as yesterday! (Level {level})",
        "Raise a cup to hard roads and steady growth; I'm just warming up! (Level {level})",
        "Can feel the strength settling deep into my stride — bring on tougher country! (Level {level})",
        "From green boots to seasoned grit, step by stubborn step! (Level {level})",
        "That's a milestone worth a roasted haunch and a loud chorus tonight! (Level {level})",
        "Tempered by trail dust and triumph alike — standing prouder in spirit today! (Level {level})",
        "Not a bad day's seasoning at all; the frontier better keep its guard up! (Level {level})",
        "Every scrap taught me something, and now it's all ringing true! (Level {level})",
        "Chalk up a proud new chapter on the road — stout heart, brighter fire! (Level {level})",
        "Growing into a legend one honest mile at a time! (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}

ns.AuctionQuips.AttitudePriced.DWARF = {
    { req = { "auctionItem", "auctionPrice" }, t = "Sold {auctionItem} for {auctionPrice}! That's the sweetest clink of coin this side of payday." },
    { req = { "auctionItem", "auctionPrice" }, t = "Fair bargain struck — {auctionItem} fetched {auctionPrice}, and the tavern tab's safe tonight!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Somebody spotted honest quality in {auctionItem} and laid down {auctionPrice} for it!" },
    { req = { "auctionItem", "auctionPrice" }, t = "{auctionPrice} in the purse for {auctionItem} — nothing beats a brisk day at the trade hall." },
    { req = { "auctionItem", "auctionPrice" }, t = "Parted ways with {auctionItem} for a tidy {auctionPrice}; may it serve its new owner stoutly!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Hammer fell and {auctionItem} brought home {auctionPrice} — grand haul for the coffers!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Good coin for good goods: {auctionItem} moved clean for {auctionPrice}!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Weighing my pouch heavier by {auctionPrice} thanks to {auctionItem} — drinks are looking promising!" },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}

ns.InnBindQuips.AttitudeMoved.DWARF = {
    { req = { "hearth", "prevHome" }, t = "Shifted my stone from {prevHome} to {hearth} — new taproom, same hearty thirst!" },
    { req = { "hearth", "prevHome" }, t = "Fond memories back at {prevHome}, yet {hearth} looks mighty welcoming for my boots." },
    { req = { "hearth", "prevHome" }, t = "Trading the rafters of {prevHome} for a fresh hearth at {hearth}; pour me a welcome pint!" },
    { req = { "hearth", "prevHome" }, t = "Bid farewell to {prevHome} for now — {hearth} is where I'll hang my pack and warm my heels." },
    { req = { "hearth", "prevHome" }, t = "Good nights spent at {prevHome}, no doubt, but {hearth} suits the roads ahead even better." },
    { req = { "hearth", "prevHome" }, t = "Moved my berth over from {prevHome} to {hearth}; let's see how the ale holds up here!" },
    { req = { "hearth", "prevHome" }, t = "No hard feelings toward {prevHome}, yet {hearth} has a fine fire calling my name." },
    { req = { "hearth", "prevHome" }, t = "New home base claimed at {hearth}! Keep a warm corner for me anyway, {prevHome}." },
}

-- =========================================================================
-- ATTITUDE PACK: NIGHTELF
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.NIGHTELF = {
    Campfire = {
        "Amber sparks drift upward beside {partyMember}, trading soft secrets with the gathering dusk.",
        "Warmth settles easily around this hearth; even {zone} grows gentler when {partyMember} tends the flame.",
        "Cedar smoke curls into the twilight, offering {partyMember} a quiet pause from the road.",
        "Under this small circle of light, {partyMember}, the shadows of {subzone} seem content to wait.",
        "Kindling crackles in an unhurried rhythm—sit a spell, {partyMember}, and let the embers keep watch.",
        "Every trail earns its stillness eventually, and {partyMember} chose a fine hollow for the blaze.",
        "Firelight softens the sharp edges of the evening; draw near, {partyMember}, while the coals glow bright.",
        "A modest hearth answers the chill of {zone} far better than haste ever could, {partyMember}.",
        "Watch how the moths circle our blaze, {partyMember}—even wild things recognize a peaceful truce.",
        "Ash and pine scent the night air nicely; breathe easy beside the warmth, {partyMember}.",
        "No hurry waits in the dark tonight, {partyMember}, only steady flames and a clear sky above.",
        "Listening to dry wood pop beneath the stars with {partyMember} makes {subzone} feel almost serene.",
    },
    Food = {
        "Simple fare shared with {partyMember} carries more grace than any gilded feast.",
        "Savory steam rises in the cool air—you brought generous provisions, {partyMember}.",
        "Nothing mends a weary stride like warm bread and calm company beside {partyMember}.",
        "Breaking bread together slows the rushing world for a blessed moment, {partyMember}.",
        "A thoughtful spread, {partyMember}; even the wind seems to linger for the aroma.",
        "Good rations honor the road ahead, and {partyMember} clearly packs with quiet wisdom.",
        "There is a peaceful art to dining beneath open skies alongside {partyMember}.",
        "Thank you for setting out this meal, {partyMember}—sustenance tastes finer when unhurried.",
    },
    EatStart = {
        "Take your time with that meal, {partyMember}; the wilds will still be here when the plate is clear.",
        "Dine in peace, {partyMember}, while I keep a quiet eye on the tree line.",
        "Savor every bite, {partyMember}—no trail worth walking demands a hurried supper.",
        "Settle into the grass and eat freely, {partyMember}; I will mind the hush around us.",
        "A calm meal first, {partyMember}, and the road afterward in its own proper season.",
        "Enjoy your provisions, {partyMember}; haste has a dreary way of spoiling honest fare.",
    },
    DrinkStart = {
        "Sip slowly, {partyMember}, and let cool water quiet the dust of the march.",
        "I will hold the stillness while you drink, {partyMember}; draw deeply from the flask.",
        "Take an unhurried draught, {partyMember}—even mountain springs do not rush their flow.",
        "Pause and let your spirit drink its fill, {partyMember}; the shadows can wait a few heartbeats.",
        "Cool refreshment first, {partyMember}; I shall watch the horizon until your cup is dry.",
        "There is no storm pressing at our heels, {partyMember}, so savor your drink in peace.",
    },
    EatFull = {
        "Color and steadiness return to your step, {partyMember}; we are poised to walk again.",
        "Well nourished and serene—lead on whenever the path calls to you, {partyMember}.",
        "That meal served you kindly, {partyMember}; your stance already looks light as willow leaves.",
        "Your strength sits cleanly upon you once more, {partyMember}. Shall we follow the wind?",
        "Refreshed from the hearth and ready for the wilds—good to see you whole, {partyMember}.",
        "Now that hunger is laid to rest, {partyMember}, the trail ahead feels effortless.",
    },
    DrinkFull = {
        "Clarity gleams in your bearing again, {partyMember}; your spirit is brimming and calm.",
        "Your arcane well runs deep and still once more, {partyMember}—ready when you are.",
        "A quiet tide of focus has returned to you, {partyMember}; let us resume our walk.",
        "Restored like rain-fed moss after drought, {partyMember}. The road awaits our stride.",
        "Serenity and power sit in balanced harmony around you now, {partyMember}.",
        "Your reserves feel steady as starlight again, {partyMember}; guide us onward.",
    },
    LevelUp = {
        "A brighter star seems to kindle above your stride today, {partyMember}—well earned. (Level {level})",
        "Seasons pass quietly, yet {partyMember} just bloomed into deeper mastery before our eyes. (Level {level})",
        "Grace and hard-won wisdom gather effortlessly around {partyMember} now. (Level {level})",
        "Observe how the air itself answers a steadier hand—my warm congratulations, {partyMember}. (Level {level})",
        "Another ring added to a strong timber; walk proudly in your new poise, {partyMember}. (Level {level})",
        "Patience bears luminous fruit, and {partyMember} wears this fresh strength beautifully. (Level {level})",
        "Every trial along our path sharpened {partyMember} for this quiet ascent. (Level {level})",
        "Starlight favors the steadfast, {partyMember}—may this new chapter unfold gently for you. (Level {level})",
    },
    Travel = {
        "The road through {zone} unwinds smoothly when {partyMember} sets such a steady cadence.",
        "Light footsteps carry far; walking beside {partyMember} turns a long march into meditation.",
        "Follow the silver hush of the wind, {partyMember}, and {zone} will show us its kinder lanes.",
        "Miles soften into mere whispers when shared with a calm traveler like {partyMember}.",
        "Keep your eyes on the distant ridge, {partyMember}—the horizon invites us onward.",
        "Even thorny stretches of {zone} feel manageable with {partyMember} pacing the vanguard.",
        "Every bend in this path holds a quiet wonder; glad to trace it alongside {partyMember}.",
        "We move like drifting cloud-shadow across the earth, {partyMember}, unhurried yet sure.",
    },
    Transport = {
        "Salt breeze and creaking timber suit a quiet voyage beside {partyMember}.",
        "Hold fast to the rail, {partyMember}; whether hull, airship, or iron car, this crossing shall pass swiftly.",
        "Watching distant shores shrink behind us feels strangely soothing with {partyMember} aboard.",
        "Engines hum and ropes sing, yet {partyMember} keeps the calm of a still lagoon.",
        "Let the tides and winds carry our weight for a while, {partyMember}; even wanderers deserve a smooth passage.",
        "Step lightly onto the gangplank, {partyMember}—fresh skies await on the far side of this crossing.",
    },
    Hearthstone = {
        "May the soft glow of your hearthstone carry you gently homeward, {partyMember}.",
        "Until our trails weave together beneath another moon, fare smoothly, {partyMember}.",
        "Go with stillness at your back and warm lantern-light awaiting your arrival, {partyMember}.",
        "The stone hums its quiet summons—parting is merely a pause between stars, {partyMember}.",
        "Safe passage through the shimmer, {partyMember}; may rest greet you at the threshold.",
        "Walk softly into the glow, {partyMember}, and carry peace back to your hearth.",
    },
    Polymorph = {
        "How remarkably serene that fierce foe looks in wool—leave the poor lamb undisturbed, {partyMember}.",
        "A graceful bit of transmutation, {partyMember}; let us not startle our fleecy guest awake.",
        "Violence softened into quiet grazing—best keep blades clear of that sheep, {partyMember}.",
        "That creature seems far happier chewing clover, {partyMember}; pray let it dream a while longer.",
        "Clever craft, {partyMember}. A gentle hush around the pasture, lest we break the spell.",
        "From fury to soft fleece in a heartbeat—respect the wool's truce until we are ready, {partyMember}.",
    },
    Cannibalize = {
        "Nature recycles all things in time, {partyMember}, though you certainly hasten the season.",
        "A stark ritual of renewal, {partyMember}—I shall gaze peacefully at the treetops while you finish.",
        "Even the battlefield returns what was borrowed, {partyMember}, unsettling as the table manners appear.",
        "Cycle and sustenance take curious forms across Azeroth; take your quiet fill, {partyMember}.",
        "I admire your practical reverence for waste not, want not, {partyMember}, if only from a polite distance.",
        "The earth claims the fallen slowly, {partyMember}; clearly you prefer a brisker harvest.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.NIGHTELF = {
    Direct = {
        "Cool silver grace flows where pain once lingered—my deepest thanks, {healerName}.",
        "Your mending light settles like evening dew upon scorched leaves, {healerName}.",
        "A steady breath returns to my chest; you weave mercy with quiet mastery, {healerName}.",
        "Wounds hush beneath your touch, {healerName}, as effortlessly as moonlight calming rough water.",
        "Grateful for your watchful care, {healerName}; the sting vanished before it could take root.",
        "Your restorative craft brings a gentle stillness to the fray, {healerName}.",
        "Peace and vigor answer your call at once—thank you kindly, {healerName}.",
        "Every bruise yields softly to your art, {healerName}; I walk lighter for your grace.",
    },
    CombatSave = {
        "Twilight nearly closed over my sight until your brilliance pulled me shoreward, {healerName}.",
        "That thread between breath and silence grew razor-thin—bless your swift intervention, {healerName}.",
        "You caught my spirit at the very edge of dusk, {healerName}; I owe you this heartbeat.",
        "Just as the dark leaned in, your radiance turned it aside—remarkable poise, {healerName}.",
        "Few hands stay that calm when the storm crests; thank you for anchoring me, {healerName}.",
        "A heartbeat more and the stars would have claimed me—forever grateful, {healerName}.",
    },
    ShieldOrHot = {
        "A luminous veil rests lightly over my shoulders—thoughtful foresight, {healerName}.",
        "Soft renewal ripples steadily through my pulse; thank you for the lingering balm, {healerName}.",
        "Your quiet ward wraps around me like mist over sheltered reeds, {healerName}.",
        "Warmth hums patiently beneath my armor, keeping harm at bay—well woven, {healerName}.",
        "Such gentle protection lets me stride into the thicket without tremor, {healerName}.",
        "I feel your steady blessing knitting every scrape before it deepens—much obliged, {healerName}.",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.NIGHTELF = {
    NamedStranger = {
        "Starlight brighten your path, {bufferName}—your {buffName} settles over me like a kind wind.",
        "A passing traveler bearing {buffName} is a rare grace; my warm thanks, {bufferName}.",
        "How thoughtfully woven, {bufferName}. I shall carry {buffName} with gratitude along the road.",
        "Quiet generosity makes the wilds kinder—thank you for bestowing {buffName}, {bufferName}.",
        "May your own journey unfold gently, {bufferName}, in return for this gift of {buffName}.",
        "Unasked kindness shines brightest under open skies; grateful for {buffName}, {bufferName}.",
        "Your {buffName} hums with serene strength, {bufferName}—safe travels beneath the moons.",
        "A brief crossing of paths, yet {bufferName} left the lingering balm of {buffName} behind.",
    },
    General = {
        "A hush of {buffName} settles around my steps—my gratitude to whoever shared such grace.",
        "Blessings given freely along the trail feel like silver rain; thank you for {buffName}.",
        "Warmth and steadiness arrive with {buffName}—may the winds favor my generous benefactor.",
        "The road feels noticeably lighter under the gentle veil of {buffName}.",
        "Someone lent a quiet shimmer of {buffName} to my stride; peace walk with you, stranger.",
        "Unexpected goodwill is the finest lantern—appreciative of this lingering {buffName}.",
        "A soft echo of {buffName} lingers in the air around me; truly a kind gesture.",
        "Strength shared without asking honors every traveler; grateful for {buffName}.",
        "Like dew settling before sunrise, {buffName} arrives softly and leaves me renewed.",
        "Whoever wove {buffName} upon my shoulders has my quiet thanks and fair wishes.",
        "Such calm artistry in {buffName}—I shall put this boon to serene and worthy use.",
        "Kindness travels faster than rumor on these roads; many thanks for {buffName}.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.NIGHTELF = {
    "Not yet—this bounty asks for deeper patience, around {reqSkill} {reqRank}, before it yields cleanly.",
    "Haste would only bruise what the earth offered; I need {reqSkill} {reqRank} to harvest it rightly.",
    "The wilds keep their finest treasures for seasoned hands—{reqSkill} {reqRank} must come first.",
    "My touch lacks the quiet certainty required here; {reqSkill} {reqRank} will open this gift in time.",
    "Better to leave it whole than spoil it clumsily without {reqSkill} {reqRank}.",
    "Patience teaches every craft; once my {reqSkill} reaches {reqRank}, I shall return with lighter hands.",
    "Earth and branch resist an unready grasp—this calls for the poise of {reqSkill} {reqRank}.",
    "A gentle reminder that mastery blooms slowly: I am still short of {reqSkill} {reqRank}.",
    "This prize sleeps beyond my present reach until {reqSkill} {reqRank} steadies my wrist.",
    "No harm in bowing to a wiser season; I will gather here when {reqSkill} {reqRank} is mine.",
    { req = "gatherTarget", t = "{gatherTarget} holds its secrets tightly—I will need {reqSkill} {reqRank} to coax it free." },
    { req = "gatherTarget", t = "Touching {gatherTarget} before attaining {reqSkill} {reqRank} would only mar its grace." },
    { req = "gatherTarget", t = "Still too delicate for my present craft; {gatherTarget} waits patiently for {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "I leave {gatherTarget} undisturbed for now—{reqSkill} {reqRank} will grant the gentler hand it deserves." },
    { req = "gatherTarget", t = "Even {gatherTarget} tests a wanderer's humility; come back with {reqSkill} {reqRank}, says the earth." },
    { req = "gatherTarget", t = "My tools hesitate over {gatherTarget}; clearly {reqSkill} {reqRank} is the threshold of respect here." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.NIGHTELF = {
    Slay = {
        "Another {questTarget} falls silent, and the surrounding air breathes a shade easier.",
        "Rest comes swiftly for {questTarget}; balance nudges closer with each quiet strike.",
        "Shadow recedes a pace as {questTarget} yields to the stillness.",
        "Measured steps and calm resolve thin the ranks of {questTarget} steadily.",
        "That marks {questCur}/{questMax} for {questTarget}—measured progress beneath a patient sky.",
        "Only {questLeft} left among {questTarget} before peace returns to this stretch.",
        "Calmly tallied: {questCur}/{questMax} {questTarget} laid to rest along the path.",
        "With {questLeft} more {questTarget} remaining, the dusk already feels less troubled.",
    },
    Collect = {
        "Tucked safely away—{questTarget} gathered cleanly without disturbing the hush around it.",
        "Another {questTarget} claimed; careful eyes rarely walk away empty-handed.",
        "Little by little, {questTarget} accumulates in my satchel like fallen silver needles.",
        "Fortunate find—this {questTarget} brings our errand smoothly closer to completion.",
        "The tally stands at {questCur}/{questMax} {questTarget}, gathered with unhurried care.",
        "Just {questLeft} more {questTarget} to seek before this search may rest.",
        "Neatly accounted for: {questCur}/{questMax} {questTarget} nestled safely in my pack.",
        "Only {questLeft} {questTarget} still hiding out in the wilds; patience will uncover them.",
    },
    SlayComplete = {
        "The last {questTarget} has fallen quiet; harmony settles back across the clearing.",
        "Our vow regarding {questTarget} is fulfilled—sheathe steel and let the wind speak again.",
        "No more {questTarget} need trouble this ground; the work is cleanly finished.",
        "Silence returns where {questTarget} once prowled; that task sits complete at last.",
        "Every required {questTarget} has met its quiet end—time to turn our gaze homeward.",
        "Balance rests restored where {questTarget} lingered; a serene close to this trial.",
    },
    CollectComplete = {
        "Every last {questTarget} lies safely gathered; my satchel feels heavier with quiet satisfaction.",
        "The search for {questTarget} is complete—nothing more need be taken from these wilds.",
        "All {questTarget} accounted for, neat as constellations in a winter sky.",
        "Sufficient {questTarget} now rests in my keeping; let us carry our findings back.",
        "Patience rewarded at last: the full measure of {questTarget} is safely in hand.",
        "Our harvest of {questTarget} stands finished, leaving the land in peace behind us.",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.NIGHTELF = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "The thread of '{questTitle}' is woven whole—time to bring quiet word back to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Nothing remains undone for '{questTitle}'; let us glide back toward {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Satisfying to see '{questTitle}' finished—{questTurnIn} will welcome the news." },
        { req = { "questTitle", "questTurnIn" }, t = "Our work on '{questTitle}' rests complete; the road now bends peacefully toward {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "With '{questTitle}' settled cleanly, I shall carry our report straight to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "A calm finish to '{questTitle}'. Let us not keep {questTurnIn} waiting beneath the passing hours." },
        { req = { "questTitle", "questTurnIn" }, t = "Every charge of '{questTitle}' stands honored—onward to {questTurnIn} with light feet." },
        { req = { "questTitle", "questTurnIn" }, t = "Peacefully concluded: '{questTitle}' awaits only a closing word from {questTurnIn}." },
    },
    General = {
        { req = "questTitle", t = "'{questTitle}' has reached its natural close—time to return and lay the charge to rest." },
        { req = "questTitle", t = "A quiet sense of closure settles over '{questTitle}'; ready to bring word back." },
        { req = "questTitle", t = "Every thread of '{questTitle}' now lies neatly tied and ready for its keeper." },
        { req = "questTitle", t = "Completed in good season: '{questTitle}' asks only for our return journey now." },
        { req = "questTitle", t = "With '{questTitle}' fulfilled, the road back should feel lighter beneath our boots." },
        { req = "questTitle", t = "Nothing further lingers on '{questTitle}'; let us deliver word while the air stays clear." },
        { req = "questTitle", t = "Patience saw '{questTitle}' cleanly through—time to claim our quiet conclusion." },
        { req = "questTitle", t = "The final note of '{questTitle}' has sounded; onward to report our success." },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.NIGHTELF = {
    DAWN = {
        "Pale rose spills across the ridge of {zone}, waking the dew without a sound.",
        "First light brushes the eastern clouds, turning lingering shadows into silver mist.",
        "Morning arrives gently here—even the birds tune their notes softly at this hour.",
    },
    DUSK = {
        "Violet twilight folds slowly over {zone}, inviting the earliest stars to appear.",
        "Daylight exhales its last amber glow, leaving the breeze cool and fragrant.",
        "Between sun and moon lies this hush, when every silhouette grows poetic.",
    },
    NIGHT = {
        "Silver starlight drapes across {zone} like woven silk over sleeping stones.",
        "Night reveals what the bright noon hides—soft owl-calls, drifting fireflies, and calm sky.",
        "Under this quiet canopy of stars, the whole world slows to a gentler heartbeat.",
    },
    SNOW = {
        "Fresh snow hushes every footfall across {zone}, wrapping the earth in pale stillness.",
        "Crystalline frost sparkles along the branches like fallen pieces of moonlight.",
        "Cold air sharpens the mind cleanly; breath drifts upward like winter incense.",
    },
    DESERT = {
        "Wind-carved dunes shift like slow tides beneath the vast sky of {zone}.",
        "Even the dry sands hold a quiet dignity once you stop fighting the heat.",
        "Sun-bleached stone and distant mirages teach a traveler to treasure every shadow.",
    },
    SWAMP = {
        "Lantern-mist clings low to the reeds of {zone}, humming with unseen twilight life.",
        "Dark water mirrors the drooping boughs in eerie, unhurried symmetry.",
        "Moss and wet earth scent the gloom heavily—step lightly where the roots run shallow.",
    },
    JUNGLE = {
        "Emerald canopies filter the light of {zone} into shifting pools of warm jade.",
        "Thick vines and hidden blossoms breathe a wild, ancient rhythm all around us.",
        "Beneath these towering fronds, every rustle carries the pulse of untamed life.",
    },
    COAST = {
        "Tides whisper endlessly against the shore of {zone}, smoothing stone and worry alike.",
        "Salt spray cools the brow while gulls trace lazy crescents above the surf.",
        "Listening to waves fold onto the sand makes time itself feel pleasantly boundless.",
    },
    FOREST = {
        "Tall boughs sigh overhead in {zone}, cradling cool shadow and dappled gold.",
        "Pine resin and soft moss welcome weary boots far better than cobbles ever could.",
        "Among old trunks and whispering ferns, stillness feels less like absence and more like song.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.NIGHTELF = {
    EAT_FULL = {
        "Warmth and calm steadiness return—ready to resume the trail.",
        "Hunger hushes cleanly, leaving my stride light and unhurried once more.",
        "Simple nourishment restores both body and quiet focus; onward we go.",
        "Well fed and settled like still water beneath evening boughs.",
        "That meal grounded me nicely—the road ahead looks welcoming again.",
        "Strength gathers smoothly back into my limbs; time to move.",
        "Satisfied without heaviness—the wilds call, and my step answers lightly.",
        "Restored and poised; no need to linger further at the camp.",
        "A peaceful repast leaves the spirit clear for whatever waits past the bend.",
        "Every trace of weariness has faded with the last crumb—ready to walk.",
        "Nourished and serene, with fresh patience for the miles ahead.",
        "My vigor sits balanced and whole again; let the path unfold.",
    },
    DRINK_FULL = {
        "Clarity brims quietly within once more—my spirit is refreshed and steady.",
        "Like a moonlit pool refilled by mountain rain, my focus stands whole.",
        "Cool calm settles through my veins; ready to weave again whenever needed.",
        "Thirst fades and quiet power returns in measured, luminous tides.",
        "My wellspring runs deep and tranquil again—no haze remains.",
        "Restored to serene lucidity; the air itself feels sharper around me.",
        "That draught mended every dry corner of my focus—ready to proceed.",
        "Balance and resonance hum evenly within me once more.",
        "Fresh stillness fills my spirit from rim to rim; let us continue.",
        "Arcane and quiet breath align smoothly again—my cup is done.",
        "Refreshed as fern fronds after mist; I am ready for the journey.",
        "A steady current of calm energy answers my call once more.",
    },
    CONVERSATION_STARTER = {
        "Do you ever pause at twilight just to hear which creature sings first?",
        "Which quiet corner of Azeroth still lingers in your memory when the road grows loud?",
        "Have you noticed how starlight changes the temper of even the roughest pass?",
        "When the camp grows hushed, would you rather hear crackling embers or wind in the needles?",
        "What small beauty surprised you most along our travels today?",
        "If you could watch one dawn from any high ridge in the world, where would you stand?",
        "Between crumbling stone ruins and untouched glades, which holds the deeper peace for you?",
        "Tell me, what scent lets you know instantly that you have wandered far from city cobbles?",
        "Ever followed a forest path simply because the shadows fell prettily across it?",
        "Could autumn dusk or early spring mist be the season that softens your spirit most?",
        "Is it fanciful to wonder whether the tides remember every vessel that has crossed them?",
        "Along a weary stretch of road, what quiet habit keeps your heart steady?",
        "Look above—have you spotted a constellation lately that seemed to walk right beside our camp?",
        "Where sits the calmest tavern or clearing you have rested in across all your miles?",
        "Would you say you listen more closely to spoken words, or to the silences between them?",
        "Suppose haste vanished from Azeroth for a single evening—how would you spend the quiet?",
        "Of distant surf, owl-song, and rain on leaves, which wild sound puts you at ease fastest?",
        "Might you carry some small keepsake simply because it reminds you of gentler skies?",
        "How often have you watched mist lift off a lake and felt time pause for a breath?",
        "Out past the busy roads, what quiet lesson has the wilderness taught you that no tome could?",
    },
    SKILL_MILESTONE = {
        "Patience shapes the hand quietly, until craft flows like clear water. ({skill} {skillRank})",
        "Another gentle step toward mastery, earned one careful breath at a time. ({skill} {skillRank})",
        "My touch grows surer with each passing season of practice. ({skill} {skillRank})",
        "Small refinements gather like dew until suddenly the art shines brighter. ({skill} {skillRank})",
        "How soothing it feels when awkward effort finally settles into quiet grace. ({skill} {skillRank})",
        "Discipline rewarded without clamor—merely steadier hands and clearer sight. ({skill} {skillRank})",
        "The craft answers more willingly now, as though we have learned each other's rhythm. ({skill} {skillRank})",
        "Every misstep along the way smoothed the path to this calm milestone. ({skill} {skillRank})",
        "Practice deepens like old roots, unseen until the branches stand taller. ({skill} {skillRank})",
        "A finer poise settles into my work today, quiet and enduring. ({skill} {skillRank})",
        "Time and attention rarely fail a willing apprentice—pleased with this stride. ({skill} {skillRank})",
        "Delicate work yields far more softly to an unhurried wrist now. ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "A quiet resonance settles over my stride, bright as a newly risen star. (Level {level})",
        "The miles behind me have distilled into calmer strength and sharper grace. (Level {level})",
        "Growth arrives softly when one walks with open eyes—grateful for this step. (Level {level})",
        "Like a sapling reaching clearer light above the brambles, my footing feels surer. (Level {level})",
        "Every shadow weathered along the trail has lent a steadier poise to my spirit. (Level {level})",
        "A luminous hush marks this ascent; I carry the new weight lightly. (Level {level})",
        "Time shapes stone and traveler alike, leaving something calmer and stronger behind. (Level {level})",
        "Fresh clarity blooms within my stance—ready for deeper woods and wider skies. (Level {level})",
        "Not triumph, merely quiet readiness for whatever lies beyond the next mist. (Level {level})",
        "My resolve rings clearer today, tempered gently by road, rain, and starlight. (Level {level})",
        "Another turning of the wheel, met with steady breath and grateful eyes. (Level {level})",
        "Wisdom and vigor fall into closer harmony with every passing horizon. (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.NIGHTELF = {
    { req = { "auctionItem", "auctionPrice" }, t = "The market hums softly in my favor—{auctionItem} found a new keeper for {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "A graceful exchange: {auctionItem} departs my care, leaving {auctionPrice} in quiet return." },
    { req = { "auctionItem", "auctionPrice" }, t = "Everything flows onward in its season—{auctionItem} has passed along for {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "Coin settles gently into the purse; {auctionItem} drew a fair {auctionPrice} at auction." },
    { req = { "auctionItem", "auctionPrice" }, t = "May {auctionItem} serve its buyer kindly—{auctionPrice} is a welcome blessing for the road." },
    { req = { "auctionItem", "auctionPrice" }, t = "Even bustling trade can feel serene when {auctionItem} fetches {auctionPrice} so smoothly." },
    { req = { "auctionItem", "auctionPrice" }, t = "Parting lightly with {auctionItem} brought {auctionPrice} drifting peacefully back to my satchel." },
    { req = { "auctionItem", "auctionPrice" }, t = "A tidy balance struck beneath the auction roof: {auctionItem} traded cleanly for {auctionPrice}." },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.NIGHTELF = {
    { req = { "hearth", "prevHome" }, t = "My hearthstone shifts its gentle anchor from {prevHome} to {hearth}—a quiet new sanctuary." },
    { req = { "hearth", "prevHome" }, t = "Fond memories linger back at {prevHome}, yet tonight {hearth} offers the shelter I seek." },
    { req = { "hearth", "prevHome" }, t = "Like migratory wings finding fresh boughs, I trade {prevHome} for the calm lantern of {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Farewell to the familiar roof of {prevHome}; my stone now hums softly toward {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Every chapter deserves a fitting haven—{hearth} takes the place once held by {prevHome}." },
    { req = { "hearth", "prevHome" }, t = "The warmth of {prevHome} stays in my heart, though my footsteps will return to {hearth} now." },
    { req = { "hearth", "prevHome" }, t = "A traveler's anchor drifts with the wind: leaving {prevHome} behind for the quiet rest of {hearth}." },
    { req = { "hearth", "prevHome" }, t = "May {hearth} prove as peaceful a refuge as {prevHome} was through earlier nights." },
}

-- =========================================================================
-- ATTITUDE PACK: GNOME
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.GNOME = {
    Campfire = {
        "Proper airflow, dry tinder, steady ember core—{partyMember}, you've built a textbook hearth!",
        "Look at that radiant warmth spreading across {subzone}; {partyMember} clearly understands combustion.",
        "I've measured three drafts around this clearing, and {partyMember} placed that blaze right in the sweet spot!",
        "Sparks rising in a tidy spiral—keep stoking, {partyMember}, this blaze could warm half of {zone}!",
        "Nothing beats controlled oxidation after a long trek; fine firecraft, {partyMember}!",
        "Just watch those embers crackle! {partyMember}, did you stack the kindling in a lattice or a pyramid?",
        "Thermal comfort restored! Pull up a satchel beside {partyMember}'s marvelous little furnace.",
        "With {partyMember} tending the flame, my cold fingers might actually manage fine stitchwork again.",
        "Crackling pine and steady heat—{partyMember} just raised our camp's morale by an order of magnitude!",
        "That flame burns cleaner than an alchemist's brazier; well engineered, {partyMember}!",
        "A welcome beacon in {zone}, {partyMember}—warmth for the boots and light for my field notes!",
        "Steady glow, minimal smoke in the eyes—I'd award {partyMember}'s hearthcraft full marks!",
    },
    Food = {
        "Mmm, aromatic rations! Share the recipe later, {partyMember}—I suspect a clever pinch of spice.",
        "Fueling the engine before the next trial—sensible logistics from {partyMember}, as always!",
        "That smells far too savory for ordinary trail fare; {partyMember}, have you been experimenting with marinades?",
        "Good thinking, {partyMember}! An empty stomach makes for sloppy calculations and wobbly swings.",
        "Every great expedition runs on crisp plans and hot provisions—enjoy every bite, {partyMember}!",
        "Tuck in, {partyMember}; sustained vigor starts with honest nourishment and a moment's pause.",
        "Watch how quickly a decent meal sharpens the wits—wise move breaking out the pack, {partyMember}.",
        "If that tastes half as hearty as it smells, {partyMember}, we'll be sprinting through the next hour!",
    },
    EatStart = {
        "Hold the march a moment—{partyMember} is just opening the provisions for a proper refuel.",
        "Give {partyMember} a quiet minute to start on those rations; rushing digestion ruins the whole process!",
        "First bite down for {partyMember}—let's keep the perimeter tidy while the meal gets underway.",
        "I see {partyMember} unpacking supper now, so I'll check my straps while the feast begins.",
        "Pausing the timetable! {partyMember} has just begun tucking into trail fare.",
        "Take your time getting started on that spread, {partyMember}; no sense charging off mid-chew.",
    },
    DrinkStart = {
        "Slow the cadence a beat—{partyMember} just uncorked a flask to start topping up the reserves.",
        "Let {partyMember} sip in peace for a moment; arcane equilibrium never likes being hurried.",
        "First draught underway for {partyMember}—I'll watch the horizon while the spirits settle.",
        "Unstoppering a fresh flask, {partyMember}? Good call; I'll sketch a quick map note while you begin.",
        "Hold the signal—{partyMember} is only just starting that brew, so let's grant a civilized pause.",
        "Easy pace here, folks; {partyMember} has barely taken the first swallow of that restorative.",
    },
    EatFull = {
        "Vigor restored and eyes bright—{partyMember} looks ready to outpace a wind-up hare!",
        "Splendid timing, {partyMember}! Fully nourished and right back to peak operating form.",
        "Not a crumb wasted, and look at that bounce in {partyMember}'s step—onward we go!",
        "Provision cycle complete! {partyMember} is topped off, spry, and primed for discovery.",
        "Now that's a convincing demonstration of good rations—{partyMember} is thoroughly refreshed!",
        "Belly full and bearings true; lead on, {partyMember}, our momentum is back at full steam!",
    },
    DrinkFull = {
        "Reserves brimming and focus razor-sharp—{partyMember} is ready to weave wonders again!",
        "Flask emptied, clarity restored! I can practically hear the arcane humming around {partyMember}.",
        "All topped up, {partyMember}? Nothing beats fresh vigor and a fully charged mind.",
        "Back to full potency! {partyMember}'s focus looks steadier than a brass gyroscope.",
        "Thirst quenched and conduit clear—{partyMember} is primed for whatever leaps out next!",
        "Look at that refreshed sparkle, {partyMember}; our arcane ledger is squarely back in the black!",
    },
    LevelUp = {
        "Golden light and a measurable surge in prowess—congratulations, {partyMember}! (Level {level})",
        "Mark the almanac! {partyMember} just crossed a brand-new threshold of mastery! (Level {level})",
        "What a radiant breakthrough, {partyMember}—all that field practice is paying handsome dividends! (Level {level})",
        "I felt the air snap when that brilliance burst around {partyMember}! Bravo! (Level {level})",
        "Upward and onward! {partyMember}'s trajectory is climbing steeper than a mountain rail! (Level {level})",
        "Every trial refines the craft, and {partyMember} just proved the theory gloriously! (Level {level})",
        "Raise a compass to {partyMember}—sharper wits, steadier stride, brighter horizons! (Level {level})",
        "There's a milestone worth ink and gold leaf—well earned, {partyMember}! (Level {level})",
    },
    Travel = {
        "Compass set and boots laced—rolling out across {zone} with {partyMember} is always a treat!",
        "Keep a keen eye on the landmarks, {partyMember}; half of wisdom is noticing what others stride past.",
        "Brisk cadence, open road, and {partyMember} for company—now this is proper field research!",
        "Between {partyMember}'s pace and my route calculations, we'll make enviable time through {zone}.",
        "New terrain ahead, {partyMember}! Let's see what curiosities {zone} tucked beside the trail.",
        "A fine stretch for stretching our legs, {partyMember}—mind the loose stones and stay curious!",
        "Charts say this way bends toward adventure, {partyMember}; let's test the cartographer's accuracy!",
        "Nothing clears the mind like covering honest leagues alongside {partyMember}.",
    },
    Transport = {
        "All aboard with {partyMember}! I do adore watching hulls, sails, and rails turn distance into trifles.",
        "Check your satchels and mind the gap, {partyMember}—timetables wait for neither scholar nor king!",
        "Let's grab a spot with a clear view of the rigging, {partyMember}; transit engineering is half the fun!",
        "Smooth departure ahead, {partyMember}! Nothing beats letting wind, steam, or tide do the walking.",
        "Right on schedule, {partyMember}! Keep your balance when the craft lurches free of the mooring.",
        "Off the pier and into motion—tell me {partyMember}, don't you love the hum of a vessel underway?",
    },
    Hearthstone = {
        "Folding space in a swirl of warm light—safe passage home, {partyMember}!",
        "Wait till the runes settle before blinking, {partyMember}; hearthcraft always tickles the eyebrows!",
        "Till our next expedition, {partyMember}—may your landing be soft and your kettle already warm!",
        "Off in a blink of bright sigils! Send word once you've unpacked, {partyMember}!",
        "Ah, the sheer elegance of a well-tuned hearthstone—farewell for now, {partyMember}!",
        "Nothing beats skipping ten leagues of mud in three heartbeats—smooth travels, {partyMember}!",
    },
    Polymorph = {
        "Woolly, harmless, and thoroughly bewildered! Nobody poke {partyMember}'s fluffy specimen!",
        "Exquisite transmutation, {partyMember}—hands off the sheep unless you want the teeth back!",
        "Keep your blades well clear of that fleece, everyone; {partyMember} just bought us priceless breathing room!",
        "From snarling menace to grazing curiosity in one flick—leave {partyMember}'s sheep undisturbed!",
        "Do NOT wake the wool-ball! {partyMember} balanced that charm to the exact hair!",
        "Observe from a polite distance—{partyMember}'s newly minted mutton stays docile only if we let it be!",
    },
    Cannibalize = {
        "Resourceful field foraging, {partyMember}! Unorthodox, certainly, though I can't fault the zero-waste efficiency.",
        "Well, {partyMember}, that certainly solves the pack-weight problem for carrying trail rations!",
        "I'll admit I've never cataloged battlefield dining quite like that, {partyMember}—do keep your table manners tidy!",
        "Remarkably frugal sustenance, {partyMember}; remind me never to ask what's simmering if you volunteer to cook.",
        "If it restores vigor without unpacking a single skillet, {partyMember}, I suppose it passes the practicality test!",
        "My notebook has no column for improvised corpse-snacking, {partyMember}, yet the results speak for themselves!",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.GNOME = {
    Direct = {
        "Crisp restoration, {healerName}! Every rivet in my frame feels snug and rattle-free again.",
        "Much obliged, {healerName}—that mending struck with pinpoint precision!",
        "Back in prime working order! Remind me to chart {healerName}'s reaction time later.",
        "Warmth, balance, and intact ribs—you run a first-rate clinic out here, {healerName}!",
        "That patched me up faster than hot solder on brass, {healerName}—thank you kindly!",
        "My pulse settled right back to a tidy metronome; marvelous mending, {healerName}!",
        "Gratitude, {healerName}! Nothing restores confidence like a well-timed stitch of restorative light.",
        "Clean, swift, and zero side effects—{healerName}, your craft is an absolute delight!",
    },
    CombatSave = {
        "By a hair's breadth! {healerName}, you just snatched my notebook and me straight from disaster!",
        "My heart skipped two full beats, and {healerName} caught every one of them—brilliant save!",
        "Talk about cutting the margin fine—thank goodness {healerName} keeps both eyes on the gauge!",
        "I was drafting my farewells in shorthand before {healerName} pulled me right back from the brink!",
        "Phenomenal reflexes, {healerName}! That rescue belongs in an academy textbook!",
        "Nearly folded like a damp chart, and then {healerName} turned the whole tide in a flash!",
    },
    ShieldOrHot = {
        "A shimmering layer of foresight—thank you, {healerName}, I love proactive engineering!",
        "Steady mending pulsing right on rhythm; {healerName}, you think three moves ahead!",
        "Wrapped in a tidy protective ward—I feel practically shockproof, {healerName}!",
        "Gentle, sustained restoration! That's the sort of elegant upkeep I admire, {healerName}.",
        "With {healerName}'s safeguard humming around me, a few stray scrapes won't slow my stride!",
        "Preventive maintenance at its finest—bless your quick wits, {healerName}!",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.GNOME = {
    NamedStranger = {
        "Ooh, {buffName} from {bufferName}! What a generous spark of roadside civility—thank you!",
        "My gratitude, {bufferName}! That {buffName} makes my step feel lighter by half a stone.",
        "Random acts of {buffName} are the finest proof that Azeroth is full of bright minds—cheers, {bufferName}!",
        "Well met and well woven, {bufferName}! I'll put this {buffName} to brisk, productive use.",
        "A passing gift of {buffName}? You've just elevated my whole afternoon, {bufferName}!",
        "Cleanly cast, {bufferName}! This {buffName} hums like a freshly oiled mainspring.",
        "Thank you kindly, {bufferName}—may your own road be smooth and your flasks stay full after that {buffName}!",
        "Unexpected {buffName} in the wild! {bufferName}, you have impeccable manners and a steady hand.",
    },
    General = {
        "Oh, how thoughtful—{buffName} out of the blue! My thanks to whichever generous soul wove it!",
        "That tingle of {buffName} feels downright invigorating—much obliged, kind traveler!",
        "A spontaneous {buffName}! Truly, courteous spellwork makes the open road twice as cheerful.",
        "I can feel {buffName} settling in with crisp precision—my warmest thanks, friend!",
        "Nothing brightens an expedition like an unasked-for {buffName}—may fortune repay your kindness!",
        "Aha! Fresh {buffName} to sharpen the odds! Gratitude to the nimble caster passing by!",
        "Walk three paces and collect a complimentary {buffName}—today's measurements are looking splendid!",
        "Much appreciated! With {buffName} humming along, the next ridge won't stand a chance.",
        "What a polished {buffName}! Whoever gifted that clearly takes pride in their craft.",
        "Feeling noticeably nimbler thanks to {buffName}—safe journeys to my mystery benefactor!",
        "Well, that's a lovely surprise! {buffName} fits right into today's field plan.",
        "Graciously received! A tidy {buffName} turns a routine march into a triumph.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.GNOME = {
    "Hmph—my technique came up shy! This calls for {reqSkill} at {reqRank} before I'll pry it loose cleanly.",
    "Not quite calibrated for this prize yet; I'll need {reqSkill} {reqRank} to work it without botching the yield.",
    "Tricky seam! My hands say come back once {reqSkill} hits {reqRank} and I've sharpened the method.",
    "No point forcing delicate work—better to train {reqSkill} up to {reqRank} and harvest it properly.",
    "Close inspection says I'm still under-seasoned here; {reqSkill} {reqRank} is the benchmark.",
    "Stubborn specimen! Clearly it demands {reqSkill} {reqRank}, not guesswork and optimism.",
    "I'd rather leave it intact than ruin good material—time to study until {reqSkill} reaches {reqRank}.",
    "Well, that's a clear reading: {reqSkill} {reqRank} required, and not a notch less!",
    "Every craft has its thresholds, and this one politely insists on {reqSkill} {reqRank}.",
    "Back to the practice bench! Once {reqSkill} climbs to {reqRank}, this beauty is mine.",
    { req = "gatherTarget", t = "No luck with {gatherTarget} yet—the grain won't budge until my {reqSkill} reaches {reqRank}!" },
    { req = "gatherTarget", t = "Fine {gatherTarget}, stubborn structure! I'll need {reqSkill} {reqRank} to extract it cleanly." },
    { req = "gatherTarget", t = "Marking this {gatherTarget} on my map for later—{reqSkill} {reqRank} will unlock it nicely." },
    { req = "gatherTarget", t = "My tools skated right off that {gatherTarget}; clearly it calls for {reqSkill} at {reqRank}." },
    { req = "gatherTarget", t = "What a tempting {gatherTarget}, yet my {reqSkill} must hit {reqRank} before I dare claim it!" },
    { req = "gatherTarget", t = "Hands off that {gatherTarget} for now—precision demands {reqSkill} {reqRank}, and I respect the craft." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.GNOME = {
    Slay = {
        "Another {questTarget} neatly accounted for—the field ledger is shaping up nicely!",
        "Hypothesis confirmed: {questTarget} yields reliably to brisk footwork and focused resolve.",
        "Scratch one more {questTarget} off the hazard list; the local roads breathe easier already.",
        "Clean work on that {questTarget}! Step by step, the whole problem unravels.",
        "Tally updated: {questCur}/{questMax} {questTarget} resolved, and my ink isn't even smudged!",
        "Down goes {questTarget}—only {questLeft} remaining before we can close this column!",
        "Steady progress at {questCur}/{questMax} for {questTarget}; our pace is right on schedule.",
        "Another {questTarget} settled, leaving just {questLeft} to finish the count!",
    },
    Collect = {
        "Tucked another {questTarget} safely into the satchel—not a scratch on it!",
        "Look at the luster on this {questTarget}; worth every step of the search.",
        "One more {questTarget} cataloged and wrapped! My packing method is truly peerless.",
        "That {questTarget} practically begged to join my collection—into the pouch it goes!",
        "Inventory check: {questCur}/{questMax} {questTarget} secured, neatly sorted by weight!",
        "Bagged another {questTarget}—only {questLeft} more to round out the set!",
        "Holding steady at {questCur}/{questMax} on {questTarget}; this gathering run hums along!",
        "Another crisp {questTarget} in hand, with just {questLeft} left to track down!",
    },
    SlayComplete = {
        "Final {questTarget} down! Every mark on the docket is cleanly squared away.",
        "That wraps up {questTarget}—zero loose ends and a spotless field report!",
        "Count complete on {questTarget}! Time to stow the edge and claim our due.",
        "Not another {questTarget} needed; our theorem held from first strike to last!",
        "All required {questTarget} handled—tidy, decisive, and right on target!",
        "Mission parameters satisfied for {questTarget}! I do love closing a ledger cleanly.",
    },
    CollectComplete = {
        "Full set of {questTarget} secured—packed, balanced, and ready for delivery!",
        "Not one {questTarget} missing! That satchel practically jingles with satisfaction.",
        "Last {questTarget} tucked away—our inventory matches the brief to the letter!",
        "Every single {questTarget} accounted for! Now let's present our findings.",
        "Collection complete for {questTarget}; neatest haul I've bundled all week!",
        "That's the final {questTarget} in the pouch—time to turn specimens into rewards!",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.GNOME = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "Everything for '{questTitle}' is tallied and spotless—off to {questTurnIn} we march!" },
        { req = { "questTitle", "questTurnIn" }, t = "Ledger sealed on '{questTitle}'! {questTurnIn} is going to appreciate this thoroughness." },
        { req = { "questTitle", "questTurnIn" }, t = "All loose threads for '{questTitle}' are neatly knotted; time to report back to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "My satchel is brimming with proof for '{questTitle}'—let's pay {questTurnIn} a brisk visit." },
        { req = { "questTitle", "questTurnIn" }, t = "Nothing left to test for '{questTitle}'! Point the compass toward {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' wrapped up without a single blotch—{questTurnIn} awaits our fine news!" },
        { req = { "questTitle", "questTurnIn" }, t = "Findings compiled and verified for '{questTitle}'; let's deliver the verdict to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "Job done on '{questTitle}'—I'm eager to see {questTurnIn}'s expression when we hand this in!" },
    },
    General = {
        { req = "questTitle", t = "Every box ticked for '{questTitle}'—now for the satisfying part where we turn it in!" },
        { req = "questTitle", t = "'{questTitle}' is completely squared away; time to collect our well-earned recognition!" },
        { req = "questTitle", t = "Ink dried and specimens verified—'{questTitle}' is ready for final sign-off!" },
        { req = "questTitle", t = "Clean sweep on '{questTitle}'! Let's trot back before the trail dust even settles." },
        { req = "questTitle", t = "That puts a handsome bow on '{questTitle}'; onward to claim our reward!" },
        { req = "questTitle", t = "Fieldwork concluded for '{questTitle}'—nothing beats turning tidy effort into coin and renown." },
        { req = "questTitle", t = "All criteria met for '{questTitle}'! I'll keep the report crisp and the stride brisk." },
        { req = "questTitle", t = "'{questTitle}' stands finished from top to bottom—let's deliver the good news!" },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.GNOME = {
    DAWN = {
        "First gold over the ridge—morning light in {zone} practically begs for fresh parchment and bold plans!",
        "Dew on the brasswork and a crisp horizon; sunrise always feels like winding a brand-new clock.",
        "Listen to the world clicking awake at dawn—best hour for keen eyes and bright notions!",
    },
    DUSK = {
        "Amber shadows stretching long across {zone}—twilight gives every hill a scholar's mystery.",
        "Daylight folding down to copper and plum; fine moment to check the lanterns and tally our leagues.",
        "Hear the evening breeze shifting pitch? Dusk is nature's polite reminder to mind the shadows.",
    },
    NIGHT = {
        "Clear stars above {zone} make a grander astrolabe than any workshop could ever hammer!",
        "Moonlight sharpens every silhouette—keep the lantern trim and the curiosity wide awake.",
        "Quiet dark, crisp air, and constellations wheeling overhead; night travel has its own quiet charm.",
    },
    SNOW = {
        "Six-sided crystals drifting over {zone}—frost is really just geometry showing off!",
        "Crunching snow underfoot and breath turning to silver plumes; brisk weather keeps the wits nimble!",
        "Mind the ice slicks out here—frozen ground makes every footstep a small lesson in friction.",
    },
    DESERT = {
        "Dry heat shimmering across {zone}! Keep the canteen close and admire how light bends over hot sand.",
        "Wind-carved dunes shifting grain by grain—an entire hourglass stretched out to the horizon!",
        "Sun beating down with formidable rigor; wide brims and steady pacing win every desert march.",
    },
    SWAMP = {
        "Bubbling peat, tangled roots, and curious vapors—{zone} smells like an unattended alchemy cellar!",
        "Watch where your boots settle in this mire; suction and mud have swallowed finer plans than ours.",
        "Marsh mist hanging thick as wool—plenty of odd flora thriving out here if you mind the footing!",
    },
    JUNGLE = {
        "Canopy stacked three tiers deep in {zone}—every leaf hides a buzzing marvel or a toothy surprise!",
        "Humid air and vibrant riot of green; a botanist could fill twelve volumes before noon out here.",
        "Thick vines, bright plumage, and damp parchment—keep the inkstoppers tight in this jungle!",
    },
    COAST = {
        "Salt spray and rhythmic surf along {zone}—nothing steadies the mind like the pulse of the tide!",
        "Gulls riding the updrafts with effortless grace; I'd love to measure their wing angles someday.",
        "Briny air and wind-swept shore—keep an eye on the rust and enjoy the open horizon!",
    },
    FOREST = {
        "Sunbeams slanting through tall timber in {zone}—like walking inside a living cathedral of leaves!",
        "Pine resin and mossy loam underfoot; woodlands always hum with quiet, intricate industry.",
        "Rustling boughs and dappled trails—every bend in this forest looks eager to show off a secret.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.GNOME = {
    EAT_FULL = {
        "Thoroughly fed and firing cleanly—now watch how fast I cover ground!",
        "Every crumb converted into pure, cheerful momentum!",
        "Stomach settled, wits polished, and boots itching for the next discovery!",
        "Nothing restores fine motor precision quite like an honest meal.",
        "Provisioned to perfection—I could calibrate a pocket-watch at a dead sprint now!",
        "That hit the exact center of the target; ready to tackle whatever's over the ridge!",
        "Hearty rations, tidy break, zero sluggishness—onward to brighter puzzles!",
        "Feeling spry, balanced, and delightfully optimistic after that spread!",
        "Appetite satisfied and focus razor-bright—let's put this vigor to clever use!",
        "Good fare works wonders; my pack feels half as heavy already!",
        "Boiler stoked and spirits soaring—point me at the next curiosity!",
        "Crisp digestion, steady hands, and a head full of fresh ideas—let's move!",
    },
    DRINK_FULL = {
        "Reserves brimming to the very rim—my focus feels crisp as cut crystal!",
        "Ahh, smooth replenishment! Every spark is humming right back on key.",
        "Conduit clear, mind bright, and not a wobble in the compass!",
        "That draught tuned my concentration better than a silver tuning fork!",
        "Fully topped off and tingling with bright ideas—bring on the next riddle!",
        "Thirst banished and clarity restored; nothing slows down a well-hydrated thinker!",
        "Back at full resonance! Even the air around my fingertips feels lively.",
        "Refreshed down to the marrow—I could calculate trajectories in my sleep now!",
        "Flask corked and poise restored; ready to weave, tinker, and triumph!",
        "What a clean surge of equilibrium—that brew earned every copper!",
        "Steady pulse, full reserves, and a spotless slate—let's press ahead!",
        "Recharged and radiant! My thoughts are snapping together like fine clockwork.",
    },
    CONVERSATION_STARTER = {
        "If you could redesign a standard traveling saddle from scratch, what clever pocket would you add first?",
        "Ever notice how the finest breakthroughs happen right after a harmless little spark goes sideways?",
        "Between brass gears and rune-etched crystal, which do you trust more in a downpour?",
        "Have you kept count of how many bizarre local remedies innkeepers swear by along these roads?",
        "Suppose we mapped every secret tunnel in Azeroth—would we ever sleep again, or just keep sketching?",
        "What's the strangest contraption you've ever seen actually work on the very first try?",
        "Do you think gryphons and wind riders secretly judge our navigation from up in the clouds?",
        "If an alchemist offered you a potion that made your boots never scuff or one that kept tea forever hot, which wins?",
        "Tell me honestly—do you pack by strict weight distribution, or just shove and pray the buckle holds?",
        "What's the single smartest piece of advice a mentor ever scribbled into your margin?",
        "Have you ever tried timing a zeppelin's shadow across the hills just to check its ground speed?",
        "If you had a whole quiet week in a well-stocked workshop, what marvel would you build first?",
        "Which sounds more tempting after a muddy trek: a roaring hearth, a rare treatise, or a freshly baked pie?",
        "Ever wonder how bridge builders convinced the very first wagon to test their new span?",
        "Do you keep a mental tally of your narrowest escapes, or only the cleverest triumphs?",
        "Suppose you found a mysterious brass dial ticking in a ruin—would you turn it, study it, or back away?",
        "What craft outside your own trade do you secretly admire most when watching a master work?",
        "Have you noticed how good company cuts a ten-league march right in half?",
        "If we founded an academy of practical adventuring, what would be lesson one on the syllabus?",
        "Between starlight navigation and a trusty pocket compass, which has saved your boots more often?",
    },
    SKILL_MILESTONE = {
        "Eureka! That last refinement clicked into place like a master-cut cog! ({skill} {skillRank})",
        "Steady practice yields measurable brilliance—look at that new benchmark! ({skill} {skillRank})",
        "My hands caught the rhythm before my quill could even record it! ({skill} {skillRank})",
        "Up another rung on the ladder of craft—nothing beats seeing theory turn into skill! ({skill} {skillRank})",
        "Clean execution, sharper eye, finer results—mark the ledger! ({skill} {skillRank})",
        "Every repetition polishes the edge a little brighter! ({skill} {skillRank})",
        "Now that's a technique worth boasting about over evening tea! ({skill} {skillRank})",
        "Precision climbing right on schedule—today's practice paid off handsomely! ({skill} {skillRank})",
        "Fascinating how yesterday's tricky maneuver suddenly feels effortless! ({skill} {skillRank})",
        "Another satisfying leap in mastery; my tools practically hum with pride! ({skill} {skillRank})",
        "Record that stride in fresh ink—my craft just grew noticeably sharper! ({skill} {skillRank})",
        "Step by careful step, apprentice habits give way to genuine artistry! ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "A brilliant flash of insight and strength—my bearings have never felt sharper! (Level {level})",
        "Note to self: keep chasing bold trials, because the results are luminous! (Level {level})",
        "Look at that leap in capability—yesterday's obstacles already seem half their size! (Level {level})",
        "Every league walked and puzzle cracked just crystallized into fresh prowess! (Level {level})",
        "Golden light, clearer focus, and wider horizons—what a grand stride forward! (Level {level})",
        "My field journal is getting thicker, and my stride is getting stronger! (Level {level})",
        "Breakthrough achieved! I feel primed for far grander enigmas now! (Level {level})",
        "That surge of seasoned vigor tells me our experiments are paying off gloriously! (Level {level})",
        "Another milestone etched into the almanac—steady upward curve, just as predicted! (Level {level})",
        "Brighter wits, sturdier footing, and plenty more marvels still to uncover! (Level {level})",
        "You can practically feel the gears of mastery meshing smoother after a jump like that! (Level {level})",
        "Onward to loftier challenges—this new footing feels wonderfully solid! (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.GNOME = {
    { req = { "auctionItem", "auctionPrice" }, t = "Sold! {auctionItem} fetched a crisp {auctionPrice}—supply, demand, and tidy bookkeeping triumph!" },
    { req = { "auctionItem", "auctionPrice" }, t = "My pricing model held up beautifully: {auctionItem} cleared the floor for {auctionPrice}!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Look at that ledger balance—{auctionItem} found a happy buyer at {auctionPrice}!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Coin in the purse and space in the pack! {auctionItem} brought home {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "Someone recognized fine value in {auctionItem}—{auctionPrice} neatly tallied to the copper!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Nothing chimes sweeter than {auctionPrice} arriving for {auctionItem}!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Market hypothesis verified: {auctionItem} moved smoothly for {auctionPrice}!" },
    { req = { "auctionItem", "auctionPrice" }, t = "A brisk exchange! {auctionItem} traded hands for {auctionPrice}, funding our next big project!" },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.GNOME = {
    { req = { "hearth", "prevHome" }, t = "Coordinates updated! My hearthstone now tunes to {hearth} instead of {prevHome}." },
    { req = { "hearth", "prevHome" }, t = "Farewell to {prevHome}'s cozy rafters—{hearth} is my freshly calibrated base of operations!" },
    { req = { "hearth", "prevHome" }, t = "Recalibrated the lodestone from {prevHome} straight to {hearth}; smooth returns guaranteed!" },
    { req = { "hearth", "prevHome" }, t = "Moving camp on the grand ledger: goodbye {prevHome}, hello warm beds at {hearth}!" },
    { req = { "hearth", "prevHome" }, t = "Every fine expedition shifts its anchor—my stone now points home to {hearth}, leaving {prevHome} behind." },
    { req = { "hearth", "prevHome" }, t = "Tuned the runes to {hearth}! {prevHome} served nobly, yet new horizons call for closer lodgings." },
    { req = { "hearth", "prevHome" }, t = "No more hiking back from {prevHome}—one twist of the stone brings me right to {hearth}!" },
    { req = { "hearth", "prevHome" }, t = "Fresh ink on the innkeeper's registry: {hearth} takes over anchor duties from {prevHome}!" },
}

-- =========================================================================
-- ATTITUDE PACK: SKYBORNE
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.SKYBORNE = {
    Campfire = {
        "{partyMember} has coaxed a respectable flame from the wilderness—civilization refuses to yield.",
        "Warmth at last, courtesy of {partyMember}; even {zone} looks marginally less uncouth by firelight.",
        "Credit to {partyMember} for arranging hearth-grade comfort out here in {subzone}.",
        "Stand downwind if you please—{partyMember}'s fire is lovely, though woodsmoke clashes with fine attire.",
        "A modest blaze, {partyMember}, yet infinitely superior to shivering like common brigands.",
        "You possess a surprisingly deft hand with kindling, {partyMember}; salon warmth in the wilds.",
        "Pull up a stone, everyone—{partyMember} has declared this patch of {zone} fit for proper company.",
        "Few things soften the indignity of camp life like {partyMember}'s well-tended embers.",
        "The sparks rise with real panache, {partyMember}; we might almost pretend this is an estate terrace.",
        "Bless your foresight, {partyMember}—nothing spoils good posture quite like an evening chill.",
        "Let the shadows keep their distance; {partyMember}'s hearth has established refined borders.",
        "Sit near the glow and compose yourselves—{partyMember} has graciously rescued us from the gloom.",
    },
    Food = {
        "Provisions laid out by {partyMember}? One hardly expects table service on the march.",
        "My compliments to {partyMember}—rustic fare, perhaps, yet presented with genuine hospitality.",
        "Leave it to {partyMember} to remember that an empty stomach is the swiftest enemy of grace.",
        "I shall sample a portion, {partyMember}, provided we agree to overlook the absence of silverware.",
        "Generous as ever, {partyMember}; nothing restores high spirits like a thoughtful spread.",
        "Wait—did {partyMember} actually pack enough for the whole retinue? Impeccable hosting.",
        "Take a share while it is warm; {partyMember} clearly has higher standards than our usual trail rations.",
        "A welcome interlude, {partyMember}—even the finest campaigns demand civilized refreshment.",
    },
    EatStart = {
        "Take your time with your meal, {partyMember}; rushing one's dining is terribly provincial.",
        "While {partyMember} dines, I shall keep watch so no ill-mannered beast interrupts the course.",
        "Dine at leisure, {partyMember}—we can afford a moment of composure before the next skirmish.",
        "I see {partyMember} has paused for supper; sensible, since valor runs poorly on an empty belly.",
        "Hold the advance a moment—{partyMember} has just begun dining, and etiquette forbids marching mid-bite.",
        "Savor what you can, {partyMember}; trail fare improves considerably when eaten without haste.",
    },
    DrinkStart = {
        "Pause for {partyMember}'s cup—parched throats make for graceless casting.",
        "While {partyMember} takes a draught, let the rest of us straighten our collars and survey the road.",
        "Sip without hurry, {partyMember}; true elegance is never caught gasping for breath.",
        "Allow {partyMember} a quiet moment with the flask—arcane vigor demands proper drink.",
        "Give {partyMember} space to drink; nothing ruins a grand entrance like an exhausted companion.",
        "Take a generous swallow, {partyMember}—our adversaries can wait another minute for their lesson.",
    },
    EatFull = {
        "Splendid—{partyMember} has finished dining and looks thoroughly revitalized.",
        "Restored and composed again, {partyMember}; now we may resume with proper vigor.",
        "The color has returned to your bearing, {partyMember}—shall we proceed in style?",
        "Refreshed at last, {partyMember}; a well-fed companion is worth three starving heroes.",
        "I trust the meal met your standards, {partyMember}, for you certainly look ready for action.",
        "Table cleared and strength restored—lead on whenever you please, {partyMember}.",
    },
    DrinkFull = {
        "Thirst quenched and poise restored—{partyMember} is once more at full brilliance.",
        "You look altogether revitalized, {partyMember}; the road ahead has every reason to worry.",
        "Not a drop wasted, {partyMember}—back to peak form and impeccably composed.",
        "Reserves brimming again, {partyMember}; let us show the next rabble what polish looks like.",
        "Refreshed to perfection, {partyMember}—I knew a brief pause would pay handsome dividends.",
        "Flask put away and focus sharpened; {partyMember} is ready to grace the fray anew.",
    },
    LevelUp = {
        "Bravo, {partyMember}—that unmistakable glow of rising distinction suits you well! (Level {level})",
        "Observe how effortlessly {partyMember} ascends into finer company! (Level {level})",
        "My warmest applause, {partyMember}; another stratum of mastery claimed with poise! (Level {level})",
        "We travel with a rising luminary—congratulations on your latest stride, {partyMember}! (Level {level})",
        "Refinement rewards persistence, and {partyMember} has just proved the maxim! (Level {level})",
        "Raise an imaginary goblet to {partyMember}, whose stature grows more formidable by the hour! (Level {level})",
        "That golden flourish became you splendidly, {partyMember}—truly top-drawer progress! (Level {level})",
        "Few climb so gracefully under field conditions; well earned, {partyMember}! (Level {level})",
    },
    Travel = {
        "Keep a crisp pace beside {partyMember}—loitering along the roads of {zone} is beneath us.",
        "With {partyMember} setting the bearing, we might even arrive looking unruffled.",
        "Match {partyMember}'s stride and mind the mud; I have no desire to ruin my boots in {zone}.",
        "Onward with {partyMember}—better to traverse {zone} with panache than trudge like pack mules.",
        "Follow {partyMember}'s lead; a swift passage is always the most dignified choice.",
        "This leg of the journey passes far more pleasantly in {partyMember}'s company.",
        "Let us glide through {zone} before the dust settles—{partyMember} clearly knows the smarter route.",
        "Forward we go, {partyMember}; an expedition of our caliber does not dawdle at crossroads.",
    },
    Transport = {
        "Board promptly beside {partyMember}—chasing a departing vessel across the quay is dreadfully undignified.",
        "Secure a clean spot on deck, {partyMember}; sea spray and soot show no respect for fine tailoring.",
        "Passage with {partyMember} beats marching across half a continent, however humble the berth.",
        "Mind the gangplank, {partyMember}—nothing erodes mystique faster than slipping in front of dockhands.",
        "Let us claim the finest vantage aboard, {partyMember}, and watch the horizon arrive on schedule.",
        "Keep your balance as we depart, {partyMember}; even common passage can be endured with grace.",
    },
    Hearthstone = {
        "Farewell for now, {partyMember}—do give the innkeeper my regards when you materialize.",
        "An enviable exit, {partyMember}; nothing beats vanishing in a swirl of hearthlight before the chores begin.",
        "Safe passage homeward, {partyMember}—may the parlor be warm and the vintage drinkable.",
        "Until our paths cross again, {partyMember}, travel swiftly and leave the dust behind.",
        "Parting with a flash of rune-light is certainly the chic way to conclude an outing, {partyMember}.",
        "Go well, {partyMember}; we shall try to maintain your standards of refinement in your absence.",
    },
    Polymorph = {
        "Exquisite transmutation, {partyMember}—kindly leave the woollen guest unmolested until we are ready.",
        "Do not swat {partyMember}'s new pet; turning a ruffian into livestock is high art, not an invitation to poke it.",
        "Hold your blades away from the sheep—{partyMember} just improved that brute's manners dramatically.",
        "Let {partyMember}'s fluffy masterpiece graze in peace while we settle matters with its betters.",
        "A triumph of etiquette, {partyMember}; nobody wake our bleating captive before its turn.",
        "Hands off the mutton, everyone—{partyMember} went to real trouble to make that nuisance presentable.",
    },
    Cannibalize = {
        "I shall avert my gaze while {partyMember} indulges in... aggressively local cuisine.",
        "Far be it from me to critique {partyMember}'s palate, though a napkin would not go amiss.",
        "Resourceful dining, {partyMember}, even if no reputable parlor would ever print that menu.",
        "Do enjoy your battlefield tartare, {partyMember}; I confess I prefer my refreshments less recently acquainted.",
        "One must admire {partyMember}'s thrifty spirit, if not the choice of platter.",
        "Take a moment to wipe your chin afterward, {partyMember}—we still have standards to uphold.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.SKYBORNE = {
    Direct = {
        "Exquisite timing, {healerName}—my composure and my pulse both thank you.",
        "You mend with the precision of a master artisan, {healerName}.",
        "My gratitude, {healerName}; scarcely a wrinkle left where that blow landed.",
        "What immaculate restoration, {healerName}—one feels quite invincible in your care.",
        "Accept my sincere thanks, {healerName}; bleeding in public is dreadfully untidy.",
        "That soothing weave did wonders, {healerName}—back to radiant form at once.",
        "A debt gladly owed, {healerName}; your craft elevates the entire company.",
        "Cleanly mended and without a speck of fuss—you have rare poise, {healerName}.",
    },
    CombatSave = {
        "You pulled me back from an altogether premature curtain call, {healerName}—magnificent!",
        "My finest bow to you, {healerName}; dying in the dirt would have been unforgivable.",
        "That intervention was pure theatre, {healerName}—I owe you a vintage bottle after this.",
        "Another heartbeat and I would have ruined my reputation for survival; bravo, {healerName}!",
        "Flawless rescue, {healerName}—you refused to let mere rabble spoil my afternoon.",
        "I was perilously close to an undignified collapse, {healerName}; your grace under pressure is unmatched.",
    },
    ShieldOrHot = {
        "A tailored ward from {healerName}—protective and flattering in equal measure.",
        "How thoughtful, {healerName}; a lingering veil of comfort makes battle far more civilized.",
        "Wrapped in {healerName}'s artistry, I feel insulated from both blades and bad manners.",
        "Your preventive touch is deeply appreciated, {healerName}—true foresight is a rare virtue.",
        "That gentle barrier suits me splendidly, {healerName}; let the brutes bruise their knuckles on it.",
        "Considerate as ever, {healerName}—nothing beats stepping into danger properly cushioned.",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.SKYBORNE = {
    NamedStranger = {
        "My compliments, {bufferName}—bestowing {buffName} upon a passerby is true nobility of spirit.",
        "A surprise gift of {buffName} from {bufferName}? Civilization is alive and well on the road.",
        "You have impeccable manners, {bufferName}; {buffName} elevates the entire stroll.",
        "Accept my warmest thanks, {bufferName}—I shall wear {buffName} with distinction.",
        "Few travelers display such generosity; {bufferName}'s {buffName} is a genuine pleasure.",
        "What a gracious flourish, {bufferName}—{buffName} pairs marvelously with my mood today.",
        "Consider my day brightened, {bufferName}; {buffName} was a most courtly gesture.",
        "Should our paths meet in a parlor, {bufferName}, the first glass is mine for this {buffName}.",
    },
    General = {
        "A passing blessing of {buffName}—how refreshing to encounter cultured folk on the highway.",
        "Wearing {buffName} like a fresh silk lapel; whoever offered that has splendid taste.",
        "An unexpected dose of {buffName}—clearly someone recognizes quality when they pass it.",
        "My silent applause to the generous soul who just graced me with {buffName}.",
        "Refined company leaves gifts like {buffName} in its wake rather than dust.",
        "I gladly accept {buffName}; good fortune always prefers those who carry themselves well.",
        "That whisper of {buffName} adds a rather distinguished shimmer to the journey.",
        "Courtesy is not dead in Azeroth—witness this unsolicited splendor of {buffName}.",
        "Enriched by {buffName} without even having to ask; life really ought to work this way more often.",
        "Someone of breeding just passed through and left {buffName} as a calling card.",
        "Such effortless generosity—{buffName} sits lightly and magnificently upon the shoulders.",
        "Whoever granted {buffName} deserves smoother roads and finer vintages wherever they travel.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.SKYBORNE = {
    "Demands {reqSkill} {reqRank}? I refuse to butcher fine material with clumsy hands.",
    "Not yet qualified—this requires {reqSkill} {reqRank}, and I do not dabble in amateurish work.",
    "A pity; {reqSkill} {reqRank} is the threshold here, so I shall leave it untouched until my craft matures.",
    "One needs {reqSkill} {reqRank} to handle that with proper finesse, and I will not settle for less.",
    "Stubborn thing—it insists on {reqSkill} {reqRank} before yielding to my touch.",
    "Clearly this prize expects {reqSkill} {reqRank}; standards I respect, even when inconvenient.",
    "My technique falls short of {reqSkill} {reqRank} for now, though not for long.",
    "Better to walk away with dignity than botch a task requiring {reqSkill} {reqRank}.",
    "It asks for {reqSkill} {reqRank}—a humbling reminder that even elegance must practice.",
    "I shall return once my {reqSkill} reaches {reqRank}; anything earlier would be uncouth.",
    { req = "gatherTarget", t = "{gatherTarget} insists upon {reqSkill} {reqRank}—picky, yet I admire its standards." },
    { req = "gatherTarget", t = "Without {reqSkill} {reqRank}, touching {gatherTarget} would be sheer vandalism." },
    { req = "gatherTarget", t = "This {gatherTarget} holds itself above anyone short of {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "I must decline {gatherTarget} for the moment; it politely demands {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Even {gatherTarget} keeps strict company—nothing below {reqSkill} {reqRank} need apply." },
    { req = "gatherTarget", t = "Once I command {reqSkill} {reqRank}, {gatherTarget} and I shall resume this conversation." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.SKYBORNE = {
    Slay = {
        "Another {questTarget} relieved of its bad manners—tidier work than it deserved.",
        "That {questTarget} fell with far less grace than I applied to dispatching it.",
        "One fewer {questTarget} cluttering the landscape; a public service, frankly.",
        "Swiftly settled—{questTarget} proved no match for poise and sharp steel.",
        "Tally stands at {questCur}/{questMax} on {questTarget}; orderly progress indeed.",
        "Only {questLeft} more {questTarget} to excuse from the premises.",
        "Marked down {questCur}/{questMax} for {questTarget}—steady, crisp, and unhurried.",
        "With {questLeft} remaining, {questTarget} will soon cease to be a local nuisance.",
    },
    Collect = {
        "Secured another {questTarget}—hardly treasury grade, yet it satisfies the brief.",
        "Into the satchel goes {questTarget}, handled as daintily as field conditions allow.",
        "I have claimed {questTarget}; one does what one must for a respectable commission.",
        "Another {questTarget} acquired without staining a cuff—a minor triumph in itself.",
        "Inventory reads {questCur}/{questMax} for {questTarget}; my ledger remains spotless.",
        "Merely {questLeft} more {questTarget} needed to conclude this tidy errand.",
        "We sit at {questCur}/{questMax} on {questTarget}, advancing with enviable efficiency.",
        "Just {questLeft} left before I am altogether finished hunting down {questTarget}.",
    },
    SlayComplete = {
        "The matter of {questTarget} is conclusively settled—and not a hair out of place.",
        "That wraps up {questTarget}; the countryside already feels noticeably more refined.",
        "Finished with {questTarget} at last—our patron will appreciate such crisp execution.",
        "Not one {questTarget} left on the docket; allow me to dust off my sleeves.",
        "Our obligation regarding {questTarget} is fulfilled to perfection.",
        "The final {questTarget} has taken its bow—time to collect what is owed.",
    },
    CollectComplete = {
        "Every last {questTarget} accounted for—my satchel is full and my conscience is clear.",
        "The full consignment of {questTarget} is in hand; deliver it with a flourish.",
        "No more rummaging for {questTarget}—our tally is complete and impeccably kept.",
        "All required {questTarget} secured; even mundane gathering can be finished with style.",
        "That completes the {questTarget} order—shall we present our work to the patron?",
        "Bundle tied and count verified: {questTarget} is ready for handover.",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.SKYBORNE = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is concluded—time to present our results to {questTurnIn} and claim our due." },
        { req = { "questTitle", "questTurnIn" }, t = "Everything required for '{questTitle}' is ready; {questTurnIn} ought to be impressed." },
        { req = { "questTitle", "questTurnIn" }, t = "We may call on {questTurnIn} at leisure now that '{questTitle}' is tidily finished." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' stands complete—let us grace {questTurnIn} with the good news." },
        { req = { "questTitle", "questTurnIn" }, t = "I trust {questTurnIn} has a worthy reward prepared, for '{questTitle}' was handled impeccably." },
        { req = { "questTitle", "questTurnIn" }, t = "All obligations under '{questTitle}' are met; onward to {questTurnIn} for settlement." },
        { req = { "questTitle", "questTurnIn" }, t = "Let us deliver our triumph on '{questTitle}' to {questTurnIn} before the polish fades." },
        { req = { "questTitle", "questTurnIn" }, t = "With '{questTitle}' wrapped up cleanly, {questTurnIn} will have little choice but to applaud." },
    },
    General = {
        { req = "questTitle", t = "'{questTitle}' is finished—handled with crisp efficiency and zero unseemly fuss." },
        { req = "questTitle", t = "Consider '{questTitle}' complete; now for the pleasant business of collecting recompense." },
        { req = "questTitle", t = "Every detail of '{questTitle}' is settled—nothing remains save the final bow." },
        { req = "questTitle", t = "We have brought '{questTitle}' to a most satisfactory conclusion." },
        { req = "questTitle", t = "'{questTitle}' requires no further effort; our patron will receive sterling results." },
        { req = "questTitle", t = "Cross '{questTitle}' off the ledger—done cleanly, done properly, done in style." },
        { req = "questTitle", t = "With '{questTitle}' accomplished, we may turn our attention to collecting our fee." },
        { req = "questTitle", t = "Another commission mastered: '{questTitle}' awaits only its formal close." },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.SKYBORNE = {
    DAWN = {
        "First light gilds {zone} like a fresh coat of lacquer—almost worthy of rising early.",
        "Morning air carries a crisp clarity; even the wilds appear briefly civilized at dawn.",
        "The sunrise paints a tasteful horizon, though I still maintain noon is a kinder hour.",
    },
    DUSK = {
        "Twilight drapes {zone} in velvet and amber—the world's most flattering lighting.",
        "Evening settles with quiet ceremony; precisely the hour for good company and better wine.",
        "Watch how sunset softens every rough edge across {zone} into pure romance.",
    },
    NIGHT = {
        "Starlight suits {zone} far better than harsh midday glare—cool, poised, and dramatic.",
        "After dark the noisy rabble thins out, leaving the night air to those with finer sensibilities.",
        "Moonbeams across {zone} lend an air of high intrigue to even the humblest road.",
    },
    SNOW = {
        "Frost turns {zone} into an alabaster salon, lovely to admire and brisk on the fingertips.",
        "Fresh snow muffles the clamor of the world—a blessing, provided one's cloak is properly lined.",
        "Winter in {zone} has undeniable elegance, though it shows zero mercy to careless footwear.",
    },
    DESERT = {
        "Endless sand and relentless sun—{zone} tests both one's endurance and one's complexion.",
        "Dry heat shimmers over {zone} like blown glass; I would trade a minor relic for chilled water.",
        "There is a stark grandeur to {zone}, even if grit insists on inviting itself into every seam.",
    },
    SWAMP = {
        "Mire and mist across {zone}—my poor boots will require an apology and a thorough scrubbing.",
        "The humidity of {zone} is an outright assault on composure, yet here we stand undaunted.",
        "Stagnant water and buzzing pests; {zone} clearly missed the invitation to high society.",
    },
    JUNGLE = {
        "Lush, theatrical, and unruly—{zone} dresses in emerald without ever consulting a tailor.",
        "Beneath this dense canopy in {zone}, every leaf drips with humid drama.",
        "Vibrant blooms cannot quite disguise how eagerly {zone} tries to tangle one's cloak.",
    },
    COAST = {
        "Salt spray and wide horizons—{zone} has the bracing charm of a grand seaside promenade.",
        "The tide keeps a steadier rhythm than most court orchestras along the shores of {zone}.",
        "Breezes off the water in {zone} clear the mind, even if they wreak havoc on careful grooming.",
    },
    FOREST = {
        "Sunbeams filtering through {zone} create a cathedral of green far grander than stone.",
        "Tall timber and hushed moss give {zone} an aristocratic hush one rarely finds in towns.",
        "Strolling beneath the boughs of {zone} feels almost like touring a private royal preserve.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.SKYBORNE = {
    EAT_FULL = {
        "Sustained and thoroughly composed—now the day may properly resume.",
        "A modest repast, yet it restored both my vigor and my good humor.",
        "Well dined and unhurried; one performs best on a proper foundation.",
        "Appetite satisfied—I feel sharp enough to cut silk with a glance.",
        "That hit the mark nicely; civilization begins with a decent meal.",
        "Strength replenished and posture restored—ready for whatever drama awaits.",
        "Not quite banquet cuisine, I admit, though it served its purpose admirably.",
        "Finished to the last crumb and feeling altogether revitalized.",
        "My energies are back in alignment; let us see what dares test us next.",
        "Nourished and refreshed—no more excuses for sluggish footwork.",
        "One brief sit-down and I am once again fit for polite—or violent—company.",
        "Well fed and impeccably poised; onward without further delay.",
    },
    DRINK_FULL = {
        "Refreshed to the brim—my mind feels clear as cut crystal.",
        "Thirst banished and focus sharpened; that draught worked wonders.",
        "Every reserve restored—I am ready to weave brilliance anew.",
        "A cool swallow restores more than energy; it restores perspective.",
        "Parched no longer, and altogether back at peak elegance.",
        "Vessels filled and spirit buoyant—we may proceed at a brisk clip.",
        "Nothing revives crisp concentration like a properly timed refreshment.",
        "Replenished from head to toe; let the next challenge step forward.",
        "That cleared the cobwebs swiftly—my readiness is absolute.",
        "Not a shred of fatigue lingers; I could cross three provinces like this.",
        "Composed, revived, and brimming with quiet power once more.",
        "Flask corked and vitality brimming—back to the spotlight.",
    },
    CONVERSATION_STARTER = {
        "Tell me candidly—which tavern in Azeroth actually pours something worth drinking?",
        "Do you judge an adventurer first by their blade, their manners, or the cut of their cloak?",
        "If you could claim any manor or spire in the realm, which view would you demand?",
        "What is the most gloriously ridiculous scrape you have ever talked your way out of?",
        "Between crisp mountain air and a sunlit coastal terrace, where does your heart settle?",
        "Have you ever met a brigand with genuinely admirable table manners?",
        "What rare delicacy on the road has actually lived up to its lofty reputation?",
        "Would you rather dine with a witty rogue or an unbearably earnest paladin?",
        "Which corner of the world surprised you with unexpected beauty when you least expected it?",
        "If songs are sung of our travels, which embarrassing detour should we quietly omit?",
        "What keeps you marching when the rain is sideways and the inn is ten miles off?",
        "Do you believe fortune favors the bold, or merely those who pack better supplies?",
        "Which city skyline looks finest when the lanterns flicker alive at dusk?",
        "If coin were no obstacle, what absurd luxury would you bring into the wilderness?",
        "Have you kept a single souvenir from your travels that you refuse to part with?",
        "What is the finest piece of advice a seasoned stranger ever offered you on the road?",
        "When a plan unravels mid-battle, do you improvise with flair or silently curse the architect?",
        "Which season flatters these lands most—bright spring, golden autumn, or crisp winter?",
        "Do you travel for glory, curiosity, or simply because staying indoors grows tiresome?",
        "What sort of company makes a treacherous march feel half its actual length?",
    },
    SKILL_MILESTONE = {
        "Notice the finer touch—practice invariably yields polish. ({skill} {skillRank})",
        "My craft advances another graceful notch toward perfection. ({skill} {skillRank})",
        "Refinement is never accidental; witness the latest proof. ({skill} {skillRank})",
        "A crisp leap in mastery, achieved with minimal sweat and maximal poise. ({skill} {skillRank})",
        "Even the sharpest critic would nod in approval at this progress. ({skill} {skillRank})",
        "Discipline pays handsome dividends, as my hands have just demonstrated. ({skill} {skillRank})",
        "Another rung ascended on the ladder of true artistry. ({skill} {skillRank})",
        "Finer technique, cleaner execution—precisely the standard I expect of myself. ({skill} {skillRank})",
        "Skill matures like a prized vintage when tended with care. ({skill} {skillRank})",
        "My command of the craft grows noticeably more distinguished by the day. ({skill} {skillRank})",
        "Sloppy amateurs take note: this is what steady elegance produces. ({skill} {skillRank})",
        "Marked improvement, effortlessly worn—shall we aim higher still? ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "A fresh height of distinction reached—and look how effortlessly I wear it. (Level {level})",
        "My stature rises yet again; the horizon ought to take polite notice. (Level {level})",
        "Another tier of excellence claimed with poise and zero untidy panic. (Level {level})",
        "Growth becomes me, would you not agree? Sharper, steadier, unmistakable. (Level {level})",
        "Step by measured step, greatness turns from ambition into habit. (Level {level})",
        "I feel the surge of new polish settling neatly into place. (Level {level})",
        "Past challenges now look charmingly small from this new vantage. (Level {level})",
        "Experience is the finest tailor—every trial leaves me better fitted than before. (Level {level})",
        "Consider this my latest calling card to whatever lurks ahead. (Level {level})",
        "Ascension suits my temperament far better than stagnation ever could. (Level {level})",
        "That familiar golden brilliance—always a pleasure to greet a new milestone. (Level {level})",
        "Stronger, shrewder, and still impeccably composed—let the next chapter begin. (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.SKYBORNE = {
    { req = { "auctionItem", "auctionPrice" }, t = "Listing {auctionItem} at {auctionPrice}—fair value for a buyer of discerning taste." },
    { req = { "auctionItem", "auctionPrice" }, t = "Someone with sense and coin will gladly claim {auctionItem} for {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "I place {auctionItem} upon the market at {auctionPrice}; haggling is for dockside peddlers." },
    { req = { "auctionItem", "auctionPrice" }, t = "{auctionItem} awaits a worthy patron at {auctionPrice}—quality never apologizes for its worth." },
    { req = { "auctionItem", "auctionPrice" }, t = "Let the auction house display {auctionItem} at {auctionPrice}, where proper connoisseurs may bid." },
    { req = { "auctionItem", "auctionPrice" }, t = "Offered at {auctionPrice}, {auctionItem} is practically an act of charity toward the discerning." },
    { req = { "auctionItem", "auctionPrice" }, t = "Consigned {auctionItem} for {auctionPrice}; refined goods deserve dignified commerce." },
    { req = { "auctionItem", "auctionPrice" }, t = "May {auctionItem} find an appreciative owner at {auctionPrice} before dusk settles." },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.SKYBORNE = {
    { req = { "hearth", "prevHome" }, t = "Relocating my hearth from {prevHome} to {hearth}—a discerning traveler always improves their address." },
    { req = { "hearth", "prevHome" }, t = "Farewell, {prevHome}; {hearth} shall have the honor of hosting my return henceforth." },
    { req = { "hearth", "prevHome" }, t = "I have shifted my lodgings from {prevHome} to {hearth} in pursuit of fresher scenery." },
    { req = { "hearth", "prevHome" }, t = "{prevHome} served its turn admirably, yet {hearth} now claims my calling card." },
    { req = { "hearth", "prevHome" }, t = "My stone now answers to {hearth} rather than {prevHome}; change keeps the spirit lively." },
    { req = { "hearth", "prevHome" }, t = "Leave {prevHome} with fond regards—{hearth} promises a far more convenient parlor." },
    { req = { "hearth", "prevHome" }, t = "From {prevHome} to {hearth}: one must always keep one's quarters aligned with one's ambitions." },
    { req = { "hearth", "prevHome" }, t = "The innkeeper at {hearth} now keeps my key; do forward any correspondence from {prevHome}." },
}

