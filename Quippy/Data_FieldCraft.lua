local _, ns = ...

-- 275 unique in-character Azerothian RP quips for Field Craft & Adventuring Progress:
--   ns.GatherFailQuips (125): HERBALISM (18), MINING (18), SKINNING (18), LOCKPICKING (12),
--                             General (14), Attitude (9 x 5 = 45)
--   ns.QuestProgressQuips (150): Slay (30), SlayComplete (18), Collect (30),
--                                CollectComplete (18), Attitude (9 x 6 = 54)

ns.GatherFailQuips = {
    -- ===================== HERBALISM (18: 12 general + 6 target) =====================
    HERBALISM = {
        "My fingers slipped right off the stem—this flora demands a gentler touch than I have yet mastered. ({reqSkill} {reqRank})",
        "Too delicate for clumsy shears; one wrong snip and I would ruin the whole root.",
        "I tried coaxing the leaves free, yet the soil holds them tighter than my craft can answer. ({reqSkill} {reqRank})",
        "Steady now—if I yank blindly, all I will carry home is bruised mulch and sap-stained thumbs.",
        "A seasoned botanist would pluck this clean in a heartbeat; I still have meadows left to study. ({reqSkill} {reqRank})",
        "The roots twist deeper than I expected. Better to leave it intact than shred a fine bloom.",
        "Not quite ready for wilds this stubborn—my herbalist's satchel will have to wait a little longer.",
        "Even the weeds of {zone} have higher standards than my current handiwork. ({reqSkill} {reqRank})",
        "I knelt, studied the stalk, and admitted defeat before turning a rare sprig into compost.",
        "Every petal looks ready to crumble the instant my shears draw near—more practice first. ({reqSkill} {reqRank})",
        "Back to humbler blossoms for a spell; this patch in {subzone} is still beyond my craft.",
        "My trainer warned me never to force a stubborn stalk. Wise words, and infuriatingly true.",
        { req = "gatherTarget", t = "No luck with {gatherTarget} yet—its roots laugh at my unsteady shears. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "I reached for {gatherTarget}, thought better of mangling it, and stepped back." },
        { req = "gatherTarget", t = "Leave {gatherTarget} to bloom another day; my craft needs sharpening before I try again. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "That {gatherTarget} clings to the earth of {zone} like it owes me a grudge." },
        { req = "gatherTarget", t = "One day I shall harvest {gatherTarget} cleanly—today, it bests me without even trying. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "My pack stays lighter by one {gatherTarget}; clearly I have more tending to learn first." },
    },

    -- ===================== MINING (18: 12 general + 6 target) =====================
    MINING = {
        "Clang! My pick bounced clean off the stone—this seam asks for far surer strikes. ({reqSkill} {reqRank})",
        "All sparks and ringing wrists, and not a single sliver of ore to show for the swing.",
        "The rock barely chipped. Clearly this vein expects a steadier miner than I am today. ({reqSkill} {reqRank})",
        "I swung with honest grit, and the cliffside answered with a dull hum and a bruised palm.",
        "Harder stone than I bargained for—best sharpen my craft on softer seams first. ({reqSkill} {reqRank})",
        "My pickaxe is willing, my shoulders are willing, yet the ore simply refuses to budge.",
        "That strike rang halfway across {zone} and loosened nothing except my pride.",
        "Not enough skill in my swing to crack a deposit this stubborn—yet. ({reqSkill} {reqRank})",
        "Another blow like that and I will dull the pick before the rock even notices I am here.",
        "The earth of {subzone} guards its metal tightly; I need more practice at the seam. ({reqSkill} {reqRank})",
        "A true prospector reads the grain of the stone—I am still just arguing with boulders.",
        "Sparks fly, dust settles, and the vein sits untouched. Humble lessons carved in granite.",
        { req = "gatherTarget", t = "My pick glanced right off {gatherTarget}—stubborn rock! ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "That {gatherTarget} will not yield a single nugget until my swing grows far surer." },
        { req = "gatherTarget", t = "I traded three honest swings with {gatherTarget}, and {gatherTarget} won all three. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "Mark this spot in {zone}—once my craft catches up, I am coming back for {gatherTarget}." },
        { req = "gatherTarget", t = "Too dense for my current handiwork; {gatherTarget} stays locked in stone for now. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "Nothing humbles a traveler faster than a silent stare-down with unyielding {gatherTarget}." },
    },

    -- ===================== SKINNING (18: 12 general + 6 target) =====================
    SKINNING = {
        "Tougher hide than ironwood—my blade cannot find a clean seam anywhere! ({reqSkill} {reqRank})",
        "I would sooner leave the pelt whole than hack it to ribbons with an unready hand.",
        "My skinning knife just skated across the hide; this beast asks for finer craft. ({reqSkill} {reqRank})",
        "Too thick, too gnarly, and well past my current skill with the blade.",
        "No clean cut to be had here—I need more practice before tackling hides of this grade. ({reqSkill} {reqRank})",
        "A master tanner would have this pelt rolled and tied already; I barely scratched the edge.",
        "The beasts of {zone} grow sturdier coats than my craft is ready to claim. ({reqSkill} {reqRank})",
        "One slip and the whole leather ruins—better to admit my limit and move on.",
        "My knife is sharp enough; it is my technique that still needs honing. ({reqSkill} {reqRank})",
        "No sense wrecking good hide out of stubbornness. I will train on simpler game first.",
        "Even after the fight, this creature's coat in {subzone} refuses to surrender without proper skill.",
        "Not a shred to salvage cleanly—my leatherworking friends would weep if I forced the cut. ({reqSkill} {reqRank})",
        { req = "gatherTarget", t = "No clean seam on {gatherTarget}—that hide is far beyond my present skill. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "I tested my blade against {gatherTarget} and thought better of ruining a fine pelt." },
        { req = "gatherTarget", t = "Too tough for my handiwork right now; {gatherTarget} keeps its coat intact. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "One day I will skin {gatherTarget} without breaking a sweat—today is not that day." },
        { req = "gatherTarget", t = "That {gatherTarget} has a hide like cured plate; I need keener training first. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "My knife slipped right off {gatherTarget}—clearly the wilds of {zone} demand sharper craft." },
    },

    -- ===================== LOCKPICKING (12: 8 general + 4 target) =====================
    LOCKPICKING = {
        "Blast these tumblers—not a single pin will answer my pick! ({reqSkill} {reqRank})",
        "Whoever forged this mechanism clearly despised curious fingers.",
        "The ward bites back before I even find the catch; I need a lighter, surer touch. ({reqSkill} {reqRank})",
        "Careful now—push any harder and I will snap the pick clean inside the keyhole.",
        "Too intricate by half. I will need finer practice before this clasp yields. ({reqSkill} {reqRank})",
        "Click, rattle, jam—this lock in {subzone} has far too many secrets for my current craft.",
        "A master locksmith would smile and pop it open; all I earned was a sore thumb. ({reqSkill} {reqRank})",
        "Stubborn pins and clever springs—best step back before I jam the whole mechanism shut.",
        { req = "gatherTarget", t = "That {gatherTarget} refuses to budge—its tumblers outmatch my fingers for now. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "I coaxed, twisted, and listened, yet {gatherTarget} remains smugly sealed." },
        { req = "gatherTarget", t = "Not enough finesse to crack {gatherTarget} yet—time to practice on humbler clasps. ({reqSkill} {reqRank})" },
        { req = "gatherTarget", t = "Keep your secrets a while longer, {gatherTarget}; I shall return with nimbler picks." },
    },

    -- ===================== GENERAL (14: any gathering skill) =====================
    General = {
        "Still a step shy of the craft needed here—back to humbler practice first. ({reqSkill} {reqRank})",
        "My hands are willing, yet my mastery of {reqSkill} has a ways left to climb. ({reqSkill} {reqRank})",
        "No sense forcing what I have not yet learned to handle cleanly.",
        "A humbling reminder that {zone} always holds prizes just past one's current reach. ({reqSkill} {reqRank})",
        "Not today—this calls for steadier {reqSkill} than I carry at the moment.",
        "Better to walk away empty-handed than ruin fine material through impatience.",
        "I will remember this spot in {subzone} once my {reqSkill} reaches {reqRank}.",
        "Every craft has its threshold, and I just bumped my forehead right into this one. ({reqSkill} {reqRank})",
        "A little more road, a little more practice, and this will yield easily enough.",
        "My trainer back toward {hearth} would chuckle and tell me to start smaller. ({reqSkill} {reqRank})",
        "So close, yet plainly beyond my present touch in {reqSkill}.",
        "Patience—even masters once stood staring at prizes they could not yet claim. ({reqSkill} {reqRank})",
        "The wilds give nothing freely to an unready hand; fair enough.",
        "Note to self: sharpen my {reqSkill} to {reqRank} before trying my luck out here again.",
    },

    -- ===================== ATTITUDE (9 x 5 = 45) =====================
    Attitude = {
        HUMAN = {
            "Not quite within my grasp yet—honest practice will see me ready soon enough. ({reqSkill} {reqRank})",
            "A wise traveler knows when to bow to craft not yet earned, and return stronger.",
            "My skill in {reqSkill} still falls short of the mark, though patience will mend that swiftly.",
            "No shame in stepping back when the task demands finer seasoning than I hold today. ({reqSkill} {reqRank})",
            { req = "gatherTarget", t = "Well played, {gatherTarget}—you keep your prize today, until my craft catches up." },
        },

        DWARF = {
            "Ach, blasted stubborn thing! Won't budge a hair till me craft gets sharper! ({reqSkill} {reqRank})",
            "By the forge, that's tougher than stale tavern bread—need more practice first!",
            "Hmph! Fine then, keep yer prize! I'll hone me {reqSkill} and come back twice as ornery!",
            "Not a scratch on it! Feels like tryin' to carve granite with a wooden spoon! ({reqSkill} {reqRank})",
            { req = "gatherTarget", t = "Aye, laugh it up, {gatherTarget}—next time I pass through {zone}, ye're mine!" },
        },

        NIGHTELF = {
            "All craft ripens in its proper season; my hand is not yet ready for this gift. ({reqSkill} {reqRank})",
            "I step back in stillness—to force the harvest before one is prepared is to mar its grace.",
            "The wilds of {zone} counsel patience; my mastery of {reqSkill} must deepen first.",
            "Moonlight does not hurry the bud to bloom, nor shall I rush a skill still unfolding. ({reqSkill} {reqRank})",
            { req = "gatherTarget", t = "Rest undisturbed, {gatherTarget}; I shall return when my touch proves worthy." },
        },

        GNOME = {
            "Fascinating! According to my quick calculation, my {reqSkill} falls precisely short of {reqRank}!",
            "Aha! A textbook skill-threshold bottleneck! Time to recalibrate my technique on simpler specimens!",
            "Wait, wait—let me jot this down! Clearly this requires finer leverage and {reqSkill} {reqRank}!",
            "Oh, splendidly stubborn! Nothing motivates vigorous study quite like a field experiment refusing to cooperate!",
            { req = "gatherTarget", t = "Duly noted! {gatherTarget} exceeds my current tolerances—revisiting after further research!" },
        },

        SKYBORNE = {
            "How tiresome—clearly this rustic prize demands tediously specific conditioning first. ({reqSkill} {reqRank})",
            "I refuse to sully my poise wrestling with stubborn craft beneath proper refinement.",
            "Naturally I could master {reqSkill} to {reqRank} in an afternoon, were I inclined to rush.",
            "Let the common drudges strain at it; I shall return once my finesse is suitably effortless.",
            { req = "gatherTarget", t = "How impertinent of {gatherTarget} to resist a connoisseur—very well, another time." },
        },

        ORC = {
            "Gah! Thing won't budge! Me hands not smart enough for dis yet! ({reqSkill} {reqRank})",
            "Hmph. Me tried real hard, and nothing happened. Need more practice first.",
            "Stupid {reqSkill}! Why it gotta be {reqRank} just to grab dis?!",
            "Me stared at it, poked it, frowned at it—still no luck. Moving on!",
            { req = "gatherTarget", t = "Eh, {gatherTarget} too tricky for me right now. Me come back later!" },
        },

        UNDEAD = {
            "How thrilling—another humble reminder that my present {reqSkill} remains woefully inadequate. ({reqSkill} {reqRank})",
            "Refusing to yield? Admirable stubbornness. I almost respect it.",
            "Marvelous. Even inanimate prizes in {zone} find ways to disappoint me.",
            "Apparently I require {reqSkill} {reqRank} before this deigns to cooperate—what a delightful setback.",
            { req = "gatherTarget", t = "Stay untouched then, {gatherTarget}; I have eternity to sharpen my craft anyway." },
        },

        TAUREN = {
            "The land asks for a steadier hand than mine today; I shall honor its boundary. ({reqSkill} {reqRank})",
            "No hurry—when my skill in {reqSkill} grows deeper, the path will open naturally.",
            "Every craft takes slow roots before it bears fruit. Today is a day for learning.",
            "I bow my head and walk on; patience serves better than forcing an unready hand. ({reqSkill} {reqRank})",
            { req = "gatherTarget", t = "Not yet, {gatherTarget}—the winds will bring me back when my craft is ripe." },
        },

        TROLL = {
            "Nah, mon, dat ain't givin' up easy—need sharper {reqSkill} first, ya hear? ({reqSkill} {reqRank})",
            "Easy now, no rush. Dis t'ing want more practice before it play nice.",
            "Hehe, stubborn little prize in {subzone}, ain't it? Gotta train up some more.",
            "Can't force da rhythm when da hand ain't ready, mon. ({reqSkill} {reqRank})",
            { req = "gatherTarget", t = "Alright, {gatherTarget}, ya win dis round—me be back once me craft get slicker!" },
        },
    },
}

ns.QuestProgressQuips = {
    -- ===================== SLAY (30: 15 without numbers + 15 with progress) =====================
    Slay = {
        -- 15 without numbers
        "Another {questTarget} laid low—the road through {zone} breathes a little easier.",
        "One fewer {questTarget} prowling {subzone} today.",
        "Down goes {questTarget}! Mark another notch on the bounty slate.",
        "That settles one more {questTarget}; onward down the trail.",
        "Steady work—another {questTarget} answered for its trouble.",
        "Cross one more {questTarget} off the tally and keep moving.",
        "Another {questTarget} beaten back into the dust of {zone}.",
        "The writ called for {questTarget}, and I aim to deliver every mark.",
        "Catch your breath—one more {questTarget} cleared from the brush.",
        "That {questTarget} picked the wrong traveler to cross paths with.",
        "Little by little, the {questTarget} trouble in {subzone} grows thinner.",
        "Another {questTarget} dispatched cleanly—now where are the rest hiding?",
        "Honest work in rough country: one more {questTarget} accounted for.",
        { req = "partyMember", t = "Fine strike alongside me, {partyMember}—another {questTarget} down!" },
        { req = "partyMember", t = "Keep the pace, {partyMember}; that {questTarget} never stood a chance." },

        -- 15 with progress numbers ({questCur}/{questMax}, {questProgress}, or {questLeft})
        "Another {questTarget} felled—just {questLeft} left to settle the writ! ({questCur}/{questMax})",
        "Mark the tally: {questTarget} stands at {questProgress}, and my stride is only warming up.",
        "Down goes {questTarget}! Only {questLeft} remaining before we wrap this charge up.",
        "That makes {questCur} of {questMax} for {questTarget}—steady progress through {zone}.",
        "One more {questTarget} cleared from {subzone}. ({questProgress})",
        "Scratch another {questTarget} off the contract—{questLeft} left to track down!",
        "Half the battle is persistence: {questTarget} tallied at {questCur}/{questMax}.",
        "Another {questTarget} handled; {questLeft} more and I can head back toward {hearth}.",
        "Check the bounty scroll—{questTarget} now reads {questProgress}!",
        "Clean finish on {questTarget}, with only {questLeft} left on the count.",
        "Every clash counts: {questTarget} climbs to {questCur} of {questMax}.",
        "Notched the leather strap for {questTarget}—just {questLeft} more to answer for. ({questCur}/{questMax})",
        "The wilds of {zone} thin out one skirmish at a time—{questTarget} at {questProgress}.",
        { req = "partyMember", t = "Nicely done, {partyMember}! That brings {questTarget} to {questCur}/{questMax}." },
        { req = "partyMember", t = "Only {questLeft} left on {questTarget}, {partyMember}—let us finish the sweep!" },
    },

    -- ===================== SLAY COMPLETE (18: 9 without numbers + 9 with progress) =====================
    SlayComplete = {
        -- 9 without numbers
        "That was the last {questTarget}! The writ is fulfilled and {zone} is safer for it.",
        "Done and dusted—every last {questTarget} on the bounty has been answered for!",
        "Final {questTarget} felled! Time to brush the dust off and report back.",
        "The tally for {questTarget} is closed at last—a clean sweep across {subzone}!",
        "Not one {questTarget} short! That completes our charge with honor.",
        "Sheathe your steel and take a breath—the {questTarget} contract is finished!",
        "Every mark met on {questTarget}! Now let us collect our reward before dusk.",
        "That settles the final {questTarget}—onward to turn in the writ and claim a warm mug!",
        { req = "partyMember", t = "We did it, {partyMember}—not a single {questTarget} left on our ledger!" },

        -- 9 with progress numbers
        "Final blow landed—{questTarget} complete! ({questCur}/{questMax})",
        "That seals it: {questProgress} on {questTarget}! Time to claim our pay!",
        "Every last {questTarget} accounted for—{questCur} of {questMax}, signed and sealed!",
        "The bounty ledger is full: {questTarget} finished! ({questProgress})",
        "From first clash to last—{questTarget} stands complete at {questCur}/{questMax}!",
        "All {questMax} settled! The {questTarget} writ in {zone} is officially closed. ({questCur}/{questMax})",
        "Triumph! {questTarget} tallied in full ({questProgress})—let us head back while the road is clear.",
        "Zero left on the slate: {questTarget} done at {questCur}/{questMax}! Drinks toward {hearth} sound well earned.",
        { req = "partyMember", t = "Cheers to solid teamwork, {partyMember}—{questTarget} finished clean! ({questCur}/{questMax})" },
    },

    -- ===================== COLLECT (30: 15 without numbers + 15 with progress) =====================
    Collect = {
        -- 15 without numbers
        "Tucked fresh {questTarget} safely into my satchel—every piece counts.",
        "Aha, {questTarget}! Straight into the bundle before it gets lost in the brush.",
        "My pack grows a shade heavier with {questTarget}, and my errand a step shorter.",
        "Brushed the dirt off some {questTarget} and stowed it neatly away.",
        "Another find of {questTarget}—the folk waiting on this delivery will be pleased.",
        "Into the pouch goes {questTarget}; slow and steady fills the order.",
        "Secured more {questTarget} out here in {zone}—keep sharp eyes on the ground.",
        "Carefully wrapped {questTarget} and cinched the pack strap tight.",
        "Good fortune smiles in {subzone}—that is more {questTarget} secured for the commission.",
        "One more parcel of {questTarget} stowed where the rain cannot spoil it.",
        "Nothing quite beats the weight of {questTarget} settling into a travel bag.",
        "Found what we came looking for: {questTarget}, safely claimed.",
        "Another bit of {questTarget} checked off the supply list—onward!",
        { req = "partyMember", t = "Look sharp, {partyMember}—just stowed away more {questTarget}!" },
        { req = "partyMember", t = "Our search pays off, {partyMember}; got {questTarget} packed away." },

        -- 15 with progress numbers
        "Stowed {questTarget} in the satchel—just {questLeft} left to gather! ({questCur}/{questMax})",
        "Pack check: {questTarget} now stands at {questProgress}.",
        "Secured more {questTarget}; only {questLeft} remaining before the bundle is full!",
        "That puts {questTarget} at {questCur} of {questMax}—steady scavenging through {zone}.",
        "Tucked {questTarget} away neatly. ({questProgress})",
        "Closer by the parcel: {questLeft} left to track down for {questTarget}!",
        "My satchel is filling nicely—{questTarget} tallied at {questCur}/{questMax}.",
        "Another piece of {questTarget} secured; {questLeft} more and I can head back toward {hearth}.",
        "Counted twice to be sure—{questTarget} now reads {questProgress}!",
        "Wrapped up more {questTarget}, leaving only {questLeft} short of the full order.",
        "Supply ledger updated: {questTarget} climbs to {questCur} of {questMax}.",
        "A welcome find in {subzone}: {questTarget} secured, {questLeft} to go! ({questCur}/{questMax})",
        "Bit by bit the order comes together—{questTarget} at {questProgress}.",
        { req = "partyMember", t = "Making brisk time, {partyMember}—my count for {questTarget} is up to {questCur}/{questMax}." },
        { req = "partyMember", t = "Just {questLeft} more needed for {questTarget}, {partyMember}; we are nearly packed!" },
    },

    -- ===================== COLLECT COMPLETE (18: 9 without numbers + 9 with progress) =====================
    CollectComplete = {
        -- 9 without numbers
        "That is the final piece of {questTarget}! Cinch the pack shut—we are ready to deliver!",
        "Every last bit of {questTarget} gathered and accounted for! Time to turn the order in.",
        "Bundle tied tight—we have all the {questTarget} requested from {zone}!",
        "Not a scrap short! The supply of {questTarget} is complete at last.",
        "My satchel is full to the brim with {questTarget}—let us trade this weight for honest coin!",
        "The search in {subzone} is over: every last {questTarget} sits safely in my pack!",
        "Order filled in full! Whoever asked for {questTarget} owes me a sturdy reward.",
        "Last parcel stowed—the {questTarget} commission is wrapped up and ready for handoff!",
        { req = "partyMember", t = "Pack it in, {partyMember}—we have every bit of {questTarget} we came for!" },

        -- 9 with progress numbers
        "Final parcel tucked away—{questTarget} complete! ({questCur}/{questMax})",
        "Counted and confirmed: {questProgress} on {questTarget}! Ready to deliver!",
        "Every last {questTarget} secured—{questCur} of {questMax}, strapped tight for the road!",
        "The supply tally is full: {questTarget} finished! ({questProgress})",
        "Satchel brimming and commission met—{questTarget} stands at {questCur}/{questMax}!",
        "All {questMax} gathered! No more scouring {zone} for {questTarget}. ({questCur}/{questMax})",
        "Order complete ({questProgress})! Time to haul this {questTarget} back and lighten my pack.",
        "Zero left on the list: {questTarget} done at {questCur}/{questMax}! Next stop, warm hearth and fair pay.",
        { req = "partyMember", t = "All packed up, {partyMember}—{questTarget} reached {questCur}/{questMax}!" },
    },

    -- ===================== ATTITUDE (9 x 6 = 54) =====================
    Attitude = {
        HUMAN = {
            "One more {questTarget} answered for—steady duty sees every charge through.",
            "Marked another tally beside {questTarget}; honest work never goes to waste.",
            "Progress across {zone} comes step by step—{questTarget} settles closer to completion.",
            "That brings our count on {questTarget} to {questCur}/{questMax}; let us keep a stout pace!",
            "Only {questLeft} remaining for {questTarget}—nearly ready to report back with pride.",
            "A faithful ledger never lies: {questTarget} now stands cleanly at {questProgress}!",
        },

        DWARF = {
            "Hah! Chalk another one up for {questTarget}—now we're makin' proper headway!",
            "Aye, that's {questTarget} handled clean! Nothin' beats honest sweat on the trail!",
            "Another mark for {questTarget} in the books—keeps the blood warm out here in {zone}!",
            "Look at that tally: {questTarget} up to {questCur}/{questMax}! Almost time for a mug!",
            "Just {questLeft} left on {questTarget}, folks—let's polish it off before supper!",
            "By the forge, {questTarget} sits at {questProgress} already! We'll be done in no time!",
        },

        NIGHTELF = {
            "Another quiet step along the path—{questTarget} is duly accounted for.",
            "With measured grace, the charge concerning {questTarget} draws nearer its close.",
            "Neither hurried nor faltering, I mark another measure of {questTarget} in {zone}.",
            "The tally for {questTarget} turns softly onward—{questCur} of {questMax} fulfilled.",
            "Only {questLeft} remain upon the {questTarget} trail before stillness returns.",
            "Beneath watchful skies, our work with {questTarget} reaches {questProgress}.",
        },

        GNOME = {
            "Splendid! Let me jot down another confirmed increment for {questTarget}!",
            "Aha! Empirical proof of momentum—{questTarget} advances right on schedule!",
            "Cross-checking my field notes: {questTarget} logged neatly with zero wasted motion!",
            "Magnificent efficiency! {questTarget} just ticked up to {questCur}/{questMax}!",
            "Quick calculation—only {questLeft} remaining on {questTarget}! Virtually finished!",
            "Look at that tidy curve of progress: {questTarget} officially stands at {questProgress}!",
        },

        SKYBORNE = {
            "Naturally, {questTarget} proceeds with the effortless polish one expects of my caliber.",
            "Do record another refined triumph regarding {questTarget}—tedious work, yet impeccably done.",
            "How fortunate for {zone} that someone of taste condescended to handle {questTarget}.",
            "Observe the cadence of true distinction: {questTarget} now rests at {questCur}/{questMax}.",
            "Merely {questLeft} left concerning {questTarget}—then I may return to civilized company.",
            "Immaculate pacing, as ever: {questTarget} stands neatly at {questProgress}.",
        },

        ORC = {
            "Ha! One more {questTarget} done! Me makin' real good time!",
            "Check dat off da list—{questTarget} taken care of!",
            "Keep goin'! Another {questTarget} settled out here in {zone}!",
            "Look! Me counted on me fingers—{questTarget} is at {questCur}/{questMax} now!",
            "Only {questLeft} left for {questTarget}! Almost done wit dis job!",
            "Big progress! {questTarget} up to {questProgress}, easy peasy!",
        },

        UNDEAD = {
            "Marvelous. Another thrilling milestone achieved for {questTarget}.",
            "Do add another dreary checkmark beside {questTarget}—my enthusiasm is practically palpable.",
            "One step closer to concluding this little errand over {questTarget} in {zone}.",
            "Rejoice, I suppose—{questTarget} now crawls to {questCur}/{questMax}.",
            "A mere {questLeft} left on {questTarget} before someone hands me coin for my trouble.",
            "Look how swiftly the hours fly: {questTarget} stands at {questProgress}.",
        },

        TAUREN = {
            "Steady footsteps bring us closer—another measure of {questTarget} is done.",
            "With quiet patience, the work of {questTarget} moves forward across {zone}.",
            "Honest effort bears honest fruit; {questTarget} is duly marked upon the tally.",
            "Step by calm step, {questTarget} now stands at {questCur} of {questMax}.",
            "Only {questLeft} remain for {questTarget}; there is no need to rush the trail.",
            "The wind carries good tidings—our task with {questTarget} reaches {questProgress}.",
        },

        TROLL = {
            "Heh, smooth work, mon—another {questTarget} squared away nice an' easy!",
            "Ya see dat? {questTarget} comin' along real sweet out here in {zone}!",
            "Mark it down, mon—one more {questTarget} handled wit proper style!",
            "Check da count, mon: {questTarget} sittin' pretty at {questCur}/{questMax}!",
            "Just {questLeft} left on {questTarget}, den we kick back an' collect da shiny!",
            "Easy rhythm, good fortune—{questTarget} rollin' right along at {questProgress}!",
        },
    },
}

-- =========================================================================
-- 3. QUEST READY TO TURN IN QUIPS ({questTitle}, optional {questTurnIn})
-- =========================================================================
ns.QuestReadyQuips = {
    WithDest = {
        { req = { "questTitle", "questTurnIn" }, t = "That wraps up '{questTitle}'—time to head back to {questTurnIn} and claim what we earned!" },
        { req = { "questTitle", "questTurnIn" }, t = "Pack it up! '{questTitle}' is finished, and {questTurnIn} will be glad to hear the news." },
        { req = { "questTitle", "questTurnIn" }, t = "Every last mark checked off for '{questTitle}'—onward to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "Job well done on '{questTitle}'. Let us pay a visit to {questTurnIn} before our boots cool." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is settled at last—{questTurnIn} owes us a hearty reward!" },
        { req = { "questTitle", "questTurnIn" }, t = "That should satisfy {questTurnIn} for '{questTitle}'—no more roaming {zone} for this one!" },
        { req = { "questTitle", "questTurnIn" }, t = "Finished '{questTitle}' cleanly—time to bring word back to {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "One fewer errand on my shoulders: '{questTitle}' is ready to report to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "I reckon {questTurnIn} has been waiting patiently on '{questTitle}'—let us not keep them." },
        { req = { "questTitle", "questTurnIn" }, t = "All set on '{questTitle}'! Turning my stride back toward {questTurnIn}." },
        { req = { "questTitle", "questTurnIn" }, t = "Nothing beats finishing '{questTitle}' and marching back to {questTurnIn} with good news." },
        { req = { "questTitle", "questTurnIn" }, t = "'{questTitle}' is done and dusted—time to collect our due from {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "That closes the ledger on '{questTitle}'. Next stop: {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn" }, t = "Hope {questTurnIn} has a generous pouch ready—'{questTitle}' is finally complete!" },
        { req = { "questTitle", "questTurnIn" }, t = "Mission accomplished on '{questTitle}'—back we go to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn", "partyMember" }, t = "We did it, {partyMember}! '{questTitle}' is ready to bring back to {questTurnIn}!" },
        { req = { "questTitle", "questTurnIn", "partyMember" }, t = "Smooth work on '{questTitle}', {partyMember}—shall we swing back to {questTurnIn}?" },
        { req = { "questTitle", "questTurnIn" }, t = "My pack is ready and '{questTitle}' is complete—{questTurnIn}, here we come!" },
    },
    General = {
        { req = "questTitle", t = "That settles '{questTitle}' at last—time to report back and claim our reward!" },
        { req = "questTitle", t = "'{questTitle}' is finally complete! Always a fine feeling turning the road toward home." },
        { req = "questTitle", t = "Every task for '{questTitle}' is finished—no more chasing shadows across {zone} for this errand!" },
        { req = "questTitle", t = "Done with '{questTitle}'! Time to trade muddy boots for a hard-earned reward." },
        { req = "questTitle", t = "That closes the book on '{questTitle}'—let us go turn in our proof!" },
        { req = "questTitle", t = "One more promise kept in {zone}: '{questTitle}' is ready to hand in." },
        { req = "questTitle", t = "Finished '{questTitle}' in one piece—my favorite part of any contract is collecting the coin." },
        { req = "questTitle", t = "All done with '{questTitle}'! Time to head back and see what reward awaits." },
        { req = { "questTitle", "partyMember" }, t = "That wraps up '{questTitle}', {partyMember}—ready to head back and turn it in?" },
        { req = "questTitle", t = "Another deed accomplished in {subzone}—'{questTitle}' is ready to report!" },
    },
    Attitude = {
        HUMAN = {
            { req = { "questTitle", "questTurnIn" }, t = "Word kept and duty done—'{questTitle}' is ready to bring back to {questTurnIn}." },
            { req = { "questTitle", "questTurnIn" }, t = "That settles '{questTitle}' with honor. Let us report to {questTurnIn}!" },
            { req = "questTitle", t = "A promise fulfilled: '{questTitle}' is complete and ready to report." },
        },
        DWARF = {
            { req = { "questTitle", "questTurnIn" }, t = "Aye, '{questTitle}' is all wrapped up! Let's march back ta {questTurnIn} an' collect our coin!" },
            { req = { "questTitle", "questTurnIn" }, t = "Granite-solid work on '{questTitle}'! {questTurnIn} better have a fresh mug waitin'!" },
            { req = "questTitle", t = "Hoo! '{questTitle}' is done an' dusted—time ta cash in an' wet the whistle!" },
        },
        NIGHTELF = {
            { req = { "questTitle", "questTurnIn" }, t = "Our task in '{questTitle}' is fulfilled; let us carry word back to {questTurnIn}." },
            { req = { "questTitle", "questTurnIn" }, t = "Quietly and cleanly, '{questTitle}' is complete—{questTurnIn} awaits our return." },
            { req = "questTitle", t = "Balance is restored for '{questTitle}'; we may now return in peace." },
        },
        GNOME = {
            { req = { "questTitle", "questTurnIn" }, t = "Splendid! '{questTitle}' hit one hundred percent completion—off to {questTurnIn} for our well-deserved compensation!" },
            { req = { "questTitle", "questTurnIn" }, t = "Check, check, and check! '{questTitle}' is all wrapped up—let's report our findings to {questTurnIn}!" },
            { req = "questTitle", t = "Aha! '{questTitle}' is thoroughly solved—time to go collect our reward!" },
        },
        SKYBORNE = {
            { req = { "questTitle", "questTurnIn" }, t = "Cleanly settled—'{questTitle}' is finished, and fair winds point us back to {questTurnIn}." },
            { req = { "questTitle", "questTurnIn" }, t = "With '{questTitle}' behind us, let us glide smoothly back to {questTurnIn}." },
            { req = "questTitle", t = "Another errand deftly resolved—'{questTitle}' is ready for its reward." },
        },
        ORC = {
            { req = { "questTitle", "questTurnIn" }, t = "Ha! '{questTitle}' is conquered! Let us stride back to {questTurnIn} and claim our spoils!" },
            { req = { "questTitle", "questTurnIn" }, t = "The work for '{questTitle}' is done in blood and iron—onward to {questTurnIn}!" },
            { req = "questTitle", t = "Victory on '{questTitle}'! Time to report back and seek the next challenge!" },
        },
        UNDEAD = {
            { req = { "questTitle", "questTurnIn" }, t = "How wonderfully tidy—'{questTitle}' is finished. Shall we go collect our due from {questTurnIn}?" },
            { req = { "questTitle", "questTurnIn" }, t = "At last, '{questTitle}' is off my hands. Let us see what {questTurnIn} considers fair payment." },
            { req = "questTitle", t = "Another dreary errand crossed off—'{questTitle}' is ready to be turned in." },
        },
        TAUREN = {
            { req = { "questTitle", "questTurnIn" }, t = "Our duty for '{questTitle}' is complete; let us walk back to {questTurnIn} with quiet pride." },
            { req = { "questTitle", "questTurnIn" }, t = "The trail for '{questTitle}' leads homeward now—{questTurnIn} will welcome our news." },
            { req = "questTitle", t = "Peacefully finished: '{questTitle}' is ready to bring back to those who asked." },
        },
        TROLL = {
            { req = { "questTitle", "questTurnIn" }, t = "Ey, '{questTitle}' be all done, mon! Time to stroll back to {questTurnIn} an' get paid!" },
            { req = { "questTitle", "questTurnIn" }, t = "Smooth work on '{questTitle}', yeah—let's go see what {questTurnIn} got waitin' for us!" },
            { req = "questTitle", t = "Heh, '{questTitle}' is wrapped up nice an' neat—time to go collect de reward, mon!" },
        },
    },
}

-- =========================================================================
-- 4. ACCURATE TIME-OF-DAY & ZONE ATMOSPHERE CHILL QUIPS
--    (Woven naturally into Campfires, Sleeping Bags, Docks/Boats, Long Rides & Flights/Bats!)
-- =========================================================================
ns.AtmosphereQuips = {
    -- Server time-of-day (100% accurate via GetGameTime!)
    DAWN = {
        "First pale gold of dawn creeping over {zone}—finest hour of the day to take a quiet breath.",
        "The morning chill is lifting off {subzone} just as the sky warms—hard to rush an hour like this.",
        "Dawn light makes even the roughest trails of {zone} look peaceful for a little while.",
        "Nothing quite like watching the sun climb slowly above {zone} before the road grows busy.",
        "Crisp early air and pale dawn skies over {subzone}—a grand omen for the miles ahead.",
        "The world feels half asleep at daybreak here in {zone}; no better time to linger in peace.",
    },
    DUSK = {
        "Amber dusk settling across {zone}—every shadow stretches long and the evening breeze turns cool.",
        "Daylight is folding softly over {subzone}; finest hour in Azeroth to slow down and watch the sky.",
        "That quiet purple light at sunset in {zone} always makes a long journey feel worthwhile.",
        "Evening air drifting across {subzone} carries the scent of woodsmoke and coming stars.",
        "As the sun slips behind the ridges of {zone}, the hurry drains right out of the road.",
        "Dusk paints {zone} in copper and violet—hard not to pause and take it in.",
    },
    NIGHT = {
        "Clear night air and a wide canopy of stars over {zone}—peaceful enough to forget every blade we drew today.",
        "The night wind through {subzone} carries a calm hush you never hear at noon.",
        "Nothing slows a restless mind quite like starlight gleaming down across {zone}.",
        "Late hour, cool air, and quiet shadows stretching across {subzone}—no need to hurry the night away.",
        "Under a dark Azerothian sky like this, {zone} feels twice as vast and half as noisy.",
        "The stars above {zone} keep steady watch while travelers rest their heels below.",
    },
    -- True zone climate / atmosphere (always accurate to the biome of {zone}!)
    SNOW = {
        "Crisp mountain frost hangs in the air of {zone}—makes every warm cloak and hearth twice as welcome.",
        "Biting alpine air up here in {zone}; you can see every breath drift off into the white hush.",
        "Snow-laden winds across {subzone} have a sharp chill, yet the stillness is pure magic.",
        "Nothing makes a traveler appreciate warm coals or thick wool like the cold winds of {zone}.",
        "Frost glitters over every ridge of {zone}—cold on the nose, clear on the mind.",
    },
    DESERT = {
        "Dry desert air shimmers across {zone}—best keep a full waterskin and a steady pace.",
        "Warm sand-scented wind sweeping through {subzone}; even the horizon seems to ripple in the heat.",
        "The sun-baked air of {zone} slows every footstep down to a patient desert rhythm.",
        "Not a drop of dampness in the breeze across {zone}—dry heat, wide skies, and endless sand.",
        "Hot gusts carry red dust across {subzone}, yet the open desert sky has a quiet grandeur all its own.",
    },
    SWAMP = {
        "Cool marsh mist curls lazily around {subzone}—damp on the cloak, yet oddly hushed and atmospheric.",
        "Heavy twilight air and drifting fog hang low over {zone}; keep your lantern bright and your footing sure.",
        "The damp, mossy breeze of {zone} smells of rain-soaked bark and old secrets.",
        "Mist clings to the hollows of {subzone} like a woolen blanket—quiet, eerie, and calm.",
        "Damp air and hushed shadows across {zone} make a warm fire or dry bedroll feel like pure luxury.",
    },
    JUNGLE = {
        "Warm tropical air hums through {zone}, thick with sea breeze, broad leaves, and distant birdsong.",
        "Humid jungle winds drift lazily through {subzone}—heavy on the armor, rich with wild green scent.",
        "The sultry air of {zone} practically begs a traveler to slow down and catch a shady breeze.",
        "Lush, sun-warmed air hangs over {subzone}, carrying the tang of fern and warm earth.",
        "Even the breeze through {zone} moves at an unhurried tropical drift.",
    },
    COAST = {
        "Salty sea air rolls cleanly off the water into {subzone}—nothing clears a traveler's head faster.",
        "Brisk ocean breeze and the distant hush of waves along {zone}—pure balm for tired boots.",
        "You can taste the salt spray on the wind here in {subzone}; finest air in all Azeroth.",
        "Cool coastal gusts sweep off the tides of {zone}, carrying the cry of gulls and open horizons.",
        "Sea breeze on the face and wide water beyond {subzone}—hard to stay hurried by the shore.",
    },
    FOREST = {
        "Clean pine-scented air drifts softly through {zone}, cool beneath the canopy.",
        "Gentle woodland breeze rustles the boughs over {subzone}—peaceful enough to linger an extra hour.",
        "Fresh green air and dappled light across {zone} make every slow mile feel like a gift.",
        "The quiet hum of wind through the trees of {subzone} settles even the sharpest road-weariness.",
        "Sweet forest air in {zone}—no city hall in Azeroth smells half this fine.",
    },
}
