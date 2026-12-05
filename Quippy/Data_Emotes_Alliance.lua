local _, ns = ...

-- Alliance Attitudes (HUMAN, DWARF, NIGHTELF, GNOME, SKYBORNE): 750 bespoke Social Emote quips across all 25 emote buckets
-- 100% agent-written in authentic voice; zero programmatic openers or regex swaps.

-- =========================================================================
-- EMOTE ATTITUDE PACK: HUMAN (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.HUMAN = {
    FLIRT = {
        Solo = {
            "A steady lantern and a warm smile still travel farther than any gilded boast along these roads.",
            "Anyone who can hold a campfire conversation past midnight already has half my devotion.",
            "Chivalry is never out of season, though good company certainly makes the armor feel lighter.",
        },
        Target = {
            "If the evening winds grow sharp, {emoteTarget}, my cloak and my fireside seat are both yours for the asking.",
            "You carry yourself with the kind of grace that makes a long march worth every dusty mile, {emoteTarget}.",
            "Save me a bench near the hearth tonight, {emoteTarget} — I would sooner trade stories with you than count gold.",
        },
    },
    DANCE = {
        Solo = {
            "Boots built for rocky passes can still find a tavern rhythm when the fiddler earns their copper.",
            "Spin a step while the ale is cold and the road is quiet; tomorrow asks plenty of us soon enough.",
            "Footwork learned on the sparring yard translates surprisingly well once the drums strike up a reel.",
        },
        Target = {
            "Step into the lantern light with me, {emoteTarget}, and let us show this crowded hall how a proper reel is kept.",
            "I promise not to tread on your boots if you match my pace around the floorboards, {emoteTarget}.",
            "The musicians will not play this lively all night, {emoteTarget} — lend me your hand for a turn or two.",
        },
    },
    SLEEP = {
        Solo = {
            "Banking the embers and claiming an hour's rest before the next watch turns over.",
            "Even the stoutest sentinel needs a quiet pillow once the road dust settles.",
            "Wake me at first light, or sooner if riders clatter along the cobbles outside.",
        },
        Target = {
            "Keep the watchfire fed while I close my eyes, {emoteTarget}, and I will take the bleak hour before dawn.",
            "Do not hesitate to nudge my shoulder if trouble stirs on the ridge, {emoteTarget} — I sleep light.",
            "Rest easy beside the hearth if you need it too, {emoteTarget}; the night looks calm enough to spare us a dream.",
        },
    },
    JOKE = {
        Solo = {
            "Nothing keeps a frontier garrison sane quite like a terrible riddle passed around the stew pot.",
            "A grim face may frighten bandits, yet a well-timed jest keeps the whole company marching.",
            "Two tavern keepers and a lost scout walk into a fogbank — actually, stop me if you heard that one at the crossroads.",
        },
        Target = {
            "You looked altogether too solemn a moment ago, {emoteTarget}, so consider that tall tale a public service.",
            "Tell me honestly, {emoteTarget} — did that jest earn a chuckle, or must I owe you a mug of cider as penance?",
            "A hardened veteran like you deserves better humor than mine, {emoteTarget}, though I am glad to try.",
        },
    },
    WAVE = {
        Solo = {
            "Good day to every honest traveler sharing this stretch of road!",
            "Met on fair ground and under open skies — may your pack stay light and your compass true.",
            "Hail to the company gathered here; there is always room by the fire for friendly faces.",
        },
        Target = {
            "Sight for sore eyes, {emoteTarget}! Come warm yourself and tell me how the roads have treated you.",
            "Glad to cross paths with you in peaceful territory, {emoteTarget} — how fares the journey?",
            "Over here, {emoteTarget}! A familiar banner is always welcome when the shadows stretch long.",
        },
    },
    BYE = {
        Solo = {
            "Let the lantern burn bright at your next inn until our trails cross again.",
            "Safe travels and sturdy bridges ahead — I must put more leagues behind me before dusk.",
            "Steel dry and spirits high, friends — the open road calls me onward.",
        },
        Target = {
            "Fair winds and clear passes to you, {emoteTarget} — should you ever need a shield at your flank, send word.",
            "Parting ways is never easy with good company, {emoteTarget}, so let us call it a promise to meet again.",
            "Mind the muddy bend past the ridge, {emoteTarget}; I will see you at the next crossroads with fresh stories.",
        },
    },
    CHEER = {
        Solo = {
            "Lift your mugs and let the rafters ring — that was work worth remembering!",
            "Fine courage on display today, friends, and not a single step yielded!",
            "Now that is the sort of triumph bards spend whole winters trying to put into verse!",
        },
        Target = {
            "Well struck and stoutly carried, {emoteTarget} — every soul on this field owes you a loud salute!",
            "Sound the horn for {emoteTarget}, who never once flinched when the tide turned rough!",
            "Bravo, {emoteTarget}! That display of grit would put heart into the weary miles from here.",
        },
    },
    LAUGH = {
        Solo = {
            "When a day turns half as absurd as this one, a hearty roar is the only sensible answer.",
            "Could not keep a straight face through that if a marshal stood right beside me!",
            "Mirth like that warms a traveler better than spiced wine on a frostbitten evening.",
        },
        Target = {
            "You nearly had me spilling my tankard with that one, {emoteTarget}!",
            "Leave it to {emoteTarget} to crack the gloom open when everyone else is scowling at the rain.",
            "My sides are going to ache worse than after a double march, {emoteTarget}, and it is squarely your doing.",
        },
    },
    THANK = {
        Solo = {
            "Much obliged — kindness freely given is rarer than mithril along these frontier roads.",
            "Take my heartfelt gratitude, and my pledge to return the favor whenever the ledger comes round.",
            "A generous hand lightens the whole caravan's load; I will not forget it.",
        },
        Target = {
            "You stood tall when it mattered most, {emoteTarget}, and I am squarely in your debt.",
            "Sincere thanks, {emoteTarget} — the next round at the inn goes on my purse, no argument.",
            "Few companions prove as dependable as you, {emoteTarget}; my gratitude walks with you.",
        },
    },
    BOW = {
        Solo = {
            "Honor where honor is due, with respect freely offered and no pride spared.",
            "Courtesies cost nothing, yet they hold the realm together when steel alone cannot.",
            "Standing at your service, friends, under whatever banner calls for steady hands.",
        },
        Target = {
            "You have earned every ounce of this salute, {emoteTarget} — it is a privilege to share the road with you.",
            "I dip my helm to your valor and your grace alike, {emoteTarget}.",
            "Count on my loyalty and my blade whenever you have need of them, {emoteTarget}.",
        },
    },
    HUG = {
        Solo = {
            "Sometimes a warm embrace says more than a dozen speeches around the camp kettle.",
            "Bring it in, friends — we have weathered worse storms together and come out standing.",
            "No sense pretending the road is never cold when good comrades are right within arm's reach.",
        },
        Target = {
            "Seeing you back safe and sound is the finest news all week, {emoteTarget} — come here!",
            "Here is a proper hearth-warm embrace for you, {emoteTarget}; you have carried plenty today.",
            "Steady now, {emoteTarget} — you are among friends who will not let you shoulder the dark alone.",
        },
    },
    KISS = {
        Solo = {
            "A tender gesture belongs on the frontier too, else what are we guarding out here?",
            "Soft moments like this make every scraped knuckle and sleepless watch worthwhile.",
            "Tuck a little sweetness in the saddlebag, or the long winter wins by default.",
        },
        Target = {
            "Carry that with you as a quiet promise that I intend to come back whole, {emoteTarget}.",
            "No gilded verse could ever match a single gentle moment beside you, {emoteTarget}.",
            "You leave a seasoned traveler clean out of words, {emoteTarget}, and I do not mind one bit.",
        },
    },
    CRY = {
        Solo = {
            "There is no shame in grieving what the road takes; a stony heart helps nobody.",
            "Give me a quiet minute to clear the sting from my eyes and gather my footing.",
            "Stout timbers crack under a heavy enough winter, and tonight weighs heavier than most.",
        },
        Target = {
            "Forgive the sudden hush, {emoteTarget} — some burdens only catch up once you reach safe ground.",
            "Your kindness breaks right through my guard, {emoteTarget}; I needed a steady friend just now.",
            "Stand with me a moment while this passes, {emoteTarget}, and I will be ready to march again.",
        },
    },
    FLEX = {
        Solo = {
            "Years of hauling packs, swinging steel, and mending wagon wheels have to show for something.",
            "Plenty of strength left in these shoulders for whatever lurks past the next milestone.",
            "Try swinging a heavy shield from dawn till dusk — better conditioning than any noble's gymnasium.",
        },
        Target = {
            "Be straight with me, {emoteTarget}: do I still look ready to wrestle a bear off the supply cart?",
            "You set a high bar for discipline, {emoteTarget}, so I am bound to keep myself in fighting trim.",
            "Care for a friendly arm-wrestle at the next tavern table, {emoteTarget}? Loser buys the roast.",
        },
    },
    TAUNT = {
        Solo = {
            "Come out from behind those boulders if you mean to fight — skulking wins no laurels!",
            "Draw your sharpest steel and shout your loudest boast; I have held uglier lines before breakfast.",
            "Look right here, you rabble — the road stays open as long as I am still standing!",
        },
        Target = {
            "All that bluster and you still hesitate, {emoteTarget}? Step forward and test my guard!",
            "If you mean to take this ground from me, {emoteTarget}, you had best pack a spare sword.",
            "Keep your eyes on my banner, {emoteTarget} — picking on the rear guard is coward's work!",
        },
    },
    POKE = {
        Solo = {
            "Just checking whether anybody around this campfire is still awake on watch.",
            "A gentle tap now saves us both from nodding off while the stew burns dry.",
            "Rouse yourself — daylight is wasting and the trail will not walk itself.",
        },
        Target = {
            "Still with us, {emoteTarget}, or did your thoughts wander off to a warm featherbed?",
            "Blink twice for me, {emoteTarget} — I only want to be sure you have not turned to carved stone.",
            "Pay attention, {emoteTarget}; I caught you daydreaming while the ale went flat.",
        },
    },
    SORRY = {
        Solo = {
            "My blunder, plain and simple — I will own it and set it right without excuses.",
            "I misjudged that step, and I owe everyone here an honest apology.",
            "Bad form on my part; give me the chance to make amends properly.",
        },
        Target = {
            "That was clumsy of me, {emoteTarget}, and you deserved far better — let me make it up to you.",
            "I spoke or stepped out of turn, {emoteTarget}; my sincere apologies, and my hand on the promise to do better.",
            "Pardon my misstep, {emoteTarget} — the fault lies with me, not with your patience.",
        },
    },
    PRAY = {
        Solo = {
            "May the Light steady our hands, shield the innocent, and bring every wanderer safely home.",
            "Grant us clarity in the fog, mercy in victory, and courage when the torches gutter low.",
            "Quiet blessings on those who walked these roads before us and left the milestones standing.",
        },
        Target = {
            "Fortune and warm skies watch over every league you travel, {emoteTarget}.",
            "I ask a quiet blessing on your shield and your hearth alike, {emoteTarget}.",
            "Walk under gentle stars and stout protection, {emoteTarget} — the world needs souls like yours.",
        },
    },
    SMILE = {
        Solo = {
            "Hard days come and go, yet a sunlit morning still feels like a small victory.",
            "Warm cheer costs nothing to share, and it travels faster than grim news.",
            "Moments like this remind me why we bother keeping the border roads safe at all.",
        },
        Target = {
            "Your good spirits lift half the weight straight off my pack, {emoteTarget}.",
            "Whatever shadows waited down the trail just faded a notch, {emoteTarget}.",
            "Keep that warm humor close, {emoteTarget} — it makes every camp feel like home.",
        },
    },
    PONDER = {
        Solo = {
            "Measure twice before crossing an unguarded bridge; haste has ruined finer campaigns than ours.",
            "Something about the lay of this land asks for a quiet minute and a careful eye.",
            "Let me turn the map over in my head before we commit the wagon to the low road.",
        },
        Target = {
            "What is your read on the situation, {emoteTarget}? Two seasoned heads beat one stubborn guess.",
            "I am weighing the odds carefully, {emoteTarget}, and I value your counsel before we move.",
            "Hold a moment, {emoteTarget} — does that trail ahead look altogether too quiet to you?",
        },
    },
    TOAST = {
        Solo = {
            "To stout boots, honest companions, and tavern fires that never burn down to ash!",
            "Drink deep to the friends beside us, and a quiet drop for those guarding distant roads.",
            "Wishing us purses heavy enough for round two and troubles small enough to laugh off!",
        },
        Target = {
            "Raise your tankard high, {emoteTarget} — here is to your courage, your wit, and the miles ahead!",
            "Glasses high for {emoteTarget}, the finest companion a traveler could meet on a stormy night!",
            "Clink your glass with mine, {emoteTarget}; we have earned every drop of this brew.",
        },
    },
    POINT = {
        Solo = {
            "Eyes over yonder — that ridge line deserves a closer look before we press onward.",
            "Mark that landmark well; it will serve us nicely if fog rolls in before dusk.",
            "Right down that bend is where the footing turns tricky, so mind your stride.",
        },
        Target = {
            "There stands the heart of our company — look to {emoteTarget} if you want to see grit done right.",
            "Watch {emoteTarget} closely; that is how a seasoned traveler handles tight ground.",
            "Follow {emoteTarget}'s lead, friends — that is the bearing worth keeping.",
        },
    },
    TRAIN = {
        Solo = {
            "Clear the flagstones! Coming through like a runaway ore cart with its brakes snapped!",
            "Chugging right down the cobbles at full steam — step briskly or lose your footing!",
            "All aboard the frontier express, next stop the tavern hearth and a hot plate of stew!",
        },
        Target = {
            "Jump clear of the tracks, {emoteTarget}, unless you fancy being drafted as the caboose!",
            "Fall in behind me, {emoteTarget} — we are rolling straight through this town like a brass tram!",
            "Blow the brass whistle and clear the lane for {emoteTarget}, rolling through at full steam!",
        },
    },
    NO = {
        Solo = {
            "Not a chance — my honor is worth far more than whatever bargain sits on that table.",
            "Find another volunteer for that scheme; I know a crooked trail when I see one.",
            "That will not fly under my watch, and I will not budge an inch on it.",
        },
        Target = {
            "I cannot ride along with that plan, {emoteTarget}, and I owe you the honesty to say so plainly.",
            "Spare your breath on this one, {emoteTarget} — my mind is set like mortared stone.",
            "No offense meant, {emoteTarget}, yet some lines simply stay uncrossed.",
        },
    },
    SURPRISE = {
        Solo = {
            "Snuff out the watch-lantern — I never saw that coming from ten leagues off!",
            "Nearly dropped my shield right on my boot! When did things take that turn?",
            "By the stars above, the road still knows how to catch an old hand completely off guard.",
        },
        Target = {
            "You certainly know how to spring an ambush on a calm evening, {emoteTarget}!",
            "Caught me flat-footed there, {emoteTarget} — I owe you a round for pulling that off.",
            "Never a dull league when {emoteTarget} is nearby, and today just proved it twice over!",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: DWARF (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.DWARF = {
    FLIRT = {
        Solo = {
            "Plenty o' warm fires in this tavern, yet somehow the finest spark in the room is standin' right here.",
            "Pour yerself a fresh mug and pull up a stool — good company shouldn't be left waitin' in the cold.",
            "Someone fetch the tavernkeep a ladle, for the charm in these rafters is boilin' right over tonight.",
        },
        Target = {
            "Careful where ye throw that smile, {emoteTarget} — ye'll melt the frost clean off the cellar kegs.",
            "If fortune's handin' out fine company tonight, {emoteTarget}, I reckon I've drawn the finest seat by the hearth.",
            "Next round's on me, {emoteTarget}, provided ye keep lookin' half that grand while we drink it.",
        },
    },
    DANCE = {
        Solo = {
            "Clear the flagstones and strike up a reel — these boots were cobbled for stompin', not gatherin' dust!",
            "Nothing shakes the road-chill from yer bones faster than a lively jig and a reckless pair o' heels.",
            "Mind the tabletops and guard yer tankards, folks, for the rhythm's got ahold o' my soles tonight!",
        },
        Target = {
            "Grab a grip and spin along, {emoteTarget} — we'll rattle the rafters till the tavernkeep calls last pour!",
            "Keep pace with these boots if ye can, {emoteTarget}, and I'll swear ye've got highland fire in yer heels.",
            "No wallflowers on my watch, {emoteTarget} — step onto the boards and let's give this floor a proper thrashin'!",
        },
    },
    SLEEP = {
        Solo = {
            "Even the stoutest anvil cools when the coals burn low — wake me when the kettle whistles or the ale's tapped.",
            "My eyelids feel heavier than a wagonload o' rough iron, so I'll be claimin' this patch o' floor for a spell.",
            "Don't mind the snorin' — think of it as a steady bellows keepin' the camp embers alive till dawn.",
        },
        Target = {
            "Keep a sharp eye on my boots and my mug, {emoteTarget}, while I trade a few hours o' watch for a proper nap.",
            "If I start snorin' like a rockslide, {emoteTarget}, just toss a crust o' bread my way and let me dream in peace.",
            "Wake me only for hot stew or trouble, {emoteTarget} — anything less can wait till the sun tops the ridge.",
        },
    },
    JOKE = {
        Solo = {
            "Heard about the smith who hammered his own thumb twice? Swore the anvil moved out o' sheer spite!",
            "A tavernkeep once watered down my stout, so I paid him in snowballs — told him they'd turn to silver by spring.",
            "Never ask a stubborn traveler for directions; they'll swear the cliff wasn't there yesterday and charge ye for the view.",
        },
        Target = {
            "Tell me true, {emoteTarget} — did ye learn that grin from a cheeky mountain goat, or is it all natural talent?",
            "Here's one for ye, {emoteTarget}: two barrels walk into a cellar, and neither one comes out sober by mornin'!",
            "Don't give me that look, {emoteTarget} — that yarn had the whole taproom howlin' last winter, and half of 'em were still awake!",
        },
    },
    WAVE = {
        Solo = {
            "Hail to every sturdy soul within earshot — may yer pack stay light and yer canteen stay full!",
            "Good to see friendly faces along the trail instead o' another pack o' grumpy wolves.",
            "Over here by the lantern, friends — plenty o' warmth left in the embers and room on the bench!",
        },
        Target = {
            "Sight for sore eyes ye are, {emoteTarget} — pull in closer and tell us what mischief the road's dealt ye!",
            "Look who's crestin' the hill — good to spot a familiar silhouette, {emoteTarget}, before the fog swallows the ridge.",
            "Fancy crossin' paths with {emoteTarget} out here — the trail just got a whole lot livelier!",
        },
    },
    BYE = {
        Solo = {
            "Keep yer boots dry, yer blades bright, and a warm mug waitin' for the next time our roads cross.",
            "Time to shoulder the pack and answer the open trail — fare ye well till the next hearth brings us round!",
            "May the wind stay at yer back and the tavernkeepers pour with a generous hand till we meet again.",
        },
        Target = {
            "Safe roads to ye, {emoteTarget} — leave a seat by the fire and a cold pour ready for my return!",
            "Partin' ways is never the grandest bit o' the journey, {emoteTarget}, so mind yer step till our paths knot up again.",
            "Go with stout fortune, {emoteTarget}, and don't spend all the best stories before we share another table.",
        },
    },
    CHEER = {
        Solo = {
            "Raise the rafters and rattle the shields — that's the finest bit o' work I've seen all season!",
            "Now that's a triumph worth singin' about till our voices give out and the barrels run dry!",
            "Ring the bells and tap the reserve cask, for fortune's smilin' wide upon this company today!",
        },
        Target = {
            "Three thunderin' cheers for {emoteTarget} — ye've earned the prime seat by the hearth tonight!",
            "Look at {emoteTarget} showin' the whole realm how it's done — stout work and brighter glory!",
            "Save a spot in the songbooks for {emoteTarget}, because deeds like that deserve a chorus loud enough to wake the peaks!",
        },
    },
    LAUGH = {
        Solo = {
            "That nearly knocked the wind straight out o' my ribs — haven't had a belly-laugh that grand in weeks!",
            "Mercy, stop before I spill my drink — my sides are achin' harder than after a ten-mile uphill march!",
            "Nothing cures a dreary day like a roar o' laughter loud enough to startle the roostin' owls!",
        },
        Target = {
            "Ye'll be the death o' my ribs yet, {emoteTarget} — I cannae catch my breath for laughin' at that!",
            "Between yer mischief and that grin, {emoteTarget}, I've got tears rollin' down my cheeks like spring melt!",
            "Keep that up, {emoteTarget}, and the tavernkeep's gonna charge us double for shakin' the rafters loose!",
        },
    },
    THANK = {
        Solo = {
            "Much obliged, truly — a good turn like that deserves a hearty meal and the finest pour in the cellar.",
            "Ye've got a generous heart and sturdy hands, and I'll not forget the kindness any time soon.",
            "Gratitude from the bottom o' my pack to the top o' my lungs — that saved me a world o' trouble!",
        },
        Target = {
            "I owe ye a proper pint and a hot supper for that, {emoteTarget} — ye're worth yer weight in mined gold.",
            "From one stout traveler to another, {emoteTarget}, my deepest thanks — ye came through right when it counted.",
            "Remember that favor, {emoteTarget}, for the next time ye're in a tight spot, my boots will be right beside yers.",
        },
    },
    BOW = {
        Solo = {
            "With full respect and a steady back — honor belongs where honor's earned.",
            "My hat's off and my head's dipped to fine company and true mettle.",
            "A deep bow from a grateful traveler, given clean and without a hint o' flattery.",
        },
        Target = {
            "Take this bow as the highest mark o' respect I carry, {emoteTarget} — ye've earned every bit of it.",
            "I'll gladly dip my head to {emoteTarget}, for true grit and good grace are rare treasures on any road.",
            "Honor to yer name and strength to yer stride, {emoteTarget} — 'tis a privilege to stand in yer company.",
        },
    },
    HUG = {
        Solo = {
            "Come here, any weary soul who needs one — a solid squeeze warms the bones better than a wool cloak!",
            "Nothing a proper rib-rattlin' embrace won't mend after a long stretch on the cold highway.",
            "Arms wide open and no charge for the warmth — sometimes a sturdy hug beats a whole barrel o' ale.",
        },
        Target = {
            "Brace yer ribs, {emoteTarget}, because I'm not known for half-hearted hugs when I'm glad to see a friend!",
            "Get in here, {emoteTarget} — ye look like ye could use a good squeeze and a reminder that ye're not walkin' alone.",
            "If I squeezed the breath out o' ye, {emoteTarget}, take it as proof ye're counted among my favorite folk.",
        },
    },
    KISS = {
        Solo = {
            "Blowin' a bit o' warm luck to the winds — whoever catches it ought to buy the next round!",
            "Sweet as heather honey and twice as bold, that's how affection ought to be shared.",
            "No shame in a tender gesture when the heart's full and the fire's burnin' bright.",
        },
        Target = {
            "There's a warm buss for ye, {emoteTarget} — don't go blushin' redder than hearth-coals now!",
            "Stealin' a quick kiss from {emoteTarget} before the tavern gossips can blink — worth every bit o' the risk!",
            "Hold still a moment, {emoteTarget}; fine company like yers deserves a sweeter salute than a mere handshake.",
        },
    },
    CRY = {
        Solo = {
            "Pay no heed to the sting in my eyes — it's just camp smoke blowin' the wrong way, I swear it.",
            "Even the hardest mountain granite weeps when the thaw hits hard enough, so leave me a quiet minute.",
            "A stout heart still aches when the weight gets heavy — pass a sleeve and let the storm roll through.",
        },
        Target = {
            "Don't look so startled, {emoteTarget}; even sturdy folk spring a leak when the trail turns cruel.",
            "Lend me a steady shoulder for a breath, {emoteTarget} — this lump in my throat's tougher than cold iron.",
            "Not a word to the taproom about these tears, {emoteTarget}, or I'll swear ye were choppin' onions under my nose.",
        },
    },
    FLEX = {
        Solo = {
            "Forged by long marches, heavy packs, and liftin' full kegs without spillin' a drop — behold the craftsmanship!",
            "Go on and test that grip — years o' swingin' steel and haulin' timber don't go to waste!",
            "No fancy parlor tricks here, just honest sinew tempered by mountain air and stubborn willpower.",
        },
        Target = {
            "Test that grip if ye dare, {emoteTarget} — I'll wager ye can arm-wrestle me till dawn and not budge an inch!",
            "Careful standin' too close while I stretch, {emoteTarget}, lest the sheer glory o' this posture knock yer mug over!",
            "Still think we need a pack mule for the steep climb, {emoteTarget}? Point me at the heaviest crate!",
        },
    },
    TAUNT = {
        Solo = {
            "Step right up if ye've got the nerve — I've seen fiercer scowls from a soggy barn cat!",
            "All that bluster and not a lick o' backbone behind it — come test yer mettle or scatter like dry leaves!",
            "If that's the fiercest threat ye can muster, I'll have time to finish my stew before ye land a scratch!",
        },
        Target = {
            "Is that a battle stance or are ye tryin' to keep yer boots from slippin', {emoteTarget}? Come on and show me somethin'!",
            "My grandmother's cast-iron skillet packs a meaner wallop than ye've shown so far, {emoteTarget}!",
            "Quit barkin' from across the yard, {emoteTarget}, and step close enough to see if yer swing matches yer mouth!",
        },
    },
    POKE = {
        Solo = {
            "Just checkin' to see what's still awake around here before the moss starts growin' on our boots.",
            "A friendly jab in the ribs never hurt nobody — wakes the wits faster than splashin' cold creek water!",
            "Tap, tap — anybody home under that helm, or did yer mind wander off to the nearest bakery?",
        },
        Target = {
            "Rouse yerself, {emoteTarget} — ye've been starin' at the horizon so long I thought ye'd turned to stonework!",
            "Don't jump like a startled hare, {emoteTarget}; I was only checkin' if ye were real or a very tidy scarecrow.",
            "Only a wee nudge for ye, {emoteTarget}, to make sure yer wits haven't wandered back to the tavern without us.",
        },
    },
    SORRY = {
        Solo = {
            "My blunder, plain and square — no excuses, just a promise to set it right with both hands.",
            "Stepped right in it that time, didn't I? Let me mend the mess and buy the next round to square the ledger.",
            "A stubborn fool hides a mistake; an honest soul owns it loud and works twice as hard to fix it.",
        },
        Target = {
            "I owe ye a true apology, {emoteTarget} — I swung wide o' good sense there, and the next mug's on my coin.",
            "Forgive a clumsy slip, {emoteTarget}; I meant no harm, and I'll gladly haul double pack till we're even.",
            "Pin the blame square on me, {emoteTarget} — give me a fair scowl, take my earnest regrets, and let's patch it up proper.",
        },
    },
    PRAY = {
        Solo = {
            "Watch over the weary roads, keep the hearth-fires lit, and guide every lost traveler safely home.",
            "Quiet head, steady heart — grant us the strength to stand firm when the winter gale howls loudest.",
            "Bless the bread on the table, the steel at our side, and the comrades who share the watch.",
        },
        Target = {
            "Sendin' up a quiet word for ye, {emoteTarget} — may fortune shield yer steps and soften every hard mile.",
            "Whatever powers watch the high peaks, let 'em keep a warm eye on {emoteTarget} through storm and shadow.",
            "May the Light and the sturdy earth alike stand guard over {emoteTarget} wherever the next dawn leads.",
        },
    },
    SMILE = {
        Solo = {
            "Hard to wear a frown when the air's crisp, the boots hold firm, and good company's close at hand.",
            "A warm grin costs not a copper and lights a dim room faster than half a dozen tallow candles.",
            "Life's got plenty o' rough stones on the path, so I'll take every bright moment with a wide grin.",
        },
        Target = {
            "Seein' ye in fine spirits puts an easy grin on my face, {emoteTarget} — keep that brightness burnin'.",
            "There's a warm smile headed yer way, {emoteTarget}; consider it a small spark against whatever chill the road brings.",
            "No sour moods allowed while {emoteTarget} is nearby — yer company alone's enough to make a stone wall beam.",
        },
    },
    PONDER = {
        Solo = {
            "Hold everything a spell — somethin' in this puzzle doesn't sit quite square on the anvil.",
            "Let me mull that over slow and steady; hasty timber splits crooked when the wedge hits.",
            "Give my wits a quiet corner to chew on this, and we'll crack the riddle before the stew cools.",
        },
        Target = {
            "Ye've got me scratchin' my head now, {emoteTarget} — there's more layers to that thought than a winter onion.",
            "Stand still a tick while I size up yer plan, {emoteTarget}; it's either pure brilliance or glorious disaster.",
            "Now ye've set the gears turnin' upstairs, {emoteTarget} — let's weigh every angle before we leap the gorge.",
        },
    },
    TOAST = {
        Solo = {
            "Up with the mugs, everybody! To stout friends, warm fires, and roads that always bend back to a good tavern!",
            "May our purses stay heavy, our boots stay mended, and our worst troubles wash down with the first sip!",
            "Here's to every comrade who stood shoulder to shoulder when the wind bit hard — drink deep and sing loud!",
        },
        Target = {
            "Raise yer tankard high, {emoteTarget} — to yer health, yer fortune, and a hundred more grand nights by the fire!",
            "This pour's strictly for {emoteTarget}: may yer aim stay true and yer cup never know the shame of an empty bottom!",
            "Clink yer glass against mine, {emoteTarget}, and let's drink to survivin' every fool notion we've cooked up together!",
        },
    },
    POINT = {
        Solo = {
            "Cast yer eyes right yonder — either my sight's playin' tricks or we've found somethin' worth a closer look!",
            "Mark that spot over there before it wanders off or decides to bite back!",
            "Follow my finger straight past the ridge — that's where the real business is brewin'!",
        },
        Target = {
            "Everybody take a good look at {emoteTarget} right here — that's the rascal who deserves the credit!",
            "Keep yer eyes fixed on {emoteTarget}, folks, because I've got a strong hunch mischief's about to start there.",
            "Right there stands {emoteTarget}, bold as brass and twice as sturdy — couldn't miss 'em in a blizzard!",
        },
    },
    TRAIN = {
        Solo = {
            "Out o' the way, comin' through on full steam — chugga-chugga, mind yer toes and guard the ale kegs!",
            "All aboard the highland express, no brakes on the downhill slope and the whistle's blowin' loud!",
            "Stoke the firebox and clear the cobbles — once this iron engine gets rollin', even a boulder steps aside!",
        },
        Target = {
            "Hitch yer boots onto the tail-car, {emoteTarget} — we're barrelin' down the taproom at full steam ahead!",
            "Step clear o' the rails or climb aboard, {emoteTarget}, because this runaway engine ain't stoppin' till supper!",
            "Sound the whistle with me, {emoteTarget} — we'll march a thunderin' steam-train straight through the whole market square!",
        },
    },
    NO = {
        Solo = {
            "Not on yer life, not for a chest o' gold, and certainly not before I've finished my drink.",
            "Save yer breath, friend — when my heels are dug in this deep, a team o' rams couldn't budge my answer.",
            "Count me straight out o' that bargain; I've got a nose for bad deals, and that one reeks like spoiled turnips.",
        },
        Target = {
            "Dinnae even try that smooth talk on me, {emoteTarget} — my answer's firmer than bedrock and twice as stubborn!",
            "No chance in a snowstorm, {emoteTarget}, though I do admire the sheer nerve it took to ask.",
            "Put that idea right back in yer pack, {emoteTarget} — I'm sayin' no before we both end up explainin' ourselves to the watch.",
        },
    },
    SURPRISE = {
        Solo = {
            "Great thunderin' peaks, where in all the wilds did that spring from?! Nearly dropped my tankard!",
            "Stone and timber, that caught me clean off balance — my heart's hammerin' like an apprentice at the forge!",
            "Knock me sideways with a feather! Didn't expect a twist like that before mornin' stew!",
        },
        Target = {
            "Blazin' embers, {emoteTarget}, give a soul some warnin' before ye pull a stunt like that!",
            "Nearly jumped clear out o' my boots there, {emoteTarget} — how in all the deep valleys did ye manage that?!",
            "Cracked anvils and flyin' sparks, {emoteTarget}, ye just startled the wits clean out o' me — well played, ye sneaky devil!",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: NIGHTELF (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.NIGHTELF = {
    FLIRT = {
        Solo = {
            "Starlight seldom lingers by chance; perhaps it waits for someone worth beholding.",
            "Should the evening wind carry a soft sigh, I cannot promise it came only from the leaves.",
            "Patience teaches a watchful heart to recognize beauty long before anyone else looks twice.",
        },
        Target = {
            "Moonlight seems content to gather along your shoulders, {emoteTarget}, and I can hardly blame it.",
            "If the constellations rearranged themselves tonight, {emoteTarget}, I suspect they would spell your name.",
            "Few travelers turn a quiet glance into something that lingers past dawn, yet here you stand, {emoteTarget}.",
        },
    },
    DANCE = {
        Solo = {
            "Watch how swaying pines keep time with the breeze — the earth never forgets its oldest rhythm.",
            "Every turning step belongs to the cadence of falling petals and shifting tides.",
            "Music needs no lute when nightfall itself hums softly beneath your boots.",
        },
        Target = {
            "Step into the silver circle with me, {emoteTarget}; twilight already plays our measure.",
            "Follow the hush between heartbeats, {emoteTarget}, and let the cool air carry our feet.",
            "Grace comes effortlessly when you match your stride to drifting mist, {emoteTarget}.",
        },
    },
    SLEEP = {
        Solo = {
            "Shadows lengthen, eyelids grow heavy, and the canopy invites a brief surrender to dreams.",
            "Rest is no frailty; deep roots slumber peacefully beneath winter frost.",
            "Wake me when the eastern ridge turns silver, or when a wandering owl grows too bold.",
        },
        Target = {
            "Keep gentle watch while I drift beyond the waking glade, {emoteTarget}.",
            "Beside your steady presence, {emoteTarget}, mossy ground feels softer than woven silk; I shall borrow a quiet hour.",
            "Speak softly if the stars shift before I stir, {emoteTarget}, for slumber pulls me down like dusk.",
        },
    },
    JOKE = {
        Solo = {
            "An owl once tried to out-stare a stone sentinel — the moss won before either blinked.",
            "Folks claim silence is golden, though it buys remarkably little at a roadside tavern.",
            "Ask a cedar tree for hasty counsel and it will answer sometime next autumn.",
        },
        Target = {
            "That solemn expression of yours almost rivaled a granite statue, {emoteTarget} — consider this my humble attempt to crack it.",
            "Beneath all its gravity, {emoteTarget}, the night sky still hides a crooked constellation or two just to amuse travelers.",
            "Do not look so startled, {emoteTarget}; dry wit ripens best when steeped in quiet patience.",
        },
    },
    WAVE = {
        Solo = {
            "Peace upon this clearing, and gentle winds to every soul crossing the road.",
            "A raised hand speaks clearer than a shout beneath open skies.",
            "Hail to the dusk, the pines, and whichever wanderer watches from the bend.",
        },
        Target = {
            "Well met beneath these quiet boughs, {emoteTarget}; walk with an untroubled trail.",
            "Across the glade I see you, {emoteTarget}, and offer the calm of a friendly greeting.",
            "Draw nearer whenever you please, {emoteTarget} — twilight roads feel gentler in good company.",
        },
    },
    BYE = {
        Solo = {
            "Paths diverge as streams split around moss-grown stones, yet all waters meet again.",
            "Until the silver crescent rises over another shared campfire, fare you well.",
            "I leave only footprints in the dew and quiet among the branches.",
        },
        Target = {
            "Soft stars guide every league ahead of you, {emoteTarget}, until our trails weave together once more.",
            "Parting holds no sorrow when the horizon stays bright before you, {emoteTarget}.",
            "Carry the stillness of this evening with you, {emoteTarget}; we shall meet under fairer skies.",
        },
    },
    CHEER = {
        Solo = {
            "Let the canopy ring with triumph, clear as spring thaw breaking over highland stone!",
            "Moments like this shine bright enough to rival the white moon at its zenith!",
            "Raise your voice to the high stars — valor deserves an echo through the valley!",
        },
        Target = {
            "Well struck and nobly borne, {emoteTarget}; the night wind itself carries your renown!",
            "Stand tall in that radiance, {emoteTarget} — few deeds ring so true across the wilds!",
            "Songs will remember this hour fondly, {emoteTarget}, and my voice gladly leads the chorus!",
        },
    },
    LAUGH = {
        Solo = {
            "Bright mirth spills like water over polished river stone — impossible to hold back.",
            "Who knew a sudden burst of laughter could scatter heavy thoughts faster than dawn?",
            "Forgive the chime in my voice; joy rarely asks permission before rising.",
        },
        Target = {
            "You caught my solemnity completely off guard, {emoteTarget}, and earned an honest laugh besides.",
            "Hearing that from you, {emoteTarget}, makes the sternest pines seem ready to chuckle.",
            "Rare is the wit that breaks a quiet vigil so cleanly, {emoteTarget} — well played.",
        },
    },
    THANK = {
        Solo = {
            "Kindness given freely roots deeper than stone; my quiet gratitude rests upon this moment.",
            "Generosity such as this deserves more than hurried words, yet take my heartfelt thanks.",
            "Each gentle turn of fortune leaves a silver thread I do not forget.",
        },
        Target = {
            "Your kindness shines like a lantern along a fogbound trail, {emoteTarget}; I thank you deeply.",
            "Spoken thanks feel light beside what you offered, {emoteTarget}, so carry my lasting gratitude.",
            "May the favor you showed me return to you tenfold under serene skies, {emoteTarget}.",
        },
    },
    BOW = {
        Solo = {
            "Humility bends like willow wood in a gale, unbroken and serene.",
            "Honor asks for no trumpet — only a steady gaze and an inclined head.",
            "Before the wide heavens and ancient earth, I offer quiet reverence.",
        },
        Target = {
            "I incline my head to your poise and spirit, {emoteTarget}; respect is easily given where it is earned.",
            "Take this bow as the measure of my regard, {emoteTarget}, offered without haste or flattery.",
            "From one traveler beneath the stars to another, {emoteTarget}, you have my sincere salute.",
        },
    },
    HUG = {
        Solo = {
            "Warmth shared in the chill of twilight keeps the long dark from ever winning.",
            "Sometimes the oldest remedy for a weary road is simply holding fast to someone dear.",
            "Closer now against the evening mist; shelter lives wherever gentle arms gather.",
        },
        Target = {
            "Rest your weight here a heartbeat, {emoteTarget}; the sturdiest cedar leans when storms pass.",
            "Take what calm I can lend you, {emoteTarget}, and let the cold night wait outside.",
            "No speech matches true affection, {emoteTarget}, so let this quiet embrace answer instead.",
        },
    },
    KISS = {
        Solo = {
            "Soft as moth-wing brushing silver dew, a whispered wish drifts into the evening air.",
            "Tenderness leaves no scar upon the world, only a hush that lingers.",
            "Blown upon the night breeze goes a secret meant for starlight alone.",
        },
        Target = {
            "Light as falling night-petals, {emoteTarget}, let that token stay warm long after dusk.",
            "Consider that a quiet vow sealed beneath watching stars, {emoteTarget}.",
            "My heart seldom speaks in haste, {emoteTarget}, yet that gentle brush needed no hesitation.",
        },
    },
    CRY = {
        Solo = {
            "Salt tears fall like autumn rain; ancient valleys too must weep to stay green.",
            "Grief wears no mask when twilight grows too heavy to bear in silence.",
            "Sorrow passes like mist over dark water, leaving the shore clearer at dawn.",
        },
        Target = {
            "Stay beside me a moment, {emoteTarget}; sorrow shared beneath open skies weighs half as much.",
            "Pardon these quiet tears, {emoteTarget} — certain memories still cut deeper than steel.",
            "Having your calm presence near steadies me while the ache runs its course, {emoteTarget}.",
        },
    },
    FLEX = {
        Solo = {
            "Still water hides swift currents; poise and sinew sharpen one another.",
            "Calm grace need not be fragile — ask the gale that tries to snap mountain pine.",
            "Years of watchful discipline coil quietly beneath a tranquil stance.",
        },
        Target = {
            "Observe closely, {emoteTarget}: serenity and formidable strength walk hand in hand.",
            "Should you doubt the iron beneath calm silk, {emoteTarget}, judge the draw of my shoulders.",
            "Boasting wastes breath, {emoteTarget} — steady form tells the whole tale.",
        },
    },
    TAUNT = {
        Solo = {
            "Out of the brambles, then — moonlight leaves nowhere worthy to hide.",
            "All that bluster rustles louder than dry reeds, yet cuts far less deeply.",
            "Come prove your edge against stillness, if your courage stretches half as far as your shadow.",
        },
        Target = {
            "Footwork like that betrays your intent early, {emoteTarget}; strike whenever you tire of circling.",
            "Bold talk fades quickly beneath silver light, {emoteTarget} — show me whether your arm keeps pace.",
            "Try the first swing if you dare, {emoteTarget}, though the breeze moves with better grace.",
        },
    },
    POKE = {
        Solo = {
            "One small pebble ripples the whole pond; curiosity rarely stays idle for long.",
            "Just testing whether the quiet around here is truly awake.",
            "Now and then a drifting firefly nudges a sleeper's nose without warning.",
        },
        Target = {
            "Still among the waking, {emoteTarget}, or have your thoughts wandered past the horizon?",
            "A feather-light tap to recall you from your reverie, {emoteTarget} — the road still waits.",
            "Surely a poised traveler like you does not startle at a gentle nudge, {emoteTarget}.",
        },
    },
    SORRY = {
        Solo = {
            "Missteps in the moss leave marks I gladly mend; pardon my lapse.",
            "Pride should never outlive an honest apology — the fault rests with me.",
            "Watchful eyes still misjudge a shadow now and then; I regret the stumble.",
        },
        Target = {
            "Accept my sincere amends, {emoteTarget}; I would never cloud your path by intent.",
            "That error sits heavy on my conscience, {emoteTarget} — let me set the balance right.",
            "Unsteady hands ill suit calm waters, {emoteTarget}; forgive my clumsy turn.",
        },
    },
    PRAY = {
        Solo = {
            "Hushed heavens above, grant clear sight in dark woods and mercy to the fallen.",
            "Under the pale silver arch of night, I bow my spirit and listen.",
            "Hold steady, ancient balance, when storm-clouds gather over fragile lands.",
        },
        Target = {
            "I whisper a quiet blessing over your footsteps, {emoteTarget}, that no shadow ensnare you.",
            "Gentle light watch over your waking and your slumber alike, {emoteTarget}.",
            "My silent prayer carries your name upward with the starlight, {emoteTarget}.",
        },
    },
    SMILE = {
        Solo = {
            "Contentment curves softly at the corners, brighter than lantern-glow on wet leaves.",
            "Tranquility wears no grand crown — merely an unhurried smile beneath clear skies.",
            "Small wonders keep the spirit luminous if one only slows down to notice.",
        },
        Target = {
            "Seeing you fare so well, {emoteTarget}, brings an effortless warmth to my face.",
            "Keep that quiet smile as a keepsake, {emoteTarget}; I spend them sparingly.",
            "With you along the trail, {emoteTarget}, an ordinary crossing turns luminous.",
        },
    },
    PONDER = {
        Solo = {
            "Hasty answers shatter like thin ice; give a riddle room to breathe.",
            "Study tangled roots long enough and the true path reveals itself.",
            "Silence often whispers what a hundred noisy arguments overlook.",
        },
        Target = {
            "You give me much to weigh beneath the stars, {emoteTarget} — allow me a quiet span to turn it over.",
            "Trace how the threads connect, {emoteTarget}; deeper design lingers here than first appeared.",
            "That riddle of yours clings like cedar smoke, {emoteTarget}, and I mean to follow its source.",
        },
    },
    TOAST = {
        Solo = {
            "To silver nights, faithful blades, and roads that lead home before frost!",
            "Drink deep to the quiet courage that keeps the wilds from swallowing the dawn.",
            "Lift your cup to bright memories and the unwalked leagues still shining ahead.",
        },
        Target = {
            "To your health and clear horizons, {emoteTarget} — may your cup never run dry of starlight!",
            "Share a draught with me, {emoteTarget}, to steadfast friendship and evenings worth remembering.",
            "Here is to every peril we outlasted together, {emoteTarget}, and every calm dawn yet to come!",
        },
    },
    POINT = {
        Solo = {
            "Cast your gaze past that silver ridge — nothing moves there without meaning.",
            "There lies the shift in the brush; watch closely before it slips away.",
            "Look where moonlight breaks through the canopy, right along that line.",
        },
        Target = {
            "Direct your eyes just beyond my hand, {emoteTarget} — you will not want to miss this.",
            "Notice that glimmer yonder, {emoteTarget}? Stillness rewards the sharpest observer.",
            "Every gaze in this clearing ought to turn toward you, {emoteTarget} — behold true poise.",
        },
    },
    TRAIN = {
        Solo = {
            "Iron thunder and billowing steam — odd how noisy contraptions still catch one's fancy.",
            "Chug along like a runaway ironclad tram, scattering startled sparrows down the lane!",
            "Even a serene spirit occasionally indulges in clattering rhythm and joyful nonsense.",
        },
        Target = {
            "Clear the footpath, {emoteTarget} — a most dignified steam-engine is gliding straight through!",
            "Fall into line behind me, {emoteTarget}; tonight we trade silent footsteps for roaring steam!",
            "Never claim I lack whimsy, {emoteTarget}, when I can mimic an entire iron caravan!",
        },
    },
    NO = {
        Solo = {
            "That path leads into briars I have no wish to tread.",
            "Quiet refusal holds firmer than a shouted oath — my answer stays no.",
            "Not beneath this moon, nor the next; seek another course.",
        },
        Target = {
            "Spare your breath, {emoteTarget}; neither haste nor charm will bend my resolve.",
            "I must decline with quiet certainty, {emoteTarget} — that road is not for me.",
            "Shake your head all you please, {emoteTarget}, yet my boundary stands unmoved.",
        },
    },
    SURPRISE = {
        Solo = {
            "Well now — watchful stillness itself can be startled by a sudden flash of wings!",
            "By the silver stars, I did not foresee that turn along the trail!",
            "Astonishment strikes cleanly when you least expect the canopy to part.",
        },
        Target = {
            "You slipped right past my awareness, {emoteTarget} — no small feat in quiet woods!",
            "My breath caught for an instant there, {emoteTarget}; few travelers manage to startle me.",
            "What an unexpected turn from you, {emoteTarget} — my calm poise nearly faltered!",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: GNOME (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.GNOME = {
    FLIRT = {
        Solo = {
            "My compass needle keeps spinning toward the most intriguing company in the room, and I suspect magnetism is only half the explanation.",
            "Someone here radiates enough warmth to boil an alchemical condenser at twenty paces—purely a scientific observation, of course.",
            "I brought a fresh schematic for winning hearts, though a charming smile still outperforms three brass springs and a polished lens.",
        },
        Target = {
            "Careful, {emoteTarget}—staying this close to you is throwing off every delicate gauge in my satchel, and I have no intention of stepping back.",
            "If brilliance were measured in sparks, {emoteTarget}, you would have melted every copper coil from here to the nearest harbor.",
            "Tell me honestly, {emoteTarget}: was that dazzling look crafted by a master jeweler, or are you simply defying natural law on a whim?",
        },
    },
    DANCE = {
        Solo = {
            "Watch the cadence—four crisp turns, a counterweight pivot, and just enough flourish to make a clockwork metronome jealous!",
            "Rhythm is merely applied geometry in motion, and right now my nimble steps are proving a particularly spirited theorem.",
            "Who needs a wind-up music box when a lively melody sets every joint spinning on well-oiled bearings?",
        },
        Target = {
            "Step right in, {emoteTarget}—our footwork is about to demonstrate harmonic resonance to anyone fortunate enough to watch!",
            "Keep pace with me, {emoteTarget}, and we shall turn this patch of ground into a masterpiece of synchronized motion.",
            "You bring the daring flair, {emoteTarget}, and I will supply the improbable spins—let the onlookers try to diagram this!",
        },
    },
    SLEEP = {
        Solo = {
            "My thoughts are drifting like unanchored balloons; time to bank the furnace and let the gears cool until morning.",
            "Even the finest chronometer needs its mainspring unwound now and then, so I am officially pausing all experiments for a nap.",
            "Just resting my eyes to review a few blueprints behind the eyelids... if I start snoring, consider it steady steam venting.",
        },
        Target = {
            "Do wake me if anything explodes or glows an unusual shade of violet, {emoteTarget}—otherwise I am off to dream in schematics.",
            "I am entrusting the ledger and the watch to you, {emoteTarget}, while I conduct urgent research into the restorative properties of a pillow.",
            "Should I mutter gear ratios in my slumber, {emoteTarget}, kindly jot them down—my best breakthroughs tend to arrive right around midnight.",
        },
    },
    JOKE = {
        Solo = {
            "Why did the tinker refuse to argue with a broken pendulum? Because every time they reached a point, it swung right back to the start!",
            "Two apprentices tried to weigh a whisper on a brass scale—turns out it tipped the pan only after somebody added a dramatic pause.",
            "An alchemist swore their latest tonic cured overthinking, which worked splendidly until everyone spent three hours debating how it worked.",
        },
        Target = {
            "Test your composure on this one, {emoteTarget}: what has twelve cogs, three whistles, and still arrives late? A committee designing a sundial!",
            "Brace your ribs, {emoteTarget}—I ran the calculations on this punchline twice, and the projected mirth levels are positively hazardous.",
            "Here is a riddle crafted just for you, {emoteTarget}: how many scholars does it take to mend a lantern? One to light it, and four to chart the wick!",
        },
    },
    WAVE = {
        Solo = {
            "Over here! Look for the frantic semaphore and the unmistakable gleam of somebody eager to swap fresh discoveries.",
            "Hail to all passersby—consider this brisk sweep of the hand an open invitation to trade stories, sketches, or wild theories.",
            "A proper greeting sets the tone for any promising encounter, so allow me to flag down the neighborhood in style!",
        },
        Target = {
            "There you are, {emoteTarget}! I spotted you through the crowd faster than a polished spyglass could focus.",
            "Good day, {emoteTarget}—come closer and tell me what marvels, mishaps, or curious trinkets you have stumbled across lately!",
            "Ho, {emoteTarget}! Wave back if you are ready for lively company and at least three unsolicited hypotheses before sundown.",
        },
    },
    BYE = {
        Solo = {
            "Off to chase a fresh lead before the ink dries—keep your springs taut and your curiosity well-fed until we cross paths again!",
            "The road beckons, the satchels are latched, and a dozen unfinished experiments await my return—farewell for now!",
            "Parting is only a temporary gap in the timeline; mind the sparks, keep the gears turning, and we shall compare notes soon.",
        },
        Target = {
            "Safe travels, {emoteTarget}—may your compass stay true, your lanterns burn steady, and your pockets jingle with curious finds!",
            "Until our next collision of brilliant minds, {emoteTarget}, do try not to dismantle anything irreplaceable without me watching.",
            "Farewell, {emoteTarget}! Save the best tales from your journey so I can sketch every improbable detail when we meet again.",
        },
    },
    CHEER = {
        Solo = {
            "That deserves a full brass fanfare and a freshly inked banner—rarely does a triumph land with such magnificent precision!",
            "Three cheers and a celebratory puff of colored smoke—when a bold plan pays off like that, the whole sky ought to hear about it!",
            "Raise the lanterns and ring every bell in earshot! That was a textbook triumph executed with unmistakable flair!",
        },
        Target = {
            "Bravo, {emoteTarget}! If excellence could be bottled and labeled, your name would be stamped right across the wax seal!",
            "Huzzah for {emoteTarget}—that feat just shattered every cautious estimate on my parchment and looked effortless doing it!",
            "Take a well-earned moment in the limelight, {emoteTarget}, because that was the finest display of grit and ingenuity I have seen all week!",
        },
    },
    LAUGH = {
        Solo = {
            "Oh, my sides—no amount of careful bracing could have prepared me for a twist quite that gloriously absurd!",
            "Forgive the wheezing chuckle, I just pictured the whole commotion sketched in diagram form and it somehow got even funnier!",
            "That burst of pure nonsense rattled every dignified thought straight out of my head—what a wonderfully ridiculous turn!",
        },
        Target = {
            "Stop that at once, {emoteTarget}, or I will drop my calipers from laughing too hard to hold anything steady!",
            "You have a gift for comedic timing, {emoteTarget}—even a rusted weathervane would spin itself dizzy chuckling at that!",
            "Well played, {emoteTarget}! I tried to maintain a scholarly composure, truly I did, and it collapsed in under two heartbeats!",
        },
    },
    THANK = {
        Solo = {
            "Much obliged! Generosity like that keeps the whole mechanism of goodwill humming smoothly without a single squeak.",
            "My sincerest gratitude—I am marking this kindness in ink that will not fade, ready to repay it with interest.",
            "Hours of trial, error, and singed sleeves just vanished thanks to you—my deepest appreciation is officially entered into the ledger!",
        },
        Target = {
            "I owe you a proper favor, {emoteTarget}, and rest assured my calculations on gratitude always round generously upward.",
            "That timely aid from you, {emoteTarget}, was worth more than a crate of flawless lenses and a barrel of refined lamp oil combined!",
            "Thank you kindly, {emoteTarget}—partners with your sharp instincts and warm heart are rarer than a quiet workshop on festival day.",
        },
    },
    BOW = {
        Solo = {
            "A crisp flourish of courtesy costs nothing, balances the posture, and leaves a far sharper impression than mumbling into one's collar.",
            "Allow me to offer a textbook inclination—measured to the exact angle of respect, with zero risk of spilling my pockets.",
            "At your service, with full ceremony and only the slightest rattle of spare screws from my coat lining.",
        },
        Target = {
            "Few souls earn a proper salute like this, {emoteTarget}—your presence clearly merits my finest formal incline.",
            "With genuine admiration, {emoteTarget}, I dip my head to craft, character, and unmistakable distinction.",
            "Consider this bow calibrated specifically for you, {emoteTarget}: deep enough for honor, swift enough to stay nimble.",
        },
    },
    HUG = {
        Solo = {
            "Nothing recalibrates a weary spirit faster than a hearty embrace—though do mind the brass buckles and spare goggles!",
            "Come collect a warm squeeze whenever the road grows chilly; good fellowship is the sturdiest hearth fire in Azeroth.",
            "Wrapping someone up in cheerful camaraderie works wonders for morale—my informal field study confirms it every single time.",
        },
        Target = {
            "Hold still a second, {emoteTarget}—I promise the tools in my vest are safely strapped down before this enthusiastic embrace lands!",
            "There now, {emoteTarget}, take a solid hug for the road; even the toughest travelers deserve a moment of uncomplicated warmth.",
            "Squeezing the gloom right out of your shoulders, {emoteTarget}—purely as a friendly remedy backed by overwhelming anecdotal evidence!",
        },
    },
    KISS = {
        Solo = {
            "A swift little token of affection cast to the breeze—far more charming than a wax seal, and twice as memorable.",
            "Some sparks belong in a forge, while others are far better spent on a playful peck and a knowing grin.",
            "An unmeasured burst of fondness, delivered swiftly without a single chart, formula, or second thought!",
        },
        Target = {
            "Keep that startled look, {emoteTarget}—a sudden kiss is my favorite way to prove that not every delightful reaction needs a laboratory.",
            "There is a bright little kiss for you, {emoteTarget}, guaranteed to outperform any tonic for lifting the spirits.",
            "Now you are thoroughly marked with affection, {emoteTarget}—no prism catches light quite as warmly as your smile just now.",
        },
    },
    CRY = {
        Solo = {
            "Drat these sudden salt-water leaks—someone hand me a handkerchief before I fog up every lens in my pack.",
            "Best-laid plans snap a spring now and then, and right now a proper bout of weeping feels entirely warranted.",
            "Pay no mind to the sniffles; my heart simply overflowed its containment gauge and needs a moment to settle back down.",
        },
        Target = {
            "Do not look so startled, {emoteTarget}—even curious minds have tender hinges, and today mine just gave way a little.",
            "Lend me a steady shoulder for a breath, {emoteTarget}; my bravest theories are no match for a sting like this.",
            "If I dampen your sleeve, {emoteTarget}, blame a sudden storm of sorrow—I promise to dry my eyes and rally shortly.",
        },
    },
    FLEX = {
        Solo = {
            "Hauling crates of copper wire, brass fittings, and stubborn iron casings builds far more leverage than folks ever expect!",
            "Pure mechanical advantage right here—every sinew tuned like braided cable and ready to hoist twice its own weight!",
            "Observe the tensile strength on display! Books and blueprints are grand, yet hauling anvils keeps the arms remarkably brisk.",
        },
        Target = {
            "Go ahead and test your grip against mine, {emoteTarget}—you may find a surprising amount of torque behind this scholarly grin!",
            "Impressed, {emoteTarget}? Never underestimate what years of cranking heavy winches and tightening stubborn bolts can sculpt!",
            "Take a good look, {emoteTarget}: brains sketch the blueprint, and this sturdy frame hauls the timber to build it!",
        },
    },
    TAUNT = {
        Solo = {
            "Come on, then—step forward and show me whether your daring matches your noise, or if you are all steam and no boiler!",
            "I have dismantled trickier obstacles before breakfast with a bent hairpin; surely you can offer a livelier challenge than that!",
            "Put your best foot forward, challenger! My notebook is open, and I am eager to document your imminent miscalculation.",
        },
        Target = {
            "Is that truly your fiercest stance, {emoteTarget}? I have seen rusty spring-traps pose a sharper threat than that!",
            "Try catching me off-balance, {emoteTarget}—every telegraph you make might as well be printed in bold ink on a signpost!",
            "Come test your luck, {emoteTarget}! I already spotted three flaws in your footing, and I would be delighted to point them out up close.",
        },
    },
    POKE = {
        Solo = {
            "A gentle tap is the oldest diagnostic tool in the trade—if it squeaks, rattles, or jumps, you immediately learn something useful.",
            "Testing the structural integrity around here with a quick prod; curiosity rarely waits for formal permission.",
            "One brisk nudge settles the matter—either you are woolgathering, or you are primed to spring into action!",
        },
        Target = {
            "One light jab to the ribs tells me whether you are wide awake or lost in daydreams, {emoteTarget}.",
            "Tap, tap, {emoteTarget}! Are the gears turning smoothly in there, or do we need a cup of hot brew to restart the engine?",
            "Pardon the mischievous prod, {emoteTarget}—I simply wanted to verify you are truly here and not a remarkably lifelike illusion!",
        },
    },
    SORRY = {
        Solo = {
            "My apologies—that misfire sits squarely on my ledger, and I am already sketching out how to mend it properly.",
            "Ouch, that went sideways faster than a loose flywheel! I take full responsibility and promise cleaner work next try.",
            "No excuses from me: I misjudged the margin, tripped the wrong latch, and owe everyone a sincere pardon.",
        },
        Target = {
            "An unvarnished apology is due, {emoteTarget}—my enthusiasm outran my caution, and you deserved far steadier care.",
            "Spare a shred of mercy for that clumsy blunder, {emoteTarget}; let me make it right before the dust even settles.",
            "That error was entirely mine, {emoteTarget}, and I am crossing out that reckless shortcut from my handbook for good.",
        },
    },
    PRAY = {
        Solo = {
            "Quietly asking the powers above for steady hands, clear eyes, and mercy when ingenuity alone reaches its edge.",
            "Sharper minds than mine still meet mysteries too vast for calipers; a humble word of reverence keeps the soul aligned.",
            "May providence watch over the winding road ahead, steady our courage, and shelter every traveler walking through shadow.",
        },
        Target = {
            "I am sending up a heartfelt blessing for you, {emoteTarget}—may fortune walk beside you and every dark crossing turn safe.",
            "Hold fast to hope, {emoteTarget}; I am asking higher wisdom to guard your steps and bring you home unscathed.",
            "A quiet petition on your behalf, {emoteTarget}, that clarity guides your choices and grace cushions every rough landing.",
        },
    },
    SMILE = {
        Solo = {
            "You can always tell when a fresh notion clicks into place—the grin arrives three seconds before the explanation does.",
            "Nothing brightens a dreary stretch of road quite like genuine cheer and the spark of an idea waiting to hatch.",
            "Soaking in a pleasant moment like this beats any blueprint; sometimes the finest discovery is simply good company.",
        },
        Target = {
            "Seeing you in good spirits, {emoteTarget}, lifts the mood faster than sunlight pouring through a freshly polished skylight.",
            "Have a warm grin on the house, {emoteTarget}—your presence alone makes this whole corner of the world feel livelier.",
            "Hard not to beam when {emoteTarget} is nearby; trouble always seems far less daunting with you in view.",
        },
    },
    PONDER = {
        Solo = {
            "Wait a heartbeat—if we invert the counterweight and trim the brass linkage by a hair, the entire puzzle unlocks at once...",
            "Something about this riddle refuses to sit neatly in its slot, which usually means the real answer is twice as clever.",
            "Give me a quiet moment to turn this problem upside down; half of all breakthroughs hide on the underside of the obvious.",
        },
        Target = {
            "Curious... watching how you approach things, {emoteTarget}, just sparked a brand-new angle I had completely overlooked.",
            "Help me weigh a thought, {emoteTarget}: does this situation call for careful diplomacy, or an outrageously bold improvisation?",
            "Color me thoroughly intrigued, {emoteTarget}—every time I think I have your next move predicted, you rewrite the whole diagram.",
        },
    },
    TOAST = {
        Solo = {
            "Raise your mugs to bright ideas, sturdy satchels, and experiments that only scorch the ceiling on special occasions!",
            "Here is to bold journeys, faithful companions, and enough good fortune to keep our cups brimming and our wits sharp!",
            "Clink the tankards high—may our triumphs be loud, our mishaps educational, and our evenings warm with laughter!",
        },
        Target = {
            "A brimming glass to you, {emoteTarget}! May your daring stay unmatched and your victories outnumber your close calls ten to one!",
            "Drink up, {emoteTarget}—to crisp schemes, loyal hearts, and the sheer delight of crossing paths in this wild world!",
            "My tankard rises in your honor, {emoteTarget}; few souls bring such spark and steadiness to every venture we share!",
        },
    },
    POINT = {
        Solo = {
            "Right over there—spot that odd glint? My instincts are tingling, and they rarely sound the alarm over nothing!",
            "Eyes on that spot yonder! Either I just found an overlooked marvel, or something is about to get remarkably interesting.",
            "Direct your gaze along this bearing—a detail like that deserves a closer inspection before it slips away.",
        },
        Target = {
            "Look sharp, everyone—{emoteTarget} right there is the exact spark of brilliance this gathering has been waiting for!",
            "There stands {emoteTarget}, proving beyond a shadow of a doubt who holds the sharpest eye in the whole company!",
            "Mark my gesture well: keep your attention on {emoteTarget}, because something memorable is always about to unfold around them!",
        },
    },
    TRAIN = {
        Solo = {
            "Chugga-chugga, full steam ahead—clear the rails, stoke the boiler, and mind the whistle at every crossing!",
            "Listen to that piston cadence! Steady pressure, brass bell clanging, and unstoppable momentum rolling straight down the track!",
            "Whoo-whoo! All aboard the express line to grand adventure—no brakes, plenty of sparks, and punctual to the half-second!",
        },
        Target = {
            "Hop onto the rear carriage, {emoteTarget}—this steam-powered parade is picking up speed and leaving dullness in the cinders!",
            "Sound the whistle beside me, {emoteTarget}! Together we have enough boiler pressure to haul the entire tavern down the road!",
            "Step aside or climb aboard, {emoteTarget}—the great brass locomotive of enthusiasm waits for no reluctant feet!",
        },
    },
    NO = {
        Solo = {
            "Not a chance—I ran the odds in my head twice, and both tallies ended in singed sleeves and wasted brass.",
            "Count me out of that scheme; curiosity is a virtue, yet knowing when to shut the lid is pure wisdom.",
            "I must firmly decline—every gauge in my judgment just snapped straight into the red warning band.",
        },
        Target = {
            "Not so fast, {emoteTarget}! I admire the audacity, truly, yet that plan has disaster scribbled across every margin.",
            "Put that idea right back on the shelf, {emoteTarget}—I have seen how that chain reaction ends, and I prefer my collar uncharred.",
            "No indeed, {emoteTarget}; you will have to bring far sturdier evidence before I sign my name under that wager.",
        },
    },
    SURPRISE = {
        Solo = {
            "By every spinning cog—I did not see that coming in a thousand calculations, and my jaw just dropped clean off its hinge!",
            "Well, blow my gaskets! That twist arrived out of clear blue sky and tossed my whole prediction chart out the window!",
            "Good heavens, I nearly leaped straight to the rafters—how on Azeroth did that happen without a single warning click?!",
        },
        Target = {
            "You nearly sent my quill flying across the room, {emoteTarget}—give a fellow thinker a chime before springing a stunner like that!",
            "Wait just a tick, {emoteTarget}! How did you pull off a surprise that clean while I was looking right at you?!",
            "My lenses practically fogged over in astonishment, {emoteTarget}—you just upended my best guess in a single dazzling stroke!",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: SKYBORNE (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.SKYBORNE = {
    FLIRT = {
        Solo = {
            "Charm of this caliber rarely lingers without an admiring audience for long.",
            "If the evening feels unusually luminous, credit my impeccable taste in company—starting with myself.",
            "Someone in this hall surely appreciates fine poise, sharp wit, and a scandalously well-tailored cloak.",
        },
        Target = {
            "Careful, {emoteTarget}—linger in my gaze much longer and the gossips will insist we elope by moonrise.",
            "Between your roguish bearing and my refined sensibility, {emoteTarget}, we could ruin half the court's reputations.",
            "Should you require a companion worthy of your finest attire, {emoteTarget}, my evenings remain selectively open.",
        },
    },
    DANCE = {
        Solo = {
            "Even rough floorboards yield gracefully when one recalls the cadence of a proper pavilion waltz.",
            "Crisp turns and measured steps—there is never an excuse for shuffling like an unpolished draft horse.",
            "Music is entirely optional when one carries rhythm as effortlessly as fine linen.",
        },
        Target = {
            "Take my hand, {emoteTarget}, and mind the turn—I refuse to let either of us appear clumsy before onlookers.",
            "Spare me the tavern stomping, {emoteTarget}; let us show this crowd how true poise commands a room.",
            "Keep pace with my lead, {emoteTarget}, and we might salvage some dignity for this dismal band of minstrels.",
        },
    },
    SLEEP = {
        Solo = {
            "Uncivilized hours call for a brief retreat into velvet silence, however tragic the local bedding.",
            "Wake me only if the estate catches fire or someone uncorks a genuinely respectable vintage.",
            "Poise, wit, and sharp judgment all demand repose—none of which this dusty floor properly respects.",
        },
        Target = {
            "Watch over the perimeter while I rest, {emoteTarget}, and keep the rabble from clanking near my pillow.",
            "If anyone inquires after me, {emoteTarget}, tell them I am indisposed in the pursuit of restorative stillness.",
            "I entrust my brief slumber to your discretion, {emoteTarget}; wake me gently, never with a bellow.",
        },
    },
    JOKE = {
        Solo = {
            "Proper jesting cuts like chilled silverware rather than landing like a sack of turnips at a country fair.",
            "If that witticism sailed past the room, I shall assume the local air is simply too thin for nuance.",
            "Dry humor is wasted on dull company, yet I still insist on raising the parlor standard.",
        },
        Target = {
            "Come now, {emoteTarget}, even you must admit that quip had sharper polish than half the court jesters.",
            "I tailored that little barb to your sensibilities, {emoteTarget}; a faint smirk is quite enough applause.",
            "Do not stare so solemnly, {emoteTarget}—wit loses half its sparkle when one must explain the punchline.",
        },
    },
    WAVE = {
        Solo = {
            "One composed gesture greets the entire room without stooping to boisterous shouting.",
            "Everyone may consider themselves acknowledged; I prefer my entrances measured and unhurried.",
            "From across the courtyard, a crisp flick of the wrist says everything propriety requires.",
        },
        Target = {
            "Over here, {emoteTarget}—and do try to stroll with a touch of grace while approaching.",
            "What a relief to spot a civilized face at last, {emoteTarget}; this road has been dreadfully provincial.",
            "Greetings, {emoteTarget}, though I trust you brought livelier conversation than the last traveler I met.",
        },
    },
    BYE = {
        Solo = {
            "Every splendid appearance deserves an equally decisive departure before the company grows tiresome.",
            "I take my leave while the evening still holds a shred of decorum.",
            "Farewell, then—do try to maintain some semblance of standards in my absence.",
        },
        Target = {
            "Until our paths cross in finer surroundings, {emoteTarget}, keep your cloak neat and your wit sharper.",
            "Parting is never tragedy when both parties know how to exit cleanly, {emoteTarget}.",
            "Safe roads and tolerable vintages to you, {emoteTarget}; I shall expect a fuller report next we dine.",
        },
    },
    CHEER = {
        Solo = {
            "Splendidly executed—at last, a spectacle worthy of polite applause and a raised glass.",
            "Bravo! One rarely witnesses such crisp triumph outside a grand tournament.",
            "Now that is the standard of excellence I have been quietly insisting upon all day.",
        },
        Target = {
            "Well played indeed, {emoteTarget}—you almost made that triumph look effortless.",
            "Accept my rarest compliment, {emoteTarget}: I could scarcely have staged a finer finish myself.",
            "Genuine acclaim belongs to {emoteTarget}, who clearly understands the value of impeccable timing.",
        },
    },
    LAUGH = {
        Solo = {
            "Forgive the rare outburst, though absurdity of that magnitude simply refuses to be ignored.",
            "Usually a dry chuckle suffices, yet that spectacle earned a full, unguarded laugh.",
            "Delightfully ridiculous—I have not been this entertained since a tax collector tripped into a fountain.",
        },
        Target = {
            "You have a dreadful gift for wrecking my composure, {emoteTarget}, and I almost resent how amusing it is.",
            "Stop before I lose my poise altogether, {emoteTarget}; laughter like this ruins a carefully cultivated aloofness.",
            "That was genuinely clever, {emoteTarget}—rare enough around here to merit an actual laugh.",
        },
    },
    THANK = {
        Solo = {
            "Timely courtesy never goes unnoticed, even in the roughest stretch of the wilds.",
            "My gratitude—swift, sincere, and wholly earned by thoughtful conduct.",
            "Good manners and dependable hands remain the finest currency in Azeroth; I appreciate both.",
        },
        Target = {
            "Sincere thanks to you, {emoteTarget}; dependable grace is far rarer than minted gold.",
            "Your kindness is duly noted, {emoteTarget}, and I shall repay it with equal polish when the hour calls.",
            "Most gracious of you, {emoteTarget}—there may be hope for civil society on these roads after all.",
        },
    },
    BOW = {
        Solo = {
            "True breeding bends with dignity, never with servility.",
            "Measured courtesy honors both the occasion and oneself.",
            "Etiquette is not vanity; it is the quiet armor of civilized folk.",
        },
        Target = {
            "My compliments and respect to you, {emoteTarget}—few here truly earn a formal bow.",
            "Credit where merit stands, {emoteTarget}; accept a proper salute from one discerning soul to another.",
            "With full courtesy, {emoteTarget}, I acknowledge both your poise and your proven worth.",
        },
    },
    HUG = {
        Solo = {
            "I am scarcely given to sentimental clutching, yet even high society permits a moment of warmth.",
            "Never mistake brief affection for sloppy manners—this coat still requires immaculate pressing.",
            "Rare fondness is best offered sparingly, and strictly on my own terms.",
        },
        Target = {
            "Mind the collar, {emoteTarget}, though I suppose you have earned a brief, civilized embrace.",
            "Treat this as a strictly limited exception to my personal boundaries, {emoteTarget}.",
            "There—one composed embrace for {emoteTarget}, and not a whisper of it to the parlor gossips.",
        },
    },
    KISS = {
        Solo = {
            "Affection grows far more intoxicating when offered with restraint and a hint of mischief.",
            "Silk, poise, and a stolen breath—romance should never resemble a tavern brawl.",
            "Graceful devotion leaves a deeper mark than clumsy theatrics ever could.",
        },
        Target = {
            "Accept a fleeting token, {emoteTarget}—and try not to look quite so flustered.",
            "Savor the gesture, {emoteTarget}; my favor is neither casually given nor lightly forgotten.",
            "Just a brush of courtly scandal, {emoteTarget}, to keep the evening from turning entirely dull.",
        },
    },
    CRY = {
        Solo = {
            "Pay no mind to the sheen of grief—even polished marble weeps when the rain turns bitter enough.",
            "Sorrow is dreadfully untidy, yet some losses refuse to be dismissed with stiff composure.",
            "Grant me a quiet moment to collect myself; restraint is an art, not a stone mask.",
        },
        Target = {
            "Turn your gaze politely aside for a breath, {emoteTarget}; I prefer to mend my poise in private.",
            "Even my finest restraint frays now and again, {emoteTarget}, so spare me any clumsy pity.",
            "If you happen to carry a clean handkerchief, {emoteTarget}, I promise never to forget the kindness.",
        },
    },
    FLEX = {
        Solo = {
            "Refinement and strength were never rivals; both simply require discipline and superior posture.",
            "Beneath crisp tailoring lies far more steel than soft-handed courtiers ever expect.",
            "Observe the form—poise carries twice the power of brute flailing.",
        },
        Target = {
            "No need to look stunned, {emoteTarget}; elegance has never excused weakness in my book.",
            "Compare my stance to the local ruffians, {emoteTarget}, and tell me discipline does not tell.",
            "Take careful note, {emoteTarget}: fine cuffs conceal a grip that settles arguments swiftly.",
        },
    },
    TAUNT = {
        Solo = {
            "Step forward if you dare, though I do hope your footwork outshines your deplorable manners.",
            "Is that snarling meant to frighten me, or merely announce your utter lack of breeding?",
            "Come closer and let us discover whether your swagger survives a single clean riposte.",
        },
        Target = {
            "All that bluster, {emoteTarget}, and still the posture of an unlatched barn door—do try harder.",
            "Whenever you finish rehearsing that menacing glare, {emoteTarget}, I shall be here waiting.",
            "You telegraph every move like a nervous novice, {emoteTarget}; shall I hire you a dance instructor?",
        },
    },
    POKE = {
        Solo = {
            "One crisp tap settles what ten minutes of polite throat-clearing cannot.",
            "Testing the waters with minimal effort remains an underrated social skill.",
            "Sometimes the world requires a pointed nudge to remember it is still awake.",
        },
        Target = {
            "Pardon the intrusion, {emoteTarget}, though I felt compelled to check whether anyone remained home behind those eyes.",
            "Stir yourself, {emoteTarget}—your woolgathering is starting to clash with the scenery.",
            "Just a gentle prod, {emoteTarget}, lest you calcify into a rather unremarkable garden statue.",
        },
    },
    SORRY = {
        Solo = {
            "An error in form demands a clean apology, not a parade of flimsy excuses.",
            "My mistake—rare enough to startle even me, yet freely owned all the same.",
            "Even exacting standards slip on occasion; consider the lapse sincerely regretted.",
        },
        Target = {
            "Please accept my unvarnished apology, {emoteTarget}; I expect better of myself than that.",
            "That misstep was beneath my usual care, {emoteTarget}—allow me to make it right.",
            "Forgive the lapse, {emoteTarget}; pride should never outrank basic decency.",
        },
    },
    PRAY = {
        Solo = {
            "Quiet reverence requires neither shouting nor spectacle—only a clear conscience and a lowered gaze.",
            "May providence steady our stride, sharpen our judgment, and spare us from foolish company.",
            "In stillness, even the grandest pride yields to grace far older than crowns.",
        },
        Target = {
            "I commend your path to gentler winds and kinder fortune, {emoteTarget}.",
            "Let whatever higher grace watches over Azeroth keep sharp steel and dull fools far from you, {emoteTarget}.",
            "Take a quiet blessing for your road, {emoteTarget}, spoken without pomp yet meant in full.",
        },
    },
    SMILE = {
        Solo = {
            "Restrained amusement unsettles rivals far more effectively than a drawn blade.",
            "Contentment wears best when understated, like fine silk glimpsed beneath a travel cloak.",
            "Small pleasures deserve a genuine smile, provided one keeps it effortlessly composed.",
        },
        Target = {
            "There—you have coaxed an authentic smile from me, {emoteTarget}; do not let it go to your head.",
            "Your company improves the afternoon considerably, {emoteTarget}, far more than I expected.",
            "Count this warm regard as a mark of rare approval, {emoteTarget}.",
        },
    },
    PONDER = {
        Solo = {
            "Haste is the refuge of people who never learned to think three moves ahead.",
            "Every detail fits somewhere, provided one refuses to settle for the first lazy explanation.",
            "Give me a quiet breath to weigh the angles; elegant solutions rarely shout for attention.",
        },
        Target = {
            "Something in your reasoning intrigues me, {emoteTarget}, though it still begs a sharper edge.",
            "Indulge my silence a moment, {emoteTarget}—I am deciding whether your plan is brilliant or magnificently reckless.",
            "Tell me honestly, {emoteTarget}, did you consider the consequences, or merely fall in love with the drama?",
        },
    },
    TOAST = {
        Solo = {
            "To crisp mornings, honorable victories, and cellars that never run dry of respectable vintages.",
            "Raise your goblets to discernment—may our company stay sharp and our troubles remain beneath notice.",
            "Here is to living well, striking clean, and never settling for watered-down ale.",
        },
        Target = {
            "Here is a glass raised squarely to you, {emoteTarget}—may fortune match your nerve and refine your luck.",
            "Drink up, {emoteTarget}, to shared triumphs and the enviable stories we shall tell afterward.",
            "To your continued good health and immaculate timing, {emoteTarget}; cheers.",
        },
    },
    POINT = {
        Solo = {
            "Direct your gaze just there, lest a perfectly obvious opportunity slip past unnoticed.",
            "A single poised gesture suffices when half the room insists on staring at the ceiling.",
            "Over yonder—and do try to look observant before the moment evaporates.",
        },
        Target = {
            "Right there, {emoteTarget}; I trust your eyesight is sharper than your recent sense of direction.",
            "If we are seeking the unmistakable heart of the trouble, {emoteTarget}, I need look no further than you.",
            "Cast your eye where I indicate, {emoteTarget}, and tell me you see what I see.",
        },
    },
    TRAIN = {
        Solo = {
            "Form a proper procession and mind your heels—even high spirits look far better with precision.",
            "All aboard this absurdly charming little parade, provided nobody shoves like a dockside brawler.",
            "Chugging along with questionable dignity, yet somehow I still manage to make the spectacle look deliberate.",
        },
        Target = {
            "Fall into step behind me, {emoteTarget}, and try to keep this whimsical caravan vaguely dignified.",
            "No pushing in the line, {emoteTarget}; even a playful parade respects order and impeccable spacing.",
            "Lead the steam and clamor if you must, {emoteTarget}—I shall bring up the rear with aristocratic flair.",
        },
    },
    NO = {
        Solo = {
            "Absolutely not—some proposals do not even merit the courtesy of a polite hesitation.",
            "I decline with complete serenity and zero intention of revisiting the matter.",
            "No, thank you; I have spent far too long cultivating taste to abandon it today.",
        },
        Target = {
            "Not a chance, {emoteTarget}, though I do admire the sheer audacity it took to ask.",
            "Save your finest persuasion for someone softer, {emoteTarget}; my answer remains a crisp no.",
            "I must firmly refuse, {emoteTarget}—standards exist precisely to prevent lapses like that.",
        },
    },
    SURPRISE = {
        Solo = {
            "Good heavens—that actually managed to catch me off guard, which takes considerable doing.",
            "Astonishing! One goes weeks without a genuine twist, and suddenly the day grows interesting.",
            "My composure survived, barely, though I freely confess I did not foresee that turn.",
        },
        Target = {
            "You genuinely startled me, {emoteTarget}, and I do not hand out that confession lightly.",
            "Color me impressed—and briefly rattled—{emoteTarget}; you have a flair for unannounced theater.",
            "Where on Azeroth did you conjure that stunt, {emoteTarget}? Even my practiced poise was caught unprepared.",
        },
    },
}

