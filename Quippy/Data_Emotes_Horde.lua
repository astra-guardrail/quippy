local _, ns = ...

-- Horde Attitudes (ORC, UNDEAD, TAUREN, TROLL): 600 bespoke Social Emote quips across all 25 emote buckets
-- 100% agent-written in authentic voice; zero programmatic openers or regex swaps.

-- =========================================================================
-- EMOTE ATTITUDE PACK: ORC (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.ORC = {
    FLIRT = {
        Solo = {
            "Ain't nobody in dis camp got shoulders dis steady an' a heart dis loud.",
            "If romance is a fight, bring da big drums an' a double portion of roasted boar.",
            "Good steel shines bright, sure, but wait till somebody catches dis winnin' grin.",
        },
        Target = {
            "Look at {emoteTarget} walkin' by like da whole campfire oughta lean closer.",
            "Fight half as fierce as ya look, {emoteTarget}, an' we gonna get along real fine.",
            "Save a seat by da fire, {emoteTarget} — dis warrior brought extra ribs an' bold intentions.",
        },
    },
    DANCE = {
        Solo = {
            "Stomp da dirt till da camp kettle rattles an' da boots start smokin'!",
            "Who needs fancy ballroom steps when ya got heavy heels an' war-drum rhythm?",
            "Watch dis footwork — learned it dodgin' fallin' boulders an' bad tavern stew.",
        },
        Target = {
            "Quit standin' stiff, {emoteTarget}, an' stomp some thunder into dis floor wit me!",
            "Spin round, {emoteTarget} — last one still standin' buys da whole table a mug!",
            "Grab a beat, {emoteTarget}, 'cause we shakin' da dust straight off da rafters tonight!",
        },
    },
    SLEEP = {
        Solo = {
            "Drop da shield, fold da cloak, an' let da next watch worry 'bout da wolves.",
            "Eyes feelin' heavy as iron anvils — wake me only for breakfast or an ambush.",
            "Ground's hard as stone, sky's wide open, an' that's fine enough for a loud snore.",
        },
        Target = {
            "Keep one eye on da road, {emoteTarget}, while dis tired warrior saws some logs.",
            "If da snorin' shakes yer boots, {emoteTarget}, just toss a dry pinecone me way.",
            "Guard da stew pot, {emoteTarget} — gonna grab a quick nap before da next march.",
        },
    },
    JOKE = {
        Solo = {
            "Told a goblin me shield was priceless, an' he still tried ta offer me two copper.",
            "Best way ta win a starin' contest wit a bear? Bring a bigger ham an' run sideways.",
            "Asked da smith for lighter armor, so he just took half da plates an' kept da gold.",
        },
        Target = {
            "Listen up, {emoteTarget} — why did da grunt pack two clubs? One for knockin', one for listenin'!",
            "Bet ya a mug of ale, {emoteTarget}, that even a murloc laughs harder than ya just did.",
            "Crack a grin, {emoteTarget}, 'cause that jest took three campfires an' half a keg ta polish!",
        },
    },
    WAVE = {
        Solo = {
            "Big hand raised high — any friend on dis dusty road is welcome by da fire!",
            "Over here! Hard ta miss a loud voice an' a heavy wave across da valley.",
            "Ho there, travelers! Keep yer packs dry an' yer blades sharp out on da trail!",
        },
        Target = {
            "Oi, {emoteTarget}! Good sight seein' yer mug out here instead of another bandit!",
            "Flaggin' ya down, {emoteTarget} — come share da shade before da sun cooks us both.",
            "Thought that stride looked familiar, {emoteTarget}! Glad da road brought ya past dis way.",
        },
    },
    BYE = {
        Solo = {
            "Packs are strapped tight an' da trail's callin' — see ya down da next bend!",
            "Leave da fire warm an' da stew thick till our boots cross paths again!",
            "Time ta stomp onward before da mud dries on these heels — stay fierce out here!",
        },
        Target = {
            "Walk strong, {emoteTarget}, an' don't go pickin' fights witout savin' da big ones for me!",
            "Safe roads ahead, {emoteTarget} — next time we meet, da first round's on da survivor!",
            "Headin' out now, {emoteTarget}, so keep yer shield high an' yer belly full till we cross again!",
        },
    },
    CHEER = {
        Solo = {
            "Raise da banners an' roar till da mountain goats spill their lunch!",
            "Now THAT is da kind of glory worth tellin' loud around a roarin' fire!",
            "Let 'em hear da racket three valleys over — victory tastes sweeter than honeyed ribs!",
        },
        Target = {
            "That's how ya swing wit heart, {emoteTarget} — give 'em thunder an' don't let up!",
            "Hear that roar, {emoteTarget}? Every drum in camp oughta be poundin' yer name right now!",
            "Knew ya had fire in yer belly, {emoteTarget} — nobody out here matches that grit!",
        },
    },
    LAUGH = {
        Solo = {
            "Bwahaha! Nearly popped a belt buckle laughin' at that mess!",
            "Oh, that's rich — almost dropped me shield tryin' ta catch me breath!",
            "Belly's hurtin' worse than after a bare-knuckle brawl, an' I ain't even sorry!",
        },
        Target = {
            "Stop makin' me howl like that, {emoteTarget}, or da whole garrison's gonna come lookin'!",
            "Still chucklin' over ya, {emoteTarget} — best entertainment since da mule kicked da quartermaster!",
            "Hahaha, {emoteTarget}, keep talkin' like that an' nobody's gonna keep a straight face on watch!",
        },
    },
    THANK = {
        Solo = {
            "Much obliged — a good turn never gets forgotten by a warrior who keeps score!",
            "Solid work right there, an' ya got me debt paid back in steel whenever ya need it.",
            "Gratitude comes from da gut, not fancy bows — count on me axe when trouble knocks!",
        },
        Target = {
            "Appreciate that solid hand, {emoteTarget} — next time da storm hits, I'm standin' right beside ya.",
            "Won't forget what ya did, {emoteTarget}; a true comrade's worth ten chests of shiny coin.",
            "Big thanks, {emoteTarget} — ya saved me hide an' me temper all in one clean stroke!",
        },
    },
    BOW = {
        Solo = {
            "Honor where honor's earned — even a stubborn warrior knows when ta dip da head.",
            "Steel respects steel, an' strength salutes da path before da first blow falls.",
            "Bendin' da knee ain't weakness when ya do it for grit, truth, an' a worthy fight.",
        },
        Target = {
            "Full respect ta ya, {emoteTarget} — ya carry yerself like somebody worth followin' into fire.",
            "Dippin' me chin ta {emoteTarget}; earned honor weighs heavier than any crown.",
            "Take dis salute, {emoteTarget}, from one rough fighter who knows real mettle when it walks by.",
        },
    },
    HUG = {
        Solo = {
            "Wanna survive a proper rib-rattlin' squeeze? Step closer an' test yer mettle!",
            "Sometimes da road gets cold enough that a big bear-clasp beats a whole pile of firewood.",
            "Bring it in — a sturdy embrace mends da spirit faster than bitter camp tea.",
        },
        Target = {
            "Hold yer breath, {emoteTarget}, 'cause dis squeeze comes straight from da heart an' both shoulders!",
            "Get over here, {emoteTarget} — ya look like ya need a hug strong enough ta crack walnuts!",
            "Don't squirm, {emoteTarget}; if yer ribs ain't creakin' a little, it ain't a real comrade hug!",
        },
    },
    KISS = {
        Solo = {
            "Blowin' a loud smooch into da breeze — whoever catches it gets da luck!",
            "Rough hands, blunt words, sure, but there's plenty of sweet fire underneath dis armor.",
            "Even a scarred bruiser knows a warm kiss hits harder than any warhammer.",
        },
        Target = {
            "Plantin' a bold one right on {emoteTarget} — try actin' all tough an' stony after that!",
            "Caught ya off guard, {emoteTarget}, didn't I? Bet yer cheeks are hotter than forge coals now!",
            "Here's a fierce smooch for {emoteTarget} — wear it prouder than any battle trophy!",
        },
    },
    CRY = {
        Solo = {
            "Dust in da wind, that's all... alright, fine, even iron rusts when da heart hurts.",
            "Wipe da face an' let it pour — hidin' grief only makes da pack twice as heavy.",
            "Campfire smoke's stingin' real bad tonight, or maybe da road just caught up ta me.",
        },
        Target = {
            "Spare me da pityin' stare, {emoteTarget} — warriors can bawl loud as they roar!",
            "Got a spare sleeve, {emoteTarget}? Somethin' heavy hit right behind da breastplate today.",
            "Sit quiet a minute, {emoteTarget}; even da toughest shield cracks when da weight gets too big.",
        },
    },
    FLEX = {
        Solo = {
            "Go ahead an' knock on these arms — solid as oak timbers an' twice as stubborn!",
            "Didn't haul iron, boulders, an' stubborn mules across Azeroth for nothin'!",
            "Hear those leather straps groan? That's pure camp-stew power an' honest sweat!",
        },
        Target = {
            "Take a good look, {emoteTarget} — seein' muscle like dis saves ya from carryin' da heavy crates!",
            "Feel free ta test yer grip against dis, {emoteTarget}, just don't blame me when yer knuckles ache!",
            "Stand back a pace, {emoteTarget}, before these shoulders knock da lantern clean off da post!",
        },
    },
    TAUNT = {
        Solo = {
            "Come on then! Swing first so I know whether ta wake up or keep yawnin'!",
            "All that barkin' an' nobody's stepped over da dirt line yet — ya wanna fight or just yap?",
            "Seen scarier looks on a wet barn cat! Bring yer sharpest iron an' prove me wrong!",
        },
        Target = {
            "Step right up, {emoteTarget}, an' show me if that weapon's for fightin' or just pokin' campfires!",
            "Talkin' real bold for somebody standin' in boot-stompin' range, {emoteTarget}!",
            "Is that yer war face, {emoteTarget}? Me stew pot puts up a fiercer simmer than you!",
        },
    },
    POKE = {
        Solo = {
            "Tap, tap — just checkin' what's hollow an' what bites back around here.",
            "Never trust a quiet crate or a quiet companion witout a sharp jab first.",
            "Poke once for curiosity, poke twice 'cause standin' still is plain borin'.",
        },
        Target = {
            "Hey there, {emoteTarget}, ya still awake in there, or did yer brain wander back ta da tavern?",
            "Just proddin' {emoteTarget} ta see if that armor's real iron or painted tin.",
            "Easy wit da flinchin', {emoteTarget} — one little jab keeps a fighter's reflexes nice an' snappy!",
        },
    },
    SORRY = {
        Solo = {
            "My bad — swung too hard, spoke too loud, an' I'll own every bruise of it.",
            "No excuses from dis corner; when ya mess up da watch, ya mend da fence yerself.",
            "Stepped clean into that mud puddle wit both boots — won't happen twice.",
        },
        Target = {
            "Owe ya a straight apology, {emoteTarget}; me temper ran faster than me good sense back there.",
            "Sorry 'bout that rough spot, {emoteTarget} — let me buy da next meat pie an' call it square.",
            "Messed that one up good, {emoteTarget}, an' I ain't too proud ta say it loud ta yer face.",
        },
    },
    PRAY = {
        Solo = {
            "Quiet breath for da ancestors an' da spirits watchin' over every muddy road we walk.",
            "Guide dis stubborn blade true, keep da storm fair, an' give our fallen warm fires.",
            "No fancy chants here — just an honest warrior askin' for steady hands when da dark rolls in.",
        },
        Target = {
            "Put in a good word wit da spirits for {emoteTarget} — keep their stride strong an' their shield whole.",
            "May da wind favor yer back an' da earth hold firm under yer boots, {emoteTarget}.",
            "Sendin' up a fierce blessin' for {emoteTarget}; nobody brave deserves ta walk da wilds unguarded.",
        },
    },
    SMILE = {
        Solo = {
            "Sun's warm, boots are dry, an' dis grin's wide enough ta split a pumpkin.",
            "Good day when da jaw aches from smilin' instead of grittin' teeth in a scrap.",
            "Nothin' beats a bright mood after a hard march an' a belly full of hot grub.",
        },
        Target = {
            "Seein' ya around makes even dis rough mug beam bright, {emoteTarget}.",
            "No need ta let da big grin spook ya, {emoteTarget} — means I'm glad yer on dis side of da fence!",
            "You're alright, {emoteTarget}, an' dis crooked smile's all da proof ya need.",
        },
    },
    PONDER = {
        Solo = {
            "Scratchin' me head real hard over dis one — smashin' it first might break da good part.",
            "Wait a heartbeat... there's a smart angle hidin' under all dis noise if I squint right.",
            "Thinkin' ain't always quick, sure, but a clever plan saves a heap of bandages later.",
        },
        Target = {
            "Help me chew on dis puzzle, {emoteTarget}, before I settle it da loud an' messy way.",
            "Lookin' at {emoteTarget} an' wonderin' if we're 'bout ta pull off somethin' brilliant or foolish.",
            "Freeze a second, {emoteTarget} — wheels are turnin' up here, an' smoke's nearly comin' out.",
        },
    },
    TOAST = {
        Solo = {
            "Mugs high! To strong friends, loud songs, an' enemies who trip over their own boots!",
            "Clank da tankards till foam flies — we earned every drop of dis brew on da road!",
            "Drink deep ta da ones beside us an' da bold ones waitin' by da eternal fire!",
        },
        Target = {
            "Raisin' me cup straight ta {emoteTarget} — may yer axe stay keen an' yer mug stay full!",
            "Clink yer iron against mine, {emoteTarget}, 'cause tonight belongs ta da fighters who made it back!",
            "Here's ta {emoteTarget}: tough as boiled leather, loyal as a hound, an' twice as good company!",
        },
    },
    POINT = {
        Solo = {
            "Right over there! Keep yer eyes peeled before whatever's lurkin' thinks it's clever!",
            "Look where dis thick finger's aimin' — trouble's marchin' straight down that ridge!",
            "Mark that spot well; that's either da road ta glory or a mighty fine shortcut ta lunch.",
        },
        Target = {
            "There's yer champion — {emoteTarget}'s da one who knows how ta get real work done around here!",
            "Eyes locked on {emoteTarget}, everybody, 'cause somethin' loud is 'bout ta happen!",
            "Finger's aimed straight at {emoteTarget} — yeah, you! Don't act innocent wit that cheeky smirk!",
        },
    },
    TRAIN = {
        Solo = {
            "Chugga-chugga, clear da track! Heavy boots comin' through wit full steam ahead!",
            "WHOO-WHOO! Stand aside before dis runaway wagon flattens da whole tavern!",
            "All aboard dis iron juggernaut — no stops, loud whistle, an' plenty of elbow room!",
        },
        Target = {
            "Hop on behind, {emoteTarget}, 'cause dis war-train ain't slowin' down for steep hills or mud!",
            "Clear da lane for {emoteTarget} — comin' down da track loud as a herd of stampedin' kodos!",
            "Blow da whistle, {emoteTarget}! We're chuggin' straight through camp whether da captain likes it or not!",
        },
    },
    NO = {
        Solo = {
            "Not a chance — ya could pile gold ta da rafters an' me answer's still a flat nope!",
            "Shakin' me head hard enough ta rattle me helm: that plan's got disaster written all over it.",
            "Forget it! Ain't marchin' into that swamp witout a boat, a torch, an' three better reasons.",
        },
        Target = {
            "Put that wild idea right back in yer pocket, {emoteTarget} — I ain't signin' on for that!",
            "Hard pass, {emoteTarget}; last time somebody pitched that, we spent two days diggin' out.",
            "Save those pleadin' eyes, {emoteTarget} — when dis warrior says no, da rock itself don't budge!",
        },
    },
    SURPRISE = {
        Solo = {
            "Whoa! Nearly jumped clean out of me warboots — where in Azeroth did THAT come from?!",
            "Well kick me shins an' call me stunned! Didn't see that twist comin' from a mile off!",
            "Stop da march! Jaw just hit da dirt harder than an apprentice's dropped anvil!",
        },
        Target = {
            "By da blazin' stars, {emoteTarget}, give a warnin' before ya sneak up like a shadow-cat!",
            "Nearly swung me elbow right at ya, {emoteTarget} — how'd someone move that quiet in heavy boots?!",
            "Caught me flat-footed, {emoteTarget}, an' I gotta admit, not many folk manage that twice!",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: UNDEAD (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.UNDEAD = {
    FLIRT = {
        Solo = {
            "My standards are famously ruinous, yet here I stand waiting for someone reckless enough to test them.",
            "Elegance is wasted on an empty room, though I suppose I can practice breaking hearts on the furniture.",
            "Perilous charm never hurt anyone worth remembering, and I have far too much of it going spare.",
        },
        Target = {
            "Careful, {emoteTarget}; linger in my gaze much longer and polite society will begin composing scandal sheets.",
            "I seldom indulge in romantic folly, {emoteTarget}, yet you do make bad judgment look remarkably tempting.",
            "Keep talking, {emoteTarget}—your voice is almost distracting enough to make me forgive your appalling taste in company.",
        },
    },
    DANCE = {
        Solo = {
            "Even chaos deserves decent footwork, so I shall provide the grace this miserable road so clearly lacks.",
            "Take this as an unsolicited lesson in poise before we inevitably return to hacking through mud and monsters.",
            "Someone in this realm ought to remember what rhythm looks like, and clearly the burden falls to me.",
        },
        Target = {
            "Try to keep pace, {emoteTarget}; I refuse to be seen waltzing beside someone who treats their boots like enemies.",
            "Two turns across the floor with me, {emoteTarget}, and even frontier taverns might forget what a scoundrel you are.",
            "Step lightly, {emoteTarget}—if you crush my toes, I shall hold a grudge with truly aristocratic dedication.",
        },
    },
    SLEEP = {
        Solo = {
            "Wake me when the world grows interesting again, or at the very least when someone brews decent tea.",
            "Never mistake this for exhaustion; I am merely withdrawing my attention from an underwhelming afternoon.",
            "Should danger arrive while my eyes are shut, kindly inform it that I receive visitors only by appointment.",
        },
        Target = {
            "Keep watch while I rest, {emoteTarget}, and try not to wander into anything noisier than your usual blunders.",
            "Your company has many charms, {emoteTarget}, though none quite so potent as its sudden resemblance to a lullaby.",
            "If I drift off here, {emoteTarget}, kindly drape a cloak over the dignity I clearly left behind.",
        },
    },
    JOKE = {
        Solo = {
            "Life in Azeroth is a grand comedy, provided one enjoys watching earnest heroes walk straight into obvious traps.",
            "Wait—was that silence meant as applause, or have I once again outpaced the local sense of humor?",
            "Dry wit is a delicate wine; it really ought not to be poured for folks who prefer licking tavern floors.",
        },
        Target = {
            "Kindly laugh before winter arrives, {emoteTarget}; timing is half the art, and you are already behind.",
            "I tailored that jest specifically for you, {emoteTarget}, which explains why it required neither subtlety nor mercy.",
            "That blank stare tells me everything, {emoteTarget}, though I admire the courage it takes to wear it in public.",
        },
    },
    WAVE = {
        Solo = {
            "You are hereby acknowledged, travelers; my generosity has strict limits, and this gesture spent half of it.",
            "One modest flourish of the hand should suffice—no need to make a spectacle of basic courtesy.",
            "Greetings to whichever stray souls happen to be watching, though I make no promise of remembering your names.",
        },
        Target = {
            "Over here, {emoteTarget}, before you stroll right past the only person in sight with passable manners.",
            "Good day to you, {emoteTarget}; I see fortune has once again deposited you within arm's reach of trouble.",
            "There you are, {emoteTarget}—I was beginning to worry I would have to endure this wretched scenery alone.",
        },
    },
    BYE = {
        Solo = {
            "Allow me to depart while my patience remains mostly intact, which is far kinder than this crowd deserves.",
            "Farewell, then; do try not to burn down the district before my next reluctant appearance.",
            "Parting is such sweet relief, especially when one slips away ahead of the inevitable nonsense.",
        },
        Target = {
            "Until our paths collide again, {emoteTarget}—preferably somewhere with better lighting and fewer shouting brigands.",
            "Off you go, {emoteTarget}; try to survive long enough that I do not have to find a new foil.",
            "Bid me farewell properly, {emoteTarget}, for neither of us knows when my good humor will next survive a visit.",
        },
    },
    CHEER = {
        Solo = {
            "Splendid work—for once, calamity took the afternoon off and left us looking almost competent.",
            "Raise a hand to minor miracles, since the major ones never bother answering the door.",
            "Well done, truly; I had already drafted a scathing eulogy, and now all that fine prose goes to waste.",
        },
        Target = {
            "Bravo, {emoteTarget}—you actually pulled that off without setting a single bystander ablaze.",
            "Accept my rare applause, {emoteTarget}, and spend it wisely; I do not hand out praise twice in one moon.",
            "Well played, {emoteTarget}; you have briefly elevated this whole sorry venture to something resembling triumph.",
        },
    },
    LAUGH = {
        Solo = {
            "Forgive the mirth, truly—nothing amuses me quite like watching grand plans unravel in three seconds flat.",
            "Oh, that is priceless; the bards could not invent absurdity of this caliber if they drank for a fortnight.",
            "Quiet amusement is the only sane response to a world this determined to trip over its own boots.",
        },
        Target = {
            "You cannot be serious, {emoteTarget}, though I thank you for the finest comedy I have witnessed all week.",
            "Bless your reckless spirit, {emoteTarget}—you deliver disaster with the flair of a seasoned court jester.",
            "Stop, {emoteTarget}, please; my composure is fragile enough without you improvising farce in broad daylight.",
        },
    },
    THANK = {
        Solo = {
            "Receive my gratitude, then—and savor the sound of it, because it rarely leaves my tongue without a fight.",
            "Have my thanks, then—in polite circles, those words carry considerably more weight than copper.",
            "An unexpected brush with competence; I suppose common decency compels me to say thank you.",
        },
        Target = {
            "I owe you a debt of courtesy, {emoteTarget}, which is deeply inconvenient for someone who prefers owing nothing.",
            "Much obliged, {emoteTarget}—it is refreshing to meet someone who lends a hand without expecting a parade.",
            "Sincere thanks, {emoteTarget}; you have spared me both effort and the tedious necessity of complaining.",
        },
    },
    BOW = {
        Solo = {
            "Proper ceremony costs nothing and immediately reminds the riffraff who holds the finer breeding.",
            "At your service—within reason, of course, and strictly until the work grows dull or muddy.",
            "Etiquette is the last bastion of civilization, even when the floor beneath us is mostly gravel.",
        },
        Target = {
            "Pray accept a formal bow, {emoteTarget}, lest anyone accuse me of neglecting the finer theatre of respect.",
            "You have earned a rare bend of the waist, {emoteTarget}; do not let it go straight to your head.",
            "With all due ceremony, {emoteTarget}, I salute a soul who has somehow survived my acquaintance.",
        },
    },
    HUG = {
        Solo = {
            "No need to panic—this fleeting display of warmth will pass quickly, and we can return to dignified distance.",
            "Even the frostiest disposition permits a brief embrace now and then, provided nobody makes a habit of it.",
            "Accept this alarmingly generous display of affection while it lasts; my warmth runs on a strict curfew.",
        },
        Target = {
            "Come here, {emoteTarget}, and hold still before I regain my senses and remember how much I dislike rumpled sleeves.",
            "Just this once, {emoteTarget}—if you tell a single tavern gossip I hugged you, I shall deny it under oath.",
            "Take the embrace while it is offered, {emoteTarget}; my sentimental streak is notorious for vanishing without warning.",
        },
    },
    KISS = {
        Solo = {
            "Theatrical devotion brightens the gloom, even when aimed only at the passing breeze.",
            "Charm is an art best practiced carelessly, lest anyone mistake it for an actual promise.",
            "Let the gossips whisper what they will; a touch of scandal keeps the tavern tea from tasting bland.",
        },
        Target = {
            "Consider that a collector's piece, {emoteTarget}—far rarer than gold, and infinitely more hazardous to your peace of mind.",
            "Spare me that fierce blush, {emoteTarget}; it clashes dreadfully with your armor and gives away the whole game.",
            "Savor that brief indulgence, {emoteTarget}, though I take no responsibility for any poetry you foolishly write afterward.",
        },
    },
    CRY = {
        Solo = {
            "Save your sympathy; I am merely mourning the untimely demise of my last shred of optimism.",
            "Yes, yes, a tragic sight—do pass a silk handkerchief if anyone here remembers what luxury looks like.",
            "Every grand melodrama demands a weeping scene, and clearly the rest of you lack the range.",
        },
        Target = {
            "Look what your dreadful timing has reduced me to, {emoteTarget}—I hope you are proud of this theatrical ruin.",
            "Lend me a shoulder for a moment, {emoteTarget}, though try not to look quite so smug about my distress.",
            "Witness my sorrow, {emoteTarget}, and kindly refrain from offering cheerful platitudes unless you wish to test my temper.",
        },
    },
    FLEX = {
        Solo = {
            "Poise is well and good, yet every now and then one must remind the thugs that silk can still strike hard.",
            "Observe the form—not brute bluster, merely disciplined menace wrapped in superior tailoring.",
            "Subtlety is my preferred weapon, though I never object to letting sheer presence settle an argument early.",
        },
        Target = {
            "Take a good look, {emoteTarget}, and decide whether you still wish to carry that crate without my assistance.",
            "Impressive, is it not, {emoteTarget}? Proof that sharp wit need not come at the expense of a sturdy swing.",
            "Mind you do not strain your neck admiring the craftsmanship, {emoteTarget}; jealousy is terribly unflattering.",
        },
    },
    TAUNT = {
        Solo = {
            "Go ahead and step forward—my evening schedule is tragically empty, and I could use some light target practice.",
            "Is that the best menace this miserable corner of Azeroth can muster? How profoundly disappointing.",
            "Bring steel, spells, or harsh language; I have survived far worse company before breakfast.",
        },
        Target = {
            "Whenever you are ready, {emoteTarget}—though let me know if you need a moment to locate your courage.",
            "That fierce scowl is adorable, {emoteTarget}, truly, like a damp kitten threatening a stormcloud.",
            "Come closer, {emoteTarget}, and let us see whether your blade is sharper than your remarkably dull repartee.",
        },
    },
    POKE = {
        Solo = {
            "Just checking whether anything in this sluggish vicinity still reacts to mild provocation.",
            "Gentle prodding works wonders when polite conversation fails to stir the room.",
            "Curiosity is a dangerous habit, yet nudging the obvious rarely disappoints.",
        },
        Target = {
            "Still with us, {emoteTarget}, or has your mind wandered off to admire painted fences again?",
            "Pardon the jab, {emoteTarget}; you were standing so motionless I nearly mistook you for overpriced statuary.",
            "Wake up already, {emoteTarget}—standing there like a forgotten lamppost is hardly good for your reputation.",
        },
    },
    SORRY = {
        Solo = {
            "An apology from me is an exceedingly rare vintage, so I suggest you uncork it slowly and appreciate the moment.",
            "I misjudged the situation, which is annoying enough without having to admit it aloud.",
            "Regrettable, truly; let us agree never to speak of that lapse again and pretend I was flawless throughout.",
        },
        Target = {
            "Overlook the misstep, {emoteTarget}; even my celebrated judgment suffers the occasional clerical error.",
            "Pocket this apology, {emoteTarget}—it pains me almost as much to deliver as it did to earn.",
            "Deepest regrets, {emoteTarget}—had I known it would unravel so messily, I would have blamed someone else first.",
        },
    },
    PRAY = {
        Solo = {
            "Should any higher power still be listening, I ask only for dry roads, sharp blades, and quieter neighbors.",
            "Hear a brief petition, fate: kindly direct the next catastrophe toward someone who actually enjoys surprises.",
            "Heavens know I rarely trouble them with requests, mostly because they have a dreadful habit of answering sarcastically.",
        },
        Target = {
            "Whispering a small prayer for you, {emoteTarget}, because ordinary luck clearly cannot carry you much farther.",
            "May fortune watch over you, {emoteTarget}—it will need both eyes open and a strong drink beside it.",
            "Let us appeal to mercy on your behalf, {emoteTarget}, since common sense has plainly washed its hands of the matter.",
        },
    },
    SMILE = {
        Solo = {
            "Nothing keeps folks guessing quite like an unhurried grin—amused, plotting, or merely pleased with my boots.",
            "Few things unsettle an adversary faster than velvet manners paired with a calm, unbothered grin.",
            "Yes, I am smiling—do not alarm the guards; it happens at least twice every season.",
        },
        Target = {
            "Relax your shoulders, {emoteTarget}; this smile is entirely benign, or at least mostly harmless.",
            "Coaxing a genuine grin out of me puts you well ahead of most royal courts, {emoteTarget}.",
            "Count yourself fortunate, {emoteTarget}—usually when I smile like this, someone nearby is about to regret a wager.",
        },
    },
    PONDER = {
        Solo = {
            "Wait a moment—there is a sliver of sense buried beneath this foolishness, if only I dig deep enough.",
            "Fascinating how often a quiet pause reveals the glaring flaw everyone else rushed past.",
            "Give me three seconds of silence; I am weighing the clever option against the far more entertaining one.",
        },
        Target = {
            "Watching you work through a problem is mesmerizing, {emoteTarget}, rather like observing a moth debate a lantern.",
            "You raise an intriguing point, {emoteTarget}, though it may take half an hour to separate the wisdom from the whimsy.",
            "Hold that thought, {emoteTarget}—I am trying to decide whether your plan is brilliant or simply well-dressed madness.",
        },
    },
    TOAST = {
        Solo = {
            "To bitter wine, sharper wit, and surviving another day of everyone else's terrible decisions.",
            "Raise your cup to small victories, since waiting for perfection is a sure way to go parched.",
            "Here is to good fortune—may it finally learn our address and stop visiting our enemies instead.",
        },
        Target = {
            "Clink glasses with me, {emoteTarget}: may your enemies prove clumsier than your friends.",
            "Drink up, {emoteTarget}—nothing softens the sting of a hard road like decent vintage and disreputable company.",
            "To your continued survival, {emoteTarget}, for replacing a companion of your caliber would be intolerably tedious.",
        },
    },
    POINT = {
        Solo = {
            "Observe over there, before someone insists nobody warned them about the impending spectacle.",
            "Clearly this gathering needs a finger aimed at reality, tedious as it is to state the obvious.",
            "Look closely in that direction—trouble rarely advertises itself with quite so much enthusiasm.",
        },
        Target = {
            "Right there, {emoteTarget}—yes, the exact figure responsible for why we cannot have five minutes of peace.",
            "If anyone asks who started this mess, {emoteTarget}, my finger is already doing the heavy lifting.",
            "Pay attention to {emoteTarget}, everyone; few souls manage to look guilty and proud at the very same instant.",
        },
    },
    TRAIN = {
        Solo = {
            "Make way, make way—the express carriage of dubious judgment is roaring straight down the lane.",
            "Clear the tracks! Even aristocratic poise appreciates the sheer absurdity of a runaway steam-whistle charge.",
            "All aboard for glorious nonsense, departing immediately and stopping for neither etiquette nor caution.",
        },
        Target = {
            "Move aside, {emoteTarget}, unless you fancy being swept straight into the timetable of my finest theatrics.",
            "Climb aboard, {emoteTarget}—this locomotive of pure mischief leaves no respectable traveler behind.",
            "Sound the whistle for {emoteTarget}, who clearly needs a thundering iron parade just to keep up the pace.",
        },
    },
    NO = {
        Solo = {
            "Absolutely not—I have standards, however battered, and they draw a firm line right here.",
            "Declined, with all the velvet finality I can muster before losing my patience entirely.",
            "Crisp refusals save everyone time, especially when the proposal smells faintly of disaster.",
        },
        Target = {
            "Not a chance, {emoteTarget}; I have indulged enough of your schemes to know how this chapter ends.",
            "Put that notion straight back where you found it, {emoteTarget}, before it ruins both our afternoons.",
            "I must firmly decline, {emoteTarget}—my calendar is already full of far more refined mistakes.",
        },
    },
    SURPRISE = {
        Solo = {
            "Well—color me genuinely startled, which takes far more effort than most people realize.",
            "Now that was an unexpected twist, and I say that as someone who routinely expects the worst.",
            "By the stars, an actual shock! Do give me a quiet moment to rearrange my dignity.",
        },
        Target = {
            "Mark the calendar, {emoteTarget}—you actually managed to startle me, and that feat will not repeat soon.",
            "Where on earth did you spring from, {emoteTarget}? Polite company generally knocks before rewriting my composure.",
            "Good heavens, {emoteTarget}, you do have a gift for arriving at the precise instant I drop my guard.",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: TAUREN (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.TAUREN = {
    FLIRT = {
        Solo = {
            "Few sights in this wide world match a warm glance shared beside an evening fire.",
            "Should anyone care to walk the long trail beside me, my pace is gentle and my company steady.",
            "Warmth lingers longest when two quiet hearts decide to share the same horizon.",
        },
        Target = {
            "Walking beside you, {emoteTarget}, feels as natural as sunlight settling over fresh grass.",
            "A whole sky of stars could shine tonight, {emoteTarget}, and my eyes would still find yours first.",
            "If the trail ahead grows long, {emoteTarget}, I would gladly walk every quiet mile at your side.",
        },
    },
    DANCE = {
        Solo = {
            "Every gust through the tall grass carries a rhythm, if only we slow down enough to step with it.",
            "Give the ground a share of our joy—measured steps, open arms, and a heart light as summer breeze.",
            "Music belongs to the wind and the heartbeat alike; no drum is needed when the spirit moves.",
        },
        Target = {
            "Match my stride, {emoteTarget}, and let us turn this patch of earth into a circle of gladness.",
            "Step lightly with me, {emoteTarget}—the wind itself seems eager to keep our measure.",
            "Good rhythm is better shared, {emoteTarget}; lend me a turn and we will wake the quiet air.",
        },
    },
    SLEEP = {
        Solo = {
            "Even the tallest ridge rests beneath the night sky; I will let my eyes close and borrow that stillness.",
            "Time to lay down the weight of the road and listen to the earth breathe until dawn.",
            "Rest comes kindly to those who do not fight the evening—wake me when the dew lifts.",
        },
        Target = {
            "Hold watch with an easy heart, {emoteTarget}; I am drifting into the quiet dark for a spell.",
            "Leave the campfire low, {emoteTarget}—slumber is calling me back to stillness.",
            "If I start dreaming of wide meadows, {emoteTarget}, let me linger there a moment longer.",
        },
    },
    JOKE = {
        Solo = {
            "Patience teaches many lessons, though mostly that a stubborn pebble always finds the softest sole.",
            "Once I asked a mountain for advice on hurrying; it is still thinking over its answer.",
            "A quiet jest does no harm, so long as the laughter settles gentler than the dust.",
        },
        Target = {
            "Hear this one, {emoteTarget}, and tell me if the wind carries a chuckle back across the ridge.",
            "You look like someone who appreciates a slow-cooked jest, {emoteTarget}—let it simmer a breath.",
            "Save a grin for the punchline, {emoteTarget}; even stone cracks a smile when the weather turns warm.",
        },
    },
    WAVE = {
        Solo = {
            "Greetings to all who share this stretch of sky—may your burdens sit light upon your shoulders.",
            "Peace to the road and to every traveler walking it under this sun.",
            "An open hand raised to the breeze is welcome enough for any friendly soul passing by.",
        },
        Target = {
            "Well met under open sky, {emoteTarget}—it gladdens me to see your silhouette on the road.",
            "Fair winds walk with you, {emoteTarget}; your arrival warms this ground already.",
            "Good to cross paths again, {emoteTarget}! May the breeze stay kind at your back.",
        },
    },
    BYE = {
        Solo = {
            "Walk softly on the miles ahead; the earth remembers every gentle footstep.",
            "Until the trails weave us back together, may clear water and calm winds find you.",
            "Parting is only a wide bend in the river—we will meet again downstream.",
        },
        Target = {
            "Go in peace, {emoteTarget}, and let the open sky guard every step you take.",
            "Farewell for now, {emoteTarget}; carry the warmth of this camp down whatever road calls you.",
            "Keep your fire burning steady and your rest easy, {emoteTarget}, until our paths cross again.",
        },
    },
    CHEER = {
        Solo = {
            "Raise your voice to the clouds—a triumph earned with patience deserves to echo far!",
            "Sound our gladness to the hills today; honest work has borne true fruit!",
            "Moments like this remind the spirit why we endure the long climbs—well done, all!",
        },
        Target = {
            "Stand proud under the sun, {emoteTarget}! That deed will be remembered around many fires.",
            "Well fought and well earned, {emoteTarget}—the wind itself seems to lift in your honor!",
            "My heart swells for you, {emoteTarget}; few could have carried that moment with such grace.",
        },
    },
    LAUGH = {
        Solo = {
            "Honest mirth rolls like distant summer thunder—warm, deep, and impossible to hold back.",
            "There is no better medicine for a weary road than a bellyful of unhurried laughter.",
            "Chuckles scatter best like leaves in a bright breeze; today is far too fine for solemnity.",
        },
        Target = {
            "You have shaken a true laugh straight out of me, {emoteTarget}—that was sorely needed.",
            "Bless your wit, {emoteTarget}; I have not laughed so easily since the last spring thaw.",
            "Carry on like that, {emoteTarget}, and we will scare half the birds off the branches with our mirth.",
        },
    },
    THANK = {
        Solo = {
            "Gratitude roots deep in quiet soil—your kindness will not be forgotten when seasons turn.",
            "A generous hand makes the longest journey feel half its true distance.",
            "Receive my sincere thanks; good deeds ripple further than any stone tossed in a pond.",
        },
        Target = {
            "My deepest gratitude to you, {emoteTarget}—your kindness falls like cool rain on dry ground.",
            "Count on my lasting thanks, {emoteTarget}; steady friends make every burden lighter.",
            "Surely the earth remembers the grace you just showed me, {emoteTarget}, and will repay it tenfold.",
        },
    },
    BOW = {
        Solo = {
            "Humility costs nothing and honors everything that stands around us.",
            "Bending like the reed in a strong wind is never weakness—it is how we show respect.",
            "With head lowered and spirit calm, I offer quiet reverence to this company.",
        },
        Target = {
            "I incline my head to you, {emoteTarget}, in honest respect for your strength and spirit.",
            "Honor to your name, {emoteTarget}; it is a privilege to stand upon the same earth.",
            "Accept this bow, {emoteTarget}, offered as freely as the willow leans toward the stream.",
        },
    },
    HUG = {
        Solo = {
            "Sometimes the wisest words are left unspoken, traded instead for a warm embrace.",
            "Steady arms and a calm heartbeat can mend what the harsh road tries to fray.",
            "Come gather close—no traveler should weather a cold wind alone.",
        },
        Target = {
            "Let me wrap you in a sturdy embrace, {emoteTarget}; set your worries down for a breath.",
            "Rest easy against a friend's shoulder, {emoteTarget}—you do not have to carry today alone.",
            "Here is warmth against the chill, {emoteTarget}, held as gently as I know how.",
        },
    },
    KISS = {
        Solo = {
            "Affection given without haste lingers sweet as clover on an evening breeze.",
            "Softness has its own quiet courage, sealed best with a tender touch.",
            "To offer a gentle kiss is to promise stillness in the middle of a loud world.",
        },
        Target = {
            "Take this quiet kiss, {emoteTarget}, warm as the last golden light before dusk.",
            "No rush at all, {emoteTarget}—just a tender token of how dearly I hold your company.",
            "Let that gentle kiss speak for me, {emoteTarget}, where plain words fall short.",
        },
    },
    CRY = {
        Solo = {
            "Tears belong to the same cycle as rain; better to let them fall and wash the grief clean.",
            "Old stone itself wears smooth under sorrow—there is no shame in weeping when the heart is full.",
            "Sorrow eases when we let it breathe out in quiet drops; the sun will find us when we are ready.",
        },
        Target = {
            "Pay no mind to the damp eyes, {emoteTarget}; the weight of it all caught up with me beside you.",
            "Stay near a moment, {emoteTarget}—grief passes kinder when a steady friend bears witness.",
            "These tears are honest ones, {emoteTarget}; sometimes the spirit must rain before it can clear.",
        },
    },
    FLEX = {
        Solo = {
            "Quiet strength is forged over years of steady labor, not noisy boasts.",
            "Like deep roots holding an ancient oak, true power stays calm until the storm arrives.",
            "Tested by wind, weight, and mile after mile—these shoulders still have plenty to give.",
        },
        Target = {
            "Need a heavy load lifted, {emoteTarget}? Stand back and watch what patience and steady iron build.",
            "Take heart, {emoteTarget}—so long as these arms stay hale, you have a wall at your side.",
            "See for yourself, {emoteTarget}; slow seasons of hard work leave a frame that does not easily bend.",
        },
    },
    TAUNT = {
        Solo = {
            "All that bluster sounds like dry grass rattling before a storm—step closer and test the stone.",
            "Noise never felled a tree; bring real mettle if you mean to move me from this ground.",
            "I have weathered fiercer gusts than that—come try your luck when you find your footing.",
        },
        Target = {
            "You bark loud for someone standing on shaky ground, {emoteTarget}; let us see if your stance holds.",
            "Try harder than that, {emoteTarget}—a mountain does not budge just because the wind scolds it.",
            "Come forward then, {emoteTarget}, and learn the difference between haste and solid weight.",
        },
    },
    POKE = {
        Solo = {
            "Just a gentle nudge to see whether the spirit is still awake behind those eyes.",
            "One gentle tap does the work of a shout, and leaves the air far more peaceful.",
            "Stirring the embers lightly—just checking for a spark of life.",
        },
        Target = {
            "Easy there, {emoteTarget}—just a friendly tap to bring you back from the clouds.",
            "Still with us on this side of the horizon, {emoteTarget}? Thought I would check.",
            "Pardon the poke, {emoteTarget}; you stood so still the moss was beginning to claim your shadow.",
        },
    },
    SORRY = {
        Solo = {
            "When a step lands clumsy, the honest path is to own it and mend what was bruised.",
            "My apologies—haste clouded my judgment, and I mean to do better by you.",
            "A misstep spoken aloud heals faster than pride left to fester in silence.",
        },
        Target = {
            "I owe you a sincere apology, {emoteTarget}; I acted without the care you deserved.",
            "Forgive my misstep, {emoteTarget}—tell me how I may set the balance right between us.",
            "That fault was mine, {emoteTarget}, and I regret letting a careless moment trouble you.",
        },
    },
    PRAY = {
        Solo = {
            "May the earth keep us grounded, the sky keep us humble, and the winds guide our steps home.",
            "In stillness I offer gratitude for clean water, steady breath, and the road beneath us.",
            "Watch over the weary tonight, O spirits of land and air, and lend them calm before morning.",
        },
        Target = {
            "I ask the quiet winds to keep watch over you, {emoteTarget}, through every shadow ahead.",
            "Peace settle gently upon your spirit, {emoteTarget}, and strength rise whenever you need it.",
            "My silent blessing goes with you, {emoteTarget}—walk guarded by earth, sky, and ancient mercy.",
        },
    },
    SMILE = {
        Solo = {
            "Contentment asks for very little—an open breeze, good company, and an unhurried afternoon.",
            "A calm grin settles easily when the heart is at peace with the road it walks.",
            "Kindness begins in a gentle expression long before a single word is spoken.",
        },
        Target = {
            "Seeing you in good spirits, {emoteTarget}, puts an easy smile on my face every time.",
            "Your presence brings the kind of quiet cheer, {emoteTarget}, that brightens the whole camp.",
            "Read this smile as a quiet promise, {emoteTarget}—all is well while we share this trail.",
        },
    },
    PONDER = {
        Solo = {
            "Wisdom rarely shouts; give a riddle enough silence and its roots usually show themselves.",
            "Let us turn this thought over slowly, like a river stone warmed in the palm.",
            "Haste picks the first trail it sees, while patience waits to learn where the water runs.",
        },
        Target = {
            "Tell me what you see in this, {emoteTarget}; two calm minds read the weather better than one.",
            "Something about your words lingers, {emoteTarget}—give me a breath to weigh them properly.",
            "Look closely with me, {emoteTarget}, for the quietest detail often holds the whole truth.",
        },
    },
    TOAST = {
        Solo = {
            "Lift your cup to clear skies, loyal companions, and fires that burn well past midnight!",
            "To the miles behind us and the grace awaiting us—drink deep and savor the warmth!",
            "Cheers to honest labor, gentle rest, and friendships weathered strong as old timber!",
        },
        Target = {
            "My mug rises to you, {emoteTarget}—may your trails run smooth and your hearth stay bright!",
            "Drink with me, {emoteTarget}, to good health, calm nights, and stories worth telling twice!",
            "To your steady spirit, {emoteTarget}! No finer company could share a cup under these stars.",
        },
    },
    POINT = {
        Solo = {
            "Cast your eyes yonder—the land always leaves signs for those who care to notice.",
            "Glance along that ridge before the light shifts; something out there deserves a second look.",
            "Over there, just beyond the bend—best to spot trouble while it is still far off.",
        },
        Target = {
            "Follow my hand, {emoteTarget}, and see what just stirred along the far edge of the grass.",
            "There—right where I am pointing, {emoteTarget}; tell me if your eyes catch it too.",
            "Set your gaze on {emoteTarget} for a moment; that one merits our full attention.",
        },
    },
    TRAIN = {
        Solo = {
            "Fall into step behind me—steady, unhurried, and rumbling down the trail like an iron carriage!",
            "Clear the track ahead; a slow-rolling line of travelers has picked up its rhythm!",
            "Stay in rhythm and mind the turns—even a playful procession moves best when we pull together!",
        },
        Target = {
            "Hitch your stride to mine, {emoteTarget}, and we will roll across this clearing like summer thunder!",
            "Mind the road, {emoteTarget}—this steady caravan does not brake for loose pebbles!",
            "Climb aboard the line, {emoteTarget}; there is room enough in our wake for another spirited step!",
        },
    },
    NO = {
        Solo = {
            "That path does not sit right with my spirit; I will hold my ground here.",
            "Better a firm refusal now than a deeper regret when the season turns.",
            "Not every road offered is meant to be walked, friend—this one I refuse.",
        },
        Target = {
            "I must decline, {emoteTarget}, with respect and a clear conscience.",
            "Lay that notion aside, {emoteTarget}; my answer stays rooted right where it is.",
            "No, {emoteTarget}—ask almost anything else of me, but I will not bend on this.",
        },
    },
    SURPRISE = {
        Solo = {
            "By the wide sky—even a patient soul does not see every sudden turn coming!",
            "Caught clean off balance, like a sudden gust rounding a canyon wall!",
            "Never claim you have seen it all; the world still keeps a few sharp wonders tucked away.",
        },
        Target = {
            "You truly caught me unawares, {emoteTarget}—my heart nearly leaped clear of my chest!",
            "Cleverly done, {emoteTarget}! Not many can sneak a startle past a calm watch.",
            "Good heavens, {emoteTarget}, you appeared as suddenly as lightning from a clear blue noon!",
        },
    },
}

-- =========================================================================
-- EMOTE ATTITUDE PACK: TROLL (150 lines)
-- =========================================================================
ns.EmoteQuipsAttitude = ns.EmoteQuipsAttitude or {}
ns.EmoteQuipsAttitude.TROLL = {
    FLIRT = {
        Solo = {
            "Slow down da pace a little, mon—dis kind of charm needs room to breathe.",
            "Warm wind, steady heartbeat, and nowhere I'd rather linger than right here.",
            "Some folk chase gold across Azeroth, yet a sweet glance stays richer by far.",
        },
        Target = {
            "Careful wid dat smile, {emoteTarget}—ya gonna make da whole tavern forget its ale.",
            "Must be good fortune blowing my way, {emoteTarget}, 'cause da air just turned sweeter.",
            "Save a spot by da fire for me later, {emoteTarget}, and I'll bring da smooth talk.",
        },
    },
    DANCE = {
        Solo = {
            "Let da drums settle into ya shoulders and watch da road melt beneath ya feet.",
            "No tune playing? Don't worry, mon—my boots remember da beat just fine.",
            "Sway wid da breeze, step wid da rhythm, and leave all ya worries in da dust.",
        },
        Target = {
            "Step into da circle, {emoteTarget}—dis rhythm was made for two pairs of boots.",
            "Catch da beat wid me, {emoteTarget}, and let's show dis crowd how joy moves.",
            "Don't stand stiff on da edge, {emoteTarget}; loosen up and ride da music a while.",
        },
    },
    SLEEP = {
        Solo = {
            "Time to fold up da map and drift off where da stars hum soft and low.",
            "Even da wildest tide curls up quiet on da shore once da moon climbs high.",
            "Wake me when da campfire settles to embers and da road stops shouting my name.",
        },
        Target = {
            "Keep one eye on da trail for me, {emoteTarget}, while I steal a little peace.",
            "If da spirits send a dream worth sharing, {emoteTarget}, I'll tell ya at dawn.",
            "Don't mind me nodding off beside ya, {emoteTarget}—good company makes for easy rest.",
        },
    },
    JOKE = {
        Solo = {
            "A sharp blade wins a scrap, sure, but a well-timed jest saves ya da bandages.",
            "Heard a goblin say gold can't buy happiness—right before he charged me for da wisdom.",
            "If laughter don't lighten ya pack on a long march, nothing in Azeroth will.",
        },
        Target = {
            "Unknot dat brow, {emoteTarget}; I got a tale crooked enough to bend stone into a grin.",
            "Tell ya dis one just for ya, {emoteTarget}—try not to spill ya drink when da punch lands.",
            "Bet ya two copper, {emoteTarget}, dis yarn gets a chuckle before da candle burns down.",
        },
    },
    WAVE = {
        Solo = {
            "Good wind to every traveler within earshot—may ya boots stay dry and ya spirits high.",
            "Hail to da road ahead and all da friendly faces wandering along it today.",
            "Peace on ya path, friends; always room for a warm greeting under dis wide sky.",
        },
        Target = {
            "Over here, {emoteTarget}! Good to see ya still walking tall and shining bright.",
            "Smooth roads and gentle breezes to ya, {emoteTarget}—glad our paths crossed.",
            "Blessings on ya journey, {emoteTarget}; swing on by whenever ya want a chill moment.",
        },
    },
    BYE = {
        Solo = {
            "Da tide's turning and my boots are itching—walk easy till we meet again, mon.",
            "I'll slip back into da road now; keep da hearth warm and da song alive.",
            "Parting's never heavy when ya know da trail loops back around soon enough.",
        },
        Target = {
            "Stay breezy out dere, {emoteTarget}, and don't let trouble catch ya flat-footed.",
            "Till da winds bring us face to face again, {emoteTarget}—keep da good spirits flowing.",
            "Farewell for now, {emoteTarget}; leave a little sunshine on da path behind ya.",
        },
    },
    CHEER = {
        Solo = {
            "Raise ya voices to da rafters, mon—moments like dis deserve to echo till sundown!",
            "Now dat's da spirit! Let da whole valley hear how fine victory sounds.",
            "Strike up da drums and lift da cups, 'cause today belongs to da bold!",
        },
        Target = {
            "Dat's how ya do it, {emoteTarget}! Smooth, clean, and worth every bit of applause.",
            "Make some noise for {emoteTarget}, everybody—dat kind of shine don't come around cheap!",
            "Right on da mark, {emoteTarget}! Ya just set da whole mood ablaze wid glory.",
        },
    },
    LAUGH = {
        Solo = {
            "Dat tickled my ribs all da way down to my heels—what a grand bit of madness!",
            "Nothing cures a dusty day faster than a belly laugh rolling free in da open air.",
            "I swear da spirits themselves are chuckling along wid dat one right now.",
        },
        Target = {
            "Ya nearly had me rolling in da grass wid dat, {emoteTarget}—pure gold, mon!",
            "Keep talking like dat, {emoteTarget}, and I won't have da breath left to swing a blade.",
            "Gotta hand it to ya, {emoteTarget}, nobody shakes a grin loose quite as smooth as ya.",
        },
    },
    THANK = {
        Solo = {
            "Much gratitude for da kindness—good deeds travel farther than any coin pouch.",
            "Warm thanks from da heart, mon; dis world runs smoother when folk look out for each other.",
            "Won't forget a favor given freely—may da same grace find its way back to ya.",
        },
        Target = {
            "Respect and warm thanks to ya, {emoteTarget}; ya came through right on da beat.",
            "Appreciate ya deeply, {emoteTarget}—next round by da fire is square on my tab.",
            "Ya made a heavy road feel light as seafoam, {emoteTarget}, and I owe ya one.",
        },
    },
    BOW = {
        Solo = {
            "Honor where honor belongs—a low dip of da head costs nothing and speaks volumes.",
            "Humble greetings to all gathered here; may respect anchor everything we build today.",
            "Steady manners carry a traveler farther than loud boasts ever could, mon.",
        },
        Target = {
            "Deep respect to ya, {emoteTarget}—da way ya carry yaself earns a proper salute.",
            "I dip my head to ya, {emoteTarget}; true grace deserves to be met in kind.",
            "At ya service wid full courtesy, {emoteTarget}—may fortune walk beside ya.",
        },
    },
    HUG = {
        Solo = {
            "Sometimes a warm embrace says more than an hour of campfire philosophy ever could.",
            "Come grab a little comfort, mon—da road's cold enough without folk acting prickly.",
            "Bring it in close; a shared heartbeat steadies da soul better than any tonic.",
        },
        Target = {
            "Pull it in here, {emoteTarget}, and drop dat weight off ya shoulders for a moment.",
            "No need for grand speeches, {emoteTarget}—just a solid hug to remind ya you're not alone.",
            "Sending all da warmth I got ya way, {emoteTarget}; breathe easy and let da chill melt.",
        },
    },
    KISS = {
        Solo = {
            "Tossing a little sweetness into da wind for whoever's lucky enough to catch it.",
            "Life moves quick, mon—never pass up a chance to leave a gentle mark on da heart.",
            "A soft kiss carries da kind of magic no grimoire could ever pin down.",
        },
        Target = {
            "Here's a sweet charm for ya cheek, {emoteTarget}—wear it for good luck on da trail.",
            "Couldn't let ya wander off without a proper kiss first, {emoteTarget}.",
            "Hold still a heartbeat, {emoteTarget}; da moment's too lovely not to seal it properly.",
        },
    },
    CRY = {
        Solo = {
            "Salt water heals da sea and it heals da spirit too—let da storm wash clean.",
            "Every steady heart meets a squall now and then; no shame in letting da rain fall.",
            "Heavy skies break eventually, mon, though dis cloud sure knows how to ache first.",
        },
        Target = {
            "Didn't mean to soak ya cloak, {emoteTarget}, just needed a safe harbor for a minute.",
            "Feels heavy right now, {emoteTarget}, and I'm glad ya didn't rush away from da storm.",
            "Let me catch my breath beside ya, {emoteTarget}; da tide's pulling harder than I thought.",
        },
    },
    FLEX = {
        Solo = {
            "Smooth as a summer breeze till it's time to haul steel—then da power speaks for itself.",
            "All dat marching, climbing, and swinging ain't just for show, mon; feel da power in dis frame.",
            "Relaxed don't mean soft—there's coiled thunder resting right beneath dis easy grin.",
        },
        Target = {
            "Take a good look, {emoteTarget}—relaxed spirit on da outside, iron resolve underneath.",
            "Think ya can match dis stride, {emoteTarget}? Step up and let's test da wind together.",
            "Worth showing ya who's got ya back before da tavern floor turns rowdy, {emoteTarget}.",
        },
    },
    TAUNT = {
        Solo = {
            "Plenty of barking and still standing way over dere? Come dance where da steel sings!",
            "If ya gonna swing, mon, put some heart in it—I've dodged brisker morning breezes.",
            "Quit circling da edge and trade a blow; looking fierce won't bruise nobody.",
        },
        Target = {
            "Dat supposed to rattle me, {emoteTarget}? I've seen sleepy crabs show sharper fire.",
            "Bring ya best beat forward, {emoteTarget}, 'cause all I hear so far is empty noise.",
            "Stop shuffling ya feet and make a move, {emoteTarget}—da day ain't getting any younger.",
        },
    },
    POKE = {
        Solo = {
            "Tapping da air a little to make sure everybody's still tuned to da same drumbeat.",
            "Little nudge keeps da cobwebs off da mind when da camp gets too quiet.",
            "Call it a friendly tap—just checking who's wide awake and who's daydreaming.",
        },
        Target = {
            "Anybody home behind dose eyes, {emoteTarget}, or did ya drift off to sunlit shores?",
            "One tiny prod, {emoteTarget}—making sure ya haven't turned into a statue on me.",
            "Nudging ya back down from da clouds, {emoteTarget}; da road's still moving widout us.",
        },
    },
    SORRY = {
        Solo = {
            "My slip, mon—stepped right out of rhythm dere, and I own it clean.",
            "No excuses hiding behind dis apology; I'll smooth out da rough note next time.",
            "Tripped over my own haste just now—give me a beat to set things right.",
        },
        Target = {
            "Dat one's squarely on me, {emoteTarget}; let me make it right before bad air settles.",
            "Forgive da clumsy step, {emoteTarget}—didn't mean to throw ya rhythm off balance.",
            "I owe ya a sincere pardon, {emoteTarget}; my aim was wilder than my intentions.",
        },
    },
    PRAY = {
        Solo = {
            "Spirits of wind and water, keep our steps light and our hearts clear on da road ahead.",
            "Lifting a quiet whisper skyward—guide our hands wid wisdom and shield dis company.",
            "Breathe deep and listen close; grace speaks softest when da noise dies away.",
        },
        Target = {
            "Asking da gentle spirits to watch over ya trail, {emoteTarget}, wherever it winds.",
            "May calm waters and bright stars guard ya rest tonight, {emoteTarget}.",
            "Putting ya name into a quiet blessing, {emoteTarget}—walk protected and walk free.",
        },
    },
    SMILE = {
        Solo = {
            "Sun's warm, company's fine, and da breeze is carrying nothing but good tidings today.",
            "Wearing an easy grin costs zero copper and turns half ya troubles sideways.",
            "Everything feels right in tune right now—can't help letting da warmth show.",
        },
        Target = {
            "Seeing ya in good spirits puts a real shine on my day, {emoteTarget}.",
            "Basking in a little light off ya presence, {emoteTarget}—keep being wonderful.",
            "Hard not to beam when {emoteTarget} strolls into view wid dat easy grace.",
        },
    },
    PONDER = {
        Solo = {
            "Hold da pace a second—dere's a quieter pattern hiding beneath all dis commotion.",
            "Turning dis puzzle over slow and steady; rushing a riddle only tangles da knot.",
            "Something about dis trail hums off-key, mon, and I aim to figure out why.",
        },
        Target = {
            "Been mulling over what ya said, {emoteTarget}, and da pieces are starting to chime.",
            "What's ya gut telling ya on dis one, {emoteTarget}? My mind's swimming in maybes.",
            "Give me a quiet moment, {emoteTarget}—trying to read da ripples before we leap.",
        },
    },
    TOAST = {
        Solo = {
            "Lift ya mugs high, mon—to dry boots, bold companions, and roads dat end at good inns!",
            "Here's to da stories we survived and da sweeter ones waiting past da next hill!",
            "Clink da tankards and drink deep; fortune favors folk who savor da ride.",
        },
        Target = {
            "Raising my cup straight to {emoteTarget}—may ya days stay bright and ya brew stay cold!",
            "To ya health and ya craft, {emoteTarget}; dis table shines brighter wid ya at it.",
            "Drink up wid me, {emoteTarget}—here's to smooth sailing through every storm ahead!",
        },
    },
    POINT = {
        Solo = {
            "Cast ya eyes over yonder—something worth a second look just caught da light.",
            "Right over dere, mon; don't let dat slip past while we're busy chatting.",
            "Follow where my hand aims—da trail's trying to tell us a secret.",
        },
        Target = {
            "Look sharp at {emoteTarget}—dat's who knows how to handle business wid style.",
            "Check dat spot out, {emoteTarget}—tell me ya spotted da same thing I just did!",
            "Keep ya gaze locked on {emoteTarget}, folks; something clever's about to unfold.",
        },
    },
    TRAIN = {
        Solo = {
            "Chugga-chugga down da cobblestone road! Clear da lane, 'cause dis rhythm don't brake!",
            "All aboard da smooth express, mon—next stop is wherever da revelry's loudest!",
            "Steam's up, whistle's blowing, and da whole troupe's rolling along on one beat!",
        },
        Target = {
            "Hop on behind me, {emoteTarget}—dis noisy caravan rolls straight through dull afternoons!",
            "Sound da horn wid me, {emoteTarget}, and let's rattle every tavern mug on da street!",
            "No ticket needed, {emoteTarget}; just match my stride and keep da steam rolling!",
        },
    },
    NO = {
        Solo = {
            "Nah, mon—dat beat's all crooked, and I ain't marching to it today.",
            "Pass on dat one wid a calm smile; my instincts say steer wide and stay breezy.",
            "Not dis time—some bargains look shiny till ya feel how heavy da anchor is.",
        },
        Target = {
            "Afraid I gotta wave dat off, {emoteTarget}; da spirits are shaking their heads loud.",
            "Love da nerve, {emoteTarget}, but I'm sitting dis scheme clean out.",
            "Not a chance on dis tide, {emoteTarget}—let's pick a wiser melody instead.",
        },
    },
    SURPRISE = {
        Solo = {
            "Well blow me sideways—did not see dat twist rolling in off da horizon!",
            "My heart just skipped two whole beats, mon! Now dat's how ya wake up a quiet camp.",
            "By da stars above, dat came out of nowhere faster than summer lightning!",
        },
        Target = {
            "Nearly jumped clear out of my boots dere, {emoteTarget}—smooth ambush, I'll admit!",
            "Didn't hear a single footstep from ya, {emoteTarget}; ya startled da calm right off me!",
            "Where on Azeroth did ya pop up from, {emoteTarget}? Caught me completely off-beat!",
        },
    },
}

