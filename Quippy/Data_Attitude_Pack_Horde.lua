local _, ns = ...

-- Horde Attitudes (ORC, UNDEAD, TAUREN, TROLL): 1,180 bespoke Party, Heal, Buff, FieldCraft, Atmosphere, Eat/Drink Full, Starter & Milestone quips
-- 100% agent-written in authentic voice; zero programmatic openers or regex swaps.

-- =========================================================================
-- ATTITUDE PACK: ORC
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.ORC = {
    Campfire = {
        "Good blaze, {partyMember}! Pull up close and chase da chill outta yer joints.",
        "{partyMember} knows how to build a proper fire — stout flames and zero fuss.",
        "Toss another log on, {partyMember}; we got stories to trade before {zone} wakes up.",
        "Warm coals beat cold steel any night, and {partyMember} nailed dis pit.",
        "Sit by da embers, {partyMember}, and let da smoke carry off today's bruises.",
        "Nothing puts grit back in a fighter like a crackling hearth out here in {subzone}, {partyMember}.",
        "Flames are leaping high now — solid camp craft, {partyMember}.",
        "Keep yer boots dry by {partyMember}'s fire; da wilds ain't gonna hand us mercy tomorrow.",
        "Sparks climbing straight to da stars! {partyMember} turned {zone} into a fine camp.",
        "Rest yer shoulders while da logs pop, {partyMember}; me got first watch covered.",
        "Crackling wood, hot coals, stout company — {partyMember} brought da best part of da road.",
        "Pull da meat off da pack, {partyMember}; a fire dis bright begs fer a feast.",
    },
    Food = {
        "Dig right in, {partyMember}, 'cause empty bellies lose fights fast.",
        "Hearty grub beats fancy banquets every time — eat heavy, {partyMember}!",
        "{partyMember}'s got da right idea: pack yer ribs now, swing harder later.",
        "Save da scraps fer da wolves, {partyMember}; fighters take da thick cuts.",
        "No shame in chewing loud, {partyMember} — strong work burns a mountain of rations.",
        "Pass da salt if ya need it, {partyMember}, just don't skimp on fuel.",
        "A full gut makes da pack feel half as heavy, right {partyMember}?",
        "Crunch it down good, {partyMember}; da trail ahead demands every ounce of strength.",
    },
    EatStart = {
        "Take yer time chewing, {partyMember}; me'll keep an eye on da brush till ya finish.",
        "{partyMember}'s breaking out da rations — hold da line, lads, let 'em eat in peace.",
        "First bite's always da best, {partyMember}; get some real meat in ya before we move.",
        "Sit tight and work through dat meal, {partyMember}; no rush while da road's quiet.",
        "Watching {partyMember} crack open a fresh ration reminds me how long we been marching.",
        "Tuck in proper, {partyMember} — nobody charges into trouble on a hollow stomach.",
    },
    DrinkStart = {
        "Drink deep, {partyMember}; da next brawl can wait till yer flask runs dry.",
        "{partyMember}'s taking a breather wit da waterskin — give 'em room to refill.",
        "Cool water first, big spells after — pace yerself, {partyMember}.",
        "Pull a long gulp, {partyMember}; dry throats make sloppy battle cries.",
        "We'll hold up right here while {partyMember} washes down da dust.",
        "Tip dat skin back, {partyMember}, and soak up all da spark ya need.",
    },
    EatFull = {
        "Belly full and grip steady — {partyMember} looks ready to smash right through a wall!",
        "Look at {partyMember} now: fed, rested, and spoiling fer da next scrap.",
        "Dat meal put da fire right back in {partyMember}'s stride; let's roll!",
        "Wipe da crumbs and grab yer gear, {partyMember} — da hunt's back on.",
        "Nothing beats a hearty spread fer putting iron back in {partyMember}'s swing.",
        "All patched up from da inside out, {partyMember}! Lead da way.",
    },
    DrinkFull = {
        "Spark's roaring back in {partyMember} now — stand clear, foes!",
        "Flask's empty and {partyMember}'s brimming wit thunder again; let's move!",
        "Refreshing gulp did its job — {partyMember} is sharp and ready to let loose.",
        "Spirit's topped off and eyes are bright; {partyMember} can carry us through da storm.",
        "Back at full roar, {partyMember}! Time to put dat restored power to work.",
        "Dry spell's over — {partyMember} looks fit to shake da whole valley.",
    },
    LevelUp = {
        "Thunderous strike, {partyMember}! Da ground's gonna tremble harder under yer boots now! (Level {level})",
        "Look at {partyMember} growing fiercer by da hour — proud to march beside ya! (Level {level})",
        "More grit, more wallop, same stout heart — well earned, {partyMember}! (Level {level})",
        "Warchiefs and kings alike would nod at dat surge of might, {partyMember}! (Level {level})",
        "Every scar paid off right there, {partyMember} — hit da next foe twice as hard! (Level {level})",
        "Big roar fer {partyMember}! Dat's real battle-forged seasoning shining through! (Level {level})",
        "Foes better pack extra shields now dat {partyMember}'s climbed another rung! (Level {level})",
        "Stronger arms, sharper instincts — keep smashing forward, {partyMember}! (Level {level})",
    },
    Travel = {
        "Keep yer boots moving, {partyMember}; {zone} ain't gonna cross itself.",
        "Long road ahead, {partyMember}, but da miles fly faster wit stout company.",
        "Watch da ridge line, {partyMember} — {zone} loves hiding teeth behind pretty hills.",
        "Match me stride, {partyMember}, and we'll beat sunset to da next camp.",
        "Dust on our cloaks and thunder in our heels — good marching wit ya, {partyMember}.",
        "Shoulders loose and weapons handy, {partyMember}; trouble likes ambush bends.",
        "No shortcut beats two sturdy legs and a trusty partner, eh {partyMember}?",
        "Let's chew up dis stretch of {zone}, {partyMember}, before da wind turns foul.",
    },
    Transport = {
        "Hold da railing tight, {partyMember}; wooden decks rock worse than an angry kodo.",
        "Step lively up da gangplank, {partyMember}, or we're swimming da whole crossing!",
        "Engines rattling, sails snapping — {partyMember}, me still trusts dirt over decks.",
        "Find a sturdy post, {partyMember}; one rough swell and our packs go overboard.",
        "Nothing to do till we hit da far dock, {partyMember} — sharpen yer edge while we ride.",
        "Keep yer belly steady, {partyMember}; dis contraption groans louder than a siege ram.",
    },
    Hearthstone = {
        "Safe roads home, {partyMember}! Next round's on me when our paths cross again.",
        "Hearth's calling {partyMember} back to warm beds — fight proud till we meet again!",
        "Go get some real rest, {partyMember}; ya pulled more than yer share today.",
        "Blue glow's taking {partyMember} away — keep yer axe sharp and yer spirit fierce!",
        "May da hearth fire welcome ya warm, {partyMember}; good brawling by yer side.",
        "Heading home already, {partyMember}? Save me a seat by da tavern blaze!",
    },
    Polymorph = {
        "Hands off da woolly one, lads! {partyMember} boxed dat brute fair and square.",
        "Ha! {partyMember} turned a mean fighter into mutton — nobody poke it!",
        "Leave dat fluffy pest alone till we clear da rest; {partyMember}'s holding it tight.",
        "Don't swing near {partyMember}'s sheep unless ya wanna wake a very angry beast!",
        "Smart lock, {partyMember} — we'll carve up its buddies first, then shear it last.",
        "Keep yer cleave wide of da wool, folks; {partyMember} bought us breathing room.",
    },
    Cannibalize = {
        "Waste not, want not, eh {partyMember}? Battlefield rations come fresh if ya got da nerve.",
        "Gnarly snack, {partyMember}, though me respects a fighter who keeps standing any way they can.",
        "Eat fast, {partyMember} — da rest of 'em are watching and looking mighty nervous!",
        "Not me first pick fer supper, {partyMember}, yet it sure beats bleeding out in da dirt.",
        "Cold steel drops 'em, {partyMember} cleans da plate — brutal and practical!",
        "Wipe yer chin when yer done, {partyMember}; nothing scares foes like a mid-fight feast.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.ORC = {
    Direct = {
        "Solid mend, {healerName}! Felt dat stitch da cracks right outta me ribs.",
        "Owe ya a stout mug fer dat patch-up, {healerName} — back in da thick of it!",
        "{healerName} keeps da blood inside where it belongs; finest mender on dis road!",
        "Warm light, steady hands — {healerName} just bought me another ten swings.",
        "Dat's da stuff, {healerName}! Pain's gone and me grip's iron again.",
        "Couldn't ask fer a sharper watch at me back than {healerName}.",
        "Knocked me bruises flat, {healerName}! Now watch me return da favor to dem.",
        "Strong medicine, {healerName} — me'll make sure nothing lays a claw on ya.",
    },
    CombatSave = {
        "By da ancestors, {healerName}, dat pulled me straight outta da grave's jaws!",
        "Thought me boots were done fer till {healerName} slammed da door on death!",
        "Clutch save, {healerName}! Name yer tavern later — da whole tab's mine!",
        "Half a heartbeat from kissing dirt, and {healerName} yanked me upright again!",
        "Dat right there is true warrior grit, {healerName} — ya stood firm when it counted!",
        "Still breathing thanks to {healerName}; now somebody's gonna pay double fer trying!",
    },
    ShieldOrHot = {
        "Got yer ward wrapped tight, {healerName} — let 'em try cracking dis shell!",
        "Steady mending hums right through me bones; smart prep, {healerName}.",
        "{healerName}'s blessing keeps patching me up faster than dey can dent me!",
        "Wrapped in {healerName}'s guard and itching fer a charge — bring 'em on!",
        "Feels like an extra coat of iron, {healerName}; much obliged!",
        "Slow and steady light from {healerName} lets me swing without blinking.",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.ORC = {
    NamedStranger = {
        "Big thanks, {bufferName}! {buffName} hits like a fresh gust of mountain wind!",
        "{bufferName} drops {buffName} and keeps striding — now dat's honorable road manners!",
        "Much obliged fer {buffName}, {bufferName}; may yer own blade never dull!",
        "Felt {buffName} snap into place — stout gift from ya, {bufferName}!",
        "Passing {buffName} to a stranger proves yer heart's solid gold, {bufferName}.",
        "Strength to yer arm, {bufferName}! Me'll put {buffName} to honest work right quick.",
        "Didn't expect {buffName} on dis dusty stretch — cheers, {bufferName}!",
        "Generous spirit, {bufferName}! {buffName} just made da road ahead a whole lot smoother.",
    },
    General = {
        "Whoa, {buffName} right outta da blue! Whoever cast dat has me respect!",
        "Feeling twice as tough wit {buffName} humming in me chest — much obliged!",
        "Free {buffName} on da open trail? Good folk still walk dis world!",
        "Stout blessing, stranger! {buffName} gonna help me crack some real skulls today.",
        "Nothing beats an unexpected splash of {buffName} before a brawl.",
        "Shoulders feel lighter already wit {buffName} riding along — thanks, friend!",
        "Kind magic like {buffName} deserves a hearty roar of gratitude!",
        "Whoever tossed {buffName} me way, may yer hearth stay roaring and yer packs stay heavy!",
        "Got {buffName} sparking at me heels — da wilds better watch demselves now!",
        "Roadside generosity ain't dead; {buffName} hit right where it counts.",
        "Appreciate {buffName}, traveler! Next beast me drop is in yer honor.",
        "Crisp jolt of {buffName} — makes a warrior wanna run straight up a cliff!",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.ORC = {
    "Bah, me hands ain't seasoned enough yet — needs {reqSkill} at {reqRank} to work dis clean.",
    "Stubborn prize won't budge till me pushes {reqSkill} up to {reqRank}.",
    "Not quite there! Gonna need {reqRank} in {reqSkill} before dis gives way.",
    "Fingers slipped right off — dis demands {reqSkill} {reqRank}, no shortcuts.",
    "Tougher haul than it looks; gotta train {reqSkill} to {reqRank} first.",
    "No point ruining good spoils when me {reqSkill} ain't hit {reqRank} yet.",
    "Respect da craft: dis wants {reqSkill} at {reqRank}, so me'll come back sharper.",
    "Hmph, raw muscle alone won't cut it — needs {reqRank} {reqSkill} to pry it loose.",
    "Leaving it intact till me earns {reqSkill} {reqRank}; waste is fer amateurs.",
    "Marked it in me head — once {reqSkill} reaches {reqRank}, dis one's mine!",
    { req = "gatherTarget", t = "Dis {gatherTarget} laughs at me tools — gotta reach {reqSkill} {reqRank} first." },
    { req = "gatherTarget", t = "Can't crack {gatherTarget} clean without {reqRank} in {reqSkill}; back to practice!" },
    { req = "gatherTarget", t = "Prime {gatherTarget} sitting right there, locked behind {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Me tried, yet {gatherTarget} won't yield till {reqSkill} climbs to {reqRank}." },
    { req = "gatherTarget", t = "Too tricky a touch on dis {gatherTarget} — demands {reqSkill} at {reqRank}." },
    { req = "gatherTarget", t = "Hold tight, {gatherTarget}; soon as me hits {reqSkill} {reqRank}, me's coming back fer ya!" },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.ORC = {
    Slay = {
        "Another {questTarget} bites da dust — dis hunt's heating up proper!",
        "Drop 'em hard and keep moving; {questTarget} ain't stopping dis march.",
        "One fewer {questTarget} prowling around to bother honest folk.",
        "Clean strike on dat {questTarget} — me rhythm's dialed right in now.",
        "Tally's climbing: {questCur}/{questMax} {questTarget} down and plenty of fight left!",
        "Only {questLeft} more {questTarget} standing between me and a hot meal.",
        "Count hits {questCur}/{questMax} on {questTarget} — da trail's clearing fast.",
        "Just {questLeft} {questTarget} left to flatten; finish strong!",
    },
    Collect = {
        "Snagged another {questTarget} — pack's getting heavier wit da good stuff.",
        "Tucked dat {questTarget} safe inside; dis errand's rolling right along.",
        "Solid find! One more {questTarget} in da satchel beats wandering empty-handed.",
        "Grabbed a fresh {questTarget} before anything else could chew on it.",
        "Got {questCur}/{questMax} {questTarget} stowed — getting real close now!",
        "Just {questLeft} more {questTarget} to scoop up and dis haul's squared away.",
        "Pack tally reads {questCur}/{questMax} {questTarget}; keep those eyes peeled.",
        "Down to {questLeft} {questTarget} left — shouldn't take long to finish dis sweep.",
    },
    SlayComplete = {
        "Last {questTarget} hit da dirt! Da job's done clean and loud.",
        "Cleared out every {questTarget} on da list — time to collect our due!",
        "No more {questTarget} needed; da field's quiet and me blade's satisfied.",
        "Dat seals it fer {questTarget}! Good scrap from start to finish.",
        "All {questTarget} accounted fer — wipe da steel and head back proud.",
        "Broke da back of dem {questTarget}! Nobody's gonna doubt dis work.",
    },
    CollectComplete = {
        "Pack's stuffed full of {questTarget}! Every last piece secured.",
        "Got all da {questTarget} we came fer — no more rummaging in da mud!",
        "Final {questTarget} tucked away; time to haul dis load home.",
        "Every single {questTarget} accounted fer — clean sweep, zero wasted steps.",
        "Dat's da last {questTarget} in da pouch! Let's trade weight fer coin.",
        "Full bundle of {questTarget} ready to hand over — sturdy work!",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.ORC = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "Wrapped up '{questTitle}' clean — time to march straight back to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is in da bag; {questTurnIn} better have our reward waiting." },
        { req = { "questTitle", "questTurnIn" }, t = "Done and dusted on '{questTitle}'! Let's haul da news over to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Honest sweat finished '{questTitle}' — heading to {questTurnIn} to square up." },
        { req = { "questTitle", "questTurnIn" }, t = "No loose ends left on '{questTitle}'; {questTurnIn}'s gonna grin wide hearing dis." },
        { req = { "questTitle", "questTurnIn" }, t = "Boot tracks point straight to {questTurnIn} now dat '{questTitle}' is whipped!" },
        { req = { "questTitle", "questTurnIn" }, t = "Checked off '{questTitle}' wit grit to spare — off to report to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' took some elbow grease, and {questTurnIn} owes us a hearty handshake." },
    },
    General = {
        { req = "questTitle", t = "Knocked out '{questTitle}' proper — ready to claim what's earned!" },
        { req = "questTitle", t = "'{questTitle}' is finished; feels mighty fine crossing dat off da board." },
        { req = "questTitle", t = "All settled on '{questTitle}' — time to trade hard work fer honest coin." },
        { req = "questTitle", t = "Put '{questTitle}' to bed clean; let's go turn it in before dark." },
        { req = "questTitle", t = "Not a hitch left in '{questTitle}' — stout job from first step to last." },
        { req = "questTitle", t = "Wrapped '{questTitle}' up tight! Onward to collect da spoils." },
        { req = "questTitle", t = "'{questTitle}' is done and proud; me shoulders already feel lighter." },
        { req = "questTitle", t = "Closed da book on '{questTitle}' — now fer da best part, getting paid!" },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.ORC = {
    DAWN = {
        "Sun's cracking da ridge over {zone} — fresh day, fresh fights, fresh glory!",
        "Crisp morning air wakes da blood faster than ten battle horns.",
        "First light hitting da steel always puts a grin on me face.",
    },
    DUSK = {
        "Shadows stretching long across {zone} — best hour to light a stout camp blaze.",
        "Sky's burning ember-red; day's work is winding down, yet stay sharp.",
        "Twilight settles heavy when da wind drops — keep yer boots near dry ground.",
    },
    NIGHT = {
        "Stars burn bright above {zone}, and da critters come out bold after dark.",
        "Quiet night out here — da kind where every snapping twig tells a tale.",
        "Moonlight on da trail means cool marching and sharp ears.",
    },
    SNOW = {
        "Frost bites hard in {zone}, so keep swinging to keep da blood roaring!",
        "Deep snow makes da legs earn every step — builds real grit!",
        "Cold wind whistling through me cloak; a hot stew later's gonna taste like heaven.",
    },
    DESERT = {
        "Baking sun and grit in me boots — {zone} tests who's tough and who wilts.",
        "Dry heat sucks da waterskin fast; drink smart and march steady.",
        "Sand everywhere ya look, yet da horizon stays wide and honest.",
    },
    SWAMP = {
        "Muck grabs at yer heels in {zone} like it wants to keep yer boots fer itself!",
        "Thick mist, buzzing bugs, soggy air — ugly country breeds tough fighters.",
        "Watch every puddle out here; half dis mud hides teeth underneath.",
    },
    JUNGLE = {
        "Vines and roaring beasts around every bend — {zone} keeps da heart pounding!",
        "Steamy canopy blocks da sun, so trust yer ears as much as yer eyes.",
        "Wild green walls everywhere; hack a clean path and never drop yer guard.",
    },
    COAST = {
        "Salt spray in {zone} stings da eyes, yet dat ocean roar hits right in da chest.",
        "Crashing surf drowns out footsteps — keep watch both seaward and shoreward.",
        "Breezy shore air smells like brine, timber, and far-off adventures.",
    },
    FOREST = {
        "Tall timber and soft earth under {zone}'s canopy — prime hunting ground.",
        "Leaves rustling overhead sound peaceful right till something leaps outta da brush.",
        "Smell of pine and damp bark makes a long patrol feel downright good.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.ORC = {
    EAT_FULL = {
        "Stomach's packed tight and strength's roaring back — ready fer whatever's next!",
        "Good grub turns a weary marcher right back into a wrecking ball.",
        "Wiped da plate clean! Nothing beats honest food after hard scrapping.",
        "Belly's warm, grip's solid, and me boots are itching fer action again.",
        "Proper feast right there — felt every bite go straight to me shoulders.",
        "No hollow ribs on dis patrol; fed up and fired up!",
        "Crushed dat ration down to da crumbs — bring on da next trouble!",
        "Full gut makes da armor sit lighter and da swings land heavier.",
        "Hearty meal hits better than any fancy tonic — let's move out!",
        "Rested, stuffed, and ready to trade blows wit anything foolish enough to step up.",
        "Dat stew put thunder straight back into me stride!",
        "Finished eating and feeling ten feet tall — point me at da fight!",
    },
    DRINK_FULL = {
        "Throat's cool and spirit's brimming — back to full thunder!",
        "Empty flask, full power — nothing slows dis march now.",
        "Fresh draft woke up every spark in me veins; ready to roll!",
        "Dry spell's smashed! Mind's crisp and power's humming loud again.",
        "Long gulp did da trick — topped off and itching to cut loose.",
        "Refreshing down to da last drop; me's charged up and steady.",
        "Cool water beats fire in da belly — back in peak fighting trim!",
        "Spirit's roaring like a stoked forge again; let's get moving!",
        "Took a proper breather wit da waterskin and now da spark's blazing bright.",
        "No more parched throat — voice is loud and power's full!",
        "Every drop counted; feeling sharp, primed, and ready to rumble.",
        "Waterskin's strapped back on and me's brimming wit fresh grit!",
    },
    CONVERSATION_STARTER = {
        "What's da toughest beast ya ever stared down witout blinking?",
        "If we hit an inn tonight, ya ordering roasted boar or thick spiced stew?",
        "Ever carry a lucky charm in yer pack, or ya trust cold iron alone?",
        "Which road out here gave ya da gnarliest scar worth bragging about?",
        "Think da weather's gonna hold, or are we marching into mud by sundown?",
        "Who taught ya how to hold yer ground when a brawl goes sideways?",
        "Got a favorite campfire tale, or ya saving da good ones fer a rainy night?",
        "What's da heaviest haul ya ever lugged back to town on two tired legs?",
        "Rather cross a howling mountain pass or wade through knee-deep swamp?",
        "Ever meet a rival ya respected so much ya bought 'em a drink after?",
        "How do ya keep yer gear from rusting when da rain won't quit fer days?",
        "Think there's still untouched treasure tucked in these hills, or did bandits grab it all?",
        "What song gets yer boots stomping when a patrol drags on too long?",
        "If ya could forge one dream weapon tomorrow, what would ya name it?",
        "Notice how tavern bread always tastes twice as good after a rough week?",
        "Ever wake up on watch convinced a stump was an ambusher?",
        "Which sounds worse to ya: marching hungry or marching wit wet socks?",
        "Got unfinished business waiting down dis road, or just chasing glory?",
        "What's da smartest piece of battle wisdom an old veteran ever threw yer way?",
        "Ready to make today a story folks'll still shout about next winter?",
    },
    SKILL_MILESTONE = {
        "Hands are getting surer every swing — honest practice pays off! ({skill} {skillRank})",
        "Sharper craft, cleaner work, zero wasted motion! ({skill} {skillRank})",
        "Sweat and stubborn grit just pushed me craft up another notch! ({skill} {skillRank})",
        "Watch dat handiwork now — real mastery takes muscle and patience! ({skill} {skillRank})",
        "Getting downright handy at dis trade; even da old masters would grunt approval! ({skill} {skillRank})",
        "Every blister earned its keep right there! ({skill} {skillRank})",
        "Smooth as oiled steel — dis skill's starting to sing! ({skill} {skillRank})",
        "Not bad fer rough knuckles, eh? Progress hits sweet! ({skill} {skillRank})",
        "Pushed through da clumsy stretch and came out sharper on da far side! ({skill} {skillRank})",
        "Another rung climbed by sheer grit and stubborn focus! ({skill} {skillRank})",
        "Tools feel like part of me own arms now — solid jump! ({skill} {skillRank})",
        "Hard work never lies; da craft grows stronger every single day! ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "Boom! Felt dat rush of battle-forged might from boots to crown! (Level {level})",
        "Stronger stride, heavier swing — let da wilds bring their biggest brutes! (Level {level})",
        "Every bruise, mile, and scrap just paid out in pure power! (Level {level})",
        "Standing taller and hitting harder — dis warrior's just warming up! (Level {level})",
        "Thunder in me chest and iron in me grip; what a climb! (Level {level})",
        "Foes who gave me trouble yesterday won't last three heartbeats now! (Level {level})",
        "Earned every ounce of dis seasoning da honest way — wit sweat and steel! (Level {level})",
        "Hear dat roar? Dat's another milestone cracked wide open! (Level {level})",
        "Older scars, sharper instincts, fiercer heart — keep pressing forward! (Level {level})",
        "Feels like me could arm-wrestle a mountain giant and win! (Level {level})",
        "Nothing stops a fighter who refuses to quit — onward and upward! (Level {level})",
        "Fresh surge of strength right when da road gets meaner — bring it on! (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.ORC = {
    { req = { "auctionItem", "auctionPrice" }, t = "Dropped {auctionPrice} on {auctionItem} — steep coin, yet worth every copper!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Snatched {auctionItem} fer {auctionPrice}! Now dat's an honest upgrade." },
    { req = { "auctionItem", "auctionPrice" }, t = "Paid {auctionPrice} fair and square fer {auctionItem}; let's put it to work!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Coin purse feels lighter by {auctionPrice}, yet {auctionItem} makes me grin wide." },
    { req = { "auctionItem", "auctionPrice" }, t = "Outbid da crowd at {auctionPrice} and walked off wit {auctionItem}!" },
    { req = { "auctionItem", "auctionPrice" }, t = "No haggling needed when {auctionItem} sits right there fer {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "Stout trade: {auctionPrice} outta me pouch, gleaming {auctionItem} in me grip!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Worth bleeding a few errands fer {auctionPrice} — {auctionItem} belongs wit me now." },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.ORC = {
    { req = { "hearth", "prevHome" }, t = "Packed me bedroll outta {prevHome} — {hearth}'s da new home base now!" },
    { req = { "hearth", "prevHome" }, t = "Good nights back in {prevHome}, yet {hearth} sits closer to da action." },
    { req = { "hearth", "prevHome" }, t = "Bound me hearthstone to {hearth}; {prevHome} treated me fair, time to move on." },
    { req = { "hearth", "prevHome" }, t = "Swapped {prevHome} fer {hearth} — new roof, fresh stew pot, same stout spirit!" },
    { req = { "hearth", "prevHome" }, t = "Leaving {prevHome} behind me boots; {hearth}'s fire holds me stone tonight." },
    { req = { "hearth", "prevHome" }, t = "Hearth's set tight in {hearth} now — cheers to {prevHome} fer keeping da rain off!" },
    { req = { "hearth", "prevHome" }, t = "Traded {prevHome}'s rafters fer {hearth}'s warm hearth; ready fer dis region!" },
    { req = { "hearth", "prevHome" }, t = "Whenever trouble gets too hot, me stone snaps straight to {hearth} instead of {prevHome}." },
}

-- =========================================================================
-- ATTITUDE PACK: UNDEAD
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.UNDEAD = {
    Campfire = {
        "Draw closer to the embers, {partyMember}; we may as well pretend {zone} has hospitality.",
        "A modest blaze, {partyMember}, yet it holds back the damp far better than our reputations.",
        "Smoke always finds the finest cloak in {subzone}—do sit upwind, {partyMember}.",
        "Nothing says high society quite like crouching over damp twigs beside {partyMember}.",
        "Keep the kindling dry, {partyMember}; shivering in the dark is dreadfully unrefined.",
        "Warmth is a fleeting luxury in {zone}, {partyMember}, so indulge while the sparks last.",
        "Should anything stalk us from the shadows, {partyMember}, at least it will find us well lit.",
        "Take a seat by the flame, {partyMember}, and spare me any campfire ballads.",
        "Crackling pine and soot in {subzone}—truly, {partyMember}, we spare no expense.",
        "Tend the coals if you please, {partyMember}; I refuse to suffer both gloom and a chill.",
        "One small fire against the sprawling misery of {zone}, {partyMember}. Almost poetic.",
        "Rest your boots near the hearth-glow, {partyMember}; the road ahead has no manners.",
    },
    Food = {
        "Field rations again, {partyMember}—do try to chew with a shred of dignity.",
        "Pass the crust, {partyMember}, before it hardens into a siege weapon.",
        "I have seen prison fare with more ambition than this supper, {partyMember}.",
        "If this stew does not finish us, {partyMember}, nothing on the road will.",
        "A banquet for scavengers, {partyMember}, though hunger makes critics of us all.",
        "Save the less suspicious cut for me, {partyMember}, if such a thing exists.",
        "Culinary tragedy follows us everywhere, {partyMember}; hand over the salt.",
        "Dine slowly, {partyMember}—there is no prize for surviving lukewarm provisions.",
    },
    EatStart = {
        "Hold the march a moment, {partyMember}; I am about to negotiate with these rations.",
        "Allow me a quiet minute to dine, {partyMember}, before we invite further bloodshed.",
        "Do not rush ahead, {partyMember}; even grim work pauses for bread and cheese.",
        "Sitting down to supper now, {partyMember}—try not to provoke the wildlife while I chew.",
        "I am breaking into the provisions, {partyMember}; guard the flank and spare the commentary.",
        "Give me a brief truce for a meal, {partyMember}; starvation ruins my timing.",
    },
    DrinkStart = {
        "A pause for the flask, {partyMember}; my reserves are running drier than my humor.",
        "Taking a quiet draught now, {partyMember}—keep the locals entertained without me.",
        "Hold the pace, {partyMember}; I require a long sip before conjuring another miracle.",
        "Uncorking the water skin, {partyMember}; do not start a skirmish while I pour.",
        "I am settling in for a drink, {partyMember}; an empty vessel makes poor company.",
        "Grant me a moment with the chalice, {partyMember}, and let the dust settle.",
    },
    EatFull = {
        "Supper is settled, {partyMember}, and my patience has been marginally restored.",
        "Fed, composed, and ready to ruin someone's evening, {partyMember}. Lead on.",
        "The provisions have done their duty, {partyMember}; we may resume our grim errands.",
        "Strength returned and crumbs brushed aside, {partyMember}—point us toward trouble.",
        "That meal will suffice, {partyMember}; I am fit to walk into the next ambush.",
        "Nourished and altogether unimpressed, {partyMember}. Shall we press onward?",
    },
    DrinkFull = {
        "Thirst quieted and reserves full, {partyMember}; the arcane waits on my pleasure.",
        "Flask empty, focus razor-sharp, {partyMember}—we are clear to advance.",
        "My mind is steeped and steady again, {partyMember}; bring forth the next nuisance.",
        "Refreshed to the last drop, {partyMember}. Do try to keep pace.",
        "Every drop accounted for, {partyMember}; I am ready to cast without restraint.",
        "Restored and impeccably composed, {partyMember}—let us return to our work.",
    },
    LevelUp = {
        "Another rung climbed over the ruins of our foes, {partyMember}—do try not to gloat. (Level {level})",
        "Look at you, {partyMember}, growing altogether too dangerous for polite company. (Level {level})",
        "A sharper edge suits you, {partyMember}; our enemies have reason to reconsider. (Level {level})",
        "Impressive stride, {partyMember}—perhaps we will survive this venture after all. (Level {level})",
        "Your mastery deepens, {partyMember}, and the road grows quieter for it. (Level {level})",
        "Well earned, {partyMember}; few endure long enough to wear such seasoning. (Level {level})",
        "Raise a quiet toast to your ascent, {partyMember}, before the next ambush interrupts. (Level {level})",
        "Steadier steel and darker poise, {partyMember}—truly, you are becoming formidable. (Level {level})",
    },
    Travel = {
        "Onward through {zone}, {partyMember}; misery rarely delivers itself to our door.",
        "Keep your cloak clear of the mud, {partyMember}—this stretch of {zone} forgives nothing.",
        "Another league of dust and poor scenery, {partyMember}; at least the company is tolerable.",
        "Match my stride, {partyMember}; lingering in {zone} invites the dullest sort of company.",
        "The road unwinds without mercy, {partyMember}, so let us meet it with dry boots.",
        "Watch the ridgeline, {partyMember}; {zone} has a tedious habit of hiding blades.",
        "Forward we march, {partyMember}, chasing obligations across yet another bleak horizon.",
        "Do not dawdle, {partyMember}—the sooner we cross {zone}, the sooner we find decent walls.",
    },
    Transport = {
        "Mind your footing on the gangplank, {partyMember}; drowning would be dreadfully gauche.",
        "Creaking timber and dubious schedules, {partyMember}—the pinnacle of Azerothian transit.",
        "Stay clear of the railing, {partyMember}, unless you fancy testing the harbor currents.",
        "Boarding with the rabble again, {partyMember}; keep a hand on your purse.",
        "Whether by hull, gasbag, or rattling rail, {partyMember}, I trust none of these contraptions.",
        "Find a dry corner aboard, {partyMember}, and pray the captain knows port from starboard.",
    },
    Hearthstone = {
        "My stone grows warm, {partyMember}; try not to unravel completely in my absence.",
        "A swift exit beckons, {partyMember}—leave a few villains standing for my return.",
        "The hearth calls me back to civilized walls, {partyMember}. Fare reasonably well.",
        "I vanish into hearthlight, {partyMember}; keep the carnage tidy until we meet again.",
        "Consider this my most graceful departure, {partyMember}. Until our paths cross anew.",
        "Parting is brief sorrow, {partyMember}, especially when a dry inn awaits me.",
    },
    Polymorph = {
        "Admire our freshly minted sheep, {partyMember}, and kindly keep your blade off its wool.",
        "That foe is busy grazing, {partyMember}—do not spoil the illusion with reckless steel.",
        "Leave the livestock undisturbed, {partyMember}; waking it ruins a perfectly civil arrangement.",
        "One belligerent nuisance reduced to mutton, {partyMember}. Hands off until I say otherwise.",
        "Let the wooly fool wander in peace, {partyMember}; we have livelier targets to address.",
        "Touch that sheep, {partyMember}, and I shall consider it a personal breach of etiquette.",
    },
    Cannibalize = {
        "Do avert your gaze, {partyMember}, if battlefield table manners offend your sensibilities.",
        "Waste not, want not, {partyMember}—though the seasoning out here leaves much to be desired.",
        "A grim supper, {partyMember}, yet undeniably practical when the larder runs bare.",
        "Spare me the lecture on decorum, {partyMember}; our late opponent no longer needs it.",
        "Nothing clears the field quite like an unapologetic course of leftovers, {partyMember}.",
        "Consider it the final insult to a fallen rival, {partyMember}—serve yourself no illusions.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.UNDEAD = {
    Direct = {
        "Impeccable mending, {healerName}; you spare me the indignity of a messy collapse.",
        "My thanks, {healerName}—my tailor would have wept over another ruined cloak.",
        "Timely grace, {healerName}; I do prefer staying upright during a disagreement.",
        "Clean stitching from afar, {healerName}. You almost make recklessness tempting.",
        "A well-placed draught of relief, {healerName}; I remain stubbornly present.",
        "You have a steady hand, {healerName}, which compensates nicely for my enemies' aim.",
        "Much obliged, {healerName}; bleeding on the cobblestones is terribly common.",
        "Consider my gratitude formally recorded, {healerName}—that sting faded at once.",
    },
    CombatSave = {
        "Pulled back from the precipice by {healerName}; how dreadfully dramatic of us both.",
        "I nearly missed the finale, {healerName}—your intervention has rare timing.",
        "Stolen straight from the reaper's ledger, {healerName}. I owe you a finer vintage.",
        "A fraction slower, {healerName}, and you would have inherited my unpaid debts.",
        "Breathtaking rescue, {healerName}; do not let it inflate your ego too far.",
        "You refused to let me bow out early, {healerName}—my enemies will be furious.",
    },
    ShieldOrHot = {
        "A protective veil from {healerName}; now let them bruise their knuckles trying.",
        "Quiet insurance woven by {healerName}—I do appreciate foresight in an ally.",
        "Wrapped in a soothing ward by {healerName}; how terribly civilized.",
        "That lingering grace from {healerName} takes the dull ache right out of the fray.",
        "A shimmering barrier courtesy of {healerName}; my odds just grew far more smug.",
        "Steady mending over time from {healerName}—elegance without the spectacle.",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.UNDEAD = {
    NamedStranger = {
        "Unexpected courtesy from {bufferName}—{buffName} sits quite well upon my shoulders.",
        "My compliments, {bufferName}; {buffName} is far rarer than manners on this road.",
        "A passing favor of {buffName} from {bufferName}? Perhaps civilization is not quite extinct.",
        "I accept {buffName} with velvet gratitude, {bufferName}; may your path stay clear.",
        "Generous casting, {bufferName}—{buffName} lends a sharper sheen to a bleak day.",
        "Rare to receive {buffName} without a bill attached, {bufferName}. Well met.",
        "Your gift of {buffName} does not go unnoticed, {bufferName}; fine form indeed.",
        "Take my dry applause, {bufferName}—{buffName} makes the road ahead marginally bearable.",
    },
    General = {
        "An unsolicited grace of {buffName}—who says strangers have lost all polish?",
        "Wearing {buffName} unasked feels almost decadent; my thanks to the generous hand.",
        "A stray shimmer of {buffName} settles in. I shall put it to disreputable use.",
        "Somebody out here still practices quiet charity—{buffName} is most welcome.",
        "Blessed with {buffName} in passing; today may be less tedious than forecast.",
        "The weight of {buffName} agrees with me—graceful work, whoever cast it.",
        "A fine touch of {buffName} from the crowd; I tip my hood to good taste.",
        "Seldom does the road offer {buffName} instead of an ambush. I shall savor it.",
        "That crisp aura of {buffName} improves both my posture and my prospects.",
        "Receiving {buffName} out of the blue restores a sliver of faith in travelers.",
        "An elegant favor of {buffName}, delivered without speechifying—my favorite sort.",
        "Carry on, kind conjurer; {buffName} will not go to waste in my care.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.UNDEAD = {
    "Stubborn spoils—they demand {reqSkill} of {reqRank} before yielding to my touch.",
    "Not even dry sarcasm pries this loose without {reqSkill} at {reqRank}.",
    "A humbling refusal; clearly {reqSkill} {reqRank} is the price of admission.",
    "My hands lack the polish of {reqSkill} {reqRank}, and the prize knows it.",
    "Denied by mere craft—this stubborn specimen insists upon {reqSkill} {reqRank}.",
    "Back to duller practice, then; {reqSkill} {reqRank} remains just beyond reach.",
    "It mocks my ambition with a quiet requirement of {reqSkill} {reqRank}.",
    "Patience wears thin when a prize demands {reqSkill} {reqRank} and accepts no bluffs.",
    "A finer touch is required here—specifically {reqSkill} {reqRank}, which I currently lack.",
    "I refuse to wrestle with pride; I shall return once {reqSkill} reaches {reqRank}.",
    { req = "gatherTarget", t = "This {gatherTarget} snubs me outright—it will only answer to {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Even {gatherTarget} has aristocratic standards: nothing less than {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Leaving {gatherTarget} intact for now; my {reqSkill} is shy of {reqRank}." },
    { req = "gatherTarget", t = "That {gatherTarget} refuses to budge until my {reqSkill} attains {reqRank}." },
    { req = "gatherTarget", t = "How tiresome—{gatherTarget} demands {reqSkill} {reqRank}, and I dislike being told no." },
    { req = "gatherTarget", t = "Mark this {gatherTarget} for later; once {reqSkill} hits {reqRank}, we settle accounts." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.UNDEAD = {
    Slay = {
        "Another {questTarget} excused from troubling the countryside.",
        "Cross one more {questTarget} off the ledger; tidiness is a virtue.",
        "The local population of {questTarget} grows noticeably quieter.",
        "One fewer {questTarget} to clutter the horizon—most satisfying.",
        "The tally for {questTarget} stands at {questCur}/{questMax}; persistence pays.",
        "Progress on {questTarget}: {questCur}/{questMax}, and my boots are barely scuffed.",
        "Only {questLeft} more {questTarget} before this tedious cull concludes.",
        "With {questLeft} {questTarget} still breathing, my work remains unfinished.",
    },
    Collect = {
        "Another {questTarget} tucked neatly away; someone's errand grows heavier.",
        "Secured a fresh {questTarget}—the things we pocket in the name of coin.",
        "One more {questTarget} claimed from reluctant owners.",
        "Into the satchel goes {questTarget}; glamour is vastly overrated.",
        "The count of {questTarget} reaches {questCur}/{questMax}—order emerges from chaos.",
        "Measured and packed: {questCur}/{questMax} {questTarget} accounted for.",
        "Just {questLeft} more {questTarget} to pry loose before I wash my hands of this.",
        "Still short by {questLeft} {questTarget}, though the end is mercifully in sight.",
    },
    SlayComplete = {
        "Every required {questTarget} has been thoroughly discouraged. That settles the tally.",
        "No more {questTarget} needed—the ledger is balanced in red ink.",
        "The quota on {questTarget} is fulfilled; let the survivors learn discretion.",
        "Enough {questTarget} felled to satisfy even the pickiest patron.",
        "That wraps up the {questTarget} business with crisp finality.",
        "All ordered {questTarget} accounted for—time to collect what I am owed.",
    },
    CollectComplete = {
        "The full measure of {questTarget} sits in my pack; not one scrap more.",
        "Every last {questTarget} gathered—my pockets may finally know peace.",
        "Quota met on {questTarget}; I have no desire to see another soon.",
        "All required {questTarget} secured and catalogued. Time to trade weight for coin.",
        "That completes the collection of {questTarget}—remarkably tidy work.",
        "Not a single {questTarget} missing; let us deliver the parcel and move on.",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.UNDEAD = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "The affair of '{questTitle}' is settled; time to call on {questTurnIn} for my reward." },
        { req = { "questTitle", "questTurnIn" }, t = "Everything demanded for '{questTitle}' is done—let {questTurnIn} prepare the purse." },
        { req = { "questTitle", "questTurnIn" }, t = "I have wrapped up '{questTitle}' cleanly; {questTurnIn} can hardly complain." },
        { req = { "questTitle", "questTurnIn" }, t = "With '{questTitle}' finished, I shall grace {questTurnIn} with the good news." },
        { req = { "questTitle", "questTurnIn" }, t = "Ledger closed on '{questTitle}'—now to remind {questTurnIn} of our bargain." },
        { req = { "questTitle", "questTurnIn" }, t = "The dirty work of '{questTitle}' is complete; {questTurnIn} owes me a prompt audience." },
        { req = { "questTitle", "questTurnIn" }, t = "Nothing remains of '{questTitle}' save collecting from {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Consider '{questTitle}' resolved; I am off to present the bill to {questTurnIn}." },
    },
    General = {
        { req = "questTitle", t = "The matter of '{questTitle}' is finished; now for the pleasant part—payment." },
        { req = "questTitle", t = "Strike '{questTitle}' from my burdens; my patron awaits the final word." },
        { req = "questTitle", t = "All obligations for '{questTitle}' are met, with my composure intact." },
        { req = "questTitle", t = "I am done with '{questTitle}'—time to trade proof for coin and move on." },
        { req = "questTitle", t = "The tedious business of '{questTitle}' stands ready to report." },
        { req = "questTitle", t = "Another tidy finish: '{questTitle}' is complete and due for settlement." },
        { req = "questTitle", t = "At last, '{questTitle}' requires nothing further save a polite handoff." },
        { req = "questTitle", t = "Everything asked for '{questTitle}' is in order; let us close the account." },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.UNDEAD = {
    DAWN = {
        "Daybreak again—so loud, so bright, and altogether lacking in subtlety.",
        "Pale gold spills across {zone}, exposing yesterday's mess without a shred of mercy.",
        "Morning arrives uninvited, insisting that the world resume its noise.",
    },
    DUSK = {
        "Twilight drapes {zone} in velvet—finally, lighting with a sense of drama.",
        "The sun bows out in bruised crimson; this is the hour I respect.",
        "Shadows lengthen across the road, improving the scenery immeasurably.",
    },
    NIGHT = {
        "Midnight settles over {zone}, and the honest folk wisely bolt their shutters.",
        "Starlight and silence—nothing ruins an evening quite like unnecessary company.",
        "The dark wears {zone} like a tailored cloak; far better suited to quiet work.",
    },
    SNOW = {
        "Crisp white frost blankets {zone}, hiding the mud while numbing every sensible thought.",
        "Snowflakes drift with aristocratic indifference; pity the wind has no such grace.",
        "Cold sharp enough to silence fools—if only it worked on everyone.",
    },
    DESERT = {
        "Endless grit and glaring sky in {zone}; whoever designed this stretch hated boots.",
        "Heat shimmers over the dunes like a bad promise—do keep the canteen close.",
        "Dry wind, pale sand, and not a decent parlor for leagues.",
    },
    SWAMP = {
        "The air in {zone} clings like damp velvet and smells of forgotten regrets.",
        "Bog water has a spiteful fondness for fine hems; step where the moss looks honest.",
        "Mire, mist, and croaking critics—truly, {zone} spares no effort to dishearten.",
    },
    JUNGLE = {
        "Every vine in {zone} looks eager to strangle either my cloak or my patience.",
        "Thick canopy, stifling air, and teeth behind every fern—such vibrant hostility.",
        "Green excess on every side; I prefer my wilderness far more restrained.",
    },
    COAST = {
        "Salt spray ruins leather and polishes nothing, yet {zone} insists on the spectacle.",
        "The tide rolls in with dry persistence, erasing footprints as if none of us mattered.",
        "Gulls shrieking over grey surf—at least the sea breeze clears away tavern smoke.",
    },
    FOREST = {
        "Tall boughs keep the sky at bay in {zone}, leaving room for hushed plotting.",
        "Pine shadow and damp earth—civilization feels mercifully distant beneath these trees.",
        "Quiet woods are rarely empty, though the rustling leaves make fine theater.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.UNDEAD = {
    EAT_FULL = {
        "Nourished, composed, and ready to resume our questionable itinerary.",
        "That meal will hold back faintness, if not my general cynicism.",
        "Plate cleared, vigor restored—let the next nuisance present itself.",
        "Sustenance secured; I can now face danger without an empty stomach.",
        "Modest fare, acceptable results. My stride is steady once more.",
        "Bread and meat have done their quiet work; onward to finer troubles.",
        "Refreshed enough to tolerate another league of unsolicited peril.",
        "Hunger silenced for the hour—now let us see who tests my mood next.",
        "Well fed and dryly prepared for whatever waits around the bend.",
        "Provisions spent wisely; my strength has returned without fuss.",
        "Appetite settled, cloak straightened—back to the grim business at hand.",
        "Full enough to walk briskly and sharp enough to regret nothing.",
    },
    DRINK_FULL = {
        "Reserves brim anew; my focus is crisp as winter glass.",
        "Thirst quelled and mind steady—let the spells fall where they may.",
        "Every drop accounted for; I am poised to conjure without hesitation.",
        "Cool draught, clear head, and zero patience left for amateurs.",
        "My chalice is spent, yet my power stands freshly stocked.",
        "Steeped and restored—there is nothing dull left in my grasp.",
        "Well hydrated and impeccably lethal once more.",
        "A quiet drink works wonders when the air smells of impending trouble.",
        "Focus gathered to a razor point; I require no further delay.",
        "Restored from rim to tether—let us see what dares step forward.",
        "The dry spell has passed; my craft answers cleanly again.",
        "Sipping concluded, composure absolute. Back into the fray.",
    },
    CONVERSATION_STARTER = {
        "Tell me honestly—do you walk into peril for the coin, or merely out of habit?",
        "Have you noticed how every peaceful village hides at least three petty catastrophes?",
        "If fortune offered you a quiet estate tomorrow, how long before boredom drove you back out?",
        "Between bad weather and worse tavern wine, which tests your composure first?",
        "Do you keep track of the rivals you have outlived, or does the ledger grow too thick?",
        "What sort of rumor actually makes you reach for your blade these days?",
        "Have you ever met a patron whose 'simple errand' stayed simple past noon?",
        "Would you rather face an honest monster in the open or a polite schemer at court?",
        "Which road across these lands has ruined more of your boots than it was worth?",
        "When the smoke clears, do you celebrate with song or simply demand a dry bed?",
        "Do you put any faith in omens, or do you find bad luck needs no prophecy?",
        "What is the most absurd trophy you have ever hauled back for a handful of silver?",
        "If someone penned a ballad about our travels, how many verses would be outright lies?",
        "Do you prefer allies who talk too much around the fire, or those who keep their counsel?",
        "How many narrow escapes does it take before luck starts feeling like pure spite?",
        "Have you found a single innkeeper in this realm who pours an honest measure?",
        "What keeps you moving when the rain turns the high road into soup?",
        "Between ancient ruins and crowded ports, where do you expect the sharper knife?",
        "Do you still bother counting the miles, or only the silver waiting at the end?",
        "Suppose we survive the week—what extravagance would you indulge first?",
    },
    SKILL_MILESTONE = {
        "Refinement takes patience, and mine just paid a tidy dividend. ({skill} {skillRank})",
        "A sharper hand and fewer wasted motions—craft obeys persistence. ({skill} {skillRank})",
        "Even tedious practice eventually yields an elegant result. ({skill} {skillRank})",
        "My grasp deepens; mediocrity grows harder to tolerate by the day. ({skill} {skillRank})",
        "Another mark of precision etched into routine. ({skill} {skillRank})",
        "What once looked clumsy now answers with velvet ease. ({skill} {skillRank})",
        "Discipline triumphs over clumsy guesswork once again. ({skill} {skillRank})",
        "A modest leap in mastery, though I shall accept it without blushing. ({skill} {skillRank})",
        "Finer technique, cleaner work, and fewer excuses required. ({skill} {skillRank})",
        "The craft yields another secret to steady hands. ({skill} {skillRank})",
        "Slow perfection suits me far better than noisy luck. ({skill} {skillRank})",
        "One notch closer to making the difficult look effortless. ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "Older, wiser, and noticeably less forgiving to those in my path. (Level {level})",
        "Another stride forward—the horizon looks smaller from up here. (Level {level})",
        "Seasoning suits me; let the next ambush discover the difference. (Level {level})",
        "Quiet ascent beats loud boasting every time, though the results speak plainly. (Level {level})",
        "My edge grows keener while my patience remains exquisitely thin. (Level {level})",
        "Survived enough folly to claim a stronger footing at last. (Level {level})",
        "A fresh measure of poise and peril—our rivals should take notes. (Level {level})",
        "Power accumulates nicely when one refuses to fall on schedule. (Level {level})",
        "Every scar and lesson settles into finer form. (Level {level})",
        "Higher standing earned the hard way, without a shred of sentimentality. (Level {level})",
        "The road keeps testing me, and I keep passing with dry amusement. (Level {level})",
        "One rung higher above the rabble—try to look suitably impressed. (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.UNDEAD = {
    { req = { "auctionItem", "auctionPrice" }, t = "Parted with {auctionItem} for {auctionPrice}—somebody clearly values vanity over thrift." },
    { req = { "auctionItem", "auctionPrice" }, t = "My {auctionItem} fetched {auctionPrice}; commerce remains the gentlest form of plunder." },
    { req = { "auctionItem", "auctionPrice" }, t = "A buyer claimed {auctionItem} at {auctionPrice}. May it serve them better than it served my pack." },
    { req = { "auctionItem", "auctionPrice" }, t = "Silver speaks cleanly: {auctionPrice} in hand, and {auctionItem} becomes someone else's burden." },
    { req = { "auctionItem", "auctionPrice" }, t = "Sold {auctionItem} for a tidy {auctionPrice}—I do admire an enthusiastic bidder." },
    { req = { "auctionItem", "auctionPrice" }, t = "The ledger smiles upon me: {auctionItem} gone, {auctionPrice} safely weighed and pocketed." },
    { req = { "auctionItem", "auctionPrice" }, t = "Someone paid {auctionPrice} for {auctionItem} without blinking; taste is alive and well." },
    { req = { "auctionItem", "auctionPrice" }, t = "Bid closed on {auctionItem} at {auctionPrice}—a remarkably civilized exchange." },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.UNDEAD = {
    { req = { "hearth", "prevHome" }, t = "Leaving {prevHome} behind for {hearth}; a change of rafters refreshes the outlook." },
    { req = { "hearth", "prevHome" }, t = "My stone now answers to {hearth} instead of {prevHome}—let us hope the sheets are drier." },
    { req = { "hearth", "prevHome" }, t = "Farewell, {prevHome}; {hearth} shall host my late-night arrivals for the foreseeable future." },
    { req = { "hearth", "prevHome" }, t = "Traded the familiar creaks of {prevHome} for the doubtful charms of {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Forward my correspondence from {prevHome} to {hearth}—though I expect none." },
    { req = { "hearth", "prevHome" }, t = "Bound to {hearth} at last; {prevHome} was growing altogether too predictable." },
    { req = { "hearth", "prevHome" }, t = "Out with {prevHome}, in with {hearth}—the hearthstone never complains about moving." },
    { req = { "hearth", "prevHome" }, t = "My sanctuary shifts from {prevHome} to {hearth}; pray the innkeeper pours an honest glass." },
}

-- =========================================================================
-- ATTITUDE PACK: TAUREN
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.TAUREN = {
    Campfire = {
        "Warmth rises quickly from dry kindling; draw near the embers, {partyMember}, and let the road wait.",
        "Good smoke curls toward the {zone} sky — sit beside me, {partyMember}, and listen to the wood settle.",
        "Every long march deserves a gentle fire, {partyMember}; set down your pack and rest your shoulders.",
        "The chill of {subzone} softens once bright coals take hold. Take the sheltered side, {partyMember}.",
        "Nothing mends a weary spirit quite like quiet flame and steady company, {partyMember}.",
        "Watch how the sparks drift upward into {zone}, {partyMember} — a small hearth is enough under open heavens.",
        "Let the flames breathe slow and even, {partyMember}; there is no hurry left in this hour.",
        "A ring of stones, dry cedar, and your companionship, {partyMember} — richer comfort is hard to find.",
        "Settle in while the fire burns clean, {partyMember}; even the wind grows gentler around shared embers.",
        "Hands over the glow, eyes on the night — we have earned this stillness in {subzone}, {partyMember}.",
        "Hear the crackle of seasoned timber, {partyMember}? The land always gives back what we need for the night.",
        "Rest easy beside the coals, {partyMember}; the fire will keep watch while our strength returns.",
    },
    Food = {
        "Shared bread tastes sweeter than any feast eaten alone — take your share, {partyMember}.",
        "Simple fare from an open pack keeps the trail kind, {partyMember}; eat well and without rush.",
        "There is plenty here for both of us, {partyMember}, and the earth provides more when our bowls run low.",
        "Break bread with me, {partyMember}; good provisions bind companions closer than oaths ever could.",
        "No table or silver needed, {partyMember} — warm rations and honest hunger make a fine meal.",
        "Help yourself to the heartier portion, {partyMember}; you carried your weight and then some today.",
        "Gratitude for the harvest, and gratitude for you beside me to share it, {partyMember}.",
        "Sit and savor every bite, {partyMember}; the body remembers kindness long after the road turns steep.",
    },
    EatStart = {
        "Taking a quiet moment to break bread, {partyMember} — hold our pace for a spell.",
        "Hunger has caught up with me at last, {partyMember}; I will sit and begin my meal.",
        "Unwrapping my provisions now, {partyMember}; give me a brief pause to eat.",
        "My stomach speaks louder than the trail ahead, {partyMember}, so I am sitting down to eat.",
        "Just beginning my meal here, {partyMember} — a few calm bites before we move on.",
        "Time to feed the body before asking more of it, {partyMember}; starting on my rations now.",
    },
    DrinkStart = {
        "Stopping to draw a cool draught from my waterskin, {partyMember} — only a moment.",
        "My throat is as dry as summer dust, {partyMember}; sitting down for a quiet drink now.",
        "Uncorking fresh water, {partyMember} — give me a breath while I begin to drink.",
        "Letting cool spring water settle my spirit, {partyMember}; just starting my drink here.",
        "Pause a heartbeat, {partyMember} — I am sitting to drink before the next stretch.",
        "Drawing from my flask now, {partyMember}; even steady streams need refilling now and then.",
    },
    EatFull = {
        "Nourished and steady again, {partyMember} — lead on whenever the wind favors us.",
        "That meal settled every ache, {partyMember}; my strength has returned and I am ready.",
        "Well fed and unhurried no longer, {partyMember} — the trail awaits our next step.",
        "Full and grateful, {partyMember}; I can match whatever pace you set from here.",
        "Strength is back in my limbs after that fare, {partyMember}. Whenever you wish to press on.",
        "Nothing left in the bowl and plenty back in my stride, {partyMember} — ready to walk.",
    },
    DrinkFull = {
        "Clear-headed and refreshed, {partyMember}; my spirit feels like a full cistern again.",
        "That cool draught brought back my clarity, {partyMember} — I am ready to continue.",
        "Thirst quenched and focus mended, {partyMember}; say the word and we move.",
        "Fresh water works quiet wonders, {partyMember} — my wellspring is full once more.",
        "Restored and centered after that drink, {partyMember}; let us see what lies ahead.",
        "Cool clarity runs through me again, {partyMember}. Ready whenever you are.",
    },
    LevelUp = {
        "Look how deeply your roots have taken hold, {partyMember} — may this new stride serve you well. (Level {level})",
        "You grow like a cedar on a windy ridge, {partyMember}, stronger with every season we walk. (Level {level})",
        "Well earned through steady patience and courage, {partyMember}; the sky widens before you today. (Level {level})",
        "What a fine milestone to witness beside you, {partyMember} — walk tall in your newfound strength. (Level {level})",
        "Every hard mile left its wisdom with you, {partyMember}, and today it shines clearly. (Level {level})",
        "The ancestors themselves would nod at that growth, {partyMember} — carry it with grace. (Level {level})",
        "Steady effort always bears fruit in its proper time, {partyMember}; congratulations on this height. (Level {level})",
        "Proud to share the trail with you on such a bright turning, {partyMember}. (Level {level})",
    },
    Travel = {
        "Long roads feel shorter when walked beside a calm heart, {partyMember}.",
        "Look out across {zone}, {partyMember} — every turn of the ridge tells a different story.",
        "No need to race the horizon, {partyMember}; our steady pace will carry us cleanly through {zone}.",
        "Keep the sun on our shoulders and our eyes on the grass, {partyMember} — the land guides careful travelers.",
        "Dust on the path, wind at our backs, and good company in you, {partyMember}.",
        "There is a quiet rhythm to crossing {zone} together, {partyMember}; let us hold to it.",
        "Watch how the clouds drift over the hills ahead, {partyMember} — they never rush, yet they arrive all the same.",
        "Step by steady step, {partyMember}; every mountain yields to patience before force.",
    },
    Transport = {
        "Strange to surrender the solid earth for timbers and canvas, {partyMember}, yet the journey has its own peace.",
        "Feel the sway beneath us, {partyMember}? Best to keep relaxed knees and watch the horizon open wide.",
        "Whether wind fills the sails or iron carries us along, {partyMember}, I am glad you share the passage.",
        "Let the crew mind the rigging and gears, {partyMember} — our only duty now is to breathe the salt and sky.",
        "Solid ground will greet us on the far side, {partyMember}; until then, enjoy the unhurried drift.",
        "Docks and towers bustle so loudly, {partyMember}, yet once we cast off, the quiet returns.",
    },
    Hearthstone = {
        "The hearth calls softly, {partyMember} — walk gently until our trails cross again.",
        "May the wind stay kind at your back, {partyMember}; I am letting the stone carry me homeward.",
        "Safe roads and warm fires to you, {partyMember} — until the next sunrise brings us together.",
        "Warmth gathers in my palm now, {partyMember}; thank you for steady companionship along the way.",
        "Time to follow the quiet pull back to familiar timber and smoke, {partyMember}. Farewell for now.",
        "Partings are only bends in the same river, {partyMember} — be well until we meet downstream.",
    },
    Polymorph = {
        "A peaceful creature now, {partyMember} — let it graze in quiet until we are ready to wake it.",
        "Best leave our woolly guest undisturbed, {partyMember}; patience keeps the meadow calm.",
        "Soft wool where steel stood a heartbeat ago, {partyMember} — mind your swings so it stays sleeping.",
        "Give that gentle wanderer room, {partyMember}; one stray blow and its temper returns.",
        "Quiet pasture for that one, {partyMember} — hold your hand until our other foes fall.",
        "Even the fiercest spirit grows calm as a lamb for a spell, {partyMember}; do not startle it awake.",
    },
    Cannibalize = {
        "All flesh returns to the cycle in the end, {partyMember}, though your way of hastening it is rather direct.",
        "Nature wastes nothing, {partyMember} — still, I think I will keep to my own bread and dried fruit.",
        "A stark custom, {partyMember}, yet I will not judge how another traveler mends their strength.",
        "The earth reclaims the fallen slowly, {partyMember}; you seem to prefer a brisker harvest.",
        "Take what sustains you, {partyMember}, and leave a quiet thought for the spirit that passed.",
        "Strange medicine on the battlefield, {partyMember}, though hunger wears many faces across Azeroth.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.TAUREN = {
    Direct = {
        "Your mending felt like cool rain on cracked soil, {healerName} — my gratitude.",
        "Warmth and wholeness returned with your touch, {healerName}; thank you.",
        "Steady hands and a generous spirit, {healerName} — I felt that relief down to my core.",
        "You mend swiftly and without clamor, {healerName}; the trail is safer for your care.",
        "Like sun breaking after a sudden squall, {healerName} — thank you for restoring my strength.",
        "My breath comes easy again thanks to your grace, {healerName}.",
        "Kindness poured cleanly into a bruised frame — well done, {healerName}.",
        "You keep us rooted when the storm blows hard, {healerName}; my sincere thanks.",
    },
    CombatSave = {
        "That light reached me on the very edge of stillness, {healerName} — I owe you this breath.",
        "Darkness leaned close, {healerName}, and you turned it back with calm resolve.",
        "My spirit nearly slipped its tether just then, {healerName}; thank you for holding me here.",
        "You pulled me back from a deep shadow without wavering, {healerName} — I will not forget it.",
        "One heartbeat later and the earth would have claimed me, {healerName}. Deepest thanks.",
        "Calm in the fiercest gale — your hand kept me standing when all else gave way, {healerName}.",
    },
    ShieldOrHot = {
        "That gentle ward settles over me like morning mist, {healerName} — much appreciated.",
        "Quiet renewal already hums beneath the surface, {healerName}; thank you for watching ahead.",
        "A steady blessing that works patiently with the body — fine craft, {healerName}.",
        "I feel your quiet shelter holding back the sting, {healerName}; my thanks.",
        "Like slow spring water seeping into dry roots, {healerName} — grateful for the foresight.",
        "Wrapped in calm protection before the blows even land; thoughtful work, {healerName}.",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.TAUREN = {
    NamedStranger = {
        "May the wind carry your kindness back tenfold, {bufferName} — grateful for {buffName}.",
        "A generous gift from a passing traveler — thank you for {buffName}, {bufferName}.",
        "Warmth on an open road, {bufferName}; {buffName} lightens my stride.",
        "Few pause to share their strength with a stranger, {bufferName}; thank you for {buffName}.",
        "Peace on your path, {bufferName} — {buffName} is received with quiet gratitude.",
        "Your {buffName} settles over me like a fair breeze, {bufferName}; walk well.",
        "Kind deeds outlive every mile marker, {bufferName} — my thanks for {buffName}.",
        "That {buffName} came at a welcome hour, {bufferName}; may the earth keep your steps sure.",
    },
    General = {
        "A kind blessing shared in passing — {buffName} lifts the spirit along the road.",
        "Gratitude for {buffName}; small graces make wide lands feel neighborly.",
        "May whoever bestowed {buffName} find clear skies and gentle shelter tonight.",
        "Feeling steadier already with {buffName} resting lightly on my shoulders.",
        "Passing generosity never goes unnoticed — thank you for {buffName}.",
        "Like fresh shade beside a dusty trail, {buffName} arrives just when welcome.",
        "Walk in peace, friend, and accept my thanks for {buffName}.",
        "The grace of {buffName} warms the road more than sunlight alone.",
        "Unasked kindness carries the truest weight — grateful for {buffName}.",
        "My stride feels lighter beneath {buffName}; may good fortune walk with you.",
        "Thank you for lending {buffName} to a fellow traveler under the open sky.",
        "A quiet nod of thanks for {buffName} — the world is gentler for such gestures.",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.TAUREN = {
    "Patience — the earth asks for {reqSkill} {reqRank} before yielding this bounty cleanly.",
    "My hands are not yet practiced enough; this calls for {reqSkill} {reqRank}, so I will leave it unharmed.",
    "No sense forcing what is not ready to give — I need {reqSkill} {reqRank} to gather this properly.",
    "Better to bow and walk on than spoil the land; {reqSkill} {reqRank} is required here.",
    "Skill ripens in its own season, and this demands {reqSkill} {reqRank} before my tools can honor it.",
    "Still too green for such fine work — I must reach {reqSkill} {reqRank} first.",
    "Let it remain whole for a steadier hand until my {reqSkill} climbs to {reqRank}.",
    "Haste ruins both blade and harvest; {reqSkill} {reqRank} will come with honest practice.",
    "This seam holds fast against an unseasoned touch — {reqSkill} {reqRank} is the measure it asks.",
    "I will return when my craft matures to {reqSkill} {reqRank}; the land is in no hurry.",
    { req = "gatherTarget", t = "Leaving {gatherTarget} undisturbed for now — taking it with care requires {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Fine {gatherTarget}, yet beyond my current craft; {reqSkill} {reqRank} is needed to harvest it cleanly." },
    { req = "gatherTarget", t = "My touch would only bruise {gatherTarget} before I attain {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Respect the bounty — {gatherTarget} waits for someone seasoned to {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Not today, {gatherTarget}; I will come back once my {reqSkill} has grown to {reqRank}." },
    { req = "gatherTarget", t = "This {gatherTarget} asks for a surer hand than mine — {reqSkill} {reqRank} before I try again." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.TAUREN = {
    Slay = {
        "Another {questTarget} laid to rest; may the ground grow quieter with each step.",
        "No joy in the striking, yet {questTarget} can trouble these trails no longer.",
        "Balance asks a heavy hand at times — one more {questTarget} answered for.",
        "Quiet returns where {questTarget} roamed; we keep our steady course.",
        "Steady progress against {questTarget} — {questCur}/{questMax} settled along the trail.",
        "Count {questCur}/{questMax} for {questTarget}; patience carries us cleanly through the work.",
        "Just {questLeft} more {questTarget} to answer for before the trail settles calm again.",
        "With {questLeft} remaining of {questTarget}, the end of this duty comes clearly into view.",
    },
    Collect = {
        "Tucking another {questTarget} safely into my pack — gentle hands keep it intact.",
        "The land yields {questTarget} willingly to those who search without haste.",
        "One more {questTarget} secured; every small piece brings our promise closer.",
        "Carefully gathered {questTarget} — the road rewards observant eyes.",
        "That brings our tally of {questTarget} to {questCur}/{questMax}; slow and sure.",
        "Packed away cleanly — {questCur}/{questMax} {questTarget} now accounted for.",
        "Just {questLeft} more {questTarget} to find before our satchel holds enough.",
        "Only {questLeft} remaining for {questTarget}; let us keep our eyes along the brush.",
    },
    SlayComplete = {
        "The last {questTarget} has fallen, and a welcome hush settles over the land.",
        "Enough blood for one day — our duty concerning {questTarget} is fulfilled.",
        "Peace returns to these paths now that {questTarget} no longer threatens travelers.",
        "That answers the final {questTarget}; let us lower our weapons and breathe.",
        "Our vow regarding {questTarget} stands complete — may the earth mend what was scarred.",
        "No more need to hunt {questTarget}; the balance here rests easy again.",
    },
    CollectComplete = {
        "Every needed {questTarget} rests safely in my pack — our gathering is finished.",
        "Enough {questTarget} in hand, and no more taken than the task asked.",
        "Our bundle of {questTarget} is full; time to bear it back with care.",
        "That completes our search for {questTarget} — gratitude to the land for what it gave.",
        "All of {questTarget} accounted for at last; steady eyes never fail.",
        "Not a single {questTarget} lacking now — let us leave the rest untouched.",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.TAUREN = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "Our word for '{questTitle}' is kept; time to carry word back to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Everything asked of '{questTitle}' stands ready — let us walk back to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "With '{questTitle}' settled cleanly, {questTurnIn} will be glad to hear our tidings." },
        { req = { "questTitle", "questTurnIn" }, t = "Promises should not linger unreturned; let us bring '{questTitle}' home to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "The road for '{questTitle}' now bends toward {questTurnIn}, and we walk it with light hearts." },
        { req = { "questTitle", "questTurnIn" }, t = "Quiet satisfaction — '{questTitle}' is done, and {questTurnIn} awaits our return." },
        { req = { "questTitle", "questTurnIn" }, t = "Nothing remains undone for '{questTitle}'; let us share the outcome with {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Set our compass toward {questTurnIn}; our charge for '{questTitle}' has reached its close." },
    },
    General = {
        { req = "questTitle", t = "Our part in '{questTitle}' is finished — time to return and speak our word." },
        { req = "questTitle", t = "Quiet relief settles in; '{questTitle}' stands complete and ready to report." },
        { req = "questTitle", t = "Every step asked by '{questTitle}' has been walked cleanly." },
        { req = "questTitle", t = "We kept faith with '{questTitle}'; now let us close the circle properly." },
        { req = "questTitle", t = "Nothing left half-done for '{questTitle}' — the work is ready to hand over." },
        { req = "questTitle", t = "A task finished without haste feels whole; '{questTitle}' is ready to conclude." },
        { req = "questTitle", t = "Let us bear good news back — '{questTitle}' has come to its proper end." },
        { req = "questTitle", t = "The duty of '{questTitle}' rests complete; time to turn homeward." },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.TAUREN = {
    DAWN = {
        "Pale gold spills across {zone}, and the dew holds every blade of grass still for a breath.",
        "First light asks nothing of us save to wake gently and greet the day.",
        "Hear how the morning wind rises over {zone} — clean, cool, and full of promise.",
    },
    DUSK = {
        "Long shadows stretch softly across {zone} as the sun lays its warmth down to rest.",
        "Amber sky and cooling stone — dusk always invites a slower stride.",
        "Daylight folds itself away over {zone}, leaving quiet air and the first faint stars.",
    },
    NIGHT = {
        "Under this wide dark sky, {zone} breathes slower and reveals its gentler voice.",
        "Starlight asks for softer steps and patient listening; night is a fine teacher.",
        "Cool stillness wraps around {zone} — even the oldest hills seem to listen after dark.",
    },
    SNOW = {
        "Fresh snow hushes every footprint across {zone}, reminding us how small our clamor is.",
        "Crisp air cuts clean and bright; winter wears an honest, unhurried quiet.",
        "White drifts blanket {zone} in calm — walk steady and keep your warmth close.",
    },
    DESERT = {
        "Sun-baked earth across {zone} teaches thrift with every drop of water and every step.",
        "Wide sand and tireless wind — there is stark beauty in land that hides nothing.",
        "Heat shimmers low over {zone}; move like the desert fox, calm and deliberate.",
    },
    SWAMP = {
        "Still water and tangled roots hold ancient patience in {zone}, if you step with care.",
        "Damp air hangs heavy here, yet life thrives thickly beneath every mossy bank.",
        "Watch where the earth stays firm in {zone} — bogland respects only unhurried feet.",
    },
    JUNGLE = {
        "Green canopy drinks the sunlight above {zone}, humming with a thousand unseen lives.",
        "Warm rain-scent and deep leaves — this wild country breathes loud and close.",
        "Every vine and birdcall in {zone} reminds a traveler that we are merely guests here.",
    },
    COAST = {
        "Salt breeze rolls in over {zone}, carrying the steady patience of endless tides.",
        "Listen to the surf pull and return — the sea keeps older time than any crown.",
        "Open water meets the shore of {zone} without hurry, shaping stone by gentleness alone.",
    },
    FOREST = {
        "Deep shade beneath these boughs in {zone} cools the brow and steadies the mind.",
        "Old timber groans softly overhead, trading secrets with the breeze.",
        "Pine needles soften the trail through {zone} — few halls built by hand rival this roof.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.TAUREN = {
    EAT_FULL = {
        "Simple nourishment, steady strength — ready to take up the trail again.",
        "Gratitude for the harvest and the quiet minute to enjoy it.",
        "A full belly calms the mind and lengthens the stride.",
        "Every crumb honored, every ache eased — back to the open road.",
        "Warmth from honest fare lasts far longer than haste ever does.",
        "Nothing rushed, nothing wasted; my strength sits solidly again.",
        "Good food turns a weary hour into a fresh morning.",
        "Restored from the inside out — the land ahead looks kinder already.",
        "That meal sat easy and true; ready for whatever lies past the bend.",
        "Quiet thanks for provisions well kept and hunger well answered.",
        "Strength returns patiently when you treat the body with respect.",
        "Bowl clean, spirit settled, and steps ready once more.",
    },
    DRINK_FULL = {
        "Cool water clears the dust from both throat and thought.",
        "Fresh clarity runs deep again — ready to walk on.",
        "Like rain reaching dry roots, that draught mended my focus.",
        "Thirst quieted and spirit centered; the road can resume.",
        "Nothing matches pure water for bringing a calm mind back home.",
        "My wellspring feels full and still once more.",
        "Clear mind, steady spirit — refreshed and ready.",
        "A quiet pause to drink saves ten stumbling miles later.",
        "Coolness lingers cleanly; my focus is whole again.",
        "Every stream knows when to pause in a pool before flowing onward.",
        "Gratitude for a full waterskin and an unhurried swallow.",
        "Restored and clear-eyed — onward at an easy pace.",
    },
    CONVERSATION_STARTER = {
        "Which stretch of open sky across Azeroth has ever made you pause longest?",
        "Do you walk lighter in the morning chill or when dusk cools the stones?",
        "What simple trail meal tastes finest to you after a hard day's march?",
        "Have you ever watched a storm roll across empty hills and felt entirely at peace?",
        "Which river or shoreline would you build a quiet cabin beside, if peace lasted forever?",
        "What small habit keeps your spirit steady when the road turns steep and long?",
        "Do you listen more to the wind in the trees or the crackle of your own campfire?",
        "Who taught you the first lesson of the wilds that you still carry today?",
        "When you smell woodsmoke on a cold evening, what memory rises first?",
        "Have you found a hidden valley in your travels that you wish stayed untouched?",
        "What craft or trade would you spend a quiet winter learning, given the time?",
        "Do you prefer the company of high ridges or deep timbered valleys?",
        "What kind word from a stranger has stayed with you longer than you expected?",
        "If the clouds carried you anywhere tonight without burden, where would you set down?",
        "Which season feels most honest to your spirit?",
        "Have you ever noticed how differently stone, grass, and water carry sound at dawn?",
        "What keeps you moving forward when the errand feels heavier than your pack?",
        "Do you trust a well-worn map, or the way the hills themselves slope toward water?",
        "What quiet blessing did you stumble upon today that almost went unnoticed?",
        "If you could share one unhurried campfire with anyone from the past, who would sit across from you?",
    },
    SKILL_MILESTONE = {
        "Patience shapes the hand better than force ever could — another quiet step forward. ({skill} {skillRank})",
        "Slow, steady practice always leaves its mark in clean work. ({skill} {skillRank})",
        "My craft deepens like roots finding richer soil beneath the stone. ({skill} {skillRank})",
        "Each careful attempt teaches something the last one kept hidden. ({skill} {skillRank})",
        "Honest effort repaid in surer hands and calmer focus. ({skill} {skillRank})",
        "Not haste, only attention — and the skill grows naturally in its season. ({skill} {skillRank})",
        "The tools feel lighter now that my hands understand their rhythm. ({skill} {skillRank})",
        "Quiet pride in work done properly, step by patient step. ({skill} {skillRank})",
        "Mastery never arrives all at once, yet today it drew noticeably nearer. ({skill} {skillRank})",
        "Grateful for every small mistake that guided me to this steadier touch. ({skill} {skillRank})",
        "Calm breath, true measure, and another milestone quietly earned. ({skill} {skillRank})",
        "The craft answers kindly when approached with respect rather than hurry. ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "Another ring added to the timber — quieter, deeper, and steadier than before. (Level {level})",
        "Every mile walked in earnest leaves quiet wisdom behind. (Level {level})",
        "Strength grows best without clamor, like grass rising after spring rain. (Level {level})",
        "Gratitude for the companions, storms, and trails that shaped this stride. (Level {level})",
        "The horizon stretches a little wider from this height, yet the earth stays the same beneath me. (Level {level})",
        "Patience and perseverance have carried me to fresh ground today. (Level {level})",
        "A calm breath to honor how far the path has already wound. (Level {level})",
        "May this newfound vigor always serve steadiness before pride. (Level {level})",
        "Older roads feel lighter now, and steeper ones invite a calmer eye. (Level {level})",
        "Nothing forced, nothing rushed — growth arrives when the work is honest. (Level {level})",
        "I stand firmer against the wind today than I did at dawn. (Level {level})",
        "Each season along the trail adds weight to my step and peace to my heart. (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.TAUREN = {
    { req = { "auctionItem", "auctionPrice" }, t = "Fair exchange honors both hands — {auctionItem} found a new keeper for {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "Glad {auctionItem} will serve someone well, and grateful for the {auctionPrice} in return." },
    { req = { "auctionItem", "auctionPrice" }, t = "Nothing should gather dust when another needs it; {auctionItem} moved on for {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "A quiet trade completed — {auctionPrice} received, and {auctionItem} travels onward." },
    { req = { "auctionItem", "auctionPrice" }, t = "Coin flows like spring melt when trade stays honest: {auctionItem} brought {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "May {auctionItem} prove steady for its buyer; {auctionPrice} will keep my pack well stocked." },
    { req = { "auctionItem", "auctionPrice" }, t = "Simple commerce, cleanly settled — {auctionItem} parted ways for {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "Lighter pack and fair reward: {auctionItem} fetched {auctionPrice} without fuss." },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.TAUREN = {
    { req = { "hearth", "prevHome" }, t = "Warm memories remain at {prevHome}, yet tonight my hearthstone settles softly into {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Thankful for the shelter {prevHome} gave me; now {hearth} holds my fire for the miles ahead." },
    { req = { "hearth", "prevHome" }, t = "The trail moves on from {prevHome}, and {hearth} welcomes my pack with quiet warmth." },
    { req = { "hearth", "prevHome" }, t = "Leaving {prevHome} with gratitude, I anchor my return to the calm roof of {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Every season asks a fresh campsite — farewell to {prevHome}, and peace to the hearth at {hearth}." },
    { req = { "hearth", "prevHome" }, t = "Good rest lingered at {prevHome}, yet my stone now remembers the embers of {hearth}." },
    { req = { "hearth", "prevHome" }, t = "From {prevHome} to {hearth}, the roof changes while the comfort of home stays true." },
    { req = { "hearth", "prevHome" }, t = "Bowing once in thanks to {prevHome} as I bind my return to {hearth}." },
}

-- =========================================================================
-- ATTITUDE PACK: TROLL
-- =========================================================================
ns.PartyQuips = ns.PartyQuips or {}
ns.PartyQuips.Attitude = ns.PartyQuips.Attitude or {}
ns.PartyQuips.Attitude.TROLL = {
    Campfire = {
        "Pull up a log beside da flames, {partyMember} — night air in {zone} melts right off ya here.",
        "Cracklin' wood, warm embers, and good company wid {partyMember}; nothin' beats dis rhythm.",
        "Kick off ya boots and let da firelight do its work, {partyMember}, we earned a slow beat.",
        "Da sparks be dancin' higher dan a drumbeat tonight, {partyMember} — soak it in while it lasts.",
        "Settle in close, {partyMember}; even da shadows out in {subzone} keep respectful distance from dis blaze.",
        "Smell dat cedar smoke curl up, {partyMember}? Dat be da finest perfume on Azeroth, mon.",
        "No hurry on da road ahead, {partyMember} — let da coals hum and ya shoulders drop.",
        "Every long trek needs a bright hearth in da wild, {partyMember}, and dis one burns true.",
        "Warm hands, easy breath, and {partyMember} keepin' watch by da glow — da spirits smile on us.",
        "Trade a tall tale wid da fire, {partyMember}; da flames love a good story as much as I do.",
        "Out here in {zone}, a steady blaze and {partyMember} nearby feel sweeter dan any tavern bench.",
        "Let da amber light thaw da road dust right out of ya, {partyMember}, we ain't rushin' nowhere.",
    },
    Food = {
        "Grab a plate while it still steams, {partyMember} — good spice keeps da spirit singin'.",
        "Nothin' bonds a crew faster dan passin' fresh grub wid {partyMember} between scraps.",
        "Got plenty tucked in da pack, {partyMember}, so don't be shy wid da portions, mon.",
        "Seasoned just right and warm from da wrap — taste dis, {partyMember}, and tell me it ain't magic.",
        "Empty bellies make sloppy footwork, {partyMember}, so let's keep ourselves fed and smooth.",
        "Take da big piece, {partyMember}; a happy traveler walks lighter on da trail.",
        "Smell dat roast driftin' over, {partyMember}? Even da local critters be jealous right now.",
        "Share da feast wid me, {partyMember} — da road tastes better when ya break bread in style.",
    },
    EatStart = {
        "Hold da tempo a beat, {partyMember}, I be sittin' down to tackle dis meal proper.",
        "Give me a quiet minute wid dis plate, {partyMember} — rushin' good food be bad mojo.",
        "Just crackin' open da rations now, {partyMember}, so let da beasts wait dere turn.",
        "Parkin' myself right here for a proper chew, {partyMember}; don't start da party without me.",
        "Time to feed da fire inside, {partyMember} — gonna sit tight till dis dish be clean.",
        "Droppin' into a lazy crouch for a bite, {partyMember}; keep da drums low till I finish.",
    },
    DrinkStart = {
        "Pause da march a moment, {partyMember}, my throat be drier dan a desert wind.",
        "Uncorkin' a cool flask right here, {partyMember} — gotta pour some rhythm back into my craft.",
        "Takin' a slow sip before da next clash, {partyMember}, so hold ya horses a heartbeat.",
        "Let me sit wid dis brew a spell, {partyMember}; a parched spirit can't cast sweet.",
        "Pourin' a fresh draught down da hatch now, {partyMember} — keep an eye on da horizon for me.",
        "Just startin' on dis cool cup, {partyMember}; give da wellspring a moment to fill back up.",
    },
    EatFull = {
        "Belly full and spirits high, {partyMember} — point me at da trouble and let's roll!",
        "Dat hit every single spot, {partyMember}; I be loose, limber, and ready for action.",
        "Last crumb gone and da strength be hummin' again, {partyMember} — lead da way, mon!",
        "Refreshed from head to heel, {partyMember}, and feelin' twice as sharp as before.",
        "Good meal turned into clean vigor, {partyMember} — let's put dis fine energy to use.",
        "All mended up from da inside out, {partyMember}; da trail can throw whatever it wants now.",
    },
    DrinkFull = {
        "Cup be empty and da wellspring be brimmin', {partyMember} — let da spells fly!",
        "Cool, crisp, and charged right back to da top, {partyMember}; I be ready to weave again.",
        "Mind clear as reef water now, {partyMember}, so bring on da next dance, mon!",
        "Every drop settled smooth, {partyMember} — da power be purrin' and ready for da road.",
        "Thirst quenched and craft restored, {partyMember}; we back in business wid full flow.",
        "Refreshed down to da fingertips, {partyMember} — let's keep dis fine groove movin'!",
    },
    LevelUp = {
        "Feel dat bright surge, {partyMember}? Da spirits just bumped my stride up a whole notch! (Level {level})",
        "Catch dat shimmer round my shoulders, {partyMember}? Just grew a fresh layer of mojo! (Level {level})",
        "Hear da drums swell, {partyMember}? Another milestone locked in smooth as silk! (Level {level})",
        "Check out dis new spark, {partyMember} — da road just made me sharper dan yesterday! (Level {level})",
        "Golden light rainin' down on us, {partyMember}; guess all dat hard travellin' paid off sweet! (Level {level})",
        "Step aside, trouble — {partyMember}, ya witnessin' a brand new tide risin' right here! (Level {level})",
        "Somethin' just clicked into harmony inside me, {partyMember}, and it feels downright grand! (Level {level})",
        "Raise a toast to growth, {partyMember} — dis traveler just found a deeper groove! (Level {level})",
    },
    Travel = {
        "Keep an easy pace beside me, {partyMember}; {zone} looks finest when ya actually soak it in.",
        "Wind at our backs and {partyMember} on da flank — makes every mile glide by like song.",
        "No road feels too twisted wid {partyMember} sharin' da dusty stretch, mon.",
        "Watch da skyline open up across {zone}, {partyMember}; Azeroth sure knows how to paint.",
        "Steady stride, relaxed jaw, and eyes wide — dat be how we cruise through {zone}, {partyMember}.",
        "Stay in my slipstream, {partyMember}, we gonna cross dis territory smooth as river glass.",
        "Every bend in da path hides a surprise, {partyMember}, and I be eager to greet da next one.",
        "Roll on beside me, {partyMember}; da horizon be callin' our names in sweet time.",
    },
    Transport = {
        "Grab da rail and breathe dat salt air, {partyMember} — best part of any voyage be da ride itself.",
        "Let da deck sway beneath ya boots, {partyMember}; no sense fightin' da motion when ya can dance wid it.",
        "Engines hummin', sails billowin', and {partyMember} right aboard — smooth crossin' guaranteed, mon.",
        "Watch da pier shrink behind us, {partyMember}; fresh shores always bring fresh fortune.",
        "Find a sunny spot on deck, {partyMember}, and let da captain do da heavy work for once.",
        "Keep ya hat pinned down, {partyMember} — dis breeze loves snatchin' souvenirs off travelers!",
    },
    Hearthstone = {
        "Home fires be whisperin' my name, {partyMember} — catch ya on da next tide, mon!",
        "Swirlin' out in a puff of warm light, {partyMember}; keep da rhythm alive till we cross paths again.",
        "Time to fold da road back to my inn, {partyMember} — stay smooth and stay safe out dere.",
        "Da stone be hummin' in my palm, {partyMember}; save a seat by da fire for our next run!",
        "Gotta answer da call of a soft bed, {partyMember} — good trailin' wid ya today.",
        "Watch me vanish on da beat, {partyMember}; may da winds carry ya light wherever ya wander.",
    },
    Polymorph = {
        "Dat troublemaker be countin' wool now, {partyMember} — leave da fluffy fella be till we ready!",
        "Turned dat loudmouth into a quiet lamb, {partyMember}, so keep ya blades off da fleece!",
        "Hands off da wooly guest, {partyMember}; one scratch and we lose da sweetest peace we got.",
        "Let our new pasture friend graze in calm, {partyMember} — don't wake da beast early, mon.",
        "Cute little critter, ain't it, {partyMember}? Keep ya swings clear of it or da charm snaps!",
        "Parkin' dat foe under a coat of wool, {partyMember} — nobody poke it till da main fight wraps.",
    },
    Cannibalize = {
        "Don't wrinkle ya nose, {partyMember} — waste not, want not, and da battlefield serves hot.",
        "Quick bite to keep da mojo steady, {partyMember}; a resourceful traveler never turns down free fuel.",
        "Look away if ya got a tender stomach, {partyMember}, I just be tidyin' up da scraps.",
        "No sense lettin' perfectly good vigor go cold in da dirt, {partyMember} — keep it movin'.",
        "Consider dis an island delicacy of necessity, {partyMember}; beats chewin' stale dry bread!",
        "Just borrowin' a little leftover spark from our fallen foe, {partyMember} — smooth and practical, mon.",
    },
}

ns.PartyHealQuips = ns.PartyHealQuips or {}
ns.PartyHealQuips.Attitude = ns.PartyHealQuips.Attitude or {}
ns.PartyHealQuips.Attitude.TROLL = {
    Direct = {
        "Smooth mend right dere, {healerName} — felt dat warm tide wash every bruise away!",
        "Bless ya golden hands, {healerName}; dat light hit like a cool breeze after a hot fight.",
        "Ya got a sweet touch wid da mendin', {healerName} — put da bounce right back in my step, mon!",
        "Much love for da patch-up, {healerName}; I be feelin' brand new and ready to swing.",
        "Dat stitchin' came right on da beat, {healerName} — keep dat fine rhythm rollin'!",
        "Warmth right where it hurt most, {healerName}; ya make stayin' upright look effortless.",
        "Respect to ya craft, {healerName} — felt my whole spirit perk up on dat cast.",
        "Clean, bright, and steady, {healerName}; travelin' wid ya be pure luxury, mon.",
    },
    CombatSave = {
        "Whoa, {healerName}, ya pulled me right back from da spirit world's doorstep — owe ya a drink!",
        "Could already hear da ancestors tunin' dere drums, {healerName}, den ya snatched me back smooth!",
        "Not today, shadows — {healerName} just slammed dat door shut wid style, mon!",
        "Heart nearly skipped a full measure till {healerName} caught me mid-fall; legendary save!",
        "Ya timed dat rescue to da razor edge, {healerName} — still breathin' thanks to ya quick hands!",
        "Thought I was about to take a long nap in da dirt, {healerName}, but ya kept my fire lit!",
    },
    ShieldOrHot = {
        "Feel dat gentle hum wrappin' round me, {healerName}? Like wearin' sunshine into battle!",
        "Steady ward and smooth flow, {healerName} — dat protective charm feels downright cozy, mon.",
        "Love a slow-burnin' mend, {healerName}; keeps da sting off while we dance through da fray.",
        "Wrapped up snug in {healerName}'s blessing — let da hits bounce right off da rhythm!",
        "Dat glowin' veil suits me fine, {healerName}; steady comfort every heartbeat.",
        "Nice cushion ya laid on me, {healerName} — keeps my stride loose when da sparks fly!",
    },
}

ns.RandoBuffQuips = ns.RandoBuffQuips or {}
ns.RandoBuffQuips.Attitude = ns.RandoBuffQuips.Attitude or {}
ns.RandoBuffQuips.Attitude.TROLL = {
    NamedStranger = {
        "Much respect, {bufferName} — wearin' {buffName} makes da whole road feel lighter, mon!",
        "Passin' out {buffName} wid a smile like dat? {bufferName}, ya got top-shelf spirit!",
        "Caught dat gift right in stride, {bufferName} — may good fortune answer ya {buffName} twice over.",
        "Sweet surprise from {bufferName}! Dis {buffName} gonna carry me smooth for miles.",
        "Kindness on da trail never goes unnoticed, {bufferName} — bless ya for da {buffName}!",
        "Now dat be how travelers greet each other — big thanks for da {buffName}, {bufferName}!",
        "Felt {buffName} settle in like a warm sea breeze, {bufferName}; safe roads to ya, friend.",
        "Good mojo travels fast when folks like {bufferName} share {buffName} along da way!",
    },
    General = {
        "Feel dat fine {buffName} hummin' in my veins — somebody out here knows good hospitality!",
        "Free {buffName} on an open road? Da spirits truly be smilin' on dis journey, mon.",
        "Wrapped in {buffName} and strutin' easy — whoever tossed dat blessing, stay blessed!",
        "Nothin' brightens a long stretch like catchin' a fresh {buffName} out of nowhere.",
        "Sweet {buffName} landed right on da beat — da road just got twice as friendly.",
        "Carryin' {buffName} wid pride now; generous hands make Azeroth a warmer place.",
        "Dat sudden shimmer of {buffName} put an extra spring in my boots right away!",
        "Always room in my pocket for a good {buffName} — smooth charm, whoever sent it.",
        "Walkin' taller already under {buffName}; fine craft always leaves a bright trail.",
        "Caught a stray breeze of {buffName} and my whole mood turned golden, mon.",
        "A passing gift of {buffName} beats a pouch of copper any afternoon of da week.",
        "Let {buffName} sing along wid my stride — dat be proper traveler's luck right dere!",
    },
}

ns.GatherFailQuips = ns.GatherFailQuips or {}
ns.GatherFailQuips.Attitude = ns.GatherFailQuips.Attitude or {}
ns.GatherFailQuips.Attitude.TROLL = {
    "Dis prize be playin' hard to get — gonna need {reqSkill} {reqRank} before it yields to me, mon.",
    "Not quite ripe for my hands yet; need {reqSkill} {reqRank} to coax dis beauty loose.",
    "Easy does it — dis stubborn catch demands {reqSkill} {reqRank}, so I'll come back wiser.",
    "My touch ain't tuned fine enough for dis yet; gotta reach {reqSkill} {reqRank} first.",
    "No point forcin' da rhythm when da work calls for {reqSkill} {reqRank} — patience pays.",
    "She's holdin' tight against me; only {reqSkill} {reqRank} gonna sweet-talk dis one free.",
    "Got ambition aplenty, just short on {reqSkill} {reqRank} — markin' dis spot for later, mon.",
    "Hands slipped right off da seam; need to hone my {reqSkill} up to {reqRank} before tryin' again.",
    "Respect da craft — dis bounty asks for {reqSkill} {reqRank}, and I ain't dere quite yet.",
    "Too tough a nut for today's tools; gotta build my {reqSkill} all da way to {reqRank}.",
    { req = "gatherTarget", t = "Dat {gatherTarget} won't budge a hair till my {reqSkill} hits {reqRank}, mon." },
    { req = "gatherTarget", t = "Lookin' mighty fine, {gatherTarget}, but ya askin' for {reqSkill} {reqRank} and I ain't rushin'." },
    { req = "gatherTarget", t = "Tryin' to harvest {gatherTarget} without {reqSkill} {reqRank} be like playin' a drum wid no skin." },
    { req = "gatherTarget", t = "Save a piece for me, {gatherTarget} — I'll be back once my {reqSkill} climbs to {reqRank}." },
    { req = "gatherTarget", t = "Dis {gatherTarget} got standards, mon; refuses to answer anything shy of {reqSkill} {reqRank}." },
    { req = "gatherTarget", t = "Too rich for my current knack — {gatherTarget} gonna wait till I master {reqSkill} {reqRank}." },
}

ns.QuestProgressQuips = ns.QuestProgressQuips or {}
ns.QuestProgressQuips.Attitude = ns.QuestProgressQuips.Attitude or {}
ns.QuestProgressQuips.Attitude.TROLL = {
    Slay = {
        "Another {questTarget} laid to rest — da hunt be flowin' smooth as tidewater.",
        "Put dat {questTarget} right down for a long nap; da rhythm holds strong, mon.",
        "One more {questTarget} off da board, and I barely even broke a sweat.",
        "Keepin' da trail clear of {questTarget} one clean strike at a time.",
        "Dropped another {questTarget} — sittin' pretty at {questCur}/{questMax} now!",
        "Dat {questTarget} just pushed da tally to {questCur}/{questMax}; coastin' right along.",
        "Not many left to chase — only {questLeft} more {questTarget} standin' between me and a breather.",
        "Mark dat {questTarget} settled, mon; just {questLeft} left before dis dance wraps up.",
    },
    Collect = {
        "Tucked another {questTarget} safe in da pack — da haul be lookin' sweet, mon.",
        "Found me a fine {questTarget} right where fortune left it; keepin' da streak warm.",
        "Into da satchel goes {questTarget}, neat and unbothered.",
        "Good eyes always spot {questTarget} sooner or later — da trail provides.",
        "Scooped up {questTarget} to hit {questCur}/{questMax}; pack gettin' heavier in da best way.",
        "Another {questTarget} secured — {questCur}/{questMax} tucked tight and sound.",
        "Only {questLeft} more {questTarget} to track down before I can kick my feet up, mon.",
        "Snagged {questTarget} right off da ground; just {questLeft} left on my list now.",
    },
    SlayComplete = {
        "Dat was da final {questTarget} — da whole stretch can breathe easy now, mon!",
        "All done wid {questTarget}; clean work, smooth finish, zero fuss.",
        "Every last {questTarget} answered for — time to stroll back and collect da praise.",
        "No more {questTarget} left to worry over; dis hunt closed out on a golden note.",
        "Cross {questTarget} right off da slate — business handled wid island calm.",
        "Final {questTarget} down and dusted; let's head back before da sun dips.",
    },
    CollectComplete = {
        "Got every last {questTarget} tucked safe — my satchel be singin' sweet now, mon!",
        "Full bundle of {questTarget} gathered and tied wid a bow; time to cash dis in.",
        "Not a single {questTarget} missin' from da count — smooth sweep from start to finish.",
        "Dat completes da {questTarget} haul; feels good when a search ends dis tidy.",
        "Pack brimmin' wid {questTarget} and ready for delivery — let's roll homeward.",
        "Every {questTarget} accounted for, mon; no more diggin' through bushes today!",
    },
}

ns.QuestReadyQuips = ns.QuestReadyQuips or {}
ns.QuestReadyQuips.Attitude = ns.QuestReadyQuips.Attitude or {}
ns.QuestReadyQuips.Attitude.TROLL = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "Wrapped up '{questTitle}' clean as a whistle — time to go see {questTurnIn} for my due, mon." },
        { req = { "questTitle", "questTurnIn" }, t = "Work on '{questTitle}' be all done; {questTurnIn} gonna smile wide when I stroll up." },
        { req = { "questTitle", "questTurnIn" }, t = "Marked every step of '{questTitle}' done — pointin' my boots straight toward {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Got '{questTitle}' settled smooth and proper; reckon {questTurnIn} got somethin' nice waitin'." },
        { req = { "questTitle", "questTurnIn" }, t = "Put '{questTitle}' to bed at last — let's bring da good news home to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Finished '{questTitle}' without losin' my groove; off to catch up wid {questTurnIn}, mon." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' sits tidy in da past now — {questTurnIn}, here comes ya favorite traveler!" },
        { req = { "questTitle", "questTurnIn" }, t = "All loose ends on '{questTitle}' tied tight; time to drop by {questTurnIn} and claim da spoils." },
    },
    General = {
        { req = "questTitle", t = "'{questTitle}' be done and dusted — feels mighty fine crossin' dat off da ledger, mon." },
        { req = "questTitle", t = "Smooth sailing through '{questTitle}'; now I just gotta wander back and collect." },
        { req = "questTitle", t = "Every last piece of '{questTitle}' fell right into place — ready to claim my reward!" },
        { req = "questTitle", t = "Closed da book on '{questTitle}' wid style; time to trade hard work for shiny coin." },
        { req = "questTitle", t = "Can finally kick back on '{questTitle}' — job's finished and da spirits be pleased." },
        { req = "questTitle", t = "Handled '{questTitle}' on an easy beat; let's go see what kind of thanks it earns." },
        { req = "questTitle", t = "'{questTitle}' wrapped neat as twine — love when an errand turns out dis clean, mon." },
        { req = "questTitle", t = "Nothing left to chase for '{questTitle}'; time to head back and lighten dis pack." },
    },
}

ns.AtmosphereQuips = ns.AtmosphereQuips or {}
ns.AtmosphereQuips.Attitude = ns.AtmosphereQuips.Attitude or {}
ns.AtmosphereQuips.Attitude.TROLL = {
    DAWN = {
        "First gold light spillin' across {zone} — makes ya wanna stretch slow and greet da day, mon.",
        "Morning dew still sparklin' on da grass; dis quiet hour belongs to early wanderers.",
        "Sun risin' soft over da ridge, washin' yesterday's dust right off da world.",
    },
    DUSK = {
        "Sky turnin' mango and violet over {zone} — da finest show ya never gotta pay copper to watch.",
        "Long shadows stretchin' out lazy now; twilight always brings a sweeter hush to da road.",
        "Daylight foldin' up its tent nice and slow — time for lanterns, drums, and tall tales.",
    },
    NIGHT = {
        "Stars hangin' low like lanterns tonight; cool air keeps da mind clear and da step light.",
        "Moonlight silverin' {zone} from hill to hollow — da wild sings a whole different tune after dark.",
        "Crickets keepin' steady tempo in da shadows; a peaceful night makes every mile glide.",
    },
    SNOW = {
        "Breath puffin' white out here in {zone}, mon — gotta keep da inner fire stoked bright!",
        "Crisp frost crunchin' under every step; cold air sure wakes up ya senses fast.",
        "Snowflakes driftin' slow like sleepy embers — pretty enough to make ya forget da chill for a beat.",
    },
    DESERT = {
        "Heat shimmerin' off da dunes in {zone}; walk steady, sip slow, and let da sun do its own hurryin'.",
        "Endless golden sand under a blazing sky — makes ya appreciate every drop in ya canteen, mon.",
        "Dry wind hummin' across da flats; desert silence has a deep, ancient rhythm all its own.",
    },
    SWAMP = {
        "Thick mist curlin' over da murky pools of {zone} — rich, wild air if ya don't mind muddy boots.",
        "Bullfrogs droppin' bass notes across da bog; swamp music never stops playin', mon.",
        "Watch where ya plant ya feet out here — da mire likes keepin' souvenirs from careless travelers.",
    },
    JUNGLE = {
        "Warm rain, bright birds, and green canopy all around {zone} — now dis feels like paradise, mon!",
        "Air thick wid blossom and spice beneath da vines; every leaf be hummin' wid life.",
        "Listen to dat canopy chorus rollin' overhead — da jungle always moves to a lively drumbeat.",
    },
    COAST = {
        "Salt spray on da breeze and waves rollin' steady along {zone} — cures any worry in three breaths.",
        "Gulls wheelin' lazy over da surf; could listen to dat tide pull in and out all afternoon, mon.",
        "Cool sand, wide water, and an endless horizon — da shoreline always knows how to soothe a soul.",
    },
    FOREST = {
        "Sunbeams slantin' through tall boughs in {zone}; shade dis deep feels like a whispered blessing.",
        "Pine needles soft underfoot and wind sighin' through da canopy — calm as a lullaby, mon.",
        "Old trees keepin' quiet watch along da trail; walk gentle and da woods treat ya like kin.",
    },
}

ns.AttitudeQuips = ns.AttitudeQuips or {}
ns.AttitudeQuips.TROLL = {
    EAT_FULL = {
        "Belly warm, mood golden — ready to dance wid whatever waits down da road, mon!",
        "Now dat be proper nourishment; every limb feels loose and lively again.",
        "Finished every morsel and my spirit be purrin' like a well-fed panther.",
        "Good grub turns a weary wanderer back into a force of nature in no time.",
        "Full plate cleared, fresh vigor stirred up — let's see what trouble wants a tune!",
        "Spice settled just right; got enough steam now to cross three valleys.",
        "Nothin' beats a quiet meal to bring da bounce right back into ya stride.",
        "Satisfied from crown to sole — da trail can throw its worst and I'll just grin.",
        "Warm food, calm breath, and steady hands; back in peak form, mon.",
        "Dat feast did its magic clean — feelin' strong, light, and unbothered.",
        "Cleaned da dish and woke da fire inside; time to get back to makin' mischief.",
        "Every crumb counted; I be refreshed, restored, and rarin' to roll!",
    },
    DRINK_FULL = {
        "Thirst gone and da wellspring singin' at full tide — ready to cast smooth, mon!",
        "Cool draught settled deep; mind clear as lagoon water under noon sun.",
        "Flask drained and craft brimmin' over — let da sparks fly whenever dey please.",
        "Dat crisp brew washed da fog right out of my head; back in top groove!",
        "Fresh flow rushin' through da fingertips again — nothin' holds me back now.",
        "Sweet refreshment all da way down; da arcane hums nice and steady once more.",
        "Hydrated, centered, and topped to da brim — bring on da next encore!",
        "Took my time wid dat cup, and now da power rolls effortless as a wave.",
        "Clear spirit, cool brow, and a full reserve — ready to weave some wonders, mon.",
        "Every drop hit like summer rain on dry leaves; feelin' luminous again!",
        "Cup set down, spirit lifted high — da rhythm be back in full bloom.",
        "Restored right to da tip of my fingers; let's put dis bright spark to work!",
    },
    CONVERSATION_STARTER = {
        "Tell me true, mon — what be da finest tavern brew ya ever tasted across Azeroth?",
        "If ya could claim any quiet beach or hilltop to retire on, where would ya pitch camp?",
        "Ever notice how da best adventures start right after somebody says nothin' could go wrong?",
        "What song or drumbeat always lifts ya spirits when da trail drags on too long?",
        "Between a sky-high zeppelin deck and a salty galleon bow, which ride wins ya heart?",
        "What be da strangest meal ya ever ate out in da wilds and secretly enjoyed?",
        "Do ya travel for da shiny coin, da wild stories, or just to see what's past da next ridge?",
        "If da spirits handed ya one afternoon wid zero errands, how would ya spend every minute?",
        "Which beast out dere gave ya da biggest scare when ya were still fresh on da road?",
        "Ever met a stranger on a lonely path who ended up feelin' like an old friend in five minutes?",
        "What little lucky charm do ya never leave da inn without tuckin' in ya pouch?",
        "Sunrise traveler or midnight rambler — which sky feels more like home to ya, mon?",
        "If ya had to cook one signature dish over a campfire for da whole crew, what's in da pot?",
        "Which wild stretch of Azeroth still makes ya pause and stare every single time ya pass through?",
        "What be da worst piece of advice a grizzled veteran ever tried to pass off to ya?",
        "Do ya trust a shiny blade more, or a clever trick pulled right at da last heartbeat?",
        "Heard any juicy rumors from da ports lately, or has da breeze been quiet?",
        "When ya finally hang up ya boots, what tall tale do ya hope folks tell about ya?",
        "Rain drumming on an inn roof or crisp stars over an open camp — which puts ya to sleep faster?",
        "Between a mountain blizzard and a scorching dune wind, which weather tests ya patience worse, mon?",
    },
    SKILL_MILESTONE = {
        "Smooth hands and steady patience just bumped my craft up another rung! ({skill} {skillRank})",
        "Hear dat sweet click of mastery? Practice always pays off in style, mon! ({skill} {skillRank})",
        "My touch gets cleaner wid every try — watch dis artistry grow! ({skill} {skillRank})",
        "Bit by bit, rhythm by rhythm, dis trade becomin' second nature to me! ({skill} {skillRank})",
        "Nothin' forced, just pure flow — another fine step up da ladder! ({skill} {skillRank})",
        "Da spirits smile on folks who respect dere craft; feelin' sharper already! ({skill} {skillRank})",
        "Look how effortless dat felt — reckon I just found a deeper groove! ({skill} {skillRank})",
        "Every blister and late hour turned straight into skill just now, mon! ({skill} {skillRank})",
        "Polished dat knack till it shines like reef pearl — on to da next height! ({skill} {skillRank})",
        "Steady work never lies; my hands know da dance better dan yesterday! ({skill} {skillRank})",
        "Sharpened up da finesse wid zero sweat — dat be how ya refine a trade! ({skill} {skillRank})",
        "Another mark of seasoned craft etched in smooth — keepin' da momentum sweet! ({skill} {skillRank})",
    },
    LEVEL_MILESTONE = {
        "Golden surge washin' right through me — just stepped into a brand new stride, mon! (Level {level})",
        "Feel da wind shift? Dis traveler just grew a whole shade stronger! (Level {level})",
        "Da drums beat louder today — another milestone locked in smooth as honey! (Level {level})",
        "Old limits just melted away in a flash of bright light; onward and upward! (Level {level})",
        "Every mile on dese boots paid off right now — fresh power hummin' strong! (Level {level})",
        "Shine bright, spirit! Just climbed another rung on Azeroth's grand ladder! (Level {level})",
        "Swear da sky looks wider from up here — feelin' seasoned, sharp, and unstoppable! (Level {level})",
        "Another chapter turned wid grace and grin; wonder what thrills await next, mon! (Level {level})",
        "Vigor sparkin' from crown to heel — da road sure knows how to temper a soul! (Level {level})",
        "No rushin' greatness, just steady rhythm till da lightning strikes gold! (Level {level})",
        "Watch out, wilds — I just woke up a whole new tide of mojo! (Level {level})",
        "Sweet harmony inside and fresh fire in my step — today be a fine day to shine! (Level {level})",
    },
}

ns.AuctionQuips = ns.AuctionQuips or {}
ns.AuctionQuips.AttitudePriced = ns.AuctionQuips.AttitudePriced or {}
ns.AuctionQuips.AttitudePriced.TROLL = {
    { req = { "auctionItem", "auctionPrice" }, t = "Sweet sound of trade right dere — {auctionItem} movin' smooth at {auctionPrice}, mon!" },
    { req = { "auctionItem", "auctionPrice" }, t = "{auctionPrice} tied neat to {auctionItem}; now dat be how civilized commerce dances." },
    { req = { "auctionItem", "auctionPrice" }, t = "Fair coin and fine goods — {auctionItem} at {auctionPrice} keeps da whole market hummin'." },
    { req = { "auctionItem", "auctionPrice" }, t = "Gotta smile when {auctionItem} crosses da auction block for {auctionPrice} without a hitch." },
    { req = { "auctionItem", "auctionPrice" }, t = "Coin flows like warm tidewater when {auctionItem} settles right at {auctionPrice}, mon." },
    { req = { "auctionItem", "auctionPrice" }, t = "Clean bargain dere — {auctionItem} and {auctionPrice} singin' in sweet harmony!" },
    { req = { "auctionItem", "auctionPrice" }, t = "Da auction house got a fine rhythm today wid {auctionItem} ringin' up at {auctionPrice}." },
    { req = { "auctionItem", "auctionPrice" }, t = "Not a single copper wasted when {auctionItem} trades hands at {auctionPrice}!" },
}

ns.InnBindQuips = ns.InnBindQuips or {}
ns.InnBindQuips.AttitudeMoved = ns.InnBindQuips.AttitudeMoved or {}
ns.InnBindQuips.AttitudeMoved.TROLL = {
    { req = { "hearth", "prevHome" }, t = "Biddin' sweet farewell to {prevHome} — {hearth} be where my hammock hangs now, mon!" },
    { req = { "hearth", "prevHome" }, t = "Moved my stone from {prevHome} over to {hearth}; fresh pillow, fresh horizon." },
    { req = { "hearth", "prevHome" }, t = "Good memories back at {prevHome}, sure, but {hearth} got da breeze callin' my name today." },
    { req = { "hearth", "prevHome" }, t = "Tuned my hearth straight to {hearth} and waved {prevHome} goodbye — love a change of scenery." },
    { req = { "hearth", "prevHome" }, t = "Leavin' {prevHome} behind my boots; from tonight on, every road leads back to {hearth}, mon." },
    { req = { "hearth", "prevHome" }, t = "Traded da fires of {prevHome} for da welcome of {hearth} — da innkeeper already pours smooth." },
    { req = { "hearth", "prevHome" }, t = "Pack unpacked at {hearth} and key returned to {prevHome}; dis traveler keeps da groove fresh." },
    { req = { "hearth", "prevHome" }, t = "May {prevHome} stay warm for da next wanderer — my hearthstone hums for {hearth} now!" },
}

