-- Boss tactics for Classic dungeons and raids.
-- Written for Codex of Azeroth. Spell IDs taken from AzerothCore (GPL-2) boss scripts;
-- the text is our own.
local _, journal = ...
journal.tactics = journal.tactics or {}

local function A(spell, tags, text, name, icon)
    local list = {}
    for key in (tags or ""):gmatch("%S+") do list[#list + 1] = key end
    return { spell = spell, tags = list, text = text, name = name, icon = icon }
end
local function H(title) return { header = title } end
local T = journal.tactics


-- Molten Core
T.MCLucifron = {
    summary = "Lucifron fights with two Flamewaker Protectors who mind-control players with Dominate Mind and Cleave. Kill the Protectors first, then Lucifron. Lucifron's Curse doubles mana and rage costs; Impending Doom deals heavy damage after 10 seconds unless dispelled. Shadow Shock hits players near him.",
    tank = "Three tanks: one per Protector, pulled apart, and one on Lucifron.",
    healer = "Dispel Impending Doom before it ends. Polymorph or crowd-control mind-controlled players.",
    dps = "Kill the Protectors first. Mages and druids remove Lucifron's Curse.",
    abilities = {
        H("Lucifron"),
        A(19702, "magic", "Heavy shadow damage after 10 seconds. Dispel it."),
        A(19703, "curse", "Doubles mana and rage costs. Remove it."),
        A(20603, "healer", "Shadow damage to players near him."),
        H("Flamewaker Protector"),
        A(20604, "important", "Mind controls a player."),
    },
}
T.MCMagmadar = {
    summary = "Magmadar is a core hound. Panic fears everyone nearby every 30 seconds; Fear Ward the tank and drop Tremor Totems. He frenzies often; hunters Tranquilizing Shot it off. Lava Bomb leaves fire on the ground; move out. Magma Spit burns players near him.",
    tank = "Hold him with your back to a wall so the fear doesn't take you far. Fear Ward helps.",
    healer = "Stay out of Panic range if you can. Move out of Lava Bombs.",
    dps = "Hunters remove Frenzy with Tranquilizing Shot. Melee step out of fire.",
    abilities = {
        A(19408, "important", "Fears everyone nearby."),
        A(19451, "enrage", "Frenzy. Remove it with Tranquilizing Shot."),
        A(19411, "deadly", "Fire on the ground. Move out."),
        A(19449, "healer", "Fire damage to players near him."),
    },
}
T.MCGehennas = {
    summary = "Gehennas fights with two Flamewakers. Gehennas' Curse lowers healing received by 75%; remove it from the tank first. Rain of Fire lands on the raid: move out. Kill the Flamewakers first, then Gehennas.",
    tank = "Three tanks: one per Flamewaker and one on Gehennas.",
    healer = "Decursing matters: Gehennas' Curse makes healing almost useless.",
    dps = "Kill the Flamewakers, then Gehennas. Step out of Rain of Fire.",
    abilities = {
        A(19716, "curse", "Lowers healing received by 75%. Remove it."),
        A(19717, "deadly", "Rain of Fire on the raid. Move out."),
        A(19728, "healer", "Shadow bolt on a random player."),
    },
}
T.MCGarr = {
    summary = "Garr comes with eight Firesworn. When a Firesworn dies it erupts, damaging players near it, and Garr grows stronger. Warlocks banish the Firesworn or off-tanks hold them away. Antimagic Pulse removes buffs from players near him; Magma Shackles slow them. Kill Garr, then the Firesworn away from the raid, or the other way round.",
    tank = "Tank Garr away from the Firesworn. Off-tanks hold Firesworn apart.",
    healer = "Rebuff after Antimagic Pulse. Firesworn explosions hurt melee.",
    dps = "Warlocks banish the Firesworn. Kill Firesworn away from melee.",
    abilities = {
        H("Garr"),
        A(19492, "important", "Removes buffs from players near him."),
        A(19496, "magic", "Slows players near him."),
        A(19516, "enrage", "Frenzy when a Firesworn dies."),
        H("Firesworn"),
        A(19497, "deadly", "Explodes on death. Kill them away from the raid."),
        A(23487, "important", "Firesworn far from Garr gain damage."),
    },
}
T.MCShazzrah = {
    summary = "Shazzrah blinks to a random player and casts Arcane Explosion; the tank must pick him up again quickly. Shazzrah's Curse doubles magic damage taken; remove it. Counterspell locks casters, and Magic Grounding is a buff to purge.",
    tank = "After each blink, taunt him back. Stay close to the raid.",
    healer = "Arcane Explosion hurts everyone near him after a blink.",
    dps = "Remove the curse. Purge Magic Grounding.",
    abilities = {
        A(23138, "important", "Teleports to a random player."),
        A(19712, "deadly", "Arcane explosion around him."),
        A(19713, "curse", "Doubles magic damage taken. Remove it."),
        A(19715, "important", "Counterspell interrupts casters."),
        A(19714, "magic", "Magic grounding buff. Purge it."),
    },
}
T.MCGeddon = {
    summary = "Baron Geddon's Living Bomb marks a player who explodes after a delay, damaging everyone near them: run away from the raid. Inferno damages everyone near him; melee run out. Ignite Mana burns mana from everyone; dispel it. At the end he casts Armageddon.",
    tank = "Move away from Inferno and come back.",
    healer = "Dispel Ignite Mana. Heal Living Bomb targets after they explode.",
    dps = "With Living Bomb, run away from everyone.",
    abilities = {
        A(20475, "deadly", "Living Bomb explodes after a delay. Run away from the raid."),
        A(19695, "deadly", "Inferno: fire damage around him. Melee run out."),
        A(19659, "magic", "Burns mana and deals damage. Dispel it."),
        A(20478, "deadly", "Armageddon at low health."),
    },
}
T.MCGolemagg = {
    summary = "Golemagg the Incinerator has two Core Ragers who can't die while he lives; tank them away from him. Magma Splash stacks on his tank, lowering armor, so tanks swap. Pyroblast hits random players. Below 10% he casts Earthquake on melee.",
    tank = "Two tanks swap on Golemagg; one or two tanks hold the Core Ragers away.",
    healer = "Magma Splash stacks make tank damage climb. Pyroblast on random players.",
    dps = "Ignore the Core Ragers. At 10%, melee step away from Earthquake.",
    abilities = {
        A(13879, "tank", "Stacking armor reduction on the tank."),
        A(20228, "healer", "Pyroblast on a random player."),
        A(19798, "important", "Earthquake at 10%. Melee move out."),
        A(20556, "tank", "Core Ragers take less damage near him."),
    },
}
T.MCSulfuron = {
    summary = "Sulfuron Harbinger fights with four Flamewaker Priests. The priests heal each other and Sulfuron with Dark Mending, and cast Shadow Word: Pain and Immolate on players. Kill the priests one at a time and interrupt every Dark Mending. Sulfuron himself uses Inspire to speed up nearby allies, Hand of Ragnaros to knock players down, Flame Spear on random players and Demoralizing Shout.",
    tank = "A main tank holds Sulfuron away from the priests; off-tanks pick up a priest each so they can be killed apart from each other.",
    healer = "Dispel Shadow Word: Pain and Immolate. Hand of Ragnaros stuns players near him.",
    dps = "Interrupt Dark Mending every time. Kill priests one by one, then Sulfuron.",
    abilities = {
        H("Sulfuron Harbinger"),
        A(19779, "important", "Inspires allies to attack much faster."),
        A(19780, "tank", "Knocks down and stuns players near him."),
        A(19781, "healer", "Flame spear at a random player and those near them."),
        A(19778, "tank", "Lowers attack power of players near him."),
        H("Flamewaker Priest"),
        A(19775, "interrupt", "Heals an ally for a large amount. Interrupt."),
        A(19776, "magic", "Shadow damage over time on a player."),
        A(20294, "magic", "Fire damage over time on a player."),
    },
}
T.MCMajordomo = {
    summary = "Majordomo Executus can't be attacked himself; you win by killing his eight guards: four Flamewaker Elites and four Flamewaker Healers. He periodically shields them with Magic Reflection (casters stop) or Damage Shield (melee stop). He teleports a random player, or his tank, into the fire pit; run back out. Polymorph or shackle some adds early: once half are dead, the rest become immune to polymorph, and each death makes the rest stronger. The last one becomes a champion.",
    tank = "Off-tanks hold the Elites spread out. If you are teleported into the pit, run out and pick your add back up.",
    healer = "Elites cast Blast Wave and Fire Blast; healers cast Shadow Shock. Heal teleported players in the pit.",
    dps = "Kill healers first (their heals stretch the fight), then elites. Watch the shields: casters stop on Magic Reflection, melee on Damage Shield.",
    abilities = {
        A(20619, "important", "Reflects spells on all guards. Casters stop."),
        A(21075, "important", "Damage shield on all guards. Melee stop."),
        A(20618, "important", "Teleports a random player into the fire pit."),
        A(20534, "tank", "Teleports his target into the fire pit."),
        A(21087, "important", "When half the guards are dead the rest can't be polymorphed."),
        A(21086, "enrage", "Each guard death encourages the others."),
        A(20229, "healer", "Elites' blast wave around them."),
    },
}
T.MCRagnaros = {
    summary = "Ragnaros stands in lava and can't be moved. Every 30 seconds Wrath of Ragnaros knocks back everyone in melee range; a second tank takes over while the first runs back. Elemental Fire burns the tank. Lava Burst geysers hit random players; Magma Blast is cast on the raid if nobody is in melee. After three minutes he submerges and eight Sons of Flame appear; they drain mana. Kill them all within 90 seconds or he comes back early.",
    tank = "Two or three tanks in melee; whoever is not knocked back picks him up after Wrath.",
    healer = "Elemental Fire is a heavy burn on the tank. Stay away from the Sons of Flame and at range from geysers.",
    dps = "Melee step out before Wrath of Ragnaros if your threat is high. Kill the Sons of Flame fast during submerge.",
    abilities = {
        A(20566, "important", "Knocks back everyone in melee range."),
        A(19773, "tank", "Fire damage over time on the tank."),
        A(21908, "deadly", "Lava geysers at random players."),
        A(20565, "deadly", "Cast on the raid when nobody is in melee."),
        A(21108, "dps", "At three minutes he submerges and Sons of Flame appear."),
    },
}

-- Blackwing Lair
T.BWLRazorgore = {
    summary = "Phase 1: a player controls Razorgore through the Orb of Domination and destroys the 30 dragon eggs while Blackwing Legionnaires, Mages and Death Talon Dragonspawn stream in from the doors. Tank and kill them. Phase 2: when all eggs are gone, Razorgore turns on the raid: Fireball Volley, Conflagration and War Stomp.",
    tank = "Phase 1: tank the adds at the doors. Phase 2: hold Razorgore; Conflagration makes you lose control.",
    healer = "Constant add damage. Phase 2: Fireball Volley hits everyone.",
    dps = "Kill adds as they come. Phase 2: burn Razorgore.",
    abilities = {
        A(19832, "important", "Control Razorgore to destroy eggs."),
        A(19873, "important", "Razorgore destroys an egg."),
        A(22425, "healer", "Fireball volley at the raid."),
        A(23023, "important", "Conflagration on the tank."),
        A(24375, "important", "War stomp around him."),
    },
}
T.BWLVaelastrasz = {
    summary = "A DPS race. Essence of the Red gives everyone huge regeneration. Burning Adrenaline is put on a random mana user, and on the tank every 45 seconds: after 20 seconds they explode, hitting everyone near them, and die. Run away from the raid. Tanks rotate. Flame Breath, Fire Nova, Tail Sweep.",
    tank = "Several tanks rotate as each one gets Burning Adrenaline.",
    healer = "Mana is not a problem; heal the tank. Stay away from the bomb target.",
    dps = "With Burning Adrenaline, run away. Burn him fast.",
    abilities = {
        A(18173, "deadly", "Burning adrenaline: explode and die after 20 seconds."),
        A(23513, "important", "Essence of the Red gives regeneration."),
        A(23461, "tank", "Flame breath in front."),
        A(23462, "healer", "Fire nova around him."),
        A(15847, "important", "Tail sweep behind."),
    },
}
T.BWLLashlayer = {
    summary = "After the Suppression Room, Broodlord Lashlayer waits at the end of the corridor. Mortal Strike lowers healing on the tank, Knock Away throws the tank back and lowers threat, Blast Wave hits everyone close, and Cleave hits in front. Two tanks stay high on threat; tank him in the corner so knockbacks don't throw the tank far.",
    tank = "Two tanks build threat; the second taunts after Knock Away. Stand with your back to a wall.",
    healer = "Mortal Strike lowers healing on the tank, so heal ahead of it.",
    dps = "Ranged stand back from Blast Wave; melee stay behind him.",
    abilities = {
        A(24573, "tank", "Mortal strike reduces healing on the tank."),
        A(25778, "tank", "Knocks the tank back and lowers threat."),
        A(23331, "important", "Blast wave around him."),
        A(26350, "tank", "Cleave in front of him."),
    },
}
T.BWLFiremaw = {
    summary = "Firemaw's Flame Buffet stacks on everyone in line of sight, raising fire damage taken. Players step behind a pillar to let stacks fall off. Wing Buffet knocks back the front and lowers threat, so tanks rotate. Shadow Flame hits in a cone in front; wear an Onyxia Scale Cloak or it can kill.",
    tank = "Two or three tanks rotate after each Wing Buffet. Onyxia Scale Cloak is required.",
    healer = "Flame Buffet stacks on you too. Step out of line of sight when you have too many.",
    dps = "Melee and ranged break line of sight when stacks get high, then come back.",
    abilities = {
        A(23341, "important", "Stacking fire damage on everyone in sight."),
        A(23339, "tank", "Knocks back and lowers threat."),
        A(22539, "deadly", "Shadow flame in front. Onyxia Scale Cloak protects."),
    },
}
T.BWLEbonroc = {
    summary = "Ebonroc's Shadow of Ebonroc on the tank heals him every time that tank hits. Taunt swap immediately so he isn't healed. Shadow Flame hits in front (Onyxia Scale Cloak), and Wing Buffet knocks back.",
    tank = "Two tanks; the other taunts when Shadow of Ebonroc lands, then swap back when it fades.",
    healer = "Shadow Flame hits the front; keep the tank up.",
    dps = "Stay behind or at his sides.",
    abilities = {
        A(23340, "tank", "Heals Ebonroc when he hits that tank. Swap."),
        A(22539, "deadly", "Shadow flame in front."),
        A(23339, "tank", "Knocks back and lowers threat."),
    },
}
T.BWLFlamegor = {
    summary = "Flamegor frenzies often; hunters Tranquilizing Shot it off at once, or he deals more damage and casts Fire Nova. Shadow Flame in front, Wing Buffet knocks back.",
    tank = "Wear an Onyxia Scale Cloak and rotate tanks after Wing Buffet.",
    healer = "Fire Nova hits the raid during Frenzy.",
    dps = "Hunters: set up a Tranquilizing Shot rotation. Others stay at his sides.",
    abilities = {
        A(23342, "enrage", "Frenzy. Remove with Tranquilizing Shot."),
        A(22539, "deadly", "Shadow flame in front."),
        A(23339, "tank", "Knocks back and lowers threat."),
    },
}
T.BWLChromaggus = {
    summary = "Chromaggus uses two breaths each lockout, picked from five (Incinerate, Time Lapse, Corrosive Acid, Ignite Flesh, Frost Burn); everyone hides behind the gate pillars when he breathes. He also applies Brood Affliction debuffs in five colors: anyone with all five becomes a Chromatic Mutation and is lost. Remove them with the right dispel (Hourglass Sand for Bronze). His shield changes resistance; hunters Tranquilizing Shot his Frenzy. At 20% he enrages.",
    tank = "Hold him at the gate so the raid can break line of sight from his breaths.",
    healer = "Dispel Brood Afflictions as fast as you can. Bronze needs Hourglass Sand.",
    dps = "Hide behind the gate during breaths. Burn hard after 20%.",
    abilities = {
        H("Breaths (two per week)"),
        A(23308, "deadly", "Incinerate: heavy fire damage."),
        A(23310, "deadly", "Time Lapse: stuns and lowers health."),
        A(23313, "deadly", "Corrosive Acid: lowers armor and deals damage."),
        A(23315, "deadly", "Ignite Flesh: fire damage over time."),
        A(23187, "deadly", "Frost Burn: frost damage and slow."),
        H("Afflictions and enrage"),
        A(23170, "important", "Bronze affliction stuns. Use Hourglass Sand."),
        A(23154, "curse", "Black affliction: more fire damage taken. Remove it."),
        A(23155, "disease", "Red affliction: damage over time; heals Chromaggus if you die."),
        A(23128, "enrage", "Frenzy. Remove with Tranquilizing Shot."),
        A(23537, "enrage", "Enrage at 20%."),
    },
}
T.BWLNefarian1 = {
    summary = "Phase 1: Lord Victor Nefarius stands on the balcony and two colored drakonid types run in from the sides. Kill 42 drakonids in total. He casts Shadow Bolt Volley, Silence, Fear and mind-controls with Shadow Command. Phase 2: Nefarian lands. Shadow Flame (wear Onyxia Scale Cloak), Bellowing Roar fear, Veil of Shadow, Cleave, Tail Lash, and class calls every 30 seconds that punish one class. At 20% the dead drakonids rise as Bone Constructs.",
    tank = "Phase 2: face Nefarian away; Fear Ward helps. Off-tanks gather Bone Constructs at 20%.",
    healer = "Veil of Shadow lowers healing: decurse it. Class calls hurt specific classes.",
    dps = "Phase 1: kill drakonids at both sides. Phase 2: burn Nefarian. AoE the Bone Constructs.",
    abilities = {
        H("Phase 1"),
        A(22665, "healer", "Shadow bolt volley at the raid."),
        A(22666, "important", "Silences players."),
        A(22667, "important", "Mind controls a player."),
        A(22678, "important", "Fears players."),
        H("Phase 2"),
        A(22539, "deadly", "Shadow flame in front. Onyxia Scale Cloak protects."),
        A(22686, "important", "Fears the raid."),
        A(22687, "curse", "Reduces healing received. Remove it."),
        A(20691, "tank", "Cleave that hits players beside the tank."),
        A(23364, "important", "Tail lash behind him."),
        A(23410, "important", "Class calls: a harmful effect on one class every 30 seconds."),
        A(23362, "important", "At 20% dead drakonids rise again."),
    },
}

-- Zul'Gurub
T.ZGJeklik = {
    summary = "High Priestess Jeklik starts in bat form: she charges, silences players near her with Sonic Burst, swoops and leeches blood, while bats join from the cave. At 50% she becomes a troll priest: interrupt Great Heal every time, avoid Psychic Scream, and move out of the Liquid Fire that Gurubashi Bat Riders drop from above.",
    tank = "Bat form: hold her near a wall and gather the bats. Troll form: keep her still; Fear Ward helps.",
    healer = "Dispel Shadow Word: Pain. Stay out of Liquid Fire and away from Sonic Burst range.",
    dps = "Interrupt Great Heal in the second phase. AoE the bats in the first.",
    abilities = {
        H("Bat form"),
        A(23918, "important", "Silences players near her."),
        A(22911, "important", "Charges a random player."),
        A(23919, "tank", "Swoop knocks players away."),
        A(22644, "healer", "Leeches blood from a player."),
        H("Troll form (50%)"),
        A(23954, "interrupt important", "Great heal on herself. Always interrupt."),
        A(23953, "interrupt", "Mind flay on a player."),
        A(23952, "magic", "Shadow damage over time."),
        A(22884, "important", "Fears players near her."),
        A(23970, "deadly", "Bat riders drop fire on the ground."),
    },
}
T.ZGVenoxis = {
    summary = "High Priest Venoxis starts as a troll priest with four Razzashi Cobras; kill the snakes first. He casts Holy Nova (melee damage), Holy Wrath that jumps between players, Holy Fire, and Renew on himself (dispel it). At 50% he becomes a giant snake: Poison Clouds on the floor (move out), Venom Spit, Parasitic Serpents, and he frenzies.",
    tank = "Hold Venoxis away from the raid; off-tanks hold the cobras.",
    healer = "Holy Wrath jumps between nearby players, so spread. Cure poison in snake form.",
    dps = "Kill the cobras, dispel Renew, then Venoxis. Snake form: stay out of the clouds.",
    abilities = {
        H("Troll form"),
        A(23858, "healer", "Holy damage to players near him."),
        A(23979, "important", "Holy wrath jumps between players. Spread out."),
        A(23860, "magic", "Holy fire on a player."),
        A(23895, "magic", "Renew on himself. Dispel."),
        H("Snake form (50%)"),
        A(23861, "deadly", "Poison clouds on the floor. Move out."),
        A(23862, "poison", "Venom spit on a player."),
        A(23866, "dps", "Parasitic serpents."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.ZGMarli = {
    summary = "High Priestess Mar'li switches between troll and spider form. Troll form: Poison Volley hits everyone close (cure poison), Drain Life (interrupt), and Spider Eggs hatch into spiders; kill them before they grow. Spider form: she charges, Enveloping Web roots players near her and resets threat, and Corrosive Poison weakens the tank.",
    tank = "Taunt her back after Enveloping Web. Off-tank the spiders.",
    healer = "Cure poison. Stay at range so Poison Volley misses you.",
    dps = "Kill the spiders as soon as they hatch. Interrupt Drain Life.",
    abilities = {
        H("Troll form"),
        A(24099, "poison", "Poison volley at players near her."),
        A(24300, "interrupt", "Drain life on a player."),
        A(24082, "dps", "Spider eggs hatch into spiders."),
        H("Spider form"),
        A(24110, "important", "Roots players near her and resets threat."),
        A(24111, "tank", "Corrosive poison on the tank."),
        A(22911, "important", "Charges a random player."),
    },
}
T.ZGMandokir = {
    summary = "Bloodlord Mandokir rides his raptor Ohgan. Threatening Gaze picks a player: that player must not move, attack or cast until the gaze ends, or Mandokir charges them for a big hit. He levels up each time he kills a player. Chained Spirits revive dead players. Whirlwind hits everyone close. If Ohgan dies first, Mandokir enrages.",
    tank = "One tank on Mandokir, one on Ohgan. Use cooldowns when he gains levels.",
    healer = "Healing others is safe; only the gazed player must stop. Be ready when he levels up.",
    dps = "If gazed, stop everything until it ends. Melee step out of Whirlwind.",
    abilities = {
        A(24314, "deadly", "Threatening Gaze: the target must stop all actions."),
        A(24315, "deadly", "Charges the gazed player if they act."),
        A(13736, "deadly", "Whirlwind around him."),
        A(16856, "tank", "Mortal strike lowers healing."),
        A(24312, "enrage", "He gains a level after each kill."),
        A(24318, "enrage", "Frenzy if Ohgan dies first."),
    },
}
T.ZGEdgeofMadness = {
    summary = "The Edge of Madness: one of four bosses appears each lockout. Gri'lek becomes an Avatar and chases a random player (kite him), with Ground Tremor and Entangling Roots. Hazza'rah puts players to sleep, burns mana with Chain Burn and summons Nightmare Illusions. Renataki vanishes, Ambushes, uses Thousand Blades and Gouge. Wushoolay casts Chain and Forked Lightning and creates Lightning Clouds.",
    tank = "Gri'lek: let the chased player kite. Renataki: pick him up after Vanish.",
    healer = "Spread for Wushoolay's lightning. Dispel Sleep and Entangling Roots.",
    dps = "Kill Hazza'rah's illusions. Stay out of Wushoolay's clouds.",
    abilities = {
        H("Gri'lek"),
        A(24646, "important", "Avatar: grows and chases a random player."),
        A(6524, "healer", "Ground tremor."),
        H("Hazza'rah"),
        A(24664, "magic", "Sleep on players."),
        A(24684, "important", "Chain burn drains mana."),
        A(24681, "dps", "Nightmare illusions appear."),
        H("Renataki"),
        A(24699, "important", "Vanishes, then ambushes a player."),
        A(24649, "deadly", "Thousand blades."),
        H("Wushoolay"),
        A(24683, "deadly", "Lightning cloud on the ground."),
        A(24680, "healer", "Chain lightning."),
    },
}
T.ZGGahzranka = {
    summary = "Fished up with the Mudskunk Lure. Gahz'ranka's Frost Breath drains mana in a cone; face him away. Massive Geyser throws players into the air (fall damage). Slam hits in front.",
    tank = "Face him away from the raid.",
    healer = "Geyser causes fall damage. Heal through it.",
    dps = "Stay behind him and out of his breath.",
    abilities = {
        A(16099, "important", "Frost breath drains mana in front."),
        A(22421, "deadly", "Geyser throws players up."),
        A(24326, "tank", "Slam in front."),
    },
}
T.ZGThekal = {
    summary = "Phase 1: High Priest Thekal fights with Zealot Lor'Khan (shaman) and Zealot Zath (rogue). All three must die within about 10 seconds of each other or they resurrect. Lor'Khan heals (interrupt) and uses Bloodlust; Zath gouges and blinds. Phase 2: Thekal becomes a tiger: Force Punch knocks back, Charge, Silence, tigers join, and he frenzies.",
    tank = "Three tanks, one per enemy, kept apart. Phase 2: hold the tiger and pick up the tigers.",
    healer = "Phase 2 Force Punch knocks back the raid.",
    dps = "Phase 1: bring all three to low health, then kill them together. Interrupt Lor'Khan's heals.",
    abilities = {
        H("Phase 1"),
        A(24208, "interrupt", "Lor'Khan's great heal."),
        A(24185, "magic", "Lor'Khan's bloodlust. Purge it."),
        A(21060, "important", "Zath blinds a player."),
        H("Phase 2"),
        A(24189, "important", "Force punch knocks back."),
        A(24183, "dps", "Summons tigers."),
        A(22666, "important", "Silences players."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.ZGArlokk = {
    summary = "High Priestess Arlokk marks a player with Mark of Arlokk: panthers from the sides attack that player. Off-tanks gather panthers. She vanishes and returns in panther form with Ravage. Shadow Word: Pain and Gouge on the tank.",
    tank = "Pick her up after Vanish. Off-tanks gather panthers.",
    healer = "Heal the marked player and dispel Shadow Word: Pain.",
    dps = "Kill panthers attacking the marked player.",
    abilities = {
        A(24210, "important", "Panthers attack the marked player."),
        A(24223, "important", "Vanishes and returns."),
        A(24213, "tank", "Ravage in panther form."),
        A(24212, "magic", "Shadow word pain."),
    },
}
T.ZGJindo = {
    summary = "Jin'do the Hexxer drops a Brainwash Totem (mind control) and a Powerful Healing Ward; kill both at once. Hex on the tank (dispel). Delusions of Jin'do: cursed players can see and must kill the Shades of Jin'do; don't decurse. He teleports players into a pit with skeletons; they climb out.",
    tank = "Hold him and taunt after Hex. Help kill skeletons.",
    healer = "Dispel Hex on the tank. Don't remove Delusions until the shades are dead.",
    dps = "Kill totems at once. Cursed players kill shades.",
    abilities = {
        A(24262, "deadly", "Brainwash totem mind controls a player. Kill it."),
        A(24309, "dps", "Healing ward. Kill it."),
        A(17172, "magic", "Hex on the tank."),
        A(24306, "curse", "Lets you see and kill the shades."),
        A(24466, "important", "Teleports a player into the pit."),
    },
}
T.ZGHakkar = {
    summary = "Hakkar's Blood Siphon drains health from everyone every 90 seconds. Have Poisonous Blood from a Son of Hakkar (kill one and stand in its poison cloud) or it can wipe the raid. Corrupted Blood spreads between players; spread out. Cause Insanity mind-controls the tank. Killing priests earlier weakens his aspects.",
    tank = "Two tanks; the second takes over when the first is mind-controlled.",
    healer = "Corrupted Blood spreads; spread out.",
    dps = "Before Blood Siphon, stand in the Son of Hakkar's poison cloud.",
    abilities = {
        A(24324, "deadly", "Drains health from all; poisoned players damage him."),
        A(24321, "important", "Poisonous blood from the Son of Hakkar."),
        A(24328, "disease", "Spreads between players."),
        A(24327, "important", "Mind controls the tank."),
        A(24318, "enrage", "Enrage after 10 minutes."),
    },
}

-- Ruins of Ahn'Qiraj
T.AQ20Kurinnaxx = {
    summary = "Kurinnaxx stacks Mortal Wound on his tank, lowering healing taken, so two tanks swap when it gets high. Sand Traps appear under random players: step out before they go off. Wide Slash hits players in front. At 30% he enrages.",
    tank = "Two tanks swap at about five Mortal Wound stacks. Face him away from the raid.",
    healer = "Mortal Wound cuts healing on the tank; heal ahead of it. Sand Traps blind players.",
    dps = "Move out of Sand Traps. Burn him fast after 30%.",
    abilities = {
        A(25646, "tank", "Stacking healing reduction on the tank."),
        A(25648, "important", "Sand trap under a player. Move out."),
        A(25814, "tank", "Wide slash in front of him."),
        A(26527, "enrage", "Enrage at 30%."),
    },
}
T.AQ20Rajaxx = {
    summary = "General Rajaxx comes after seven waves of Qiraji led by his officers, with Lieutenant General Andorov and his Kaldorei Elites helping you; keep Andorov alive for his Aura of Command. Rajaxx's Thundercrash halves the health of everyone nearby, so heal up right after. He disarms and frenzies.",
    tank = "Pick up each wave's officer. Rajaxx: use cooldowns after Thundercrash.",
    healer = "Heal everyone up after Thundercrash. Keep Andorov alive.",
    dps = "Kill officers and their adds wave by wave.",
    abilities = {
        A(25599, "important", "Halves health of everyone nearby."),
        A(6713, "tank", "Disarms the tank."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.AQ20Moam = {
    summary = "Moam drains mana from nearby players. When his mana is full he casts Arcane Eruption, which can wipe the raid. Drain his mana with Viper Sting, Drain Mana and Mana Burn. Every 90 seconds he turns to stone and summons Mana Fiends; banish or kill them.",
    tank = "Tank him and pick up Mana Fiends.",
    healer = "Watch for Arcane Eruption.",
    dps = "Hunters Viper Sting him; warlocks banish fiends.",
    abilities = {
        A(25671, "important", "Drains mana from nearby players."),
        A(25672, "deadly", "Huge arcane damage when his mana is full."),
        A(25684, "dps", "Summons Mana Fiends."),
        A(15550, "tank", "Trample hits players near him."),
    },
}
T.AQ20Buru = {
    summary = "Buru the Gorger fixates a random player and slowly gains speed. That player kites him over eggs; other players break the egg when he's on it, and the explosion damages him. Dismember stacks on the fixated player. At 20% he transforms and casts Creeping Plague; burn him.",
    tank = "There is no real tank. The fixated player kites.",
    healer = "Heal the fixated player. Creeping Plague hits everyone at 20%.",
    dps = "Kill eggs when Buru walks over them. Kill hatchlings.",
    abilities = {
        A(96, "important", "Bleed on the fixated player."),
        A(1834, "important", "He gains speed over time."),
        A(19593, "dps", "Eggs explode and damage him."),
        A(20512, "healer", "Creeping Plague at 20%."),
    },
}
T.AQ20Ayamiss = {
    summary = "Phase 1: Ayamiss flies and shoots Stinger Spray and Poison Stinger; ranged must kill her in the air. Paralyze sends a player to the altar, where a larva comes to eat them; kill the larva. Hive'Zara Swarmers join. At 70% she lands: tank her; Lash, and she frenzies.",
    tank = "Phase 2: pick her up when she lands; off-tank swarmers.",
    healer = "Cure Poison Stinger. Heal paralyzed players.",
    dps = "Kill larvae heading to the altar. Ranged damage in phase 1.",
    abilities = {
        A(25749, "healer", "Stinger spray at players."),
        A(25748, "poison", "Poison stinger."),
        A(25725, "important", "Paralyzes a player; a larva comes to eat them."),
        A(25852, "tank", "Lash on the tank."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.AQ20Ossirian = {
    summary = "Ossirian the Unscarred has Strength of Ossirian, which makes him nearly invulnerable. Drag him to the crystal pylons in the room and activate one: it removes the buff and makes him weak to one school. Every 45 seconds the buff returns, so move to the next crystal. Sand storms roam; avoid them. Enveloping Winds stuns, War Stomp, Curse of Tongues.",
    tank = "Drag him to the next crystal every 45 seconds.",
    healer = "Curse of Tongues slows casting; decurse it.",
    dps = "Activate crystals; use the school he is weak to.",
    abilities = {
        A(25176, "deadly", "Strength of Ossirian. Remove it with a crystal."),
        A(25192, "important", "Crystals that remove his buff."),
        A(25160, "deadly", "Sand storms roam. Avoid them."),
        A(25189, "magic", "Stuns a player."),
        A(25188, "tank", "War stomp stuns players near him."),
        A(25195, "curse", "Curse of tongues."),
    },
}

-- Temple of Ahn'Qiraj
T.AQ40Skeram = {
    summary = "The Prophet Skeram makes copies of himself at 75%, 50% and 25%. Find and kill the real one; damage on him counts. True Fulfillment mind-controls players; crowd-control them. Arcane Explosion hits close players; Earth Shock hits the tank.",
    tank = "Three tanks for the copies.",
    healer = "Arcane Explosion hurts melee.",
    dps = "Find the real Skeram. CC mind-controlled players.",
    abilities = {
        A(785, "important", "Mind controls a player."),
        A(747, "important", "Splits into copies."),
        A(26192, "healer", "Arcane explosion around him."),
        A(26194, "tank", "Earth shock on the tank."),
    },
}
T.AQ40Vem = {
    summary = "The Bug Family is three bosses: Lord Kri, Princess Yauj and Vem. Each time one dies, the survivors gain Vengeance and hit harder, so kill order matters; a common order is Yauj, then Kri, then Vem. Lord Kri casts Toxic Volley on the raid and leaves a big poison cloud where he dies. Princess Yauj heals her siblings (interrupt), fears players near her, and releases a swarm of bugs when she dies. Vem charges random players and knocks back.",
    tank = "One tank each, spread apart. Drag Kri away from the raid before he dies so his poison cloud is out of the way.",
    healer = "Toxic Volley hits everyone; cure poison. Stay out of Yauj's fear range.",
    dps = "Interrupt Yauj's Great Heal every time. AoE the bugs she leaves behind. Move out of Kri's death cloud.",
    abilities = {
        H("Lord Kri"),
        A(25812, "poison", "Poison volley at the raid."),
        A(26590, "deadly", "Leaves a poison cloud when he dies."),
        H("Princess Yauj"),
        A(25807, "interrupt", "Great heal on a sibling. Interrupt."),
        A(26580, "important", "Fears players near her."),
        H("Vem"),
        A(26561, "important", "Charges a random player."),
        A(18670, "tank", "Knocks the tank back."),
        H("All"),
        A(25790, "enrage", "The survivors grow stronger when one dies."),
    },
}
T.AQ40Sartura = {
    summary = "Battleguard Sartura fights with three Sartura's Royal Guards. All four Whirlwind periodically and spin toward random players, then stop. Rogues and warriors stun the guards between whirlwinds and kill them first; then Sartura. At 20% she enrages, and after 10 minutes she berserks.",
    tank = "One tank per enemy. After each Whirlwind, taunt your target back at once.",
    healer = "Whirlwind hits anyone it touches very hard. Stay spread at range.",
    dps = "Stun and kill the guards first. Move away from anything spinning.",
    abilities = {
        A(26083, "deadly", "Sartura spins and runs at random players."),
        A(26038, "deadly", "Guards whirlwind too."),
        A(25174, "tank", "Sundering cleave on the tank."),
        A(8269, "enrage", "Enrage at 20%."),
        A(27680, "enrage", "Berserk after 10 minutes."),
    },
}
T.AQ40Fankriss = {
    summary = "Fankriss the Unyielding stacks Mortal Wound on his tank, lowering healing taken; tanks swap. He summons Spawn of Fankriss worms that enrage after about 15 seconds and kill anyone they reach; kill them fast. Entangle roots and teleports players into the side tunnels, where Vekniss Hatchlings attack them.",
    tank = "Two or three tanks rotate on Mortal Wound. An off-tank grabs each worm.",
    healer = "Mortal Wound cuts healing on the tank. Heal entangled players fighting hatchlings.",
    dps = "Switch to each worm right away; it must die before it enrages.",
    abilities = {
        A(25646, "tank", "Stacking healing reduction on the tank."),
        A(518, "dps", "Summons a worm that soon enrages. Kill it."),
        A(720, "important", "Roots and teleports players near hatchlings."),
    },
}
T.AQ40Viscidus = {
    summary = "Viscidus can only be killed by freezing and shattering him. Hit him with frost damage (frost spells, frost wands, frost oil) until he slows, slows more and freezes. Then melee hit him until he shatters into globs; kill the globs before they crawl back, as each surviving glob returns health to him. Poison Bolt Volley and Toxin clouds keep hurting the raid; cure poison and step out.",
    tank = "Hold him in the middle; help shatter him when he is frozen.",
    healer = "Poison Bolt Volley hits everyone; cure poison. Move out of Toxin clouds.",
    dps = "Ranged: frost damage only. Melee: hit him only when he's frozen, then kill globs.",
    abilities = {
        A(25937, "important", "Freezes after enough frost damage. Melee to shatter."),
        A(25896, "dps", "Globs crawl back and rejoin him. Kill them."),
        A(25991, "poison", "Poison bolt volley at the raid."),
        A(26575, "deadly", "Toxin cloud on the ground. Move out."),
        A(25993, "healer", "Poison shock on players near him."),
    },
}
T.AQ40Huhuran = {
    summary = "Princess Huhuran's Wyvern Sting puts random players to sleep and deals damage when it ends or is removed. Noxious Poison silences players near her. Acid Spit stacks on her tank; tanks swap. Hunters Tranquilizing Shot her Frenzy. At 30% she berserks and casts Poison Bolt on the 15 players closest to her: a group with nature resistance stands close to soak, and the raid burns her.",
    tank = "Two tanks swap on Acid Spit. Nature resistance helps in the last phase.",
    healer = "Heal players after Wyvern Sting ends. In berserk, heal the nature resistance soakers.",
    dps = "Hunters keep a tranq rotation. Burn her hard after 30%.",
    abilities = {
        A(26180, "important", "Sleeps a player; damage when it ends."),
        A(26053, "poison", "Silences players near her."),
        A(26050, "tank", "Stacking acid on the tank."),
        A(26051, "enrage", "Frenzy; remove with Tranquilizing Shot."),
        A(26068, "enrage", "Berserk at 30%."),
        A(26052, "healer", "Poison bolt on the closest players."),
    },
}
T.AQ40Emperors = {
    summary = "Emperor Vek'lor (caster, immune to physical damage) and Emperor Vek'nilash (melee, immune to magic) share health. They teleport and swap places about every 35 seconds, so each side has a tank of each type ready. Keep them far apart or they heal each other. Vek'lor: Shadow Bolt, Blizzard and Arcane Burst; a warlock tanks him with shadow bolts. Vek'nilash: Uppercut and Unbalancing Strike. Mutated bugs explode or attack.",
    tank = "Warlock tanks for Vek'lor on both sides; warrior tanks for Vek'nilash on both sides. Pick up the new emperor after each teleport.",
    healer = "Blizzard and Arcane Burst hit casters near Vek'lor. Unbalancing Strike makes the tank take more damage.",
    dps = "Casters on Vek'lor, melee on Vek'nilash. Move out of Blizzard.",
    abilities = {
        H("Emperor Vek'lor"),
        A(26006, "tank", "Shadow bolt on his target."),
        A(26607, "deadly", "Blizzard on the ground. Move out."),
        H("Emperor Vek'nilash"),
        A(26007, "tank", "Uppercut knocks the tank back."),
        A(26613, "tank", "Lowers the tank's defense."),
        H("Both"),
        A(27680, "enrage", "Berserk after 15 minutes."),
    },
}
T.AQ40Ouro = {
    summary = "Ouro the sandworm. Sweep knocks back everyone in melee; Sand Blast stuns everyone in a cone in front and drops threat, so a second tank takes over. Every so often he submerges and Dirt Mounds chase players while Ground Rupture erupts under them. If nobody is in melee he throws Boulders. At 20% he berserks and summons scarabs.",
    tank = "Two tanks; the second picks him up after Sand Blast. Always keep someone in melee.",
    healer = "Sand Blast stuns players in front; heal after it.",
    dps = "Run from Dirt Mounds while he is submerged. Burn hard below 20%.",
    abilities = {
        A(26103, "important", "Sweep knocks back melee."),
        A(26102, "tank", "Sand blast stuns everyone in front."),
        A(26100, "deadly", "Ground rupture under players."),
        A(26616, "deadly", "Boulder if no one is in melee."),
        A(26615, "enrage", "Berserk at 20%."),
    },
}
T.AQ40CThun = {
    summary = "Phase 1: the Eye of C'Thun. Eye Beam chains between players close together, so spread around the room. Dark Glare is a rotating red beam: move out of its path. Claw Tentacles and Eye Tentacles keep spawning; kill Eye Tentacles quickly (Mind Flay). Phase 2: C'Thun's body. Giant Claw and Giant Eye Tentacles appear; players are swallowed into the stomach, where they kill Flesh Tentacles to weaken his carapace. Stomach acid stacks, so leave via the exit after a while.",
    tank = "Pick up Claw Tentacles and Giant Claw Tentacles.",
    healer = "Spread out for Eye Beam. Heal swallowed players when they come back out.",
    dps = "Kill Eye Tentacles first. In the stomach, kill Flesh Tentacles and get out.",
    abilities = {
        H("Phase 1: Eye"),
        A(26134, "important", "Eye beam chains between players. Spread out."),
        A(26029, "deadly", "Dark glare: rotating beam. Move out of its path."),
        A(26143, "interrupt", "Eye tentacle mind flay."),
        H("Phase 2: Body"),
        A(26476, "important", "Stomach acid stacks while swallowed."),
        A(26156, "important", "Carapace: weaken it by killing Flesh Tentacles."),
    },
}

-- ======== Dungeons ========

-- Ragefire Chasm
T["RagefireChasm:1"] = {
    summary = "Taragaman the Hungerer is a big demon at the end of the first cave. Fire Nova hits everyone close to him and Uppercut knocks the tank back. A simple tank-and-spank; keep the group topped up through the novas.",
    tank = "Keep your back to a wall so Uppercut doesn't throw you into more mobs.",
    healer = "Fire Nova damages everyone in melee range; heal after each one.",
    dps = "Ranged stand back to avoid Fire Nova; melee watch your health.",
    abilities = {
        A(11970, "healer", "Fire damage to everyone near him."),
        A(18072, "tank", "Knocks the tank back."),
    },
}
T["RagefireChasm:16"] = {
    summary = "Jergosh the Invoker is a warlock with a guard. He puts Immolate on players and Curse of Weakness on the tank. Kill or control the guard, then interrupt and burn Jergosh.",
    tank = "Pick up both Jergosh and his guard so they don't run to the healer.",
    healer = "Dispel Immolate where you can; Curse of Weakness lowers the tank's damage.",
    dps = "Interrupt his casts and kill him quickly.",
    abilities = {
        A(20800, "magic", "Fire damage over time."),
        A(18267, "curse", "Lowers the target's damage."),
    },
}

-- Wailing Caverns
T["WailingCaverns1:5"] = {
    summary = "Mad Magglish is a goblin who sneaks around in stealth near the waterfall and throws a Smoke Bomb that stuns players around him. He has little health; just kill him.",
    tank = "He may open on someone else from stealth; taunt him back.",
    healer = "Smoke Bomb stuns the group briefly; heal after it.",
    dps = "Burn him quickly; he doesn't last long.",
    abilities = {
        A(22766, "important", "Moves in stealth before attacking."),
        A(7964, "important", "Stuns players nearby."),
    },
}
T["WailingCaverns1:12"] = {
    summary = "Boahn is a Druid of the Fang. He casts Lightning Bolt, heals himself with Healing Touch below 40% and turns into a snake at half health. Interrupt the heals.",
    tank = "Hold him in place; casters run if you're too far away.",
    healer = "Lightning Bolt hits whoever he targets.",
    dps = "Interrupt Healing Touch every time.",
    abilities = {
        A(9532, "interrupt", "Lightning bolt on his target."),
        A(5187, "interrupt", "Heals himself. Interrupt it."),
        A(8041, "important", "Turns into a serpent at half health."),
    },
}
T["WailingCaverns1:16"] = {
    summary = "Lord Cobrahn is one of the four Fanglords. He casts Lightning Bolt, Druid's Slumber (sleep) on players and Healing Touch on himself. Below 30% he turns into a cobra and poisons the tank. Interrupt heals and sleeps.",
    tank = "Hold him; at 30% he becomes a melee snake that hits harder and poisons you.",
    healer = "Druid's Slumber puts a player to sleep; dispel it. Cure poison in snake form.",
    dps = "Interrupt Healing Touch and Druid's Slumber.",
    abilities = {
        A(8040, "magic interrupt", "Puts a player to sleep."),
        A(5187, "interrupt", "Heals himself."),
        A(9532, "interrupt", "Lightning bolt."),
        A(7965, "important", "Turns into a cobra below 30%."),
    },
}
T["WailingCaverns1:21"] = {
    summary = "Lady Anacondra, a Fanglord. She casts Lightning Bolt, puts players to sleep with Druid's Slumber, heals with Healing Touch and puts Thorns on herself. Interrupt the heals and sleeps.",
    tank = "Hold her still; Thorns hurts you when you hit her.",
    healer = "Dispel Druid's Slumber from players.",
    dps = "Interrupt Healing Touch and Slumber. Purge Thorns if you can.",
    abilities = {
        A(8040, "magic interrupt", "Puts a player to sleep."),
        A(5187, "interrupt", "Heals herself."),
        A(8148, "magic", "Thorns damages melee attackers."),
        A(9532, "interrupt", "Lightning bolt."),
    },
}
T["WailingCaverns2:1"] = {
    summary = "Lord Pythas, a Fanglord. Lightning Bolt, Druid's Slumber and Healing Touch like the others, plus Thunder Clap that slows players near him.",
    tank = "Thunder Clap slows your attacks; hold him anyway.",
    healer = "Dispel Druid's Slumber.",
    dps = "Interrupt Healing Touch and Slumber.",
    abilities = {
        A(8040, "magic interrupt", "Puts a player to sleep."),
        A(5187, "interrupt", "Heals himself."),
        A(8147, "tank", "Thunder clap slows nearby players."),
        A(9532, "interrupt", "Lightning bolt."),
    },
}
T["WailingCaverns2:5"] = {
    summary = "Skum is a big thunder lizard in the water. Chained Bolt hits several players. A quick fight.",
    tank = "Hold him on land if you can.",
    healer = "Chained Bolt jumps between players standing close.",
    dps = "Spread a little and burn him.",
    abilities = {
        A(6254, "healer", "Lightning that hits several players."),
        A(nil, "tank", "Strong melee hits on the tank.", "Thunder Lizard", "Ability_Hunter_Pet_Crocolisk"),
    },
}
T["WailingCaverns2:9"] = {
    summary = "Lord Serpentis, the last Fanglord. Lightning Bolt, Druid's Slumber and Healing Touch. Interrupt the heals and he goes down fast.",
    tank = "Hold him in melee range.",
    healer = "Dispel Druid's Slumber.",
    dps = "Interrupt Healing Touch.",
    abilities = {
        A(8040, "magic interrupt", "Puts a player to sleep."),
        A(6778, "interrupt", "Heals himself."),
        A(9532, "interrupt", "Lightning bolt."),
    },
}
T["WailingCaverns2:16"] = {
    summary = "Verdan the Everliving is a big plant monster. Grasping Vines stuns and damages everyone near him. Keep healing through it.",
    tank = "Hold him; you'll be stunned by Grasping Vines now and then.",
    healer = "Stand back so Grasping Vines doesn't stun you.",
    dps = "Ranged stay out of his reach.",
    abilities = {
        A(8142, "healer", "Stuns and damages nearby players."),
        A(nil, "tank", "Heavy melee hits.", "Everliving", "Spell_Nature_ResistNature"),
    },
}
T["WailingCaverns2:21"] = {
    summary = "Mutanus the Devourer appears after the Disciple of Naralex wakes Naralex. He puts a player into Naralex's Nightmare (sleep), Terrifies (fear) and Thundercracks the group.",
    tank = "Fear Ward or Berserker Rage help against Terrify.",
    healer = "Dispel Naralex's Nightmare.",
    dps = "Burn him; protect the Disciple first.",
    abilities = {
        A(7967, "magic", "Puts a player to sleep."),
        A(7399, "important", "Fears a player."),
        A(8150, "healer", "Damages and stuns nearby players."),
    },
}

-- The Deadmines
T["TheDeadmines1:1"] = {
    summary = "Marisa du'Paige is a Defias mage. Fireball, Polymorph: Chicken, Sleep, and Chains of Ice below half health. Interrupt her casts.",
    tank = "Pick her up quickly; she casts from range.",
    healer = "Dispel Polymorph and Sleep.",
    dps = "Interrupt Fireball; she has little health.",
    abilities = {
        A(9053, "interrupt", "Fire damage on a player. Interrupt it."),
        A(228, "magic", "Turns a player into a chicken."),
        A(700, "magic", "Puts a player to sleep."),
    },
}
T["TheDeadmines1:9"] = {
    summary = "Foreman Thistlenettle, the miners' boss. At low health he pulls everyone toward him with Draw of Thistlenettle. Simple fight.",
    tank = "Hold him; he hits fairly hard for his level.",
    healer = "Keep the tank healed; little else.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(5219, "important", "Pulls players toward him at low health."),
        A(nil, "tank", "Melee hits on the tank.", "Pickaxe", "INV_Pick_02"),
    },
}
T["TheDeadmines1:12"] = {
    summary = "Rhahk'Zor guards the first door. Rhahk'Zor Slam stuns and damages the tank. Just tank and burn.",
    tank = "Expect heavy slams; use a defensive cooldown if needed.",
    healer = "Slam spikes the tank's damage.",
    dps = "Burn him quickly; there is little else to do.",
    abilities = {
        A(6304, "tank", "Big slam on the tank that stuns."),
        A(nil, "important", "He hits hard for a level 19 dungeon.", "Ogre Strength", "Ability_Warrior_Sunder"),
    },
}
T["TheDeadmines1:20"] = {
    summary = "Sneed's Shredder is a lumber machine with Sneed inside. Terrify fears a player and Distracting Pain lowers attack speed. When the shredder dies, Sneed jumps out and fights on; he disarms the tank.",
    tank = "Hold the shredder, then Sneed when he's ejected.",
    healer = "Terrify fears a random player.",
    dps = "Kill the shredder, then Sneed.",
    abilities = {
        A(7399, "important", "Fears a player."),
        A(3603, "tank", "Lowers attack speed."),
        A(5141, "dps", "Sneed jumps out when the shredder dies."),
        A(6713, "tank", "Sneed disarms the tank."),
    },
}
T["TheDeadmines2:1"] = {
    summary = "Gilnid the Smelter works in the foundry with goblin craftsmen around him. Molten Metal splashes the tank with fire. Clear the goblins first.",
    tank = "Pull the goblins with him and hold them all.",
    healer = "Molten Metal adds fire damage on the tank.",
    dps = "Kill the craftsmen first.",
    abilities = {
        A(5213, "tank", "Fire damage on the tank."),
        A(nil, "dps", "Goblin craftsmen help him.", "Goblin Craftsmen", "INV_Misc_Gear_01"),
    },
}
T["TheDeadmines2:5"] = {
    summary = "Captain Greenskin on the pirate ship cleaves and shoots a Poisoned Harpoon. Pull him with his goblin crew.",
    tank = "Face him away from the group because of Cleave.",
    healer = "Cure the harpoon's poison.",
    dps = "Stand behind him, out of his frontal attacks.",
    abilities = {
        A(40505, "tank", "Hits the tank and players beside them."),
        A(5208, "poison", "Poisoned harpoon on a player."),
    },
}
T["TheDeadmines2:10"] = {
    summary = "Mr. Smite stomps the group at 66% and 33%, stunning everyone, then changes weapons. He hits harder each time.",
    tank = "Use cooldowns after his weapon changes.",
    healer = "Smite Stomp stuns everyone; heal after.",
    dps = "Burn him between stomps.",
    abilities = {
        A(6432, "important", "Stomp that stuns everyone nearby."),
        A(6435, "tank", "Slam on the tank."),
    },
}
T["TheDeadmines2:16"] = {
    summary = "Cookie the murloc cook throws Acid Splash and eats Cookie's Cooking to heal himself.",
    tank = "Hold him in place and keep threat.",
    healer = "Acid Splash damages players near the target.",
    dps = "Burn through his self-heals.",
    abilities = {
        A(6306, "healer", "Acid damage on players near the target."),
        A(5174, "dps", "Heals himself with food."),
    },
}
T["TheDeadmines2:21"] = {
    summary = "Edwin VanCleef dual wields and hits hard. At half health he calls his Defias allies (two Blackguards). Pick them up and kill them, then finish VanCleef.",
    tank = "Hold VanCleef; pick up his allies at 50%.",
    healer = "Tank damage spikes when the allies arrive.",
    dps = "Kill the allies, then VanCleef.",
    abilities = {
        A(5200, "dps important", "Calls two allies at half health."),
        A(674, "tank", "Dual wields; fast hits on the tank."),
    },
}

-- Shadowfang Keep
T["ShadowfangKeep1:5"] = {
    summary = "Rethilgore guards the prisoners in the dungeon. Soul Drain takes health from the tank. Kill him to free Sorcerer Ashcrombe or Deathstalker Adamant, who opens the courtyard door.",
    tank = "Hold him away from the prisoners.",
    healer = "Soul Drain drains the tank; heal through it.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(7295, "tank", "Drains health from the tank."),
        A(nil, "important", "Killing him lets the prisoner open the courtyard door.", "Prisoner", "INV_Misc_Key_03"),
    },
}
T["ShadowfangKeep1:12"] = {
    summary = "Razorclaw the Butcher in the kitchen uses Butcher Drain to steal health. Hit hard and keep the tank up.",
    tank = "Hold him in the kitchen.",
    healer = "Butcher Drain heals him and hurts the tank.",
    dps = "Burn through his drain.",
    abilities = {
        A(7485, "tank", "Drains health from the tank."),
        A(nil, "tank", "Heavy cleaver hits.", "Cleaver", "INV_Axe_10"),
    },
}
T["ShadowfangKeep1:16"] = {
    summary = "Baron Silverlaine casts Veil of Shadow, a curse that lowers healing received. Decurse the tank and burn him.",
    tank = "Hold him; ask for decurses.",
    healer = "Veil of Shadow lowers your heals on the target; remove it.",
    dps = "Remove the curse if you can.",
    abilities = {
        A(7068, "curse", "Lowers healing received. Remove it."),
        A(nil, "tank", "Strong melee attacks on the tank.", "Baron's Blade", "INV_Sword_04"),
    },
}
T["ShadowfangKeep1:20"] = {
    summary = "Commander Springvale is a paladin. He stuns with Hammer of Justice, heals with Holy Light below 60% and uses Divine Shield at 30%. Interrupt Holy Light and wait out the shield.",
    tank = "Hold him and his two Haunted Servitor adds.",
    healer = "Hammer of Justice stuns; heal after.",
    dps = "Interrupt Holy Light; don't waste cooldowns into Divine Shield.",
    abilities = {
        A(1026, "interrupt", "Heals himself. Interrupt."),
        A(5588, "important", "Stuns a player."),
        A(33581, "important", "Immune to damage for a short time at 30%."),
    },
}
T["ShadowfangKeep1:24"] = {
    summary = "Odo the Blindwatcher is a worgen who becomes faster with Howling Rage at 70%, 50% and 30% health. Burn him quickly before the rage stacks.",
    tank = "Damage rises with each Howling Rage; use cooldowns late.",
    healer = "Expect the tank's damage to climb.",
    dps = "Burn him fast before his rage stacks.",
    abilities = {
        A(7481, "enrage", "Howling Rage at 70%: faster attacks."),
        A(7484, "enrage", "Stronger Howling Rage at 30%."),
    },
}
T["ShadowfangKeep1:28"] = {
    summary = "Fenrus the Devourer is a big wolf with Toxic Saliva, a poison on the tank. When he dies, Arugal summons Arugal's Voidwalkers.",
    tank = "Hold him; then pick up the voidwalkers after he dies.",
    healer = "Cure the poison as it lands.",
    dps = "Kill the voidwalkers afterward.",
    abilities = {
        A(7125, "poison", "Poison on the tank."),
        A(nil, "important", "Voidwalkers appear after he dies.", "Arugal's Voidwalkers", "Spell_Shadow_SummonVoidWalker"),
    },
}
T["ShadowfangKeep2:1"] = {
    summary = "Arugal's Voidwalkers appear after Fenrus dies. They use Dark Offering to heal each other. Kill them one at a time.",
    tank = "Pick up all of them at once.",
    healer = "Several enemies hit at once; watch everyone.",
    dps = "Focus one at a time; interrupt Dark Offering.",
    abilities = {
        A(7154, "interrupt", "Heals another voidwalker."),
        A(nil, "tank", "Several voidwalkers at once.", "Voidwalker pack", "Spell_Shadow_SummonVoidWalker"),
    },
}
T["ShadowfangKeep2:4"] = {
    summary = "Wolf Master Nandos calls a Lupine Horror and Bleak Worgs to fight with him. Kill the adds, then Nandos.",
    tank = "Gather the worgs and hold them.",
    healer = "Several attackers at once.",
    dps = "Kill the adds, then Nandos.",
    abilities = {
        A(7489, "dps", "Calls a Lupine Horror."),
        A(7487, "dps", "Calls a Bleak Worg."),
    },
}
T["ShadowfangKeep2:8"] = {
    summary = "Archmage Arugal teleports between spots in the room with Shadow Port, casts Void Bolt and Thundershock, and curses a player with Arugal's Curse, turning them into a worgen. Chase him down and interrupt his casts.",
    tank = "He moves around the room; follow and pick him up after each port.",
    healer = "Void Bolt hits hard; Arugal's Curse makes a player hostile briefly.",
    dps = "Interrupt Void Bolt; follow him around.",
    abilities = {
        A(7588, "interrupt", "Shadow bolt that hits hard."),
        A(7803, "healer", "Damages players near him."),
        A(7621, "curse", "Turns a player into a worgen. Remove it."),
        A(7136, "important", "Teleports to another spot in the room."),
    },
}

-- Blackfathom Deeps
T["BlackfathomDeeps1:1"] = {
    summary = "Ghamoo-ra is a giant turtle. Trample hits everyone near him. A slow, easy fight.",
    tank = "Hold him; his armor is high.",
    healer = "Trample hits melee; stand back.",
    dps = "Use spells; his armor is high.",
    abilities = {
        A(5568, "important", "Trample hits players near him."),
        A(nil, "dps", "High armor; spells work best.", "Turtle Shell", "Ability_Hunter_Pet_Turtle"),
    },
}
T["BlackfathomDeeps1:5"] = {
    summary = "Lady Sarevess is a naga with Forked Lightning, Frost Nova, Slow and Shoot. Interrupt her and stay out of Frost Nova range.",
    tank = "Hold her in melee; Frost Nova roots you.",
    healer = "Forked Lightning hits players in front of her.",
    dps = "Interrupt Forked Lightning; dispel Slow.",
    abilities = {
        A(8435, "interrupt", "Forked lightning."),
        A(865, "magic", "Roots players near her."),
        A(246, "magic", "Slows a player."),
    },
}
T["BlackfathomDeeps1:10"] = {
    summary = "Gelihast, a murloc boss, nets players to root them. Murlocs around him join the fight.",
    tank = "Pull the murlocs with him.",
    healer = "Net roots a player; free them if you can.",
    dps = "AoE the murlocs that join.",
    abilities = {
        A(6533, "important", "Nets a player."),
        A(nil, "dps", "Murlocs around him join.", "Murloc pack", "INV_Misc_Head_Murloc_01"),
    },
}
T["BlackfathomDeeps1:16"] = {
    summary = "Baron Aquanis is summoned by the Strange Water Globe (Horde quest). Frostbolt and Frost Nova.",
    tank = "Hold him; Frost Nova roots.",
    healer = "Frostbolt on the tank.",
    dps = "Interrupt Frostbolt when you can.",
    abilities = {
        A(15043, "interrupt", "Frost damage and a slow on a player. Interrupt it."),
        A(14907, "magic", "Frost nova roots players near him."),
    },
}
T["BlackfathomDeeps1:21"] = {
    summary = "Twilight Lord Kelris sleeps a player and casts Mind Blast. Dispel the sleep and burn him.",
    tank = "Hold him; he may sleep you.",
    healer = "Dispel Sleep from players quickly.",
    dps = "Interrupt Mind Blast when you can.",
    abilities = {
        A(8399, "magic", "Puts a player to sleep."),
        A(15587, "interrupt", "Shadow damage on a player. Interrupt it."),
    },
}
T["BlackfathomDeeps2:1"] = {
    summary = "Light the four braziers to open Aku'mai's lair; waves of adds come with each one. Aku'mai is a hydra with Poison Cloud and Frenzied Rage at low health.",
    tank = "Face him away; Frenzied Rage near the end.",
    healer = "Cure poison; move out of Poison Cloud.",
    dps = "Stay out of the cloud.",
    abilities = {
        A(3815, "poison", "Poison cloud. Move out."),
        A(3490, "enrage", "Frenzy at low health."),
    },
}

-- The Stockade
T["TheStockade:1"] = {
    summary = "Targorr the Dread dual wields and enrages at 30%. Burn him through the enrage.",
    tank = "Use a cooldown at 30%.",
    healer = "Damage spikes when he enrages.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(674, "tank", "Two weapons; fast hits on the tank."),
        A(8599, "enrage", "Enrage at 30%."),
    },
}
T["TheStockade:4"] = {
    summary = "Kam Deepfury is a Dark Iron warrior in Defensive Stance with Shield Slam.",
    tank = "Easy hold; he hits lightly.",
    healer = "Low damage; an easy heal.",
    dps = "He blocks a lot; just keep attacking.",
    abilities = {
        A(8242, "tank", "Shield hit on the tank."),
        A(3419, "important", "Blocks many of your attacks."),
    },
}
T["TheStockade:8"] = {
    summary = "Bazil Thredd throws Smoke Bomb to stun players and uses Battle Shout. A quick fight.",
    tank = "Hold him in place and keep threat.",
    healer = "Smoke Bomb stuns; heal after it.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(7964, "important", "Stuns players nearby."),
        A(9128, "tank", "Raises attack power of him and his allies."),
    },
}
T["TheStockade:11"] = {
    summary = "Dextren Ward fears with Frightening Shout and hits with Strike.",
    tank = "Fear Ward or Berserker Rage helps.",
    healer = "Frightening Shout fears players near him.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(19134, "important", "Fears players nearby."),
        A(11976, "tank", "An extra heavy hit on the tank."),
    },
}

-- Gnomeregan
T["Gnomeregan1:4"] = {
    summary = "Techbot is a malfunctioning robot. Battle Net roots a player, Lag slows, and it spawns Dupe Bugs. At half health it Patches itself. Kill the bugs with area damage.",
    tank = "Collect the Dupe Bugs along with Techbot.",
    healer = "Battle Net roots a player; dispel it if you can.",
    dps = "AoE the Dupe Bugs, then Techbot.",
    abilities = {
        A(10852, "magic", "Roots a player."),
        A(10855, "magic", "Slows a player."),
        A(10858, "dps", "Spawns Dupe Bugs."),
        A(10860, "interrupt", "Heals itself at half health."),
    },
}
T["Gnomeregan1:8"] = {
    summary = "Grubbis rides in with his pet Chomper after you help Emi Shortfuse with the gnome event: waves of troggs come first. Grubbis himself is a simple trogg.",
    tank = "Protect Emi from the trogg waves, then pick up Grubbis and Chomper.",
    healer = "The waves bring lots of damage; Emi must survive.",
    dps = "AoE the troggs; kill Chomper, then Grubbis.",
    abilities = {
        A(nil, "dps", "Waves of troggs during Emi's event.", "Trogg waves", "INV_Misc_Head_Troll_01"),
        A(nil, "tank", "Chomper fights at his side.", "Chomper", "Ability_Hunter_Pet_Crocolisk"),
    },
}
T["Gnomeregan1:11"] = {
    summary = "Viscous Fallout is a radioactive ooze. Toxic Volley hits everyone and Corrosive Ooze lowers armor. Cure poison.",
    tank = "Corrosive Ooze lowers your armor.",
    healer = "Toxic Volley hits the group; cure poison.",
    dps = "Burn it down; nothing special to avoid.",
    abilities = {
        A(21687, "poison healer", "Poison damage to everyone."),
        A(9459, "tank", "Lowers the tank's armor."),
    },
}
T["Gnomeregan1:16"] = {
    summary = "Electrocutioner 6000 shoots Megavolt, Shock and Chain Bolt. Spread out so Chain Bolt doesn't jump.",
    tank = "Hold it; Megavolt hits hard.",
    healer = "Chain Bolt jumps between nearby players.",
    dps = "Spread out so lightning doesn't jump.",
    abilities = {
        A(11082, "tank", "Megavolt on the tank."),
        A(11085, "healer", "Lightning that jumps between nearby players."),
        A(11084, "healer", "Lightning damage on a player."),
    },
}
T["Gnomeregan1:22"] = {
    summary = "Crowd Pummeler 9-60 knocks players around with Crowd Pummel, Trample and Arcing Smash. Keep healers away from it.",
    tank = "Face it away; keep your back to a wall.",
    healer = "Stand at range; Crowd Pummel hits everyone close.",
    dps = "Ranged stand back; melee watch health.",
    abilities = {
        A(10887, "important", "Hits and knocks back players nearby."),
        A(5568, "important", "Tramples players near him."),
        A(8374, "tank", "Arcing smash in front."),
    },
}
T["Gnomeregan1:26"] = {
    summary = "The Dark Iron Ambassador casts Fireball, has Fire Shield and summons a Burning Servant. Interrupt and kill him.",
    tank = "Pick up the servant too.",
    healer = "Fire Shield burns melee.",
    dps = "Interrupt Fireball when you can.",
    abilities = {
        A(9053, "interrupt", "Fire damage on a player. Interrupt it."),
        A(184, "magic", "Fire Shield burns attackers."),
        A(10870, "dps", "Summons a Burning Servant."),
    },
}
T["Gnomeregan2:1"] = {
    summary = "Mekgineer Thermaplugg activates bombs from the walls; walking bombs run at players and explode. Press the buttons on the pillars to stop the bomb chutes, and kill bombs quickly. Knock Away lowers threat.",
    tank = "Taunt back after Knock Away.",
    healer = "Bomb explosions hurt the group.",
    dps = "Press the buttons; kill walking bombs.",
    abilities = {
        A(11511, "important", "Releases walking bombs from the walls."),
        A(10101, "tank", "Knocks the tank back and lowers threat."),
    },
}

-- Razorfen Kraul
T["RazorfenKraul1:1"] = {
    summary = "Roogug is a geomancer quilboar who casts Lightning Bolt and summons an earth elemental. Interrupt him.",
    tank = "Pick up the elemental.",
    healer = "Lightning Bolt on random players.",
    dps = "Interrupt Lightning Bolt.",
    abilities = {
        A(9532, "interrupt", "Lightning bolt."),
        A(nil, "dps", "An earth elemental helps him.", "Earth elemental", "Spell_Nature_EarthElemental_Totem"),
    },
}
T["RazorfenKraul1:4"] = {
    summary = "Aggem Thorncurse summons a Boar Spirit and heals. Kill the spirit or ignore it; burn Aggem.",
    tank = "Hold Aggem and the boar spirit.",
    healer = "Two attackers on the tank.",
    dps = "Burn Aggem; the spirit fades when he dies.",
    abilities = {
        A(8286, "dps", "Summons a boar spirit."),
        A(nil, "interrupt", "Heals himself.", "Healing", "Spell_Nature_HealingWaveGreater"),
    },
}
T["RazorfenKraul1:7"] = {
    summary = "Death Speaker Jargba mind-controls players with Dominate Mind and casts Shadow Bolt. Crowd-control the controlled player and kill him.",
    tank = "If you are controlled, the group must handle you.",
    healer = "Shadow Bolt hits hard.",
    dps = "Interrupt Shadow Bolt; CC mind-controlled players.",
    abilities = {
        A(14515, "important", "Mind controls a player."),
        A(9613, "interrupt", "Shadow damage on a player. Interrupt it."),
    },
}
T["RazorfenKraul1:16"] = {
    summary = "Overlord Ramtusk uses Thunderclap and Battle Shout, and has guards. Pull carefully.",
    tank = "Collect him and his guards.",
    healer = "Thunderclap hits players nearby.",
    dps = "Kill the guards first, then the boss.",
    abilities = {
        A(15548, "healer", "Damages and slows players near him."),
        A(9128, "tank", "Raises attack power of him and his allies."),
    },
}
T["RazorfenKraul1:20"] = {
    summary = "Agathelos the Raging is a huge boar. Rampage hits players around him, Left for Dead is a heavy blow on the tank, and he enrages at 25%.",
    tank = "Use a cooldown at 25%.",
    healer = "Rampage damages everyone near him.",
    dps = "Burn him hard before he enrages at 25%.",
    abilities = {
        A(8285, "important", "Rampage around him."),
        A(8555, "tank", "Heavy hit on the tank."),
        A(30485, "enrage", "Enrage at 25%."),
    },
}
T["RazorfenKraul2:1"] = {
    summary = "Charlga Razorflank casts Chain Bolt, Purity and Renew, and Mana Spike when low on mana. She has guards. Interrupt Renew and Chain Bolt.",
    tank = "Hold her and her guards.",
    healer = "Chain Bolt hits several.",
    dps = "Interrupt her heals every time.",
    abilities = {
        A(8292, "interrupt", "Lightning that jumps between nearby players."),
        A(6077, "magic", "Renew on herself."),
        A(8361, "magic", "Removes harmful effects from herself."),
    },
}
T["RazorfenKraul2:9"] = {
    summary = "Earthcaller Halmgar summons an Earth Rumbler and drops Earthbind Totem. Kill the totem and the elemental.",
    tank = "Pick up the Earth Rumbler.",
    healer = "Lightning Bolt on random players.",
    dps = "Kill the Earthbind totem first.",
    abilities = {
        A(8270, "dps", "Summons an Earth Rumbler."),
        A(2484, "important", "Earthbind totem slows."),
        A(9532, "interrupt", "Lightning bolt."),
    },
}

-- Scarlet Monastery
T["SMHerod:1"] = {
    summary = "Herod, the Scarlet Champion, Whirlwinds periodically: melee step away until it ends. At 40% he enrages. When he dies, a wave of Scarlet Trainees rushes in; AoE them or run.",
    tank = "Step out of Whirlwind and taunt him back. Use cooldowns when he enrages.",
    healer = "Whirlwind hits everyone near him; stay at range.",
    dps = "Melee leave during Whirlwind. Prepare AoE for the trainees after he dies.",
    abilities = {
        A(8989, "deadly", "Whirlwind around him. Step away."),
        A(15496, "tank", "Hits the tank and players beside them."),
        A(8269, "enrage", "Enrage at 40%."),
        A(nil, "dps", "Scarlet Trainees rush in after he dies.", "Trainee wave", "INV_Sword_04"),
    },
}
T["SMCathedral:1"] = {
    summary = "High Inquisitor Fairbanks, found behind the cathedral, is a priest: Curse of Blood, Dispel Magic, Power Word: Shield and Heal. Interrupt heals and dispel his shield.",
    tank = "Hold him; Curse of Blood makes you take more damage.",
    healer = "Remove Curse of Blood.",
    dps = "Interrupt Heal; dispel his shield.",
    abilities = {
        A(12039, "interrupt", "Heals himself."),
        A(11647, "magic", "Shield on himself. Dispel it."),
        A(8282, "curse", "More damage taken."),
    },
}
T["SMCathedral:6"] = {
    summary = "Scarlet Commander Mograine is a paladin with Retribution Aura, Crusader Strike and Hammer of Justice. When he falls, High Inquisitor Whitemane comes in. At half health she puts everyone to sleep and resurrects him, so then you fight both.",
    tank = "Hold Mograine; pick up both after the resurrection.",
    healer = "Whitemane's sleep catches you too; save mana for the second phase.",
    dps = "Burn Mograine; then interrupt Whitemane's heals.",
    abilities = {
        A(14518, "tank", "Crusader strike."),
        A(5589, "important", "Stuns a player."),
        A(8990, "magic", "Retribution aura damages attackers."),
    },
}
T["SMCathedral:16"] = {
    summary = "High Inquisitor Whitemane joins after Mograine dies. At half health she puts everyone to sleep and resurrects Mograine. Then she heals and mind-controls. Interrupt her heals and burn one at a time.",
    tank = "Pick up both after the resurrection.",
    healer = "Everyone sleeps briefly; heal up after.",
    dps = "Interrupt Heal; kill Whitemane first.",
    abilities = {
        A(9481, "interrupt", "Holy damage on a player. Interrupt it."),
        A(12039, "interrupt", "Heals Mograine or herself."),
        A(22187, "magic", "Power word shield."),
        A(14515, "important", "Mind controls a player."),
    },
}
T["SMGraveyard:1"] = {
    summary = "Interrogator Vishas puts Shadow Word: Pain on players. A simple fight.",
    tank = "Hold him in place and keep threat.",
    healer = "Dispel Shadow Word: Pain.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(2767, "magic", "Shadow word pain."),
        A(nil, "tank", "Strong melee attacks on the tank.", "Interrogation", "INV_Mace_01"),
    },
}
T["SMGraveyard:5"] = {
    summary = "Bloodmage Thalnos casts Shadow Bolt, Flame Spike, Flame Shock and Fire Nova. Interrupt and avoid Flame Spike.",
    tank = "Hold him in melee range.",
    healer = "Fire Nova hits nearby.",
    dps = "Interrupt Shadow Bolt.",
    abilities = {
        A(9613, "interrupt", "Shadow damage on a player. Interrupt it."),
        A(8814, "deadly", "Flame spike on the ground."),
        A(12470, "healer", "Fire damage to everyone near him."),
    },
}
T["SMLibrary:1"] = {
    summary = "Houndmaster Loksey comes with three Scarlet Trackers (hounds) and casts Bloodlust. Kill the dogs or AoE them.",
    tank = "Pick up the hounds too.",
    healer = "Several attackers at once.",
    dps = "AoE the hounds, then Loksey.",
    abilities = {
        A(6742, "magic", "Bloodlust. Purge it."),
        A(nil, "dps", "Scarlet Trackers attack with him.", "Hounds", "Ability_Hunter_Pet_Wolf"),
    },
}
T["SMLibrary:16"] = {
    summary = "Arcanist Doan casts Arcane Explosion, Silence and Polymorph. At half health he shields himself with Arcane Bubble and then casts Detonation: run out of range or take heavy damage.",
    tank = "Hold him; run out during Detonation.",
    healer = "Dispel Polymorph. Get out of Detonation range.",
    dps = "Run away when he bubbles.",
    abilities = {
        A(9438, "important", "Shields himself before Detonation."),
        A(9435, "deadly", "Big explosion. Run away."),
        A(9433, "healer", "Arcane explosion."),
        A(13323, "magic", "Turns a player into a sheep. Dispel it."),
        A(8988, "important", "Silences players near him."),
    },
}

-- Razorfen Downs
T["RazorfenDowns1:1"] = {
    summary = "Tuten'kash comes after the gong event. Web Spray roots players and Curse of Tuten'kash adds damage.",
    tank = "Hold him; adds come first from the gong.",
    healer = "Remove the curse as it lands.",
    dps = "Kill the event adds, then him.",
    abilities = {
        A(12252, "important", "Webs players nearby."),
        A(12255, "curse", "Curse damage over time."),
    },
}
T["RazorfenDowns1:10"] = {
    summary = "Mordresh Fire Eye casts Fireball and Fire Nova. Interrupt.",
    tank = "Hold him in place and keep threat.",
    healer = "Fire Nova hits nearby.",
    dps = "Interrupt Fireball when you can.",
    abilities = {
        A(12466, "interrupt", "Fire damage on a player. Interrupt it."),
        A(12470, "healer", "Fire damage to everyone near him."),
    },
}
T["RazorfenDowns1:16"] = {
    summary = "Glutton spreads a Disease Cloud and frenzies.",
    tank = "Hold him in place and keep threat.",
    healer = "Cure diseases as they land.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(12627, "disease", "Disease cloud."),
        A(12795, "enrage", "Attacks faster at low health."),
    },
}
T["RazorfenDowns2:1"] = {
    summary = "Amnennar the Coldbringer casts Frostbolt and Frost Nova, uses Amnennar's Wrath, and summons Frost Spectres at intervals.",
    tank = "Pick up the frost spectres.",
    healer = "Amnennar's Wrath hits nearby.",
    dps = "Kill spectres; interrupt Frostbolt.",
    abilities = {
        A(13009, "healer", "Amnennar's wrath hits nearby."),
        A(15530, "interrupt", "Frost damage and a slow on a player. Interrupt it."),
        A(15531, "magic", "Freezes players near him in place."),
        A(12642, "dps", "Summons frost spectres."),
    },
}

-- Uldaman
T.UldRevelosh = {
    summary = "Revelosh is a stone elemental caster with Lightning Bolt and Chain Lightning. Interrupt and spread out.",
    tank = "Hold him and his guards; he casts from range.",
    healer = "Chain Lightning jumps between players standing close.",
    dps = "Interrupt Lightning Bolt and spread out.",
    abilities = {
        A(15801, "interrupt", "Lightning bolt."),
        A(16006, "healer", "Chain lightning."),
    },
}
T.UldBaelog = {
    summary = "Baelog fights alongside Olaf and Eric \"The Swift\". Baelog shoots from range while the other two fight in melee. Pull all three and kill them one at a time.",
    tank = "Pick up all three dwarves.",
    healer = "Several attackers at once.",
    dps = "Kill Eric first, then Baelog.",
    abilities = {
        A(15620, "healer", "Shoots players from range."),
        A(14516, "tank", "An extra heavy hit on the tank."),
    },
}
T.UldIronaya = {
    summary = "Ironaya the stone keeper. Arcing Smash hits in front, Knock Away throws the tank back and lowers threat, and War Stomp stuns everyone near her.",
    tank = "Keep your back to a wall; taunt after Knock Away.",
    healer = "War Stomp stuns melee.",
    dps = "Stand behind her, out of her frontal attacks.",
    abilities = {
        A(8374, "tank", "Arcing smash in front."),
        A(10101, "tank", "Knocks the tank back and lowers threat."),
        A(11876, "important", "Stuns players near him for a moment."),
    },
}
T.UldObsidianSentinel = {
    summary = "The Obsidian Sentinel reflects spells with Reflection and spawns Obsidian Shards as it takes damage. Kill the shards with area damage. Casters stop when Reflection is up.",
    tank = "Collect the shards as they break off.",
    healer = "Shards add damage on the group.",
    dps = "Stop casting during Reflection; AoE the shards.",
    abilities = {
        A(9906, "important", "Reflects spells."),
        A(10061, "dps", "Obsidian shards break off."),
        A(10072, "healer", "Splintered obsidian."),
    },
}
T.UldAncientStoneKeeper = {
    summary = "The Ancient Stone Keeper summons Sand Storms that move around and damage players inside. Avoid them.",
    tank = "Move him away from storms.",
    healer = "Sand storms hurt anyone they pass over.",
    dps = "Stay out of the storms.",
    abilities = {
        A(10132, "deadly", "Sand storm moves around. Avoid it."),
        A(nil, "tank", "Strong melee attacks on the tank.", "Stone", "INV_Stone_15"),
    },
}
T.UldGalgannFirehammer = {
    summary = "Galgann Firehammer casts Amplify Flames, Fire Nova, Flame Lash and Flame Shock. Interrupt and heal through the fire.",
    tank = "Hold him and his guards.",
    healer = "Fire Nova and Flame Shock.",
    dps = "Interrupt his spells when you can.",
    abilities = {
        A(11969, "healer", "Fire damage to everyone near him."),
        A(9482, "magic", "More fire damage taken."),
        A(8053, "magic", "Fire damage plus a burn over time."),
    },
}
T.UldGrimlok = {
    summary = "Grimlok is a trogg shaman. He casts Lightning Bolt, Chain Bolt, Shrink, Bloodlust, and drops a Tremor Totem.",
    tank = "Hold him; Bloodlust makes him faster.",
    healer = "Chain Bolt jumps between players.",
    dps = "Interrupt Lightning Bolt; kill the totem.",
    abilities = {
        A(9532, "interrupt", "Lightning bolt."),
        A(8292, "healer", "Lightning that jumps between nearby players."),
        A(11892, "magic", "Shrinks a player."),
        A(6742, "magic", "Attack speed buff. Purge it."),
    },
}
T.UldArchaedas = {
    summary = "Archaedas is woken with the Staff of Prehistoria. At intervals he awakens Earthen Guardians, Vault Warders and Earthen dwarves around the room. Kill them or tank them while burning Archaedas.",
    tank = "Pick up the awakened guardians.",
    healer = "Ground Tremor stuns; stand back from it.",
    dps = "Kill guardians as they wake; burn Archaedas.",
    abilities = {
        A(10252, "dps", "Wakes Earthen Guardians."),
        A(10258, "dps", "Wakes Vault Warders."),
        A(6524, "important", "Ground tremor stuns players nearby."),
    },
}

-- Zul'Farrak
T.ZFAntusul = {
    summary = "Antu'sul summons basilisk minions, drops an Earthgrab Totem and a Healing Ward, and heals himself. Kill the totems and the ward.",
    tank = "Collect the basilisks.",
    healer = "Chain Lightning hits several.",
    dps = "Kill the Healing Ward and totems first.",
    abilities = {
        A(11894, "dps", "Summons basilisks."),
        A(11899, "dps", "A ward that heals him. Kill it."),
        A(8376, "important", "Earthgrab totem roots."),
        A(16006, "healer", "Chain lightning."),
    },
}
T.ZFThekatheMartyr = {
    summary = "Theka the Martyr turns into a scarab during the fight and becomes immune to physical damage; casters keep damaging him then. Fevered Plague is a disease that should be cured.",
    tank = "Hold him in place and keep threat.",
    healer = "Cure diseases as they land.",
    dps = "Casters burn him in scarab form.",
    abilities = {
        A(11089, "important", "Transforms; immune to physical damage."),
        A(8600, "disease", "Fevered plague."),
    },
}
T.ZFWitchDoctorZumrah = {
    summary = "Witch Doctor Zum'rah raises zombies from the graves around him and puts down a Ward of Zum'rah that summons skeletons. Kill the ward.",
    tank = "Collect the zombies as they rise.",
    healer = "Shadow Bolt Volley hits the whole group.",
    dps = "Kill the Ward of Zum'rah first.",
    abilities = {
        A(11086, "dps", "Ward that summons skeletons."),
        A(15245, "healer", "Shadow bolt volley."),
        A(12491, "interrupt", "Heals himself or an ally. Interrupt it."),
    },
}
T.ZFSezzziz = {
    summary = "The Pyramid event: free Sergeant Bly's group, then defend the stairs from waves of trolls. Shadowpriest Sezz'ziz and Nekrum Gutchewer come last. Bly's crew then turns on you.",
    tank = "Hold the top of the stairs.",
    healer = "Long event; manage mana.",
    dps = "AoE the troll waves on the stairs.",
    abilities = {
        A(8600, "disease", "Nekrum's fevered plague."),
        A(19471, "important", "Nekrum charges."),
    },
}
T.ZFSergeantBly = {
    summary = "Sergeant Bly and his crew (Weegli, Raven, Oro, Murta) help with the Pyramid event, then turn hostile. Let Weegli blow the door first.",
    tank = "Pick up all of them at once.",
    healer = "Several enemies hit at once; watch everyone.",
    dps = "Kill his crew, then Bly.",
    abilities = {
        A(11972, "interrupt", "Interrupts a spellcaster."),
        A(12170, "tank", "Counterattack after he blocks."),
    },
}
T.ZFHydromancerVelratha = {
    summary = "Hydromancer Velratha stands at the pool where Gahz'rilla is summoned, with naga guards. She casts Frostbolt and heals with Healing Wave. Interrupt her heals and kill the guards.",
    tank = "Hold her and her guards together.",
    healer = "Frostbolt slows and damages the tank.",
    dps = "Interrupt Healing Wave every time.",
    abilities = {
        A(10180, "interrupt", "Frost damage and a slow on a player. Interrupt it."),
        A(12491, "interrupt", "Heals herself or an ally. Interrupt it."),
    },
}
T.ZFGahzrilla = {
    summary = "Gahz'rilla is summoned with the Mallet of Zul'Farrak. Freeze Solid, Icicle and Gahz'rilla Slam that hits everyone near him.",
    tank = "Hold him; Slam hits hard.",
    healer = "Freeze Solid locks a player.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(11836, "magic", "Freezes a player."),
        A(11131, "healer", "Frost damage on a player."),
        A(11902, "important", "Slam everyone near him."),
    },
}
T.ZFChiefUkorzSandscalp = {
    summary = "Chief Ukorz Sandscalp with Ruuzlu. Cleave and Frenzy. Kill Ruuzlu first.",
    tank = "Face him away from the group.",
    healer = "Frenzy raises his damage; heal the tank.",
    dps = "Kill Ruuzlu first, then Ukorz.",
    abilities = {
        A(15496, "tank", "Hits the tank and players beside them."),
        A(8269, "enrage", "Attacks faster at low health."),
    },
}

-- Maraudon
T["Maraudon1:1"] = {
    summary = "Noxxion is a poison elemental. Toxic Volley hits everyone, Uppercut knocks the tank back, and periodically he splits into Noxxion's Spawns while he becomes untargetable. Kill or AoE the spawns.",
    tank = "Pick up the spawns when he splits.",
    healer = "Toxic Volley hits everyone; cure poison.",
    dps = "AoE the spawns when he splits.",
    abilities = {
        A(21687, "poison healer", "Poison damage on everyone."),
        A(21707, "dps", "Splits into spawns."),
        A(10966, "tank", "Uppercut knocks the tank back."),
    },
}
T["Maraudon1:7"] = {
    summary = "Razorlash is a thorny beast who cleaves. Simple fight.",
    tank = "Face him away from the group.",
    healer = "Steady damage on the tank.",
    dps = "Stand behind him, out of his frontal attacks.",
    abilities = {
        A(40504, "tank", "Hits the tank and players beside them."),
        A(nil, "tank", "Strong melee attacks on the tank.", "Thorns", "Spell_Nature_Thorns"),
    },
}
T["Maraudon1:16"] = {
    summary = "Lord Vyletongue blinks around, uses Smoke Bomb and shoots with Multi-Shot. His satyr guards join.",
    tank = "Pick him up after each Blink.",
    healer = "Multi-Shot hits several.",
    dps = "Kill the guards first.",
    abilities = {
        A(21655, "important", "Blinks out of melee range."),
        A(7964, "important", "Smoke bomb stuns."),
        A(21390, "healer", "Hits several players."),
    },
}
T["Maraudon1:27"] = {
    summary = "Celebras the Cursed casts Wrath, Entangling Roots, Twisted Tranquility and Corrupt Forces of Nature, which summons treants. Interrupt Tranquility.",
    tank = "Pick up the treants he summons.",
    healer = "Twisted Tranquility damages the group.",
    dps = "Interrupt Twisted Tranquility.",
    abilities = {
        A(21793, "interrupt", "Twisted tranquility."),
        A(21968, "dps", "Summons treants."),
        A(12747, "magic", "Entangling roots."),
        A(21807, "interrupt", "Nature damage on a player. Interrupt it."),
    },
}
T["Maraudon2:1"] = {
    summary = "Landslide is a big earth elemental. Landslide knocks everyone back, Knock Away throws the tank, Trample hits nearby.",
    tank = "Keep your back to a wall.",
    healer = "Knockbacks scatter the group.",
    dps = "Ranged stand back from the knockbacks.",
    abilities = {
        A(21808, "important", "Knocks everyone back."),
        A(10101, "tank", "Knocks the tank back and lowers threat."),
        A(5568, "important", "Tramples players near him."),
    },
}
T["Maraudon2:7"] = {
    summary = "Tinkerer Gizlock throws bombs and uses a Goblin Dragon Gun. Stay out of the gun's cone.",
    tank = "Face him away from the group.",
    healer = "Bombs and fire hurt the group.",
    dps = "Stay out of the dragon gun's cone.",
    abilities = {
        A(21833, "deadly", "Goblin dragon gun cone."),
        A(9143, "healer", "Throws a bomb at a player."),
        A(29419, "important", "Bomb that disorients players."),
    },
}
T["Maraudon2:12"] = {
    summary = "Rotgrip is a giant crocolisk with Puncture and Fatal Bite.",
    tank = "Hold her; bites are hard.",
    healer = "Heavy damage on the tank; keep heals going.",
    dps = "Burn her down; nothing special to avoid.",
    abilities = {
        A(21911, "tank", "Puncture lowers armor."),
        A(16495, "tank", "Heavy bite on the tank."),
    },
}
T["Maraudon2:16"] = {
    summary = "Princess Theradras throws Boulders, creates a Dust Field, and uses Repulsive Gaze, which knocks back. Keep the healer out of range.",
    tank = "Repulsive Gaze knocks you back; taunt.",
    healer = "Boulders hit ranged players.",
    dps = "Stay out of the Dust Field.",
    abilities = {
        A(21832, "healer", "Boulder at a player."),
        A(21909, "deadly", "Dust field around her."),
        A(21869, "important", "Repulsive gaze knocks back."),
    },
}

-- Sunken Temple
T.STAtalalarion = {
    summary = "Atal'alarion is summoned by activating the statues in the right order. Sweeping Slam hits players in front and Ground Tremor stuns.",
    tank = "Face him away from the group.",
    healer = "Ground Tremor stuns; stand back from it.",
    dps = "Stand behind him, out of his frontal attacks.",
    abilities = {
        A(12887, "tank", "Sweeping slam."),
        A(6524, "important", "Ground tremor stuns."),
    },
}
T.STJammalan = {
    summary = "Jammal'an the Prophet and Ogom the Wretched. Jammal'an casts Flamestrike, Healing Wave and Hex of Jammal'an: a hexed player turns into a troll and attacks the group. Kill Ogom first.",
    tank = "Hold both of them together.",
    healer = "Hex of Jammal'an turns a player hostile; dispel it.",
    dps = "Interrupt Healing Wave; avoid Flamestrike.",
    abilities = {
        A(12479, "magic", "Hexes a player; they attack the group."),
        A(12468, "deadly", "Fire on the ground. Move out."),
        A(12492, "interrupt", "Heals himself or an ally. Interrupt it."),
    },
}
T.STOgom = {
    summary = "Ogom the Wretched fights next to Jammal'an. Shadow Bolt, Shadow Word: Pain and Curse of Weakness.",
    tank = "Hold him with Jammal'an.",
    healer = "Dispel Shadow Word: Pain.",
    dps = "Kill him before Jammal'an.",
    abilities = {
        A(12471, "interrupt", "Shadow damage on a player. Interrupt it."),
        A(11639, "magic", "Shadow word pain."),
        A(12493, "curse", "Curse of weakness."),
    },
}
T.STDreamscythe = {
    summary = "Dreamscythe is one of the green dragonkin. Acid Breath in front and Wing Flap behind.",
    tank = "Face it away from the group.",
    healer = "Acid Breath hurts anyone in front.",
    dps = "Stand at its side, out of breath and wings.",
    abilities = {
        A(12884, "deadly", "Acid breath in front."),
        A(12882, "important", "Wing flap knocks back."),
    },
}
T.STWeaver = {
    summary = "Weaver is a green dragonkin like Dreamscythe: Acid Breath and Wing Flap.",
    tank = "Face it away from the group.",
    healer = "Acid Breath hurts anyone in front.",
    dps = "Stand at its side, out of breath and wings.",
    abilities = {
        A(12884, "deadly", "Acid breath in front."),
        A(12882, "important", "Wing flap knocks back."),
    },
}
T.STMorphaz = {
    summary = "Morphaz and Hazzas guard Eranikus's shade. Acid Breath and Wing Flap.",
    tank = "Face them away from the group.",
    healer = "Acid Breath hurts anyone in front.",
    dps = "Stand at their sides, out of the breaths.",
    abilities = {
        A(12884, "deadly", "Acid on everyone in front of it."),
        A(12882, "important", "Knocks back players near it."),
    },
}
T.STHazzas = {
    summary = "Hazzas fights with Morphaz. Acid Breath and Wing Flap.",
    tank = "Face them away from the group.",
    healer = "Acid Breath hurts anyone in front.",
    dps = "Stand at their sides, out of the breaths.",
    abilities = {
        A(12884, "deadly", "Acid on everyone in front of it."),
        A(12882, "important", "Knocks back players near it."),
    },
}
T.STAvatarofHakkar = {
    summary = "The Avatar of Hakkar event: put out the Eternal Flames with the Egg of Hakkar while Hakkari adds pour in. Then the Avatar appears: Lash, Curse of Tongues and Cause Insanity (mind control).",
    tank = "Hold the Avatar away from the group.",
    healer = "Remove Curse of Tongues.",
    dps = "Kill adds during the event.",
    abilities = {
        A(12888, "important", "Mind controls a player."),
        A(12889, "curse", "Curse of tongues."),
        A(6607, "tank", "Knocks a player back."),
    },
}
T.STEranikus = {
    summary = "The Shade of Eranikus. Deep Slumber puts players to sleep; Acid Breath in front; War Stomp.",
    tank = "Face him away from the group.",
    healer = "Dispel Deep Slumber from players.",
    dps = "Stand at his side, out of breath and stomp.",
    abilities = {
        A(12890, "magic", "Deep slumber sleeps players."),
        A(12884, "deadly", "Acid on everyone in front of it."),
        A(11876, "important", "Stuns players near him for a moment."),
    },
}
T.STTrollMinibosses = {
    summary = "Six troll minibosses on the balconies (Gasher, Loro, Hukku, Zolo, Mijan, Zul'Lor). Killing all six opens the way to Jammal'an. Hukku summons voidwalkers; Mijan heals.",
    tank = "Pull each with its guards.",
    healer = "Mijan heals; interrupt.",
    dps = "Kill Mijan's Healing Ward.",
    abilities = {
        A(12790, "dps", "Hukku summons guardians."),
        A(11899, "dps", "Mijan's healing ward."),
        A(12058, "healer", "Zolo's chain lightning."),
        A(12530, "magic", "Zul'Lor's frailty."),
    },
}

-- Blackrock Depths
T.BRDPyron = {
    summary = "Overmaster Pyron is a fire elemental outside the instance by the quarry. Fire Nova and Fire Blast. Kill him for the Incendius quest.",
    tank = "Hold him away from the dwarves nearby.",
    healer = "Fire Nova hits nearby; fire resistance helps.",
    dps = "Burn him quickly; there is little else to do.",
    abilities = {
        A(12470, "healer", "Fire damage to everyone near him."),
        A(13341, "tank", "Instant fire damage on a player."),
    },
}
T.BRDLordRoccor = {
    summary = "Lord Roccor is an earth elemental: Flame Shock, Earth Shock and Ground Tremor (stun).",
    tank = "Hold him; Earth Shock interrupts casters.",
    healer = "Ground Tremor stuns; stand back from it.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(13729, "magic", "Fire damage plus a burn over time."),
        A(13728, "interrupt", "Nature damage that interrupts spellcasting."),
        A(6524, "important", "Ground tremor stuns."),
    },
}
T.BRDHighInterrogatorGerstahn = {
    summary = "High Interrogator Gerstahn: Shadow Word: Pain, Mana Burn, Psychic Scream (fear) and Shadow Shield. Dispel and interrupt.",
    tank = "Fear Ward helps against Psychic Scream.",
    healer = "Mana Burn drains your mana; stay back.",
    dps = "Dispel her Shadow Shield.",
    abilities = {
        A(13704, "important", "Fears nearby players."),
        A(14033, "important", "Burns mana from a caster."),
        A(14032, "magic", "Shadow word pain."),
        A(12040, "magic", "Shadow shield."),
    },
}
T.BRDArena = {
    summary = "The Ring of Law: step into the arena and fight two waves of beasts or soldiers, then one of six arena bosses at random (Anub'shiah, Eviscerator, Gorosh, Grizzle, Hedrum, Ok'thor). Theldren appears if you use the Banner of Provocation.",
    tank = "Pick up each wave as it enters.",
    healer = "Several enemies hit at once; watch everyone.",
    dps = "AoE the waves as they come.",
    abilities = {
        A(15589, "deadly", "Gorosh's whirlwind."),
        A(15471, "important", "Anub'shiah's enveloping web."),
        A(15245, "healer", "Eviscerator's shadow bolt volley."),
        A(15475, "poison", "Hedrum's baneful poison."),
        A(15534, "magic", "Ok'thor's polymorph."),
        A(6524, "important", "Grizzle's ground tremor."),
    },
}
T.BRDTheldren = {
    summary = "Theldren and his team of four appear in the Ring of Law if you use the Banner of Provocation. A PvP-style fight: kill healers first.",
    tank = "Pick up the melee members.",
    healer = "Several enemies hit at once; watch everyone.",
    dps = "Kill their healers first.",
    abilities = {
        A(19134, "important", "Fears players."),
        A(27577, "important", "Charges a player."),
    },
}
T.BRDHoundmaster = {
    summary = "Houndmaster Grebmar with his dogs. Bloodlust, Demoralizing Shout and Pummel.",
    tank = "Pick up the dogs along with him.",
    healer = "Pummel interrupts healers.",
    dps = "Kill the dogs, then the Houndmaster.",
    abilities = {
        A(21049, "magic", "Attack speed buff. Purge it."),
        A(15615, "interrupt", "Interrupts a spellcaster."),
        A(13730, "tank", "Demoralizing shout."),
    },
}
T.BRDPyromantLoregrain = {
    summary = "Pyromancer Loregrain casts Flame Shock and Molten Blast and drops a Scorching Totem. Kill the totem.",
    tank = "Hold him in place and keep threat.",
    healer = "Steady fire damage on the group.",
    dps = "Kill the Scorching Totem.",
    abilities = {
        A(15038, "dps", "Scorching totem."),
        A(15095, "healer", "Fire damage on players in front of him."),
        A(15616, "magic", "Fire damage plus a burn over time."),
    },
}
T.BRDWarderStilgiss = {
    summary = "Warder Stilgiss in the Vault: Frostbolt, Frost Nova and Frost Ward. Verek, his hound, joins.",
    tank = "Hold both of them together.",
    healer = "Frost Nova roots players near him.",
    dps = "Interrupt Frostbolt when you can.",
    abilities = {
        A(12675, "interrupt", "Frost damage and a slow on a player. Interrupt it."),
        A(12674, "magic", "Freezes players near him in place."),
    },
}
T.BRDVerek = {
    summary = "Verek, Stilgiss's hound: Curse of Blood and Enrage.",
    tank = "Hold him with Stilgiss.",
    healer = "Remove Curse of Blood.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(15042, "curse", "Curse of blood."),
        A(8599, "enrage", "Deals more damage at low health."),
    },
}
T.BRDFineousDarkvire = {
    summary = "Fineous Darkvire is a paladin: Holy Light, Holy Strike, Kick and Devotion Aura. Interrupt Holy Light.",
    tank = "Hold him in place and keep threat.",
    healer = "Kick interrupts healers.",
    dps = "Interrupt Holy Light every time.",
    abilities = {
        A(15493, "interrupt", "Big heal on himself. Interrupt it."),
        A(13953, "tank", "Holy damage on the tank."),
        A(11978, "interrupt", "Interrupts a spellcaster."),
    },
}
T.BRDLordIncendius = {
    summary = "Lord Incendius at the Black Anvil: Fire Storm, Fiery Burst, Mighty Blow and Curse of the Elemental Lord. Fire resistance helps.",
    tank = "Mighty Blow knocks back.",
    healer = "Fire Storm hits everyone.",
    dps = "Remove the curse as it lands.",
    abilities = {
        A(13899, "healer", "Fire rains on everyone around him."),
        A(13900, "healer", "Fire damage to players near him."),
        A(14099, "tank", "Heavy blow that knocks the tank back."),
        A(26977, "curse", "Curse of the Elemental Lord."),
    },
}
T.BRDBaelGar = {
    summary = "Bael'Gar is a lava giant who summons Spawns of Bael'Gar and Magma Splash on the tank.",
    tank = "Pick up the spawns as they appear.",
    healer = "Magma Splash stacks on the tank.",
    dps = "Kill the spawns, then Bael'Gar.",
    abilities = {
        A(13895, "dps", "Summons spawns."),
        A(13880, "tank", "Stacking fire damage and armor loss on the tank."),
    },
}
T.BRDGeneralAngerforge = {
    summary = "General Angerforge in the Military Quarter: Mighty Blow, Hamstring and Cleave. At low health he calls Anvilrage reinforcements; burn him.",
    tank = "Hold him; pick up reinforcements.",
    healer = "Many adds at low health.",
    dps = "Burn him before the adds.",
    abilities = {
        A(14099, "tank", "Heavy blow that knocks the tank back."),
        A(20691, "tank", "Hits the tank and players beside them."),
        A(9080, "tank", "Slows the tank's movement."),
    },
}
T.BRDGolemLordArgelmach = {
    summary = "Golem Lord Argelmach activates golems around him. Lightning Shield, Chain Lightning and Shock.",
    tank = "Pick up the golems he activates.",
    healer = "Chain Lightning hits several.",
    dps = "Kill the golems first, then Argelmach.",
    abilities = {
        A(15305, "healer", "Chain lightning."),
        A(15507, "magic", "Lightning shield."),
        A(15605, "interrupt", "Lightning damage on a player."),
    },
}
T.BRDFlamelash = {
    summary = "Ambassador Flamelash calls Burning Spirits from the runes around the room. If they reach him they empower him. Kill them on the way.",
    tank = "Hold him in the middle.",
    healer = "Fire Blast on the tank.",
    dps = "Kill the Burning Spirits before they reach him.",
    abilities = {
        A(14744, "dps", "Burning spirits empower him."),
        A(13342, "tank", "Instant fire damage on a player."),
    },
}
T.BRDTomb = {
    summary = "The Summoner's Tomb: seven dwarf spirits attack one after another. Then Doom'rel opens the door.",
    tank = "Pick up each spirit as it attacks.",
    healer = "A long fight; pace your mana.",
    dps = "Kill each spirit as it comes.",
    abilities = {
        A(nil, "important", "Seven spirits come one by one.", "Seven", "Spell_Shadow_RaiseDead"),
        A(nil, "dps", "Doom'rel last.", "Doom'rel", "Spell_Shadow_Curse"),
    },
}
T.BRDMagmus = {
    summary = "Magmus is a huge golem: Fiery Burst and War Stomp. Fire jets from the walls hit players near the doorway.",
    tank = "Hold him; War Stomp stuns.",
    healer = "Fire Burst hits nearby.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(15668, "healer", "Fire damage to players near him."),
        A(15593, "important", "Stuns players near him for a moment."),
    },
}
T.BRDPrincess = {
    summary = "Princess Moira Bronzebeard heals the Emperor. Interrupt her Heal and Renew. Don't kill her if you have the quest.",
    tank = "Hold the Emperor away from Moira.",
    healer = "Mind Blast hits hard; keep players topped.",
    dps = "Interrupt every Heal she casts.",
    abilities = {
        A(15586, "interrupt", "Heals the Emperor."),
        A(8362, "magic", "Heal over time on herself. Dispel it."),
        A(15587, "interrupt", "Shadow damage on a player. Interrupt it."),
    },
}
T.BRDImperatorDagranThaurissan = {
    summary = "Emperor Dagran Thaurissan, with Princess Moira. Hand of Thaurissan stuns a player and Avatar of Flame hits everyone. Keep Moira interrupted.",
    tank = "Hold him; use cooldowns.",
    healer = "Avatar of Flame hits the group.",
    dps = "Interrupt Moira; burn the Emperor.",
    abilities = {
        A(17492, "important", "Stuns a player."),
        A(15636, "healer", "Avatar of flame."),
    },
}

-- Blackrock Spire
T.LBRSOmokk = {
    summary = "Highlord Omokk stands on a ledge with several ogres around him. Knock Away can throw players off the edge, so fight with your back to the wall. He frenzies at low health. Pull his ogres carefully.",
    tank = "Keep your back to a wall, never to the ledge. Taunt back after Knock Away.",
    healer = "Frenzy raises the tank's damage near the end.",
    dps = "Kill the ogres first, then Omokk.",
    abilities = {
        A(10101, "tank", "Knocks the tank back and lowers threat."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.LBRSVosh = {
    summary = "Shadow Hunter Vosh'gajin is a troll with guards. She hexes players and casts Curse of Blood. Dispel the hex quickly and remove the curse.",
    tank = "Hold her and her guards together.",
    healer = "Dispel Hex; remove Curse of Blood.",
    dps = "Kill the guards first, then Vosh'gajin.",
    abilities = {
        A(16097, "magic", "Turns a player into a frog."),
        A(16098, "curse", "More physical damage taken."),
    },
}
T.LBRSVoone = {
    summary = "War Master Voone throws axes at players and uses Mortal Strike, Cleave, Uppercut, Snap Kick and Pummel. A melee-heavy fight; keep him faced away.",
    tank = "Face him away from the group; Uppercut knocks you back.",
    healer = "Mortal Strike reduces healing on the tank.",
    dps = "Stand behind him out of Cleave.",
    abilities = {
        A(16856, "tank", "Mortal strike reduces healing."),
        A(15284, "tank", "Cleave in front of him."),
        A(16075, "healer", "Throws an axe at a player."),
        A(10966, "tank", "Uppercut knocks the tank back."),
    },
}
T.LBRSSmolderweb = {
    summary = "Mother Smolderweb crystallizes players (stun), poisons with Mother's Milk and summons Spire Spiderlings. AoE the spiderlings.",
    tank = "Gather spiderlings as they spawn.",
    healer = "Cure the poison; crystallized players can't act.",
    dps = "AoE the spiderlings, then Smolderweb.",
    abilities = {
        A(16104, "important", "Crystallizes players in place."),
        A(16468, "poison", "Poison on a player."),
        A(16103, "dps", "Summons spiderlings."),
    },
}
T.LBRSZigris = {
    summary = "Quartermaster Zigris shoots from range, throws Stun Bombs, nets players with Hooked Net and drinks Healing Potions. Close the distance and burn him.",
    tank = "Run in to melee; he shoots from range.",
    healer = "Stun Bomb stuns everyone near the target.",
    dps = "Burn through his healing potions.",
    abilities = {
        A(16497, "important", "Stuns players near the target."),
        A(15609, "important", "Nets a player."),
        A(15504, "dps", "Drinks a healing potion."),
        A(16496, "healer", "Shoots a player."),
    },
}
T.LBRSHalycon = {
    summary = "Halycon is a big worg in her den. Rend bleeds the tank and Thrash adds extra attacks. When she dies, Gizrul the Slavener comes running.",
    tank = "Hold her; Gizrul arrives after she dies.",
    healer = "Rend bleeds the tank; heal through it.",
    dps = "Burn her, then get ready for Gizrul.",
    abilities = {
        A(13738, "tank", "Bleed on the tank."),
        A(3391, "tank", "Thrash: extra attacks."),
    },
}
T.LBRSSlavener = {
    summary = "Gizrul the Slavener arrives after Halycon dies. Fatal Bite hits hard, Infected Bite is a disease, and he frenzies at low health.",
    tank = "Save a cooldown for his frenzy.",
    healer = "Cure the disease from Infected Bite.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(16495, "tank", "Heavy bite on the tank."),
        A(16128, "disease", "Disease from his bite."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.LBRSWyrmthalak = {
    summary = "Overlord Wyrmthalak is the last boss of Lower Blackrock Spire. Blast Wave hits everyone close, Cleave and Knock Away hit the tank, and Demoralizing Shout lowers attack power. At low health he calls two Spirestone Warlords.",
    tank = "Pick up the warlords when they come.",
    healer = "Blast Wave and the warlords add damage near the end.",
    dps = "Burn him; switch to the warlords if needed.",
    abilities = {
        A(11130, "healer", "Blast wave around him."),
        A(20686, "tank", "Knocks the tank back."),
        A(20691, "tank", "Hits the tank and players beside them."),
        A(23511, "tank", "Lowers attack power."),
    },
}
T.LBRSDoomhowl = {
    summary = "Urok Doomhowl is summoned with a quest at his pedestal. Waves of ogres come first, then Urok. Intimidating Roar fears players, Rend bleeds the tank.",
    tank = "Collect the ogre waves, then Urok.",
    healer = "Several waves; manage mana.",
    dps = "AoE the ogres as each wave arrives.",
    abilities = {
        A(16508, "important", "Fears players near him."),
        A(16509, "tank", "Bleed on the tank."),
    },
}
T.LBRSGrayhoof = {
    summary = "Mor Grayhoof is summoned with the Brazier of Beckoning. He shifts between forms: bear (Maul, Swipe), cat (Shred, Rake), faerie dragon (Arcane Explosion, Chain Lightning, Sleep) and casts Hurricane, Healing Touch and Rejuvenation.",
    tank = "Hold him in every form; bear form hits hard.",
    healer = "Hurricane hits everyone; dispel Sleep.",
    dps = "Interrupt Healing Touch; avoid Hurricane.",
    abilities = {
        A(27530, "deadly", "Hurricane on an area."),
        A(27527, "interrupt", "Healing touch."),
        A(27546, "important", "Faerie dragon form."),
        A(20663, "magic", "Puts a player to sleep."),
    },
}
T.UBRSEmberseer = {
    summary = "Pyroguard Emberseer is freed when you kill the Blackhand Incarcerators around him. He casts Fire Nova, Flame Buffet and Pyroblast. Fire resistance helps.",
    tank = "Kill the incarcerators, then pick him up.",
    healer = "Fire Nova hits everyone close.",
    dps = "Kill the incarcerators first.",
    abilities = {
        A(23462, "healer", "Fire nova around him."),
        A(23341, "important", "Stacking fire damage."),
        A(17274, "healer", "Pyroblast on a player."),
    },
}
T.UBRSSolakar = {
    summary = "Solakar Flamewreath appears in the Rookery after you touch the eggs. Waves of dragonkin come first; destroy eggs before they hatch. Solakar uses War Stomp.",
    tank = "Hold the dragonkin waves.",
    healer = "War Stomp stuns players near him.",
    dps = "Break eggs and kill dragonkin.",
    abilities = {
        A(16727, "important", "Stuns players near him."),
        A(15746, "dps", "Eggs hatch into dragonkin."),
    },
}
T.UBRSRend = {
    summary = "Warchief Rend Blackhand rides Gyth after waves of orcs and dragonkin in the stadium. When Gyth dies, Rend fights on foot: Whirlwind, Cleave, Mortal Strike and Frenzy.",
    tank = "Hold Gyth, then Rend when he dismounts.",
    healer = "Whirlwind hits everyone near him.",
    dps = "AoE the waves; step out of Whirlwind.",
    abilities = {
        A(13736, "deadly", "Whirlwind around him."),
        A(16856, "tank", "Mortal strike."),
        A(15284, "tank", "Hits the tank and players beside them."),
        A(8269, "enrage", "Attacks faster at low health."),
    },
}
T.UBRSGyth = {
    summary = "Gyth is Rend's dragon: Corrosive Acid, Flame Breath and Freeze breath, and Knock Away. Face him away from the group.",
    tank = "Face Gyth away and keep your back to a wall.",
    healer = "Breath damage on the tank.",
    dps = "Stand at his side, out of breath and stomp.",
    abilities = {
        A(16390, "deadly", "Flame breath in front."),
        A(16359, "tank", "Corrosive acid breath."),
        A(16350, "magic", "Freezing breath."),
        A(10101, "tank", "Knocks the tank back."),
    },
}
T.UBRSBeast = {
    summary = "The Beast is a huge core hound. Flamebreak knocks back, Terrifying Roar fears, Berserker Charge hits a player, and he casts Fireball and Fire Blast. Fear protection helps.",
    tank = "Keep your back to a wall; Fear Ward or Berserker Rage.",
    healer = "Terrifying Roar fears everyone near him.",
    dps = "Stand behind him, out of his frontal attacks.",
    abilities = {
        A(16785, "important", "Knocks back players near him."),
        A(14100, "important", "Fears players near him."),
        A(15570, "magic", "Fire damage over time. Dispel it."),
        A(16636, "important", "Charges a player."),
    },
}
T.UBRSDrakkisath = {
    summary = "General Drakkisath with two Chromatic Elite Guards. Flamestrike, Cleave, Conflagration and Thunderclap. Tank the guards away or kill them first.",
    tank = "Three tanks if possible: Drakkisath and the guards.",
    healer = "Conflagration disorients players.",
    dps = "Stay out of Flamestrike.",
    abilities = {
        A(16805, "important", "Conflagration disorients."),
        A(16419, "deadly", "Flamestrike on the ground."),
        A(15548, "healer", "Damages and slows players near him."),
        A(15284, "tank", "Hits the tank and players beside them."),
    },
}
T.UBRSValthalak = {
    summary = "Lord Valthalak is summoned with the Brazier of Beckoning. He casts Shadow Bolt Volley and Shadow Wrath and summons Spectral Assassins; he frenzies at low health.",
    tank = "Hold him; pick up the assassins.",
    healer = "Shadow Bolt Volley hits everyone.",
    dps = "Kill the Spectral Assassins as they appear.",
    abilities = {
        A(27382, "healer", "Shadow bolts at everyone."),
        A(27286, "important", "Big shadow damage on a player."),
        A(27249, "dps", "Spectral assassins."),
        A(8269, "enrage", "Attacks faster at low health."),
    },
}
T.UBRSAnvilcrack = {
    summary = "Goraluk Anvilcrack, the blacksmith: Strike, Head Crack and Backhand. A short melee fight.",
    tank = "Hold him; Backhand stuns you.",
    healer = "Steady damage on the tank.",
    dps = "Stand behind him, out of his frontal attacks.",
    abilities = {
        A(16172, "tank", "Heavy hit that stuns the tank."),
        A(6253, "tank", "Backhand stuns."),
    },
}

-- Dire Maul
T.DMEPusillin = {
    summary = "Pusillin the imp runs away through Dire Maul East when you talk to him, stopping a few times. Chase him to the end, where he fights with five Wildspawn Imps and becomes larger with Spirit of Runn Tum. He casts Fire Blast, Fireball and Blast Wave.",
    tank = "Gather the imps together with Pusillin.",
    healer = "Blast Wave hits everyone near him; stand back.",
    dps = "AoE the imps; interrupt Fireball.",
    abilities = {
        A(22735, "enrage", "Grows and hits harder."),
        A(22424, "healer", "Blast wave around him."),
        A(15228, "interrupt", "Fire damage on a player. Interrupt it."),
        A(14145, "healer", "Fire blast on a player."),
    },
}
T.DMEZevrimThornhoof = {
    summary = "Zevrim Thornhoof stands at his altar with Old Ironbark nearby. Sacrifice places a random player on the altar, stunned and losing health; heal them until it ends. Intense Pain hits everyone near him.",
    tank = "Hold him; if you're sacrificed someone must taunt.",
    healer = "Heal the sacrificed player through the drain.",
    dps = "Burn him; ranged stay out of Intense Pain.",
    abilities = {
        A(22651, "important", "Sacrifices a player on the altar."),
        A(22478, "healer", "Shadow damage to players near him."),
    },
}
T.DMEHydro = {
    summary = "Hydrospawn is a water elemental. Massive Geyser throws players in the air, Riptide stuns, and he submerges and summons Hydrolings that need to be killed.",
    tank = "Pick up the Hydrolings when they appear.",
    healer = "Massive Geyser and fall damage spike players; Riptide stuns.",
    dps = "AoE the Hydrolings, then Hydrospawn.",
    abilities = {
        A(22421, "important", "Throws players into the air."),
        A(22419, "magic", "Stuns players near him."),
        A(22714, "dps", "Summons Hydrolings."),
    },
}
T.DMELethtendris = {
    summary = "Lethtendris is a satyr warlock with her imp Pimgib. She casts Void Bolt, Shadow Bolt Volley, Immolate, Curse of Thorns and Curse of Tongues, and Enlarges herself.",
    tank = "Hold Lethtendris; someone takes Pimgib.",
    healer = "Remove curses; Shadow Bolt Volley hits everyone.",
    dps = "Kill Pimgib first, interrupt Void Bolt.",
    abilities = {
        A(22709, "interrupt", "Void bolt on a player."),
        A(14887, "healer", "Shadow bolts at everyone."),
        A(16247, "curse", "Damages attackers of the cursed player."),
        A(13338, "curse", "Slows spellcasting."),
    },
}
T.DMEPimgib = {
    summary = "Pimgib is Lethtendris's imp: Fireball, Flame Buffet and Blast Wave. Kill him first.",
    tank = "Hold him next to Lethtendris.",
    healer = "Blast Wave hits players near him.",
    dps = "Kill him first; interrupt Fireball.",
    abilities = {
        A(14034, "interrupt", "Fire damage on a player. Interrupt it."),
        A(15744, "healer", "Blast wave around him."),
        A(22713, "healer", "Stacking fire damage."),
    },
}
T.DMEAlzzin = {
    summary = "Alzzin the Wildshaper changes form during the fight: satyr (Wither, Enervate, Thorns), bear (Mangle, Knock Away) and wolf (Vicious Bite). He heals with Wild Regeneration; purge or dispel it.",
    tank = "Taunt after Knock Away; use cooldowns in bear form.",
    healer = "Remove Wither; Enervate drains energy.",
    dps = "Purge Wild Regeneration.",
    abilities = {
        A(22662, "curse", "Wither: damage over time."),
        A(22689, "tank", "Mangle in bear form."),
        A(7948, "magic", "Heals him over time. Purge it."),
        A(10101, "tank", "Knock away in bear form."),
        A(22128, "magic", "Thorns damages attackers."),
    },
}
T.DMEIsalien = {
    summary = "Isalien is summoned with the Brazier of Beckoning. She shoots Multi-Shot, nets players, casts Starshards and Regrowth, and calls her cat Empyrean.",
    tank = "Hold her and keep Empyrean next to her.",
    healer = "Starshards hit hard; keep the target topped.",
    dps = "Interrupt Regrowth; kill Empyrean.",
    abilities = {
        A(27636, "healer", "Starshards on a player."),
        A(27637, "interrupt", "Regrowth on herself."),
        A(27639, "dps", "Calls Empyrean."),
        A(12024, "important", "Nets a player."),
    },
}
T.DMWTendrisWarpwood = {
    summary = "Tendris Warpwood is a large ancient at the start of Dire Maul West. Grasping Vines damages players near him, Entangle roots and Trample hits close. Clear the Ironbark Protectors first.",
    tank = "Hold him; Trample and Grasping Vines hit you.",
    healer = "Entangle roots players; stand clear.",
    dps = "Burn him; ranged stay back.",
    abilities = {
        A(22924, "healer", "Damages players near him."),
        A(22994, "magic", "Roots players."),
        A(5568, "important", "Tramples players near him."),
    },
}
T.DMWIllyannaRavenoak = {
    summary = "Illyanna Ravenoak is a hunter with her bear Ferra. She fires Volley, Multi-Shot and Concussive Shot, and drops Immolation Traps.",
    tank = "Hold Ferra; close the distance to Illyanna.",
    healer = "Volley hits everyone; spread out.",
    dps = "Kill Illyanna; avoid traps.",
    abilities = {
        A(22908, "deadly", "Volley on an area."),
        A(22910, "important", "Immolation trap."),
        A(22914, "magic", "Concussive shot slows."),
        A(20735, "healer", "Hits several players."),
    },
}
T.DMWMagisterKalendris = {
    summary = "Magister Kalendris is a shadow priest: Mind Blast, Mind Flay, Shadow Word: Pain and Dominate Mind.",
    tank = "Hold him; a mind-controlled tank is dangerous.",
    healer = "Dispel Shadow Word: Pain.",
    dps = "Interrupt Mind Blast and Mind Flay.",
    abilities = {
        A(7645, "important", "Mind controls a player."),
        A(15587, "interrupt", "Shadow damage on a player. Interrupt it."),
        A(22919, "interrupt", "Channeled shadow damage. Interrupt it."),
        A(15654, "magic", "Shadow word pain."),
    },
}
T.DMWImmolthar = {
    summary = "Immol'thar is freed when you kill the guardians of the five pylons. Eye of Immol'thar summons eyes that need to die, Portal of Immol'thar teleports a player away, and he tramples and frenzies.",
    tank = "Hold him; teleported players come back fast.",
    healer = "Infected Bite is a disease; cure it.",
    dps = "Kill the eyes, then Immol'thar.",
    abilities = {
        A(22899, "dps", "Summons eyes. Kill them."),
        A(22950, "important", "Teleports a player."),
        A(16128, "disease", "Infected bite."),
        A(8269, "enrage", "Attacks faster at low health."),
    },
}
T.DMWHelnurath = {
    summary = "Lord Hel'nurath is summoned by a warlock's quest ritual. Shadow Word: Pain, Veil of Shadow (less healing), Knock Away and Sleep.",
    tank = "Taunt back after Knock Away.",
    healer = "Remove Veil of Shadow; dispel Sleep.",
    dps = "Burn him down; nothing special to avoid.",
    abilities = {
        A(23224, "curse", "Lowers healing received."),
        A(20989, "magic", "Puts a player to sleep."),
        A(18670, "tank", "Knocks the tank back."),
        A(17146, "magic", "Shadow word pain."),
    },
}
T.DMWPrinceTortheldrin = {
    summary = "Prince Tortheldrin dual wields: Whirlwind hits everyone near him, Arcane Blast hits a player, and Counterspell interrupts casters.",
    tank = "Step out of Whirlwind and taunt back.",
    healer = "Counterspell can lock you out; stand back.",
    dps = "Melee move out of Whirlwind.",
    abilities = {
        A(13736, "deadly", "Whirlwind around him."),
        A(22920, "healer", "Arcane damage on a player."),
        A(20537, "interrupt", "Interrupts a spellcaster."),
    },
}
T.DMNGuardMoldar = {
    summary = "Guard Mol'dar, a gordok guard. Shield Charge, Shield Bash and Frenzy. For a tribute run, leave him alive; killing him lowers the chest.",
    tank = "Hold him in place and keep threat.",
    healer = "Shield Bash interrupts healing.",
    dps = "Only kill him if you aren't doing a tribute run.",
    abilities = {
        A(15749, "important", "Charges a player."),
        A(11972, "interrupt", "Interrupts a spellcaster."),
        A(22818, "important", "Gives King Gordok a buff if he dies."),
    },
}
T.DMNStomperKreeg = {
    summary = "Stomper Kreeg is a drunk ogre: Booze Spit, War Stomp, Whirlwind and Drunken Rage. Leave him alive for the tribute run if you can.",
    tank = "Step out of Whirlwind.",
    healer = "War Stomp stuns players near him; stand back.",
    dps = "Melee step out of his Whirlwind.",
    abilities = {
        A(15577, "deadly", "Whirlwind that hits everyone near him."),
        A(22835, "enrage", "Gets angrier and hits harder."),
        A(16740, "important", "Stuns players near him for a moment."),
        A(22833, "important", "Spits booze that confuses a player."),
    },
}
T.DMNGuardFengus = {
    summary = "Guard Fengus, a gordok guard. Shield Charge, Shield Bash and Frenzy. Leave him alive for the tribute run.",
    tank = "Hold him in place and keep threat.",
    healer = "Shield Bash interrupts.",
    dps = "Only kill him if you aren't doing a tribute run.",
    abilities = {
        A(15749, "important", "Charges a player."),
        A(22817, "important", "Gives King Gordok a buff if he dies."),
    },
}
T.DMNGuardSlipkik = {
    summary = "Guard Slip'kik, a gordok guard. Freeze him with the Ice Trap from Knot for the tribute run; killing him buffs the king. Ice Lock freezes a player.",
    tank = "Hold him in place and keep threat.",
    healer = "Ice Lock freezes a player.",
    dps = "Only kill him if you aren't doing a tribute run.",
    abilities = {
        A(22856, "important", "Freezes a player in a block of ice."),
        A(22820, "important", "Gives King Gordok a buff if he dies."),
    },
}
T.DMNCaptainKromcrush = {
    summary = "Captain Kromcrush: Mortal Cleave, Frightening Shout, Retaliation and Enrage; he calls Gordok Reavers. Talk to him with the Gordok disguise for the tribute run.",
    tank = "Fear Ward helps; pick up the Reavers.",
    healer = "Mortal Cleave reduces healing.",
    dps = "Stop melee during Retaliation.",
    abilities = {
        A(22857, "important", "Retaliation. Melee stop."),
        A(19134, "important", "Fears players near him."),
        A(22860, "dps", "Calls reavers."),
        A(22859, "tank", "Mortal cleave."),
    },
}
T.DMNChoRush = {
    summary = "Cho'Rush the Observer fights beside King Gordok and casts spells of several classes at random: Fireball, Frost Nova, Arcane Explosion, Psychic Scream, Heal, Chain Lightning and more. Interrupt his heals.",
    tank = "Hold him next to King Gordok or off-tank him.",
    healer = "Psychic Scream and Frost Nova hit healers too.",
    dps = "Kill him first; interrupt heals.",
    abilities = {
        A(22884, "important", "Fears players near him."),
        A(38209, "interrupt", "Heals himself or the king. Interrupt it."),
        A(16006, "healer", "Chain lightning."),
        A(15531, "magic", "Freezes players near him in place."),
    },
}
T.DMNKingGordok = {
    summary = "King Gordok: Berserker Charge, Mortal Strike, Sunder Armor and War Stomp. Cho'Rush joins. Kill the king to become king of Dire Maul North and get the tribute chest.",
    tank = "Hold him; Sunder Armor and Mortal Strike stack up.",
    healer = "Mortal Strike reduces healing.",
    dps = "Kill Cho'Rush first, then the king.",
    abilities = {
        A(22886, "important", "Charges a player."),
        A(15708, "tank", "Mortal strike."),
        A(15572, "tank", "Stacking armor reduction on the tank."),
        A(16727, "important", "Stuns players near him for a moment."),
    },
}

-- Scholomance
T.SCHOLOBloodStewardofKirtonos = {
    summary = "The Blood Steward of Kirtonos waits on the balcony near the brazier where Kirtonos is summoned. He keeps Evasion up and uses Curse of Impotence, Curse of Weakness and Paralyzing Poison. A short fight; clear him before using the Blood of Innocents.",
    tank = "Hold him in place; Evasion makes your hits miss a lot, so build threat with abilities.",
    healer = "Remove Paralyzing Poison quickly; it stuns. Curses can wait.",
    dps = "Spells and abilities that can't be dodged work best through Evasion.",
    abilities = {
        A(3609, "poison", "Paralyzes a player until removed."),
        A(22371, "curse", "Lowers healing and spell power."),
        A(12493, "curse", "Lowers the target's damage."),
        A(4086, "important", "Evasion: dodges most melee attacks."),
    },
}
T.SCHOLOKirtonostheHerald = {
    summary = "Place the Blood of Innocents on the brazier to summon Kirtonos the Herald. He switches between bat form and troll form during the fight. Bat form: Swoop knocks players around, Wing Flap pushes back, Pierce Armor weakens the tank. Troll form: Shadow Bolt Volley on the group, Curse of Tongues, Dominate Mind and Disarm. A gate closes behind you, so be ready before you summon him.",
    tank = "Hold him in both forms. Disarm lowers your damage; build threat early.",
    healer = "Shadow Bolt Volley hits everyone in troll form. Remove Curse of Tongues from casters; crowd-control a mind-controlled player.",
    dps = "Burn him steadily; Swoop and Wing Flap move people around, so get back in range quickly.",
    abilities = {
        H("Bat form"),
        A(18144, "important", "Swoops at players and knocks them back."),
        A(12882, "important", "Wing flap pushes players away."),
        A(6016, "tank", "Lowers the tank's armor."),
        H("Troll form"),
        A(17228, "healer", "Shadow bolts at everyone."),
        A(14515, "important", "Mind controls a player."),
        A(12889, "curse", "Slows spellcasting. Remove it."),
        A(8379, "tank", "Disarms the tank."),
    },
}
T.SCHOLOJandiceBarov = {
    summary = "Jandice Barov periodically vanishes and creates many Illusions of Jandice around the room. The illusions die in one or two hits; AoE them down and find the real Jandice, who keeps casting. She also banishes a player and puts Curse of Blood on the group.",
    tank = "Gather illusions as they appear and pick Jandice back up as soon as she is visible.",
    healer = "Remove Curse of Blood. The illusions hit lightly but there are many of them.",
    dps = "AoE the illusions immediately, then switch to the real Jandice.",
    abilities = {
        A(17773, "important", "Summons many illusions of herself."),
        A(8994, "magic", "Banishes a player for a few seconds."),
        A(16098, "curse", "More physical damage taken. Remove it."),
    },
}
T.SCHOLORattlegore = {
    summary = "Rattlegore is a huge bone golem in the bone pit. Knock Away throws the tank and lowers threat, War Stomp stuns everyone near him and Strike hits hard. The trash around him should be cleared first.",
    tank = "Keep your back to a wall so Knock Away doesn't throw you far, and taunt after it.",
    healer = "War Stomp stuns melee; stand outside its range so you can keep healing.",
    dps = "Stand behind him and watch threat after Knock Away.",
    abilities = {
        A(10101, "tank", "Knocks the tank back and lowers threat."),
        A(16727, "important", "Stuns everyone near him."),
        A(18368, "tank", "Heavy strike on the tank."),
    },
}
T.SCHOLODeathKnight = {
    summary = "Death Knight Darkreaver is summoned during the paladin charger quest. He cleaves, drains health with Blood Leech and is joined by his Fallen Charger. Tank them apart and kill the charger first if it's hitting the healer.",
    tank = "Hold Darkreaver and face him away; an off-tank or pet holds the charger.",
    healer = "Blood Leech drains health from a player; heal through it.",
    dps = "Kill the charger, then Darkreaver.",
    abilities = {
        A(22644, "healer", "Drains health from a player."),
        A(15284, "tank", "Cleave in front of him."),
        A(23261, "dps", "His Fallen Charger joins the fight."),
    },
}
T.SCHOLOMarduk = {
    summary = "Marduk Blackpool stands in the Viewing Room with Vectus and the students. His Defiling Aura deals shadow damage to everyone near him; Shadow Bolt Volley hits the group and Shadow Shield absorbs damage. Clear the students first.",
    tank = "Hold him away from the group so Defiling Aura only hits melee.",
    healer = "Shadow Bolt Volley hits everyone; Defiling Aura adds steady damage to melee.",
    dps = "Dispel or burn through his Shadow Shield.",
    abilities = {
        A(17695, "healer", "Shadow damage aura around him."),
        A(17228, "healer", "Shadow bolts at everyone."),
        A(12040, "magic", "Shadow shield absorbs damage."),
        A(15284, "tank", "Cleave in front of him."),
    },
}
T.SCHOLOVectus = {
    summary = "Vectus guards the Viewing Room with Marduk and many Scholomance students. Flamestrike lands on the ground and Blast Wave knocks back everyone near him. AoE the students, then kill Vectus.",
    tank = "Gather the students with Vectus.",
    healer = "Blast Wave and Flamestrike hit the group; step out of the fire.",
    dps = "AoE the students; stay out of Flamestrike.",
    abilities = {
        A(18399, "deadly", "Flamestrike on the ground. Move out."),
        A(17277, "healer", "Blast wave around him."),
    },
}
T.SCHOLORasFrostwhisper = {
    summary = "Ras Frostwhisper is a lich: Frostbolt Volley on the group, Chill Nova around him, Freeze on a player and Fear. He is vulnerable to fire. Frost resistance helps the whole group.",
    tank = "Hold him; Chill Nova slows you. Fear Ward or Berserker Rage help.",
    healer = "Frostbolt Volley is constant damage; dispel Freeze and Chill Nova.",
    dps = "Fire spells work best. Interrupt what you can.",
    abilities = {
        A(8398, "healer", "Frostbolts at everyone."),
        A(18099, "magic", "Frost nova that slows players near him."),
        A(18763, "magic", "Freezes a player."),
        A(12096, "important", "Fears a player."),
    },
}
T.SCHOLOKormok = {
    summary = "Kormok is summoned with the Brazier of Beckoning in Ras Frostwhisper's room. He shields himself with Bone Shield, summons Bone Minions and four Bone Mages, and casts Shadow Bolt Volley. Kill the mages quickly.",
    tank = "Collect the Bone Minions with Kormok.",
    healer = "Shadow Bolt Volley and the mages' spells hit the group.",
    dps = "Kill the Bone Mages, then Kormok.",
    abilities = {
        A(27695, "dps", "Summons four Bone Mages."),
        A(27687, "dps", "Summons Bone Minions."),
        A(27688, "magic", "Bone shield on himself."),
        A(20741, "healer", "Shadow bolts at everyone."),
    },
}
T.SCHOLOInstructorMalicia = {
    summary = "Instructor Malicia is one of the six room bosses that must die before Gandling appears. She heals herself (Heal, Flash Heal, Renew), slows players and casts Corruption and Call of the Grave. Interrupt every heal.",
    tank = "Hold her in the corner of her room, away from the doorway.",
    healer = "Dispel Corruption and Slow.",
    dps = "Interrupt Heal and Flash Heal; dispel Renew.",
    abilities = {
        A(15586, "interrupt", "Big heal on herself."),
        A(17843, "interrupt", "Fast heal on herself. Interrupt it."),
        A(8362, "magic", "Renew on herself. Dispel it."),
        A(18376, "magic", "Shadow damage over time."),
        A(12020, "important", "Call of the Grave: damage after a delay."),
    },
}
T.SCHOLODoctorTheolenKrastinov = {
    summary = "Doctor Theolen Krastinov, the Butcher, is a room boss. Backhand stuns the tank, Rend bleeds, and he frenzies at low health.",
    tank = "Save a cooldown for his frenzy at low health.",
    healer = "Rend and Backhand spike the tank's damage.",
    dps = "Burn him before the frenzy goes on too long.",
    abilities = {
        A(18103, "tank", "Backhand stuns the tank."),
        A(16509, "tank", "Bleed on the tank."),
        A(8269, "enrage", "Frenzy at low health."),
    },
}
T.SCHOLOLorekeeperPolkelt = {
    summary = "Lorekeeper Polkelt is a room boss: Volatile Infection is a disease that hurts players near the infected one, Corrosive Acid lowers armor, and Noxious Catalyst makes diseases worse.",
    tank = "Corrosive Acid weakens your armor; keep him still.",
    healer = "Cure diseases quickly, especially Volatile Infection.",
    dps = "Spread out a little so Volatile Infection doesn't spread.",
    abilities = {
        A(18149, "disease", "Disease that damages players near the target."),
        A(8245, "tank", "Lowers the tank's armor."),
        A(18151, "disease", "Makes diseases deal more damage."),
    },
}
T.SCHOLOTheRavenian = {
    summary = "The Ravenian is a room boss: Trample hits everyone near him, Sundering Cleave and Cleave hit in front, and Knock Away throws the tank.",
    tank = "Face him away from the group; taunt after Knock Away.",
    healer = "Trample and Cleave hurt melee; stand back.",
    dps = "Stand behind him, out of his frontal attacks.",
    abilities = {
        A(25174, "tank", "Cleave that also lowers armor."),
        A(15550, "important", "Trample hits players near him."),
        A(10101, "tank", "Knocks the tank back."),
    },
}
T.SCHOLOLordAlexeiBarov = {
    summary = "Lord Alexei Barov is a room boss. His Unholy Aura damages everyone near him, he Immolates players and casts Veil of Shadow, which lowers healing received.",
    tank = "Hold him; remove Veil of Shadow if you can.",
    healer = "Unholy Aura is constant damage to melee; dispel Immolate.",
    dps = "Ranged stand back from the aura.",
    abilities = {
        A(17467, "healer", "Shadow damage aura around him."),
        A(17820, "curse", "Lowers healing received."),
        A(20294, "magic", "Fire damage over time."),
    },
}
T.SCHOLOLadyIlluciaBarov = {
    summary = "Lady Illucia Barov is a room boss: Fear, Silence, Shadow Shock and Curse of Agony. Fear protection helps a lot.",
    tank = "Fear Ward or Berserker Rage; hold her in her room.",
    healer = "Silence and Fear can lock you out; stay at range.",
    dps = "Remove Curse of Agony; burn her.",
    abilities = {
        A(12542, "important", "Fears a player."),
        A(15487, "important", "Silences players near her."),
        A(18266, "curse", "Shadow damage over time."),
        A(19460, "healer", "Shadow shock on a player."),
    },
}
T.SCHOLODarkmasterGandling = {
    summary = "Darkmaster Gandling appears in the Headmaster's Study after all six room bosses are dead. Shadow Portal teleports a random player into one of the rooms, where Risen Guardians spawn and the door locks; that player fights their way out or the group goes to help. He also casts Arcane Missiles, Curse of the Darkmaster and Shadow Shield.",
    tank = "If you are teleported, kill the guardians and come back; another player takes him meanwhile.",
    healer = "Teleported players need help; don't stray too far from the study.",
    dps = "Burn him between teleports; dispel his Shadow Shield.",
    abilities = {
        A(17950, "important", "Teleports a player into a room with Risen Guardians."),
        A(15790, "healer", "Arcane missiles on a player."),
        A(18702, "curse", "Curse of the Darkmaster. Remove it."),
        A(12040, "magic", "Shadow shield on himself."),
    },
}

-- Stratholme
T.STRATFrasSiabi = {
    summary = "Fras Siabi appears when you open the Smokywood Pastures supply box in the Living side. Smoke Bomb stuns players near him and Flame Breath burns everyone in front. His guards join.",
    tank = "Face him away from the group for Flame Breath.",
    healer = "Smoke Bomb stuns; heal after it.",
    dps = "Stand at his side, out of the breath.",
    abilities = {
        A(17294, "deadly", "Flame breath in front of him."),
        A(7964, "important", "Smoke bomb stuns players nearby."),
    },
}
T.STRATHearthsingerForresten = {
    summary = "Hearthsinger Forresten is a ghost bard who spawns at one of several spots in Stratholme. Enchanting Lullaby puts players to sleep, Multi-Shot hits several and Demoralizing Shout lowers attack power. Incorporeal Defense makes him hard to hit.",
    tank = "Close in fast; he shoots from range.",
    healer = "Dispel Enchanting Lullaby from players.",
    dps = "Spread to reduce Multi-Shot damage.",
    abilities = {
        A(16798, "magic", "Puts players to sleep."),
        A(14443, "healer", "Shoots several players."),
        A(16244, "tank", "Lowers attack power."),
        A(16331, "important", "Reduces damage taken."),
    },
}
T.STRATTheUnforgiven = {
    summary = "The Unforgiven appears with Vengeful Phantoms when you approach. Frost Nova roots players near him, and Incorporeal Defense makes him hard to hit. AoE the phantoms.",
    tank = "Collect the phantoms with him.",
    healer = "Frost Nova roots players near him; stay back.",
    dps = "AoE the phantoms, then the Unforgiven.",
    abilities = {
        A(14907, "magic", "Roots players near him."),
        A(16331, "important", "Reduces damage taken."),
    },
}
T.STRATTimmytheCruel = {
    summary = "Timmy the Cruel appears in the market square after you clear the trash around it. Ravenous Claw hits the tank hard and he enrages at low health.",
    tank = "Save a cooldown for his enrage.",
    healer = "Heavy hits on the tank, especially once he enrages.",
    dps = "Burn him; he has a lot of health.",
    abilities = {
        A(17470, "tank", "Heavy claw that lowers armor."),
        A(8599, "enrage", "Enrage at low health."),
    },
}
T.STRATCannonMasterWilley = {
    summary = "Cannon Master Willey stands by the cannons at the end of the Living side. He keeps summoning Crimson Riflemen who shoot from range, and uses Knock Away and Pummel. AoE the riflemen or tank them together with him.",
    tank = "Hold Willey and gather riflemen as they appear.",
    healer = "Riflemen keep shooting; Pummel interrupts casts.",
    dps = "Kill riflemen, then Willey.",
    abilities = {
        A(17279, "dps", "Summons Crimson Riflemen."),
        A(10101, "tank", "Knocks the tank back."),
        A(15615, "interrupt", "Pummel interrupts spellcasting."),
    },
}
T.STRATArchivistGalford = {
    summary = "Archivist Galford guards the library. Burning Winds throws players up with fire damage, Fire Nova hits everyone close and Pyroblast hits hard. Fire resistance helps.",
    tank = "Hold him; Fire Nova hits melee.",
    healer = "Pyroblast and Fire Nova cause spikes; heal ahead of them.",
    dps = "Interrupt Pyroblast if you can.",
    abilities = {
        A(17293, "healer", "Fire winds that knock players up."),
        A(17366, "healer", "Fire nova around him."),
        A(17274, "interrupt", "Big fire damage on a player. Interrupt it."),
    },
}
T.STRATBalnazzar = {
    summary = "Grand Crusader Dathrohan fights like a paladin until about 40%, then transforms into the dreadlord Balnazzar. Balnazzar fears with Psychic Scream, puts players to sleep, casts Shadow Shock and Mind Blast, and mind-controls with Domination.",
    tank = "Fear Ward or Berserker Rage after he transforms.",
    healer = "Dispel Sleep; crowd-control mind-controlled players.",
    dps = "Burn him; don't stand too close to the healer when Psychic Scream comes.",
    abilities = {
        A(nil, "important", "Fears players near him.", "Psychic Scream", "Spell_Shadow_PsychicScream"),
        A(nil, "important", "Mind controls a player.", "Domination", "Spell_Shadow_ShadowWordDominate"),
        A(nil, "magic", "Puts a player to sleep.", "Sleep", "Spell_Nature_Sleep"),
    },
}
T.STRATNerubenkan = {
    summary = "Nerub'enkan, one of the ziggurat bosses, webs players with Encasing Webs, lowers the tank's armor with Pierce Armor and summons Crypt Scarabs. Killing the three ziggurat bosses opens the Slaughterhouse.",
    tank = "Collect the scarabs with him.",
    healer = "Encasing Webs roots players; Pierce Armor raises tank damage.",
    dps = "AoE the scarabs as they come.",
    abilities = {
        A(4962, "important", "Webs players in place."),
        A(6016, "tank", "Lowers the tank's armor."),
        A(31602, "dps", "Summons Crypt Scarabs."),
    },
}
T.STRATBaronessAnastari = {
    summary = "Baroness Anastari, a ziggurat boss, possesses a random player: she disappears inside them and they fight for her. Damage the possessed player to break it. She also casts Banshee Wail, Banshee Curse (lower hit chance) and Silence.",
    tank = "Pick her up again after a possession ends.",
    healer = "Remove Banshee Curse; heal the possessed player afterward.",
    dps = "Hit the possessed player lightly to free them.",
    abilities = {
        A(17244, "important", "Possesses a player."),
        A(16565, "healer", "Shadow damage to a player."),
        A(16867, "curse", "Lowers chance to hit."),
        A(18327, "important", "Silences a player."),
    },
}
T.STRATMalekithePallid = {
    summary = "Maleki the Pallid, a ziggurat boss, casts Frostbolt, traps players in Ice Tomb and drains life. Interrupt Drain Life and Frostbolt.",
    tank = "Hold him close so he casts less.",
    healer = "Ice Tomb stuns a player; heal them when they're out.",
    dps = "Interrupt Drain Life every time.",
    abilities = {
        A(16869, "important", "Traps a player in ice."),
        A(17238, "interrupt", "Drains life from a player."),
        A(17503, "interrupt", "Frost damage and a slow on a player. Interrupt it."),
        A(16867, "curse", "Lowers chance to hit."),
    },
}
T.STRATMagistrateBarthilas = {
    summary = "Magistrate Barthilas runs to the Slaughterhouse gate when you reach the Dead side. Crowd Pummel hits everyone near him, Mighty Blow knocks back, Draining Blow lowers the tank's health, and Furious Anger stacks his damage.",
    tank = "Face him away; Mighty Blow knocks you back.",
    healer = "Crowd Pummel hits everyone near him; stand back.",
    dps = "Burn him before Furious Anger stacks too high.",
    abilities = {
        A(10887, "important", "Hits everyone near him."),
        A(14099, "tank", "Knocks the tank back."),
        A(16793, "tank", "Lowers the tank's health."),
        A(16791, "enrage", "Stacking damage increase."),
    },
}
T.STRATRamsteintheGorger = {
    summary = "Ramstein the Gorger is the abomination in the Slaughterhouse. Knockout stuns a player, Trample hits everyone close and Flurry increases his attack speed. After he dies, waves of Black Guards attack; be ready.",
    tank = "Hold him and use a cooldown during Flurry.",
    healer = "Knockout stuns players; heal the tank.",
    dps = "Stand behind him; prepare for the guard wave after.",
    abilities = {
        A(17307, "important", "Stuns a player."),
        A(5568, "important", "Tramples players near him."),
        A(15088, "tank", "Flurry speeds up his attacks."),
    },
}
T.STRATBaronRivendare = {
    summary = "Baron Rivendare. His Unholy Aura hurts everyone near him, and he regularly raises skeletons from the corpses around the room. Mortal Strike reduces healing on the tank. Kill the skeletons with area damage.",
    tank = "Hold him in the middle; gather the skeletons.",
    healer = "Unholy Aura is constant damage; Mortal Strike reduces healing.",
    dps = "AoE the skeletons, then the Baron.",
    abilities = {
        A(17473, "dps", "Raises skeletons."),
        A(17467, "healer", "Shadow damage aura around him."),
        A(15708, "tank", "Reduces healing."),
        A(17393, "interrupt", "Shadow damage on a player. Interrupt it."),
    },
}
