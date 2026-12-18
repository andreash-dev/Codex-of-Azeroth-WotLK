-- Boss tactics for Burning Crusade dungeons and raids.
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

-- Hellfire Ramparts
T.HCRampWatchkeeper = {
    summary = "A simple warrior boss with two healer adds. Kill or crowd control the Hellfire Watchers first, since they heal him. He uses Retaliation at times: melee stop attacking while it is up.",
    tank = "Mortal Wound stacks lower your healing; use a cooldown late in the fight.",
    healer = "Surge charges a random player. Mortal Wound makes the tank harder to heal.",
    dps = "Interrupt the watchers' heals. Melee stop while Retaliation is up.",
    abilities = {
        A(30641, "tank", "Stacking healing reduction on the tank."),
        A(34645, "important", "Charges a random player and knocks nearby players back."),
        A(22857, "important", "Hits back at anyone attacking him in melee for a short time."),
    },
}
T.HCRampOmor = {
    summary = "Omor stays mostly in place and casts. Treacherous Aura on a player damages those near them, so that player moves away. At low health he shields himself. Kill the Fiendish Hounds he summons; they drain mana.",
    tank = "He knocks people back and pulls the furthest target to him.",
    healer = "Treacherous Aura targets need healing and distance from others.",
    dps = "Kill hounds quickly. Interrupt Shadow Bolt.",
    abilities = {
        A(30686, "interrupt", "Shadow damage on a random player."),
        A(30695, "important magic", "Damages the target and players near them. Move away, or dispel it."),
        A(30707, "dps", "Summons a Fiendish Hound."),
        A(31901, "important", "Shield at low health that reduces damage taken."),
    },
}
T.HCRampVazruden = {
    summary = "Vazruden fights with his drake Nazan. First Nazan flies over and throws fireballs that leave liquid fire; stay out of it while you fight Vazruden on the ground. When Vazruden is low, Nazan lands; tank her away from the group so her cone of fire misses everyone else.",
    tank = "Pick up Nazan when she lands and face her away.",
    healer = "Fireballs and the fire on the ground hurt over time.",
    dps = "Move out of liquid fire. Kill Vazruden, then Nazan.",
    abilities = {
        H("Vazruden the Herald"),
        A(19130, "tank", "Strong hit after he blocks or dodges."),
        H("Nazan"),
        A(33793, "healer", "Fireball that leaves liquid fire on the ground."),
        A(31706, "deadly", "Liquid fire on the ground. Move out."),
        A(30926, "deadly", "Fire breath in front of her once she lands."),
        A(39427, "heroic", "Fears nearby players."),
    },
}

-- The Blood Furnace
T.HCFurnaceMaker = {
    summary = "The Maker throws beakers that knock players around and mind controls a player now and then. Crowd control or wait out the controlled player.",
    tank = "Hold him away from walls and edges.",
    healer = "Domination turns a party member against you for a few seconds.",
    dps = "Don't burst the controlled player.",
    abilities = {
        A(30925, nil, "Beaker that damages and knocks back."),
        A(30923, "important", "Mind controls a player for a short time."),
    },
}
T.HCFurnaceBroggok = {
    summary = "The cells open one by one and release orcs; kill each wave before the next. Then Broggok: he leaves poison clouds on the ground, so keep moving him out of them.",
    tank = "Drag him out of each poison cloud.",
    healer = "Poison Bolt and the clouds do steady nature damage.",
    dps = "Stay out of poison clouds.",
    abilities = {
        A(30916, "deadly poison", "Poison cloud on the ground. Move out."),
        A(30913, "tank", "Slime spray in front of him."),
        A(30917, "poison", "Poison bolt on a random player."),
    },
}
T.HCFurnaceBreaker = {
    summary = "Kill the five channelers around Keli'dan first. Then he fights: when he starts Burning Nova, run away from him immediately. On Heroic he pulls everyone in first with a vortex.",
    tank = "After the nova, pick him back up.",
    healer = "Corruption ticks on random players.",
    dps = "Interrupt the channelers' casts. Run out of Burning Nova.",
    abilities = {
        A(30940, "deadly", "Fire nova around him after a short cast. Run away."),
        A(37370, "heroic", "Pulls everyone to him before Burning Nova."),
        A(28599, "healer", "Shadow bolts at everyone."),
        A(30938, "magic", "Damage over time on a player."),
    },
}

-- The Shattered Halls
T.HCHallsNethekurse = {
    summary = "Nethekurse kills his own orcs at the start. Then he fights with Dark Spin and shadow fissures. Move out of the fissures and away from him while he spins.",
    tank = "Shadow Cleave hits everyone in front.",
    healer = "Dark Spin hurts everyone near him.",
    dps = "Avoid fissures. Ranged stay out of melee range during Dark Spin.",
    abilities = {
        A(30502, "deadly", "Spins and hits everyone close."),
        A(30496, "deadly", "Shadow fissure on the ground. Move out."),
        A(30500, nil, "Horrifies a random player."),
        A(30495, "tank", "Shadow cleave in front of him."),
    },
}
T.HCHallsPorung = {
    summary = "Heroic only. Blood Guard Porung waits at the end of the gauntlet corridor while Shattered Hand archers on the walls rain Flame Arrows on the floor. He calls Shattered Hand Zealots in to help. Keep moving out of burning patches, collect the zealots on the tank and kill them, then Porung.",
    tank = "Grab the zealots as they run in and keep them stacked on Porung, out of any fire on the floor.",
    healer = "Flame Arrows land on random spots in the hall. Stand clear of them so you can keep healing without moving.",
    dps = "Cleave or AoE the zealots down, then burn Porung. Step out of burning ground at once.",
    abilities = {
        A(30976, "dps", "Calls Shattered Hand Zealots to join the fight."),
        A(30952, "deadly", "Archers on the walls set patches of floor on fire. Move out."),
        A(15496, "tank", "Hits the tank and a player beside them."),
    },
}
T.HCHallsOmrogg = {
    summary = "A two-headed ogre that drops his target and picks a new one when the heads argue. Tanks taunt him back. He fears everyone near him and blast-waves the group.",
    tank = "Threat resets often. Taunt him back each time.",
    healer = "Fear and Blast Wave hit the group; fear protection helps.",
    dps = "Watch threat after each reset.",
    abilities = {
        A(30584, "important", "Fears nearby players."),
        A(30600, "healer", "Fire damage around him."),
        A(30633, nil, "Thunderclap around him."),
        A(30618, "tank", "Beatdown: picks a new target."),
    },
}
T.HCHallsKargath = {
    summary = "Warchief Kargath Bladefist keeps calling Heathens, Reavers and Sharpshooters from the side doors. Every so often he starts Blade Dance: he charges from player to player, hitting each one. Spread out a little so one charge doesn't hit two people, and clear the adds as they come in so they don't pile up.",
    tank = "Hold Kargath near the middle and taunt him back after Blade Dance. Pick up Heathens and Reavers as they enter.",
    healer = "Blade Dance hits several random players at once. Keep the group topped before it.",
    dps = "Kill the Sharpshooters first, then the melee adds, then Kargath. Don't stand next to each other.",
    abilities = {
        A(30738, "deadly", "Charges between several players, hitting each one."),
        A(30737, "dps", "Calls Heathens, Reavers and Sharpshooters from the side doors."),
    },
}

-- The Slave Pens
T.CFRSlaveMennu = {
    summary = "Mennu the Betrayer drops totems. Kill the Corrupted Nova Totem before it explodes, and the Mennu's Healing Ward that heals him. Earthgrab and Stoneskin totems are a lower priority. Interrupt Lightning Bolt.",
    tank = "Hold him away from his totems so melee can reach them quickly.",
    healer = "Lightning Bolt hits random players; Nova Totem hurts everyone if it explodes.",
    dps = "Kill the Nova Totem and Healing Ward first, then Mennu.",
    abilities = {
        A(34980, "dps", "Heals Mennu. Kill it."),
        A(31991, "deadly dps", "Explodes after a few seconds. Kill it."),
        A(31981, "dps", "Roots nearby players."),
        A(31985, "dps", "Reduces damage he takes."),
        A(35010, "interrupt", "Lightning bolt on a random player."),
    },
}
T.CFRSlaveRokmar = {
    summary = "A giant crab. Grievous Wound bleeds the tank until healed to full. He frenzies at low health.",
    tank = "Cooldown when he frenzies.",
    healer = "Heal the tank to full to clear Grievous Wound.",
    dps = "Ensnaring Moss slows; burn him.",
    abilities = {
        A(31956, "tank healer", "Bleed until healed to full."),
        A(31948, "magic", "Slows a player."),
        A(35008, "healer", "Water damage to everyone."),
        A(34970, "enrage", "Frenzy at low health."),
    },
}
T.CFRSlaveQuagmirran = {
    summary = "Quagmirran hits hard with a poison volley and acid spray. Cure poison and keep the group topped.",
    tank = "Face him away; Acid Spray and Cleave hit in front.",
    healer = "Poison Bolt Volley hits everyone; cure poisons.",
    dps = "Stay behind him and avoid the Acid Spray.",
    abilities = {
        A(34780, "poison healer", "Poison bolts at everyone."),
        A(38153, "deadly", "Acid spray in front."),
        A(40504, "tank", "Hits the tank and a player beside them."),
        A(32055, "tank", "Knocks the tank back."),
    },
}

-- The Underbog
T.CFRUnderHungarfen = {
    summary = "Hungarfen spawns mushrooms around the room that grow and then burst into spore clouds; step away from them. At 20% he channels Foul Spores around himself: everyone run away until it ends. On Heroic he also shoots Acid Geysers.",
    tank = "Move him away from grown mushrooms and run out when Foul Spores starts.",
    healer = "Spore clouds and Foul Spores do steady damage. Keep the group topped.",
    dps = "Avoid the mushrooms. Run away during Foul Spores, then come back.",
    abilities = {
        A(31692, "deadly", "Mushrooms that release spores. Move away."),
        A(31673, "deadly", "At 20% he channels spores around him. Run away."),
        A(38739, "heroic", "Acid geyser at a player."),
    },
}
T.CFRUnderGhazan = {
    summary = "Ghaz'an is a hydra who comes up from the water. Face it away: it breathes acid in front and sweeps players behind it with its tail. Acid Spit damages random players. It enrages at low health.",
    tank = "Face it away from the group and use a cooldown when it enrages.",
    healer = "Acid Spit damages random players; the tank takes heavy hits once it enrages.",
    dps = "Stand at its sides, never in front or behind.",
    abilities = {
        A(34268, "deadly", "Acid breath in front."),
        A(34267, "important", "Knocks back players behind it."),
        A(34290, "healer", "Acid on a random player."),
        A(15716, "enrage", "Enrage at low health."),
    },
}
T.CFRUnderSwamplord = {
    summary = "Swamplord Musel'ek is a hunter who fights with his bear, Claw. He marks a player, throws a Freezing Trap at someone, then backs off to shoot: Aimed Shot on the marked player and Multi-Shot on the group. Crowd-control or kill Claw first (Claw hits hard and roars), then finish Musel'ek in melee range so he can't kite.",
    tank = "Take Claw, or have it trapped, and keep Musel'ek in melee. Knock Away drops threat, so build a lead.",
    healer = "Hunter's Mark is followed by Aimed Shot; top that player up. Free trapped players by dispelling Freezing Trap.",
    dps = "Kill Claw first unless it is CC'd. Stay close to Musel'ek; at range he casts his heavy shots.",
    abilities = {
        A(31615, "important", "Marks a player; Aimed Shot usually follows."),
        A(31623, "healer", "Heavy shot at the marked player."),
        A(34974, "healer", "Arrows at several players."),
        A(31946, "magic", "Freezes a player in a block of ice. Dispel."),
        A(31566, "tank", "Extra melee strike."),
        A(18813, "tank", "Knocks the tank back and lowers threat."),
    },
}
T.CFRUnderStalker = {
    summary = "The Black Stalker lifts players into the air with Levitate and then pulls them back to her or drops them. Static Charge marks a player who damages everyone near them: that player runs away from the group. Interrupt Chain Lightning. On Heroic she keeps summoning Spore Striders that fire lightning; kill them quickly.",
    tank = "Hold her in the middle, away from the walls, so levitated players don't land badly.",
    healer = "Chain Lightning and Static Charge cause the most damage. Stay spread.",
    dps = "Interrupt Chain Lightning. On Heroic, switch to Spore Striders as they appear.",
    abilities = {
        A(31717, "interrupt", "Lightning that jumps between nearby players."),
        A(31715, "important", "The marked player hurts allies near them. Move away from the group."),
        A(31704, "important", "Lifts a player into the air; they are pulled back or dropped."),
        A(38755, "heroic dps", "Spore Striders join the fight and shoot lightning."),
    },
}

-- The Steamvault
T.CFRSteamThespia = {
    summary = "Hydromancer Thespia fights with two Coilfang Waterelementals. She drops Lightning Clouds on the ground that hit everyone inside, puts Lung Burst on a player, and uses Enveloping Winds to stun someone in a cyclone. Kill or off-tank the elementals and move out of clouds.",
    tank = "Grab Thespia and the elementals; keep them together out of the clouds.",
    healer = "Lung Burst ticks hard; heal through it. Players stunned by Enveloping Winds can't move out of clouds.",
    dps = "AoE or kill the water elementals, then Thespia. Never stand in a cloud.",
    abilities = {
        A(25033, "deadly", "Storm cloud on the ground. Move out."),
        A(31481, "healer", "Damage over time on a player."),
        A(31718, "magic", "Cyclone that stuns a player. Dispel."),
    },
}
T.CFRSteamSteamrigger = {
    summary = "Mekgineer Steamrigger calls Steamrigger Mechanics at 75%, 50% and 25% health (more often on Heroic). If they reach him they repair him. Kill or stun them on the way in. He also shrinks players with Super Shrink Ray, nets a player and hits a group with Saw Blade.",
    tank = "Hold him in the center so mechanics have to walk to him.",
    healer = "Saw Blade damages the target and players beside it. A netted player can't move.",
    dps = "Switch to the mechanics as they enter; slow, stun or root them.",
    abilities = {
        A(31528, "dps important", "Mechanics arrive to repair him. Kill them before they reach him."),
        A(31485, "magic", "Shrinks a player, lowering their damage. Dispel."),
        A(31486, "healer", "Saw blade that hits a player and those nearby."),
        A(35107, "magic", "Roots a player in an electrified net."),
    },
}
T.CFRSteamWarlord = {
    summary = "Warlord Kalithresh periodically walks to one of the Naga Distillers and channels Warlord's Rage from it, which makes him much stronger. Kill the distiller he is using before the channel finishes. He also casts Spell Reflection; casters stop until it fades. Impale and Head Crack hit the tank.",
    tank = "Hold him near the middle so the distillers are easy to reach. Use cooldowns if he gets Warlord's Rage.",
    healer = "Damage spikes on the tank when he is enraged.",
    dps = "Kill the distiller he channels from. Watch for Spell Reflection.",
    abilities = {
        A(37081, "important dps", "Channel from a distiller that gives him a big rage buff. Kill the distiller."),
        A(31534, "important", "Reflects spells back at casters. Stop casting."),
        A(39061, "tank", "Heavy hit that leaves the tank bleeding."),
        A(16172, "tank", "Stuns and damages the tank."),
    },
}
-- Mana-Tombs
T.AuchManaPandemonius = {
    summary = "Pandemonius alternates between Void Blast volleys on random players and Dark Shell, which reflects spells back at casters. Casters stop casting the moment Dark Shell goes up.",
    tank = "Steady fight; keep him where he is.",
    healer = "Void Blast comes in bursts of several hits on random players.",
    dps = "Stop casting during Dark Shell. Melee can keep hitting.",
    abilities = {
        A(32325, "healer", "Several shadow blasts on random players in quick succession."),
        A(32358, "important", "A shell that reflects spells back at the caster. Stop casting."),
    },
}
T.AuchManaTavarok = {
    summary = "Tavarok is a stone giant who hits hard in melee. Earthquake damages and stuns the whole group, and Crystal Prison locks a random player in crystal for several seconds. Arcing Smash hits everyone in front of him. A straightforward tank-and-spank fight.",
    tank = "Face him away from the group because of Arcing Smash, and save a cooldown for when an Earthquake stun lines up with his melee.",
    healer = "Top everyone up before each Earthquake. A player in Crystal Prison takes no healing until it ends.",
    dps = "Stand behind him so Arcing Smash only hits the tank.",
    abilities = {
        A(32361, "important", "Traps a player in crystal for several seconds."),
        A(33919, "healer", "Damages and briefly stuns everyone."),
        A(8374, "tank", "Smash that hits everyone in front of him."),
    },
}
T.AuchManaNexusPrince = {
    summary = "Shaffar blinks around, casts frost and fire spells, and keeps summoning Ethereal Beacons. Kill the beacons fast; if they live they turn into Ethereal Apprentices. Interrupt his casts when you can.",
    tank = "He blinks away and resets range; follow him.",
    healer = "Frost Nova roots the melee before a blink.",
    dps = "Beacons first, every time.",
    abilities = {
        A(32371, "dps important", "Summons a beacon that becomes an apprentice if not killed."),
        A(32364, "interrupt", "Frostbolt on a random player."),
        A(32363, "interrupt", "Fireball on a random player."),
        A(32365, "magic", "Roots nearby players."),
        A(34605, nil, "Teleports a short distance."),
    },
}
T.AuchManaYor = {
    summary = "Heroic only, summoned with the Eye of Haramad from the Consortium. Yor is a big void walker who breathes in front of him with Double Breath and stomps around him. Keep him faced away.",
    tank = "Face him away from the group and keep him still.",
    healer = "Stomp hits everyone close; Double Breath can kill a player in front.",
    dps = "Stand behind him.",
    abilities = {
        A(38361, "deadly", "Double breath in front of him."),
        A(36405, "healer", "Stomp around him."),
    },
}

-- Auchenai Crypts
T.AuchCryptsShirrak = {
    summary = "Inhibit Magic slows casting for anyone close to Shirrak, so casters stand at range. Every so often he focuses on a player and fires a Fiery Blast at that spot: the marked player moves.",
    tank = "Keep him still so ranged can stay far away.",
    healer = "Stand at range; Inhibit Magic slows casting up close.",
    dps = "Move out of the focus marker.",
    abilities = {
        A(32264, "important", "Slows casting and attack speed near him. Casters stay far away."),
        A(32265, nil, "Pulls players to him."),
        A(32300, "important", "Marks a player; Fiery Blast hits that spot."),
        A(32302, "deadly", "Fire blast at the focus spot."),
        A(36383, "tank", "Bite on the tank."),
    },
}
T.AuchCryptsExarch = {
    summary = "Maladaar steals a player's soul: a copy of that player appears and must be killed to return the soul. At 25% he summons the Avatar of the Martyred, which hits very hard; tank it or crowd control and kill Maladaar.",
    tank = "Pick up the Avatar at 25%.",
    healer = "Soul Scream fears the group.",
    dps = "Kill the stolen soul copy quickly.",
    abilities = {
        A(32346, "important dps", "Steals a soul; a copy appears. Kill it."),
        A(32421, "healer", "Fears nearby players."),
        A(32422, nil, "Shadow damage to a player."),
        A(32424, "important", "At 25% he summons the Avatar of the Martyred."),
    },
}
T.AuchCryptsAvatar = {
    summary = "Summoned by Exarch Maladaar at 25%. It hits hard with Mortal Strike and Sunder Armor.",
    tank = "Cooldowns; Sunder stacks.",
    healer = "Mortal Strike lowers healing.",
    dps = "Burn Maladaar or the Avatar.",
    abilities = {
        A(16856, "tank", "Lowers healing received."),
        A(16145, "tank", "Stacking armor reduction."),
    },
}

-- Sethekk Halls
T.AuchSethekkDarkweaver = {
    summary = "Darkweaver Syth splits off four elementals (fire, frost, arcane and shadow) at 90%, 50% and 10% health. Kill the elementals, then him. He uses shocks of all four schools on random players and Chain Lightning, so spread out.",
    tank = "Collect the elementals on yourself and hold them together with Syth.",
    healer = "Shock spells hit random players; Chain Lightning jumps between those standing close.",
    dps = "Kill the elementals first with area damage, then Syth. Interrupt Chain Lightning.",
    abilities = {
        A(15659, "interrupt", "Chain lightning."),
        A(33537, "dps", "Summons four elementals."),
        A(15039, "magic", "Flame shock on a random player."),
        A(12548, "magic", "Frost shock on a random player."),
        A(33534, "magic", "Arcane shock on a random player."),
        A(33620, "magic", "Shadow shock on a random player."),
    },
}
T.AuchSethekkRavenGod = {
    summary = "Heroic only; a druid with the Raven Stones quest summons him. Anzu screeches to stun everyone, puts Spell Bomb on players and Cyclones others. At 66% and 33% he banishes himself and calls a brood of Broodlings: kill them before he returns. Three bird spirits (hawk, falcon, eagle) give buffs to players who stand near them.",
    tank = "Pick up the Broodlings when he banishes himself and gather them for area damage.",
    healer = "Paralyzing Screech stuns everyone; heal up before it. Dispel Spell Bomb before it explodes.",
    dps = "Switch to the Broodlings during the banish, then back to Anzu.",
    abilities = {
        A(40184, "healer", "Stuns everyone for a few seconds."),
        A(40303, "magic", "Bomb on a player that explodes later. Dispel it."),
        A(40321, "important", "Lifts a player away in a cyclone."),
        A(42354, "important", "At 66% and 33% he banishes himself and calls birds."),
    },
}
T.AuchSethekkTalonKing = {
    summary = "Talon King Ikiss blinks to a random player, shields himself, then casts Arcane Explosion around him. Run out of range or hide behind one of the pillars until it ends. He also polymorphs players and hits the group with Arcane Volley. On Heroic he slows everyone, which makes running from the explosion harder.",
    tank = "After each blink, pick him back up quickly. Keep him near the pillars so everyone can break line of sight.",
    healer = "Arcane Volley hits everyone. Dispel Polymorph; on Heroic, Slow too.",
    dps = "When he blinks, run or hide behind a pillar. Keep damage up between explosions.",
    abilities = {
        A(38194, "important", "Teleports next to a player, then casts Arcane Explosion."),
        A(38197, "deadly", "Big explosion around him. Run away or break line of sight."),
        A(35059, "healer", "Arcane bolts at everyone."),
        A(38245, "magic", "Polymorphs a player. Dispel it."),
        A(35032, "heroic magic", "Slows everyone's movement and attack speed."),
    },
}

-- Shadow Labyrinth
T.AuchShadowHellmaw = {
    summary = "Ambassador Hellmaw is banished until you kill the Cabal Ritualists around the hall. Then he walks his patrol path. He fears everyone in range and puts Corrosive Acid on the tank, which lowers armor and deals nature damage. On Heroic he enrages after a while, so be quick.",
    tank = "Corrosive Acid lowers your armor; use cooldowns when it stacks. Fear Ward or Berserker Rage helps.",
    healer = "Fear protection helps a lot. Heal the tank through the acid.",
    dps = "Burn him down before he enrages on Heroic. A tremor totem saves time.",
    abilities = {
        A(33547, "important", "Fears nearby players."),
        A(33551, "tank", "Acid that lowers armor and deals nature damage."),
        A(34970, "heroic enrage", "Enrages after a while."),
    },
}
T.AuchShadowBlackheart = {
    summary = "Blackheart the Inciter's Incite Chaos makes everyone attack each other for a few seconds. Spread out before it so you can't reach each other, and healers stand far away. Threat resets after it, so the tank picks him up again.",
    tank = "Threat resets after Incite Chaos; taunt him back at once.",
    healer = "War Stomp stuns nearby players; stand at range.",
    dps = "Stand spread, then hold damage briefly after Incite Chaos so the tank gets threat.",
    abilities = {
        A(33676, "deadly", "Mind controls everyone to attack each other."),
        A(33707, "tank", "Stuns nearby players."),
        A(33709, "important", "Charges a random player."),
    },
}
T.AuchShadowGrandmaster = {
    summary = "Vorpil opens void portals; voidwalkers walk toward him and empower him. Kill them before they reach him. He pulls everyone to his platform with Draw Shadows, followed by Rain of Fire: move out.",
    tank = "Grab voidwalkers that get close.",
    healer = "Shadow Bolt Volley hits everyone.",
    dps = "Kill voidwalkers. Run out of Rain of Fire after the pull.",
    abilities = {
        A(33563, "important", "Teleports everyone to him."),
        A(33617, "deadly", "Rain of fire. Move out."),
        A(33841, "healer", "Shadow bolts at everyone."),
        A(33783, "dps", "Voidwalkers empower him."),
    },
}
T.AuchShadowMurmur = {
    summary = "Murmur is a huge sound elemental that stays in place. When he casts Sonic Boom, everyone runs out of range before it lands, or it nearly kills them. Murmur's Touch marks a player who explodes after a few seconds, knocking up everyone close: that player runs away. If nobody is in melee he casts Resonance on everyone. On Heroic, Thundering Storm hits players far away, so ranged stand at middle distance.",
    tank = "Stay in melee at all times so he never casts Resonance. Run out for Sonic Boom and come straight back.",
    healer = "Sonic Boom leaves everyone at low health if they get caught. On Heroic stand close enough to avoid Thundering Storm.",
    dps = "Melee run out for Sonic Boom. With Murmur's Touch, move away from the group until it explodes.",
    abilities = {
        A(33923, "deadly", "Big AoE after a short cast. Run out of range."),
        A(33711, "important", "Marked player explodes after a delay, knocking up nearby allies. Move away."),
        A(33657, "important", "Hits everyone if nobody is in melee range."),
        A(33689, "important", "Pulls a player to him."),
        A(39365, "heroic", "Damage to players standing far away from him."),
        A(38797, "heroic tank", "Sonic damage on the tank."),
    },
}

-- Old Hillsbrad Foothills
T.CoTHillsbradDrake = {
    summary = "The first boss after you set the barricades on fire. Lieutenant Drake is a warrior: melee step out when he starts Whirlwind, and be ready for a group fear.",
    tank = "Mortal Strike lowers healing on you; keep him facing away.",
    healer = "Frightening Shout scatters the group; fear protection helps.",
    dps = "Melee step out of Whirlwind and come back after.",
    abilities = {
        A(31909, "deadly", "Spins and hits everyone in melee range. Step out."),
        A(33789, "important", "Fears nearby players."),
        A(31911, "tank", "Strike that lowers healing received."),
        A(33792, nil, "Explosive shot on a random player."),
        A(9080, nil, "Slows a player's movement."),
    },
}
T.CoTHillsbradSkarloc = {
    summary = "Captain Skarloc rides in with two guards while you escort Thrall. He is a paladin: interrupt Holy Light, and move out of Consecration. Kill the guards first or crowd control them.",
    tank = "Hold Skarloc and his guards out of Consecration.",
    healer = "Hammer of Justice stuns a player for several seconds.",
    dps = "Interrupt Holy Light. Kill the guards first.",
    abilities = {
        A(29427, "interrupt important", "Heals himself or an ally. Interrupt it."),
        A(38385, "deadly", "Holy fire on the ground around him."),
        A(13005, "magic", "Stuns a player."),
        A(31904, "magic", "Shield that damages melee attackers."),
        A(29380, nil, "Removes debuffs from himself."),
    },
}
T.CoTHillsbradHunter = {
    summary = "After the Tarren Mill waves, the Epoch Hunter dragon lands. Face its Sand Breath away from the group. Its aura slows spellcasting for players close to it, so ranged stand back.",
    tank = "Face it away; Wing Buffet knocks you back, so keep your back to a wall.",
    healer = "Impending Death and Sand Breath are the main damage.",
    dps = "Stand at its sides; ranged keep out of its aura.",
    abilities = {
        A(31914, "deadly", "Sand breath in front of it."),
        A(31916, "curse", "Shadow damage after a delay."),
        A(33834, "important", "Slows spellcasting for nearby players."),
        A(31475, "tank", "Knocks back players in front."),
    },
}

-- The Black Morass
T.CoTMorassDeja = {
    summary = "The Black Morass is an event: portals open around Medivh and his shield drops if enemies reach him. Kill each portal's keeper to close it. Chrono Lord Deja comes out of portal six. Arcane Discharge hits everyone around him; Time Lapse sends players back.",
    tank = "Pull Deja away from Medivh at once.",
    healer = "Arcane Discharge hits the whole group.",
    dps = "Kill dragonkin that run toward Medivh first.",
    abilities = {
        A(31457, "tank", "Big arcane hit on the tank."),
        A(31472, "healer", "Arcane damage to everyone nearby."),
        A(31467, nil, "Sends a player back to where they were a few seconds ago."),
        A(38540, "heroic", "Pulls players toward him."),
    },
}
T.CoTMorassTemporus = {
    summary = "Temporus comes out of portal twelve. Hasten speeds him up: dispel or tranquilize it if you can. Mortal Wound stacks lower healing on the tank. On Heroic he reflects spells.",
    tank = "Keep him away from Medivh; use cooldowns when Hasten is up.",
    healer = "Mortal Wound makes the tank harder to heal.",
    dps = "Purge Hasten. Stop casting during Spell Reflection on Heroic.",
    abilities = {
        A(31458, "magic", "Raises his attack speed. Purge it."),
        A(31464, "tank", "Stacking healing reduction on the tank."),
        A(31475, nil, "Knocks back players in front."),
        A(38592, "heroic", "Reflects spells for a few seconds."),
    },
}
T.CoTMorassAeonus = {
    summary = "Aeonus is the final boss, from portal eighteen. He walks to Medivh and corrupts the shield while he stands near him, so pull him away quickly. Time Stop freezes everyone for a few seconds. Frenzy can be removed with Tranquilizing Shot. Sand Breath hits in front.",
    tank = "Pull him off Medivh and keep him facing away from the group.",
    healer = "Time Stop freezes everyone; heal up before it.",
    dps = "Burn him; damage to Medivh's shield ends the run if it reaches zero.",
    abilities = {
        A(37853, "important", "Damages Medivh's shield while he is near."),
        A(31422, "important", "Freezes everyone in time."),
        A(31473, "deadly", "Sand breath in front of him."),
        A(37605, "enrage", "Frenzy that Tranquilizing Shot removes."),
        A(40504, "tank", "Hits the tank and a player beside them."),
    },
}
-- The Mechanar
T.TKMechCacheoftheLegion = {
    summary = "The cache opens after the two gatewatchers at the start: Gyro-Kill and Iron-Hand. Both gain Shadow Power, which raises their damage, and both spray machine fluid that lowers armor. Iron-Hand's Jackhammer hits everyone near him: melee step out.",
    tank = "Face them away. Use cooldowns during Shadow Power.",
    healer = "Saw Blade and Jackhammer cause the damage spikes.",
    dps = "Melee step out when Iron-Hand raises his hammer.",
    abilities = {
        H("Gatewatcher Gyro-Kill"),
        A(35318, "healer", "Saw blade on a random player and those near them."),
        A(35322, "tank", "Raises his damage for a while."),
        A(35311, "tank", "Machine fluid in front that lowers armor."),
        H("Gatewatcher Iron-Hand"),
        A(35327, "deadly", "Hammers the ground and hits everyone close. Step out."),
        A(35322, "tank", "Raises his damage for a while."),
    },
}
T.TKMechCapacitus = {
    summary = "Capacitus throws Nether Charges that explode after a few seconds; move away from them. He alternates a damage shield and a magic shield: melee stop during the damage shield, casters stop during the magic shield. On Heroic, Polarity Shift gives each player a charge; stand with your own charge.",
    tank = "Head Crack lowers your stamina. Keep him away from the charges.",
    healer = "Nether Charge explosions hit hard.",
    dps = "Switch between melee and casting based on which shield is up.",
    abilities = {
        A(35159, "important", "Reflects melee damage. Melee stop."),
        A(35158, "important", "Reflects spells. Casters stop."),
        A(35153, "deadly", "Bombs that explode after a few seconds. Move away."),
        A(35161, "tank", "Lowers the tank's stamina."),
        A(39096, "heroic important", "Gives each player a charge. Group with your own charge."),
        A(26662, "enrage", "Berserk after the time limit."),
    },
}
T.TKMechSepethrea = {
    summary = "Sepethrea summons Raging Flames that fixate on random players and leave fire trails. Kite them, never stand in the fire, and kill her quickly. Dragon's Breath disorients players in front of her.",
    tank = "Face her away; Frost Attack slows you.",
    healer = "Inferno from the flames burns everyone close to them.",
    dps = "Kite the flame that chases you. Melee watch her front.",
    abilities = {
        A(35275, "deadly", "Flames that chase players and leave fire. Kite them."),
        A(35250, nil, "Disorients players in front of her."),
        A(35314, nil, "Arcane blast on a player."),
        A(45196, "tank", "Frost damage and slow on her melee hits."),
    },
}
T.TKMechCalc = {
    summary = "Pathaleon summons nether wraiths that explode when they die. He mind controls a player and drains mana with Mana Tap. At 20% he kills the wraiths and frenzies.",
    tank = "Pick up the wraiths and keep them away from the healer.",
    healer = "Arcane Torrent and wraith explosions spike damage.",
    dps = "Kill wraiths away from the group, or ignore them and burn him.",
    abilities = {
        A(35285, "dps", "Summons nether wraiths that explode on death."),
        A(35280, "important", "Mind controls a player."),
        A(36021, nil, "Drains mana from a player."),
        A(36022, nil, "Silences nearby casters."),
        A(36992, "enrage", "Frenzy at 20% health."),
    },
}

-- The Botanica
T.TKBotSarannis = {
    summary = "Commander Sarannis stacks Arcane Resonance on the tank and then hits with Arcane Devastation, which is stronger the more stacks you have. At 50% she calls reinforcements: a Bloodwarder Mender and Reservists. Kill the Mender first, then the rest.",
    tank = "Use a cooldown for Arcane Devastation at high stacks, and pick up the reinforcements.",
    healer = "Arcane Devastation makes tank damage spiky; keep the tank high.",
    dps = "Kill the Bloodwarder Mender first, then the Reservists, then Sarannis.",
    abilities = {
        A(34794, "tank", "Stacking arcane debuff on the tank."),
        A(34799, "tank", "Big arcane hit, stronger with Resonance stacks."),
        A(34803, "dps", "Calls reinforcements at 50%."),
    },
}
T.TKBotFreywinn = {
    summary = "High Botanist Freywinn plants colored seedlings that grow into plant adds. At intervals he turns into a tree and channels Tranquility, healing himself to full, while three White Seedling Frayers appear beside him. Kill the three Frayers to stop the channel; then go back on him.",
    tank = "Collect the plant adds on yourself, and keep Freywinn where the Frayers will spawn close to him.",
    healer = "The plant adds do steady damage. Tranquility also heals his adds, so the fight drags if the Frayers live.",
    dps = "When Tree Form starts, switch to the Frayers at once. Kill the plants with area damage in between.",
    abilities = {
        A(34551, "important", "Turns into a tree and channels Tranquility to heal himself."),
        A(34557, "dps", "Frayers keep him in Tree Form. Kill all three."),
        A(34761, "dps", "Plants seedlings that grow into plant adds."),
    },
}
T.TKBotThorngrin = {
    summary = "Thorngrin sacrifices a player, draining their health to heal himself: heal that player hard. Hellfire hits everyone around him. He enrages at intervals.",
    tank = "Use a cooldown during Enrage.",
    healer = "Sacrifice target needs fast heals.",
    dps = "Burn him; ranged stand out of Hellfire.",
    abilities = {
        A(34661, "important healer", "Drains a player's health to heal himself."),
        A(34659, "healer", "Fire damage around him."),
        A(34670, "enrage", "Enrages for a while."),
    },
}
T.TKBotLaj = {
    summary = "Laj teleports to the center at intervals, changes color and becomes immune to one school of magic (arcane, fire, frost, nature or shadow). Casters switch school or use what works. After each teleport he summons Thorn Lashers and Thorn Flayers; kill them with area damage. Allergic Reaction lowers the tank's healing received.",
    tank = "Collect the lashers and flayers on Laj after every teleport.",
    healer = "Allergic Reaction cuts healing on the tank; heal through it.",
    dps = "Check his color before casting. Kill the adds with area damage.",
    abilities = {
        A(34697, "magic", "Damage over time that lowers healing received."),
        A(34673, "important", "Teleports and changes his immunity."),
        A(34681, "dps", "Summons lashers and flayers."),
    },
}
T.TKBotSplinter = {
    summary = "Warp Splinter summons saplings that walk to him and heal him if they reach him. Kill or slow them before they arrive. War Stomp stuns everyone close, and Arcane Volley hits everyone.",
    tank = "Pick up saplings and hold them away from him.",
    healer = "Arcane Volley hits everyone; War Stomp stuns melee.",
    dps = "Kill the saplings with area damage before they reach him.",
    abilities = {
        A(34730, "dps important", "Saplings that heal him if they reach him."),
        A(34716, "tank", "Stuns everyone close."),
        A(36705, "healer", "Arcane volley at everyone."),
    },
}

-- The Arcatraz
T.TKArcUnbound = {
    summary = "Zereketh drops void zones; move out. Seed of Corruption on a player explodes on the group: that player stays away from others until it ends.",
    tank = "Move him out of void zones.",
    healer = "Shadow Nova hits everyone.",
    dps = "Spread for Seed of Corruption.",
    abilities = {
        A(36119, "deadly", "Void zone on the ground. Move out."),
        A(36123, "important", "Explodes on nearby players when it ends. Move away."),
        A(36127, "healer", "Shadow damage to everyone."),
    },
}
T.TKArcDalliah = {
    summary = "Dalliah the Doomsayer spins in a Whirlwind and then casts Heal on herself. Interrupt every Heal and step out of Whirlwind. Gift of the Doomsayer on a player heals her when that player is attacked; dispel it. On Heroic she sends a Shadow Wave.",
    tank = "Step out of Whirlwind and pick her back up. Use a cooldown if Gift of the Doomsayer is on you.",
    healer = "Dispel Gift of the Doomsayer. Heal the group after each Whirlwind.",
    dps = "Interrupt Heal every time. Melee move away during Whirlwind.",
    abilities = {
        A(36142, "deadly", "Spins and hits everyone close."),
        A(36144, "interrupt important", "Heals herself after Whirlwind."),
        A(36173, "magic", "Heals her when its target is hit."),
        A(39016, "heroic", "Shadow wave on a player."),
    },
}
T.TKArcScryer = {
    summary = "Soccothrates keeps Fel Immolation up around him and charges a random player, leaving felfire. Move out of the fire lines.",
    tank = "Knock Away reduces threat.",
    healer = "Steady fire damage near him.",
    dps = "Avoid felfire on the ground.",
    abilities = {
        A(36051, "healer", "Fire damage around him all fight."),
        A(35754, "deadly", "Charges a player and leaves fire behind."),
        A(35759, nil, "Fire damage on a player."),
        A(36512, "tank", "Knocks the tank away."),
    },
}
T.TKArcHarbinger = {
    summary = "First, protect Millhouse Manastorm while Harbinger Skyriss opens four prison cells one by one. Then fight Skyriss himself. At 66% and 33% he splits into illusions that cast Mind Rend; kill them or burn him. He mind controls players and fears them. On Heroic he also burns mana.",
    tank = "Pick up the illusions and hold them together with Skyriss. A mind-controlled player has to be stopped quickly.",
    healer = "Mind Rend is shadow damage over time. Have a fear ward or tremor totem ready.",
    dps = "Kill the illusions first, then Skyriss. Crowd-control mind-controlled players instead of killing them.",
    abilities = {
        A(37162, "important", "Mind controls a player."),
        A(39415, "important", "Fears a player."),
        A(36924, "magic", "Shadow damage over time on a player."),
        A(36931, "dps", "At 66% and 33% he splits into illusions."),
        A(39020, "heroic", "Burns the mana of a caster."),
    },
}

-- Magisters' Terrace
T.SMTFireheart = {
    summary = "Selin drains mana and life. When he runs to a fel crystal, kill the crystal before he finishes channeling, or he explodes with power. Fel Explosion grows as he gains mana.",
    tank = "Follow him to the crystal.",
    healer = "Drain Life and Fel Explosion.",
    dps = "Kill the crystal he channels from.",
    abilities = {
        A(44320, "important dps", "Channels a crystal to refill mana. Kill the crystal."),
        A(44314, "healer", "Explosion around him that grows with his mana."),
        A(44294, "magic", "Drains life."),
        A(46153, "heroic", "Drains mana."),
    },
}
T.SMTVexallus = {
    summary = "Vexallus releases Pure Energy adds at health thresholds. Killing one gives the killer Energy Feedback, stacking arcane damage. Spread the kills among players. At 20% he overloads.",
    tank = "Hold him; Chain Lightning hits the group.",
    healer = "Players with Feedback take extra damage.",
    dps = "Rotate who kills the energy.",
    abilities = {
        A(44322, "dps", "Pure Energy adds."),
        A(44335, "important", "Stacking debuff on whoever kills an energy."),
        A(44318, "interrupt", "Chain lightning."),
        A(44352, "deadly", "Overload at 20%; burn him."),
    },
}
T.SMTDelrissa = {
    summary = "Priestess Delrissa fights alongside four companions picked at random from eight (rogue, warlock, monk, mage, warrior, hunter, shaman, engineer). Treat it like an arena match: crowd-control two of them, kill Delrissa or the healers first, and interrupt every heal. Each of them can use a trinket to break CC once.",
    tank = "Pick up the melee companions and keep them off the healer. Watch for a warrior Intercept or rogue Vanish pulling attention to casters.",
    healer = "Dispel Polymorph, Fear and Seed of Corruption quickly. Stay away from the rogue; Kidney Shot and Gouge can lock you out.",
    dps = "Interrupt Delrissa's Flash Heal and Renew and dispel her Power Word: Shield. Kill her first, then the warlock or mage. Re-apply CC when a trinket breaks it.",
    abilities = {
        H("Priestess Delrissa"),
        A(17843, "interrupt important", "Heals a companion for a large amount. Always interrupt."),
        A(44174, "magic", "Heal over time on an ally. Dispel or purge it."),
        A(44291, "magic", "Absorb shield on an ally. Purge it off the kill target."),
        A(14032, "magic healer", "Shadow damage over time on a random player."),
        A(27609, "magic", "Removes your buffs from her and her allies, or your CC."),
        A(46227, "important", "Medallion: breaks crowd control once."),
        H("Companions (random)"),
        A(44141, "magic deadly", "Warlock: explodes on the target for AoE shadow damage. Dispel or spread out."),
        A(38595, "magic", "Warlock: fear on a random player."),
        A(13323, "magic", "Mage: polymorphs a player. Dispel it."),
        A(44178, "dps", "Mage: Blizzard on the ground; move out."),
        A(27615, "tank", "Rogue: stun after Vanish."),
        A(44268, "tank", "Warrior: reduces healing taken."),
    },
}
T.SMTKaelthas = {
    summary = "Kael'thas Sunstrider is a two-phase fight. Phase 1: tank him while he throws Fireballs, kill the Phoenix and then its egg before it hatches again, and move out of Flamestrikes. On Heroic he raises Shock Barrier every 50 seconds and casts Pyroblast: burn the shield and interrupt the Pyroblast or it will kill a player. At 50% he starts Gravity Lapse: everyone floats, and must fly away from the Arcane Spheres while damaging him. After 30 seconds he is exhausted (Power Feedback), then repeats.",
    tank = "Keep him facing away; Fireball hits hard. Pick up the Phoenix, then bring Kael back. In Gravity Lapse, stay in range and keep damage on him.",
    healer = "Phoenix burns everyone nearby. During Gravity Lapse damage is constant; keep moving so the spheres don't reach you.",
    dps = "Kill the Phoenix, then its egg. On Heroic, burst the Shock Barrier and interrupt Pyroblast. In Gravity Lapse, swim around the room away from spheres and nuke Kael.",
    abilities = {
        H("Phase 1"),
        A(44189, "tank interrupt", "Heavy fire bolt at the tank. Can be interrupted."),
        A(44194, "dps important", "Summons a Phoenix that burns nearby players. When it dies it becomes an egg that hatches again unless killed."),
        A(44192, "deadly", "Flame circle under a random player. Move out at once."),
        A(46165, "heroic important", "Absorb shield that makes his next cast uninterruptible until broken."),
        A(36819, "heroic deadly interrupt", "Huge fire damage on one player. Break the barrier and interrupt."),
        H("Phase 2 (50%)"),
        A(44224, "important", "Teleports everyone to the center and lets them fly for 30 seconds."),
        A(44265, "deadly", "Arcane Spheres chase players and pulse arcane damage. Fly away from them."),
        A(44233, "dps", "After a Gravity Lapse he is drained and takes extra damage. Burn him."),
    },
}

-- ======== Raids ========

-- Karazhan
T.KaraNamed = {
    summary = "Three optional beasts in the Servants' Quarters; one of them spawns after you clear enough of the area. Hyakiss the Lurker is a spider that webs players and stacks Acidic Fang on the tank. Rokad the Ravager is a hound that hits the tank with Ravage. Shadikith the Glider is a bat that dives at players, knocks back with Wing Buffet and silences with Sonic Burst.",
    tank = "Hyakiss: swap tanks if Acidic Fang stacks too high. Rokad: use a cooldown for Ravage. Shadikith: keep your back to a wall.",
    healer = "Webbed players can't move; keep them up. Sonic Burst silences, so stand out of range of Shadikith if you can.",
    dps = "Straight burn on all three. On Shadikith, ranged spread out so a dive only hits one.",
    abilities = {
        H("Hyakiss the Lurker"),
        A(29896, "healer", "Webs a player in place and damages them."),
        A(29901, "tank", "Stacking armor reduction and nature damage."),
        H("Rokad the Ravager"),
        A(29906, "tank", "Heavy bleeding hit on the tank."),
        H("Shadikith the Glider"),
        A(29904, "important", "Silences everyone nearby."),
        A(29905, "tank", "Knocks back players in front."),
        A(29903, "dps", "Dives at a random player."),
    },
}
T.KaraAttumen = {
    summary = "You start on his horse, Midnight. At 95% Attumen the Huntsman joins on foot and needs his own tank. When either of them drops to 25%, Attumen mounts Midnight and they fight as one. Mounted, he charges random players at range, so ranged stand spread. Intangible Presence lowers hit chance; remove it.",
    tank = "One tank on Midnight, one on Attumen when he appears. Face both away from the raid because of Shadow Cleave. After the mount, the Attumen tank picks him up.",
    healer = "Shadow Cleave hits the tank and those beside them. Remove the curse Intangible Presence from the tanks.",
    dps = "Damage Midnight first, then Attumen. Once mounted, ranged stay spread and at least 8 yards from each other for Charge.",
    abilities = {
        H("Attumen the Huntsman"),
        A(29832, "tank", "Shadow damage to the tank and anyone beside them."),
        A(29833, "curse", "Lowers chance to hit with melee and spells. Remove it."),
        A(29711, "tank", "Knocks the tank down for a moment."),
        H("Mounted (25%)"),
        A(29847, "important", "Charges a random player at range."),
    },
}
T.KaraMoroes = {
    summary = "Moroes fights with four of his six dinner guests, picked at random. Crowd-control what you can (shackle the priest, sheep or trap others) and kill the healers first, then Moroes. He Gouges the tank and Blinds the next player on threat, so a second tank must be high on threat. He Vanishes and Garrotes a random player; the bleed lasts a long time. At 30% he enrages.",
    tank = "Main and off tank stand side by side on threat, so after Gouge the second tank holds him. Keep Moroes and the melee guests apart from the CC'd ones.",
    healer = "Garrote bleeds keep ticking; spread heals across everyone who has one. Stoneform, Divine Shield and Ice Block remove it.",
    dps = "Kill order: healer guests (Baroness, Lady Keira, Lord Robin), then the rest, then Moroes. Burn him fast after 30%.",
    abilities = {
        A(29425, "tank", "Stuns the tank; Moroes turns to the next on threat."),
        A(34694, "important", "Blinds a player near the top of threat."),
        A(29448, "important", "Vanishes, then garrotes a random player."),
        A(37066, "healer", "Long bleed on a player."),
        A(37023, "enrage", "Frenzy at 30% health."),
    },
}
T.KaraMaiden = {
    summary = "Maiden of Virtue has a Holy Ground circle around her that silences and damages anyone too close. Ranged and healers spread out around her, outside it. Holy Fire is a strong magic DoT on a random player: dispel it. Holy Wrath chains between players standing close, so keep apart. Every half minute or so Repentance stuns the whole raid; any damage breaks it, so be topped up.",
    tank = "Hold her in the center of the room. Use a cooldown just before Repentance, as healers can't heal during it.",
    healer = "Stand spread, outside Holy Ground. Dispel Holy Fire.",
    dps = "Ranged spread around the room. Melee step out of Holy Ground when silenced if needed.",
    abilities = {
        A(29511, "important", "Stuns the whole raid. Damage breaks it."),
        A(29522, "magic healer", "Fire damage over time on a random player. Dispel it."),
        A(32445, "important", "Holy damage that jumps between players close together."),
        A(29523, "important", "Silences and damages anyone near her."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.KaraOperaEvent = {
    summary = "One of three plays each week. Big Bad Wolf: the wolf turns a player into Little Red Riding Hood; that player runs around the stage while the wolf chases them. Romulo and Julianne: kill Julianne, then Romulo, then both again within 10 seconds of each other. Wizard of Oz: kill Dorothee's companions (Roar, Strawman, Tinhead, Tito), then the Crone and her cyclone.",
    tank = "Wolf: taunt him back after he leaves Red Riding Hood. R&J: tank Romulo away from Julianne. Oz: Tinhead hits hard and slows; kite him if Rust stacks high.",
    healer = "Wolf: keep Red Riding Hood alive as she runs. R&J: dispel Devotion and Daring from the bosses if you can, cure Poison Thrust. Oz: Dorothee fears.",
    dps = "Wolf: burn him. R&J: interrupt Julianne's Eternal Affection. Oz: fire spells disorient Strawman; kill Dorothee early, then the rest.",
    abilities = {
        H("Big Bad Wolf"),
        A(30768, "important", "A player becomes Red Riding Hood and is chased. Run!"),
        A(30752, "important", "Fears nearby players."),
        A(30761, "tank", "Swipe in front of him."),
        H("Romulo and Julianne"),
        A(30878, "interrupt", "Julianne heals herself or Romulo."),
        A(30889, "important", "Julianne stuns a player."),
        A(30890, "healer", "Holy damage over time on a player."),
        A(30887, "magic", "Julianne's holy damage buff. Purge it."),
        A(30841, "magic", "Romulo's damage buff. Purge it."),
        A(30822, "poison", "Romulo's stacking poison on the tank."),
        A(30951, "important", "In phase 3 they revive each other unless both die within 10 seconds."),
        H("Wizard of Oz"),
        A(31012, "interrupt", "Dorothee's water bolt."),
        A(31013, "important", "Dorothee fears nearby players."),
        A(31075, "dps", "Strawman is disoriented by fire damage."),
        A(31086, "tank", "Tinhead's stacking slow and armor loss."),
        A(32334, "deadly", "The Crone's cyclone knocks players away."),
        A(32337, "healer", "The Crone's chain lightning."),
    },
}
T.KaraCurator = {
    summary = "The Curator summons an Astral Flare every 10 seconds, spending some of its mana. Kill each flare at once with focus fire. When its mana runs out it Evocates and takes double damage: use all cooldowns. Hateful Bolt hits the player with the highest health within melee range who is not the tank, so off-tanks or melee with high health soak it. At 15% it enrages with Arcane Infusion but stops making flares.",
    tank = "A second tank or high-health melee stands in range to take Hateful Bolts.",
    healer = "Hateful Bolt hits hard; heal the soakers. Flares chain arcane damage; heal up after each.",
    dps = "Kill every flare fast. During Evocation, burn the boss with everything.",
    abilities = {
        A(30236, "dps important", "Summons an Astral Flare. Kill it at once."),
        A(30383, "healer", "Big hit on the player with the most health in melee range."),
        A(30254, "important", "At 0 mana he channels and takes double damage."),
        A(30403, "enrage", "At 15% he enrages but stops making flares."),
    },
}
T.KaraIllhoof = {
    summary = "Terestian Illhoof fights with his imp Kil'rek. Kill Kil'rek to give Illhoof Broken Pact (more damage taken) for a while; Kil'rek comes back. Sacrifice chains a random player to a Demon Chains object that drains them: everyone kill the chains at once. Two portals keep spawning Fiendish Imps; AoE them down.",
    tank = "Hold Illhoof and Kil'rek. A second player picks up imps from the portals, or a paladin/warlock AoE-tanks them.",
    healer = "Players in Sacrifice lose health fast; heal them until the chains break.",
    dps = "Kill Kil'rek, then Illhoof. Switch to Demon Chains instantly. AoE the imps.",
    abilities = {
        A(30115, "deadly dps", "Chains a player who is drained to death. Break the chains."),
        A(30065, "dps", "When Kil'rek dies Illhoof takes more damage."),
        A(30171, "dps", "Portals that spawn Fiendish Imps."),
        A(30055, "healer", "Shadow bolt on the tank."),
        A(32965, "enrage", "Berserk after 10 minutes."),
    },
}
T.KaraAran = {
    summary = "Shade of Aran casts fire, frost and arcane spells and has three special moves. Flame Wreath: rings appear around players; do not move until it fades, or you explode and hit the raid. Blizzard: a slowly rotating storm, step out. Arcane Explosion: he pulls everyone to him and slows them, then explodes; run to the walls. At low mana he Polymorphs everyone, drinks and then casts Pyroblast. At 40% he summons four Water Elementals.",
    tank = "There is no real tank. Interrupt his spells instead. Pick up the water elementals at 40% if needed.",
    healer = "Heal everyone before he finishes drinking; Pyroblast follows. Dispel Chains of Ice.",
    dps = "Interrupt his single-target spells. Never move during Flame Wreath. Run to the wall for Arcane Explosion. Kill the elementals or let them expire.",
    abilities = {
        A(30004, "deadly", "Fire rings around players. Do not move until they fade."),
        A(29969, "important", "Rotating blizzard. Step out."),
        A(29973, "deadly", "Pulls everyone in, then explodes. Run away."),
        A(29963, "important", "At low mana: polymorphs everyone, drinks, then Pyroblast."),
        A(29978, "healer", "Big AoE after drinking. Top everyone up first."),
        A(29962, "dps", "At 40% he summons four Water Elementals."),
        A(29953, "interrupt", "Fireball on a random player."),
        A(29954, "interrupt", "Frostbolt on a random player."),
        A(29955, "interrupt", "Arcane Missiles on a random player."),
        A(29991, "magic", "Roots a player."),
    },
}
T.KaraNetherspite = {
    summary = "Netherspite alternates two phases. Portal phase: three portals fire beams at him. Players stand in them to block: red (tank, gives the boss's aggro and makes you sturdier), green (a non-healer, heals you instead of him), blue (damage dealer, boosts your damage instead of his). Swap blockers before Nether Exhaustion builds up too high. Banish phase: he breathes Netherbreath in a cone; ranged spread out. Avoid Void Zones at all times.",
    tank = "Stand in the red beam; it makes you the target and boosts health. Swap with the second tank when exhaustion stacks.",
    healer = "Keep red and blue blockers healed. In banish phase spread out from each other.",
    dps = "Take turns in the green and blue beams. Move out of Void Zones.",
    abilities = {
        A(38549, "important", "Beam buffs to whoever blocks the portal."),
        A(37063, "deadly", "Void zones on the floor. Move out."),
        A(38523, "important", "Banish phase: cone of arcane damage."),
        A(30522, "healer", "Pulsing arcane damage aura."),
        A(38688, "enrage", "Enrage after 9 minutes."),
    },
}
T.KaraNightbane = {
    summary = "Summoned with the Blackened Urn on the balcony. Ground phase: tank him facing away; avoid Cleave and Tail Sweep, move out of Charred Earth. Bellowing Roar fears everyone. At 75%, 50% and 25% he flies up: Rain of Bones summons skeletons, Distracting Ash lowers hit, and Smoking Blast hits his target. Kill the skeletons; then he lands again.",
    tank = "Face him away; Tail Sweep hits the back. Fear Ward/Berserker Rage help with Bellowing Roar. In air phase pick up the skeletons.",
    healer = "Smoking Blast hits hard during the air phase. Fear protection for the tank.",
    dps = "Stand at his sides. In air phase, kill the skeletons. Stay inside his range, or he throws Fireball Barrage.",
    abilities = {
        H("Ground phase"),
        A(30129, "deadly", "Burning ground. Move out."),
        A(36922, "important", "Fears the raid."),
        A(30210, "tank", "Breath in front of him."),
        A(25653, "important", "Hits players behind him."),
        H("Air phase"),
        A(37098, "dps", "Rains bones that summon skeletons."),
        A(30128, "healer", "Repeated fire damage on his target."),
        A(30130, "magic", "Ash that lowers hit chance."),
        A(30282, "deadly", "Hits players who stand far away."),
    },
}
T.KaraChess = {
    summary = "Players control the chess pieces against Medivh's side. Use the king, queen and bishops carefully; each piece has two abilities. Medivh cheats: he sets parts of the board on fire and empowers his pieces. Take his king to win. Move your pieces out of the flames.",
    tank = "Protect your king with pawns and rooks.",
    healer = "Your bishop heals; keep the king and queen alive.",
    dps = "Focus the enemy king. Move out of fire.",
    abilities = {
        A(39345, "deadly", "Medivh sets part of the board on fire."),
        A(37463, "dps", "Horde queen's fireball; the Alliance queen has Elemental Blast."),
        A(37456, "healer", "Horde bishop's heal; the Alliance bishop has Healing."),
        A(37476, "important", "The king's cleave. Losing your king loses the game."),
    },
}
T.KaraPrince = {
    summary = "Prince Malchezaar has three phases. Phase 1: Enfeeble drops five players to 1 health and stops healing on them; they run away before Shadow Nova goes off. Infernals land around the room and leave Hellfire; avoid them. Phase 2 (60%): he wields axes, hits harder, and Thrash/Sunder the tank. Phase 3 (30%): the axes fly around and attack players; Amplify Damage and Shadow Word: Pain on random players. The fight speeds up as infernals keep coming.",
    tank = "Phase 1: stay out of Enfeeble range. Phase 2: use cooldowns; he hits very hard. Phase 3: hold him while the axes roam.",
    healer = "Enfeebled players can't be healed; heal them after it ends. Dispel Shadow Word: Pain in phase 1 and 3.",
    dps = "Enfeebled: run away from him. Avoid Hellfire. Phase 3: burn him.",
    abilities = {
        H("Phase 1"),
        A(30843, "important", "Drops five players to 1 health and stops healing on them."),
        A(30852, "deadly", "Shadow Nova: knockback and damage. Enfeebled players run out."),
        A(30854, "magic", "Shadow damage over time."),
        A(30834, "deadly", "Infernals land and burn the ground around them."),
        H("Phase 2 (60%)"),
        A(30901, "tank", "Stacking armor reduction."),
        A(30131, "tank", "Cleave that hits players beside the tank."),
        H("Phase 3 (30%)"),
        A(30891, "important", "Axes fly and attack random players."),
        A(39095, "magic", "Amplify Damage on a random player."),
    },
}

-- Gruul's Lair
T.GruulsLairHighKingMaulgar = {
    summary = "A council of five ogres, each needing its own tank. Blindeye the Seer (priest) heals and shields the others; interrupt him and kill him first. Olm the Summoner (warlock) summons Wild Fel Stalkers. Kiggler the Crazed polymorphs and hits with Arcane Shock; hunters or a ranged tank hold him far away. Krosh Firehand (mage) is tanked by a mage who Spellsteals his Spell Shield. High King Maulgar dies last; at 50% he goes berserk and charges.",
    tank = "Five tanks: warrior/paladin on Maulgar, warrior on Blindeye, warlock or warrior on Olm, hunters on Kiggler, a mage on Krosh. Keep them far apart.",
    healer = "Maulgar's Mighty Blow and Whirlwind hit the tank hard. The Krosh tank needs heals through Greater Fireball.",
    dps = "Kill order: Blindeye, Olm, Kiggler, Krosh, Maulgar. Interrupt Blindeye's heals and shields. Melee stay out of Maulgar's Whirlwind.",
    abilities = {
        H("High King Maulgar"),
        A(33230, "tank", "Huge hit that stuns the tank."),
        A(39144, "tank", "Smash in front of him."),
        A(33238, "deadly", "Spins and hits everyone close."),
        A(33232, "enrage", "At 50% he gets faster and starts charging players."),
        H("Blindeye the Seer"),
        A(33152, "interrupt", "Heals the whole council. Always interrupt."),
        A(33144, "interrupt", "Big single heal."),
        A(33147, "magic", "Absorb shield. Dispel it."),
        H("Olm the Summoner"),
        A(33131, "dps", "Summons Wild Fel Stalkers."),
        A(33130, "important", "Fears a player and drains them."),
        H("Kiggler the Crazed"),
        A(33173, "magic", "Polymorphs a player."),
        A(33237, "important", "Knocks back everyone close."),
        H("Krosh Firehand"),
        A(33054, "magic", "Spell Shield: a mage spellsteals it to tank him."),
        A(33051, "tank", "Huge fireball on his target."),
        A(33061, "deadly", "Blast wave around him. Stay away."),
    },
}
T.GruulGruul = {
    summary = "Gruul the Dragonkiller grows stronger over time with Growth, so it is a race. Hurtful Strike hits the second-highest threat player in melee, so off-tanks stand next to the main tank. Every so often Ground Slam knocks everyone into the air, then Shatter turns players to stone and damages everyone nearby. Spread out quickly after each slam. Cave In drops rocks; move out. Reverberation silences.",
    tank = "Main tank holds him in place. One or two high-health players (off-tanks) stay second on threat in melee to take Hurtful Strike.",
    healer = "Damage climbs as Growth stacks. Spread out after Ground Slam; healers stand where they can still reach the tanks.",
    dps = "After Ground Slam, move at least 15 yards away from others before Shatter. Get out of Cave In.",
    abilities = {
        A(36300, "enrage", "Stacking damage and size increase. The fight gets harder over time."),
        A(33813, "tank", "Big hit on the second-highest threat player in melee."),
        A(33525, "important", "Knocks everyone into the air before Shatter."),
        A(33654, "deadly", "Stoned players explode, damaging those close. Spread out."),
        A(36240, "deadly", "Rocks fall from the ceiling. Move out."),
        A(36297, "important", "Silences everyone nearby."),
    },
}

-- Magtheridon's Lair
T.HCMagtheridon = {
    summary = "Phase 1: kill the five Hellfire Channelers around him before he breaks free after two minutes; they heal each other, fear and summon Burning Abyssals. Phase 2: Magtheridon casts Blast Nova; five players click the Manticron Cubes at the same time to interrupt it (each player can click again only after Mind Exhaustion fades, so use two groups). Move out of Blaze fire. Phase 3 (30%): the ceiling collapses; move out of falling debris.",
    tank = "Hold him in the middle and face Cleave away. Quake knocks people around briefly.",
    healer = "Cube clickers take shadow damage while channeling. Phase 3 debris and Blast Nova failures cause raid damage.",
    dps = "Channelers first, one by one; interrupt Dark Mending. Assign two cube teams of five. Avoid Blaze.",
    abilities = {
        H("Magtheridon"),
        A(30616, "deadly", "Huge raid damage. Interrupt by clicking all five cubes together."),
        A(30205, "important", "The cubes trap him while all five are channeling."),
        A(44032, "important", "Cube clickers can't click again for a while."),
        A(30541, "deadly", "Fire on the ground. Move out."),
        A(30619, "tank", "Cleave in front of him."),
        A(30657, "important", "Knocks everyone up and stuns briefly."),
        A(36449, "deadly", "At 30% the ceiling falls. Move out of debris."),
        A(27680, "enrage", "Berserk after 22 minutes."),
    },
}

-- Serpentshrine Cavern
T.CFRSerpentHydross = {
    summary = "Hydross the Unstable switches between frost form and nature form when he crosses the line in the middle of the room. Each form stacks a Mark on the raid that raises damage taken from that school, so a tank with frost resistance holds him on one side and a nature resistance tank on the other; switch before marks get too high. Each switch spawns four elementals; kill them. Frost form casts Water Tomb on players; nature form casts Vile Sludge.",
    tank = "Frost tank in frost resistance, nature tank in nature resistance. Drag him across the line when the marks reach about 100-250% and hand him over.",
    healer = "Damage rises with each Mark stack. Vile Sludge drains health; Water Tomb stuns players close together.",
    dps = "AoE the elementals after each switch. Stay spread to avoid Water Tomb splashing.",
    abilities = {
        A(38215, "important", "Frost form: stacking frost damage increase."),
        A(38219, "important", "Nature form: stacking nature damage increase."),
        A(38235, "magic", "Frost form: traps players in water and stuns."),
        A(38246, "magic", "Nature form: damage over time."),
        A(36459, "dps", "Four elementals appear on every form switch."),
        A(27680, "enrage", "Berserk after 10 minutes."),
    },
}
T.CFRSerpentLurker = {
    summary = "Fish him up from the pool. The Lurker Below periodically turns and Spouts a water beam that sweeps around the room: jump into the water to avoid it. Whirl knocks back melee, Geyser throws players up. If nobody is in melee range he Water Bolts the raid. After a while he submerges and adds (Ambushers and Guardians) come up on the platforms; kill them until he returns.",
    tank = "Hold him at the edge of the pool. During submerge, tank the Coilfang Guardians.",
    healer = "Spout and Geyser damage come in bursts. Stand where you can heal from the platforms.",
    dps = "Jump into the water for Spout. During submerge, kill the Ambushers first.",
    abilities = {
        A(37431, "deadly", "Sweeping water beam. Jump into the water to avoid it."),
        A(37660, "important", "Spins and knocks back melee."),
        A(37478, "important", "Geyser throws players into the air."),
        A(37138, "important", "Cast on the raid when no one is in melee range."),
    },
}
T.CFRSerpentLeotheras = {
    summary = "Kill the three Greyheart Spellbinders to free him. Leotheras the Blind alternates human and demon form. Human form: he Whirlwinds and resets threat; melee get out. Demon form: a warlock tanks him (Chaos Blast stacks fire damage), and Inner Demons spawn for several players: each must kill their own demon quickly or be mind-controlled. At 15% he splits into a human form and his Shadow of Leotheras; both must be handled.",
    tank = "Warrior tank on human form, taunt after Whirlwind. A warlock tanks the demon form at range with shadow bolts.",
    healer = "Heal the warlock tank through Chaos Blast. Players fighting Inner Demons need heals.",
    dps = "Kill your own Inner Demon at once. In human form, melee step out of Whirlwind.",
    abilities = {
        H("Human form"),
        A(37640, "deadly", "Whirlwind that hits everyone close and resets threat."),
        H("Demon form"),
        A(37674, "tank", "Stacking fire damage on the demon tank."),
        A(37676, "important", "Inner Demons spawn for players. Kill your own demon."),
        A(37749, "deadly", "Mind control if you don't kill your Inner Demon in time."),
        H("Final phase (15%)"),
        A(37781, "important", "He splits into a human form and a demon shadow."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.CFRSerpentKarathress = {
    summary = "Fathom-Lord Karathress fights with three Fathom-Guards. Every guard that dies gives him one of its powers. Kill order is usually Caribdis (healer; interrupt Healing Wave, avoid its Cyclone), Tidalvess (kill the Spitfire totem; remove Earthbind), Sharkkis (hunter with pet), then Karathress. Karathress casts Cataclysmic Bolt (half of a player's health) and Sear Nova.",
    tank = "Four tanks: one each. Hunter pets or a feral druid can hold Sharkkis's pet.",
    healer = "Cataclysmic Bolt takes half of a player's health; heal the target fast.",
    dps = "Interrupt Caribdis's Healing Wave. Kill Spitfire totems. Kill the guards before Karathress.",
    abilities = {
        H("Fathom-Lord Karathress"),
        A(38441, "healer", "Takes half of a player's health."),
        A(38445, "healer", "Fire nova around him."),
        A(38455, "important", "Gains a guard's power when it dies."),
        H("Caribdis"),
        A(38330, "interrupt", "Big heal on a guard. Interrupt."),
        A(38337, "deadly", "Cyclone that tosses players."),
        A(38335, "healer", "Water bolts at the raid."),
        H("Tidalvess"),
        A(38236, "dps", "Spitfire Totem shoots fire. Kill it."),
        A(38304, "important", "Earthbind totem slows players."),
        H("Sharkkis"),
        A(38366, "healer", "Tosses glaives at several players."),
        A(38371, "enrage", "His pet enrages."),
    },
}
T.CFRSerpentMorogrim = {
    summary = "Morogrim Tidewalker's Tidal Wave hits in a cone in front and slows; face him away. Watery Grave teleports four players into bubbles next to him: heal them. Earthquake calls a wave of murlocs from both sides; AoE them down. At 25% he stops calling murlocs and summons Water Globules that chase players and explode; kite them.",
    tank = "Face him away from the raid. Collect murlocs with the help of off-tanks.",
    healer = "Watery Grave players take heavy damage; heal them immediately.",
    dps = "AoE the murloc waves. Below 25%, kite the globules and keep damage on him.",
    abilities = {
        A(37730, "tank", "Cone of frost damage and slow in front of him."),
        A(38028, "important", "Teleports four players into water bubbles."),
        A(37764, "dps", "Calls murlocs from both sides."),
        A(37854, "deadly", "Below 25%: globules chase players and explode."),
    },
}
T.CFRSerpentVashj = {
    summary = "Phase 1: tank Lady Vashj; Shock Blast stuns the tank, and Static Charge hits everyone near its target: spread out. Phase 2 (70%): she shields herself with four generators. Kill Tainted Elementals to get Tainted Cores, then throw the cores from player to player to a generator to break it. Meanwhile kill Coilfang Elites and Striders (Striders fear, kite them) and stop Enchanted Elementals from reaching her. Phase 3: generators down; Toxic Sporebats leave poison clouds on the floor. Burn her.",
    tank = "Tank her in the center. Phase 2: one tank on Elites, a kite on Striders.",
    healer = "Spread for Static Charge. In Phase 3, move out of poison clouds.",
    dps = "Phase 2: assign core runners; slow and kill Enchanted Elementals. Phase 3: burn her and avoid spores.",
    abilities = {
        H("Phase 1"),
        A(38509, "tank", "Stuns and damages the tank."),
        A(38280, "important", "Damages its target and those near them. Spread out."),
        A(38316, "magic", "Roots players near her."),
        A(38310, "healer", "Arrows at several players."),
        H("Phase 2 (70%)"),
        A(38112, "important", "Shield from four generators. Break them with Tainted Cores."),
        A(38140, "dps", "Tainted Elementals drop the cores."),
        A(38017, "dps", "Enchanted Elementals walk to her and empower her. Stop them."),
        A(38241, "important", "Coilfang Striders fear; kite them."),
        A(38145, "healer", "Forked Lightning at players in front of her."),
        H("Phase 3"),
        A(38494, "deadly", "Toxic Sporebats leave poison clouds."),
    },
}

-- Tempest Keep: The Eye
T.TKEyeAlar = {
    summary = "Phase 1: Al'ar flies between platforms around the room; a tank waits on each so he is always picked up, and if nobody is in melee he casts Flame Buffet on the raid. Now and then he flies to the center and casts Flame Quills: everyone on the upper ring jumps down. When he dies he is reborn for Phase 2: Melt Armor on the tank (swap tanks), Flame Patches on the ground, Charge, and Dive Bomb that spawns Embers of Al'ar. Killing an Ember damages him, but it explodes, so kill them away from the raid.",
    tank = "Phase 1: tanks on the platforms pick him up as he lands. Phase 2: swap after Melt Armor; off-tanks hold Embers away from the raid.",
    healer = "Flame Quills and Ember explosions cause big raid damage. Move out of Flame Patches.",
    dps = "Phase 1: jump down for Flame Quills. Phase 2: kill Embers when he is not near the raid, and avoid flame patches.",
    abilities = {
        H("Phase 1"),
        A(34229, "deadly", "Flies to the center and showers the upper area with quills. Jump down."),
        A(34121, "important", "Cast on the raid when no one is in melee."),
        H("Phase 2 (rebirth)"),
        A(35410, "tank", "Cuts the tank's armor. Swap tanks."),
        A(35181, "important", "Dives and summons Embers of Al'ar."),
        A(34341, "dps", "An Ember explodes when killed, damaging Al'ar and nearby players."),
        A(35412, "important", "Charges a random player."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.TKEyeVoidReaver = {
    summary = "A simple fight but a test of movement. Void Reaver fires Arcane Orbs at ranged players: they land where you stood, so move out of the target spot. Melee take Pounding, a pulsing AoE. Knock Away lowers the tank's threat, so have two or three tanks high on threat.",
    tank = "Two tanks stay close on threat in melee; taunt back after Knock Away.",
    healer = "Pounding hits all melee regularly. Spread out at range so orbs hit only one player.",
    dps = "Ranged spread at least 20 yards apart and step away when an orb comes toward you.",
    abilities = {
        A(34172, "deadly", "Orb at a ranged player's spot. Move away."),
        A(34162, "healer", "Arcane damage to everyone in melee."),
        A(25778, "tank", "Knocks the tank back and lowers threat."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.TKEyeSolarian = {
    summary = "High Astromancer Solarian casts Arcane Missiles and puts Wrath of the Astromancer on a random player: after a few seconds it explodes, knocking them up; they run away from the raid first. Every so often she vanishes and Solarium Agents appear, then she returns with two Solarium Priests (interrupt their heals). At 20% she turns into a voidwalker who fears with Psychic Scream and hits with Void Bolt.",
    tank = "Agents need tanking when she splits; priests too. In void form, hold her and use cooldowns.",
    healer = "Wrath of the Astromancer and Arcane Missiles hurt. Fear Ward the tank in the last phase.",
    dps = "With Wrath of the Astromancer, run away from others. Kill agents, then priests (interrupt Great Heal), then her.",
    abilities = {
        A(42783, "important", "Marked player explodes, damaging and knocking up those nearby. Move away."),
        A(33031, "healer", "Arcane missiles at random players."),
        A(33009, "healer", "Blinding light on players near the target."),
        A(39117, "important", "At 20% she becomes a voidwalker."),
        A(34322, "important", "Void form fears nearby players."),
        A(39329, "tank", "Void form shadow bolt on the tank."),
    },
}
T.TKEyeKaelthas = {
    summary = "Five phases. 1: fight his four advisors one at a time: Thaladred (fixates a player, who runs), Lord Sanguinar (fears), Grand Astromancer Capernian (warlock tank; melee stay away), Master Engineer Telonicus (bombs). 2: kill the seven legendary weapons and loot them. 3: all four advisors come back together. 4: Kael'thas: interrupt Fireball, move out of Flamestrike, kill Phoenixes, break Mind Control, and burn Shock Barrier to interrupt Pyroblast. 5 (50%): Gravity Lapse lifts everyone, Nether Vapor and Nether Beam hit the raid. Use the weapons.",
    tank = "Phase 1-3: one tank per advisor; a warlock on Capernian. Phase 4: face Kael away and pick up Phoenixes.",
    healer = "Arcane Disruption and Nether Beam are constant raid damage. Fear Ward against Sanguinar.",
    dps = "Phase 2: kill the weapons and use them. Phase 4: interrupt Fireball; break Shock Barrier then interrupt Pyroblast. Phase 5: spread in the air.",
    abilities = {
        H("Advisors"),
        A(36966, "important", "Thaladred gazes a player and chases them."),
        A(44863, "important", "Sanguinar fears the raid."),
        A(37018, "deadly", "Capernian's fire spreads between close players."),
        A(37036, "deadly", "Telonicus throws bombs."),
        H("Kael'thas"),
        A(36805, "interrupt", "Big fireball. Interrupt."),
        A(36735, "deadly", "Flamestrike on the ground. Move out."),
        A(36723, "dps", "Summons a Phoenix. Kill it and its egg."),
        A(36797, "important", "Mind controls players."),
        A(36815, "important", "Shield before Pyroblast. Burn it."),
        A(36819, "deadly interrupt", "Pyroblast. Interrupt once the barrier is gone."),
        A(36834, "healer", "Arcane damage to the raid."),
        H("Phase 5 (50%)"),
        A(35941, "important", "Gravity Lapse: everyone floats."),
        A(35865, "deadly", "Nether Vapor clouds. Avoid them."),
        A(35869, "healer", "Nether Beam jumps between players."),
    },
}

-- Hyjal Summit
T.MountHyjalWinterchill = {
    summary = "After eight waves of undead, Rage Winterchill attacks. Move out of Death and Decay at once; it takes a percent of health per tick. Icebolt stuns and damages a random player, and Frost Nova freezes players near him. Frost Armor slows melee attackers.",
    tank = "Keep him still and away from the raid so Frost Nova only roots melee.",
    healer = "Players stunned by Icebolt in Death and Decay need fast heals.",
    dps = "Leave Death and Decay as soon as it lands. Ranged spread out.",
    abilities = {
        A(31258, "deadly", "Ground effect that drains a percentage of health. Move out."),
        A(31249, "healer", "Stuns and damages a random player."),
        A(31250, "magic", "Freezes players near him."),
        A(31256, "magic", "Slows the attack and movement speed of melee attackers."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.MountHyjalAnetheron = {
    summary = "Anetheron's Vampiric Aura heals him and his allies when they hit in melee. Carrion Swarm is a cone in front that damages and lowers healing. Sleep puts several players to sleep. Inferno drops an Infernal on a random player that stuns them and then burns everyone near it with Immolation; an off-tank picks the infernals up away from the raid.",
    tank = "Face him away from the raid for Carrion Swarm. Off-tanks gather infernals away from everyone.",
    healer = "Sleep can catch healers; spread healing duty. Carrion Swarm lowers healing on its targets.",
    dps = "Stay behind him. Kill or avoid infernals.",
    abilities = {
        A(31306, "tank", "Cone in front that damages and lowers healing taken."),
        A(31298, "magic", "Puts several players to sleep."),
        A(31299, "important", "Drops an infernal that stuns its target and then burns players near it."),
        A(31317, "tank", "Melee hits heal him and his allies."),
    },
}
T.MountHyjalKazrogal = {
    summary = "Kaz'rogal puts Mark of Kaz'rogal on everyone with mana: it drains mana every few seconds, and a player who runs out explodes, damaging those near them. The interval shortens each time. Mana users run away from the raid when nearly empty. Malevolent Cleave hits the tank hard; War Stomp stuns those near him; Cripple slows.",
    tank = "Face him away and use cooldowns for Malevolent Cleave.",
    healer = "Watch your mana. Use mana potions and runes early. Run away from the raid before you hit zero.",
    dps = "Burn him before the marks come too often. Mana users with low mana move away from others.",
    abilities = {
        A(31447, "deadly", "Drains mana; at zero mana you explode and hurt nearby players."),
        A(31436, "tank", "Huge cleave on the tank."),
        A(31480, "important", "Stuns players near him."),
        A(31477, "magic", "Slows a player and lowers their strength."),
    },
}
T.MountHyjalAzgalor = {
    summary = "Azgalor's Doom marks a random player who dies after 20 seconds and spawns a Lesser Doomguard; they walk away from the raid before it ends so an off-tank can pick up the doomguard. Rain of Fire falls on the raid: move out. Howl of Azgalor silences everyone near him. Cleave hits the tank's side.",
    tank = "Hold him away from the raid. An off-tank (or warlock with Banish/Enslave) handles each Lesser Doomguard.",
    healer = "Stay out of Howl range. A player with Doom can't be saved, so heal everyone else.",
    dps = "With Doom, walk away from everyone. Move out of Rain of Fire.",
    abilities = {
        A(31347, "deadly", "Kills its target after 20 seconds and spawns a Lesser Doomguard."),
        A(31340, "deadly", "Fire raining on the ground. Move out."),
        A(31344, "important", "Silences players near him."),
        A(31345, "tank", "Cleave that hits players beside the tank."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.MountHyjalArchimonde = {
    summary = "Everyone should carry Tears of the Goddess: Air Burst knocks a player high into the air, and the Tears' slow fall saves them. Doomfire leaves a trail of fire that hits hard; keep away from it. Grip of the Legion is a curse; remove it. Fear hits the raid periodically. If nobody is in melee, he casts Finger of Death. At 10% the wisps of Nordrassil overwhelm and finish him. After 10 minutes Hand of Death wipes the raid.",
    tank = "Stay in melee at all times to prevent Finger of Death. Fear Ward helps.",
    healer = "Decurse Grip of the Legion. Doomfire leaves a damage-over-time effect; heal those caught.",
    dps = "Use Tears of the Goddess after Air Burst. Stay out of Doomfire. Shamans drop Tremor Totems.",
    abilities = {
        A(32014, "deadly", "Throws a player and those near them into the air. Use Tears of the Goddess."),
        A(31945, "deadly", "Fire trail across the ground. Stay away."),
        A(31972, "curse", "Shadow damage over time. Remove it."),
        A(31970, "important", "Fears the raid."),
        A(31984, "deadly", "Cast when no one is in melee range."),
        A(35354, "enrage", "Hand of Death: kills everyone after 10 minutes."),
    },
}

-- Black Temple
T.BTNajentus = {
    summary = "High Warlord Naj'entus throws Needle Spines at players, so spread out at least 10 yards. Impaling Spine pins a player to the ground; another player clicks the spine to free them and gets a spine item. Every so often he raises Tidal Shield: use the spine on him to break it. The shield breaks with Tidal Burst, which hits the whole raid, so heal up first.",
    tank = "Hold him in the middle. Use cooldowns before Tidal Burst.",
    healer = "Needle Spine damages random players and those near them. Top up before the shield pops.",
    dps = "Spread at least 10 yards. Free impaled players and save the spine for the shield.",
    abilities = {
        A(39992, "healer", "Spines hit random players and those near them."),
        A(39837, "important", "Pins a player. Click the spine to free them."),
        A(39872, "important", "Shield that stops all damage. Throw a spine to break it."),
        A(39878, "healer", "Raid-wide damage when the shield breaks."),
        A(26662, "enrage", "Berserk after 8 minutes."),
    },
}
T.BTSupremus = {
    summary = "Supremus switches phases every minute. Tank phase: he Hateful Strikes the player with the most health in melee range other than the tank, so off-tanks stand in melee to soak it. Molten Flame trails follow him. Chase phase: he fixates a random player and runs after them slowly; that player kites him while Volcanic Eruptions spawn under players. Avoid the eruptions and molten ground.",
    tank = "Tank phase: hold him. Two or three high-health off-tanks stand in melee for Hateful Strike.",
    healer = "Hateful Strike hits very hard; heal the soakers fast.",
    dps = "Chase phase: kite him if he fixates you. Stay out of volcanoes.",
    abilities = {
        A(41926, "tank", "Huge hit on the highest-health melee player who is not the tank."),
        A(40980, "deadly", "Molten flame trail. Avoid it."),
        A(40276, "deadly", "Volcanic geysers under players. Move out."),
        A(40126, "important", "Molten punch knocks players back."),
        A(26662, "enrage", "Berserk after 15 minutes."),
    },
}
T.BTAkama = {
    summary = "Talk to Akama to start. Akama channels on the Shade, which sits still while six Ashtongue Channelers keep it bound. Kill the channelers one by one. Meanwhile Ashtongue Sorcerers, Defenders, Elementalists, Rogues and Spiritbinders come from the side doors; tank and kill them. When all channelers are dead, the Shade attacks Akama: tank it and kill it before Akama dies.",
    tank = "Tank adds from the doors during the channeling phase. When the Shade is free, taunt it off Akama.",
    healer = "Constant add damage. Heal Akama too.",
    dps = "Kill channelers, then adds, then the Shade.",
    abilities = {
        A(40401, "important", "Channelers keep the Shade bound. Kill them."),
        A(40476, "dps", "Sorcerers come to rebind the Shade. Kill them."),
        A(40474, "tank", "Defenders hit hard."),
    },
}
T.BTGorefiend = {
    summary = "Teron Gorefiend's Shadow of Death on a player kills them after 55 seconds; they become a Vengeful Spirit, and four Shadowy Constructs appear. As a spirit, use the new abilities to kill the constructs before they reach the raid. Incinerate is fire damage on a random player; Crushing Shadows hits five players; Doom Blossoms float around and shoot shadow bolts.",
    tank = "Hold him away from the constructs. Off-tanks can help with constructs if spirits fail.",
    healer = "Dispel Incinerate if possible. Crushing Shadows hits five players.",
    dps = "As a spirit, use Spirit Lance and Spirit Chains on the constructs.",
    abilities = {
        A(40251, "important", "Kills its target after 55 seconds; they become a spirit."),
        A(40266, "important", "Spirit abilities to kill constructs."),
        A(40239, "magic", "Fire damage on a random player."),
        A(40243, "healer", "Shadow damage on five players."),
        A(40188, "dps", "Doom Blossoms shoot shadow bolts."),
        A(40175, "dps", "Spirit: roots constructs."),
        A(40157, "dps", "Spirit: damages and slows constructs."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.BTBloodboil = {
    summary = "Phase 1: Gurtogg Bloodboil boils the blood of the five players farthest from him; three ranged groups take turns standing far away. Acidic Wound stacks on the tank and Bewildering Strike confuses them, so tanks swap. Fel Acid Breath and Arcing Smash hit near the front. Phase 2 (Fel Rage): he fixates one random player, who grows larger; that player tanks him for a while. Acid Geysers spawn.",
    tank = "Two tanks swap on Bewildering Strike and Acidic Wound. Off-tanks stay near him.",
    healer = "Bloodboil hits the farthest five; rotate groups so stacks don't kill anyone.",
    dps = "Rotate Bloodboil groups. In Fel Rage, the target kites or tanks him.",
    abilities = {
        H("Phase 1"),
        A(42005, "important", "Hits the five farthest players. Rotate groups."),
        A(40484, "tank", "Stacking armor reduction and damage."),
        A(40491, "tank", "Confuses the tank. Swap tanks."),
        A(40508, "healer", "Acid breath in front."),
        A(40457, "tank", "Smash in front of him."),
        H("Phase 2"),
        A(40604, "important", "Fixates a random player, who grows larger."),
        A(40630, "deadly", "Acid geysers. Move out."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.BTEssencofSouls = {
    summary = "Reliquary of Souls has three essences, one after another, with Enslaved Souls between them. Essence of Suffering: Aura of Suffering stops all healing; it fixates the closest player. Burn it. Essence of Desire: Aura of Desire reflects damage you deal and drains max mana; interrupt Deaden and Spirit Shock. Essence of Anger: Aura of Anger keeps stacking shadow damage; Spite and Soul Scream. Burn it fast.",
    tank = "Suffering: several tanks stand close in turn for Fixate. Anger: hold threat steady; changing target causes Seethe.",
    healer = "Suffering: no healing works, so top everyone up before. Desire: heal damage reflected. Anger: damage grows over time.",
    dps = "Kill Enslaved Souls between phases. Desire: interrupt Deaden and dispel Rune Shield. Anger: just burn.",
    abilities = {
        H("Essence of Suffering"),
        A(41292, "deadly", "Healing taken is reduced by 100%."),
        A(41303, "healer", "Drains health."),
        A(41305, "enrage", "Frenzy that raises its damage; tranquilize or tank through it."),
        H("Essence of Desire"),
        A(41350, "important", "Damage you deal is also dealt to you."),
        A(41410, "interrupt", "Increases damage taken. Interrupt."),
        A(41426, "interrupt", "Stun on a player. Interrupt."),
        A(41431, "magic", "Absorb shield on the essence."),
        H("Essence of Anger"),
        A(41337, "healer", "Stacking shadow damage over time on everyone."),
        A(41376, "healer", "Damages three players after a delay."),
        A(41545, "important", "Drains mana."),
        A(41364, "enrage", "Enrages when its target changes."),
    },
}
T.BTShahraz = {
    summary = "Mother Shahraz uses Saber Lash, which splits damage between nearby players; three or more melee stand near the tank. Fatal Attraction teleports three players together: they run apart immediately. Prismatic Aura changes the damage school she reflects. Random beams (Sinful, Sinister, Vile, Wicked) hit players. Silencing Shriek. She enrages at 10%.",
    tank = "Hold her still; stack with two or three melee for Saber Lash.",
    healer = "Beams cause steady raid damage. Heal Fatal Attraction targets after they run apart.",
    dps = "Fatal Attraction: run out of each other's range right away.",
    abilities = {
        A(40810, "tank", "Damage split between players near the tank."),
        A(40869, "deadly", "Teleports three players together. Run apart."),
        A(40880, "important", "Prismatic aura that changes resistances."),
        A(40823, "important", "Silences nearby players."),
        A(40862, "healer", "Damage beam."),
        A(40863, "healer", "Damage beam."),
        A(40865, "healer", "Damage beam."),
        A(40866, "healer", "Damage beam."),
        A(45078, "enrage", "Enrages at 10%."),
    },
}
T.BTCouncil = {
    summary = "The Illidari Council: four members share one health pool (Empyreal Equivalency), so damage anywhere counts. Gathios (paladin) casts Consecration and blessings on the council; dispel them. High Nethermancer Zerevor (mage) is tanked by a warlock or mage at range; move out of Flamestrike and Blizzard. Lady Malande (priest) casts Circle of Healing; interrupt it. Veras Darkshadow (rogue) Vanishes and puts Deadly Poison on a player.",
    tank = "One tank each: warrior on Gathios, warlock/mage on Zerevor, a tank on Malande, and a tank for Veras.",
    healer = "Deadly Poison and Envenom spike random players. Move out of Consecration.",
    dps = "Damage any member. Interrupt Malande. Purge blessings from the council.",
    abilities = {
        H("Gathios the Shatterer"),
        A(41541, "deadly", "Consecration on the ground."),
        A(41468, "important", "Stuns a player."),
        A(41450, "magic", "Protects a council member. Purge."),
        H("High Nethermancer Zerevor"),
        A(41481, "deadly", "Flamestrike on the ground."),
        A(41482, "deadly", "Blizzard on the ground."),
        A(41524, "important", "Arcane explosion around him."),
        H("Lady Malande"),
        A(41455, "interrupt", "Heals the council."),
        A(41475, "magic", "Damage shield. Stop hitting her."),
        H("Veras Darkshadow"),
        A(41476, "important", "Vanishes and attacks a random player."),
        A(41485, "poison", "Deadly poison on a player."),
        A(41924, "enrage", "Berserk after 15 minutes."),
    },
}
T.BTIllidanStormrage = {
    summary = "Phase 1 (to 65%): Shear lowers the tank's max health; swap tanks. Move out of Flame Crash. Parasitic Shadowfiends spawn from infected players. Phase 2: he flies and two Flames of Azzinoth appear with his glaives. Tank each flame away from its glaive (or they enrage); avoid Eye Blast and Dark Barrage. Phase 3: he lands; Agonizing Flames and Demon Form: warlock tanks him, Shadow Demons fixate players. Phase 4 (30%): Maiev joins; lure Illidan into her Cage Traps.",
    tank = "Phase 1: swap on Shear. Phase 2: fire resistance tanks hold the flames. Phase 3/4: warlock tanks Demon Form.",
    healer = "Shear makes tank heals critical. Dispel Parasitic Shadowfiends. Dark Barrage hits hard.",
    dps = "Kill Shadow Demons and shadowfiends. Avoid fire and Eye Blast. Phase 4: lure him into traps.",
    abilities = {
        H("Phase 1"),
        A(41032, "tank", "Lowers the tank's max health. Swap tanks."),
        A(40832, "deadly", "Flame crash on the ground. Move out."),
        A(41917, "magic", "Spawns shadowfiends from a player."),
        A(40904, "important", "Draws souls in front of him."),
        H("Phase 2"),
        A(39635, "important", "Glaives summon Flames of Azzinoth."),
        A(40585, "healer", "Dark Barrage on a player."),
        A(39908, "deadly", "Eye Blast beam. Move out."),
        H("Phase 3 and 4"),
        A(40932, "important", "Agonizing Flames on a player."),
        A(40506, "important", "Demon form: Shadow Blast and Flame Burst."),
        A(41117, "dps", "Shadow Demons fixate players. Kill them."),
        A(40693, "important", "Maiev's traps cage him."),
        A(40683, "enrage", "Frenzy in the last phase; he hits harder."),
    },
}

-- Zul'Aman
T.ZANalorakk = {
    summary = "Nalorakk switches between troll form and bear form about every 45 seconds; tanks swap with each form because each form stacks a debuff on its tank. Troll form: Brutal Swipe is split among players in front of him, so several melee stand with the tank; Surge charges the farthest player, so one player stays far away to soak it. Bear form: Mangle and Lacerating Slash bleed the tank; Deafening Roar silences.",
    tank = "Swap tanks on each form change. Use cooldowns in bear form.",
    healer = "Bear form tank damage is heavy. Stay in range but not farthest unless assigned to soak Surge.",
    dps = "Melee stand in front with the tank in troll form to split Brutal Swipe. One assigned player soaks Surge.",
    abilities = {
        H("Troll form"),
        A(42384, "tank", "Split among players in front of him."),
        A(42389, "tank", "Mangle on the tank."),
        A(42402, "important", "Charges the farthest player."),
        H("Bear form"),
        A(42395, "tank", "Bleed that stacks on the tank."),
        A(42397, "tank", "Rend Flesh bleed."),
        A(42398, "important", "Silences everyone nearby."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.ZAAkilZon = {
    summary = "Akil'zon's big move is Electrical Storm: he lifts a random player into the air and a storm hits everyone except those standing directly beneath that player, in the eye of the storm. Stack under the lifted player. Static Disruption hits the tank and those near, raising nature damage taken; Call Lightning and Gust of Wind on random players. Soaring Eagles appear; kill them.",
    tank = "Hold him in the middle so the raid can reach the storm target quickly.",
    healer = "Heal the lifted player. Nature resistance helps; stack quickly under the storm.",
    dps = "Kill the eagles. Run under the lifted player when Electrical Storm starts.",
    abilities = {
        A(43648, "deadly", "Lifts a player and a storm hits everyone not under them. Stack under the target."),
        A(43622, "tank", "Damage around the tank and more nature damage taken."),
        A(43661, "tank", "Lightning on the tank."),
        A(43621, "important", "Throws a player into the air."),
        A(44732, "dps", "Soaring Eagles swoop at players."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.ZAJanAlai = {
    summary = "Jan'alai breathes fire in a line and teleports the raid to him to throw Fire Bombs inside a wall of fire; find the safe gaps and wait until they explode. Amani'shi Hatchers come from both sides to hatch dragonhawk eggs; usually kill hatchers on one side and let the other hatch in small groups so the hatchlings can be AoE'd. At 35% he hatches all remaining eggs himself, so clear one side first. Flame Buffet if nobody is in melee.",
    tank = "Keep him in the center facing a wall. Off-tank hatchlings for AoE.",
    healer = "Fire Bombs hurt anyone who doesn't find a gap. Flame Breath hits in a line.",
    dps = "Kill hatchers on one side; AoE hatchlings. Avoid Fire Bombs and breath.",
    abilities = {
        A(43140, "deadly", "Fire breath in a line."),
        A(42621, "deadly", "Teleports everyone and throws fire bombs inside a fire wall. Find a gap."),
        A(43113, "important", "Wall of fire around the area."),
        A(42471, "dps", "Hatchers hatch the eggs. Control how many hatch."),
        A(43144, "important", "At 35% he hatches all remaining eggs."),
        A(43299, "important", "Cast when nobody is in melee."),
        A(44779, "enrage", "Enrages near the end."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.ZAHalazzi = {
    summary = "Halazzi uses Saber Lash, split between players near the tank; a second tank stands with the main tank. At 75%, 50% and 25% he splits into a troll and a Spirit Lynx, each needing a tank. The troll drops a Corrupted Lightning Totem (kill it) and casts Flame Shock and Earth Shock. When one of them falls to 20% they merge again. Below 25% he stays merged and keeps using totems and shocks.",
    tank = "Two tanks side by side for Saber Lash. In split phases, one tanks the troll and one the lynx.",
    healer = "Flame Shock and Earth Shock on random players. The lynx hits hard with Shred Armor.",
    dps = "Kill the totem first. Focus the troll during splits.",
    abilities = {
        A(43267, "tank", "Damage split among players near him."),
        A(43139, "enrage", "Frenzy that raises his attack speed."),
        A(43143, "important", "Splits into a troll and a Spirit Lynx."),
        A(43302, "dps", "Corrupted lightning totem. Kill it."),
        A(43303, "magic", "Flame shock on a player."),
        A(43305, "interrupt", "Earth shock interrupts players."),
        A(43243, "tank", "Lynx stacks armor reduction."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.ZAMalacrass = {
    summary = "Hex Lord Malacrass fights with four of eight possible adds. Crowd-control or tank them, kill them, then him. He channels Spirit Bolts on the raid, and Drain Power stacks increase his damage. Siphon Soul takes a random player's class abilities, so he casts that class's spells, e.g. Rain of Fire, Blind, Whirlwind, Consecration, Mind Control. React to what he picks.",
    tank = "Main tank on Malacrass; off-tanks on the adds.",
    healer = "Spirit Bolts cause heavy raid damage. Dispel Unstable Affliction carefully.",
    dps = "Kill adds first. Move out of ground effects he copies.",
    abilities = {
        A(43383, "healer", "Bolts at the whole raid."),
        A(44131, "important", "Drains power to boost his damage."),
        A(43501, "important", "Copies a player's class abilities."),
        A(43440, "deadly", "If he copied a warlock: Rain of Fire."),
        A(43433, "magic", "If he copied a rogue: Blind."),
        A(43442, "deadly", "If he copied a warrior: Whirlwind."),
        A(43429, "deadly", "If he copied a paladin: Consecration."),
    },
}
T.ZAZuljin = {
    summary = "Zul'jin has five phases. Troll (100-80%): Whirlwind and Grievous Throw, a bleed that lasts until the target is healed to full. Bear (80%): Creeping Paralysis on the raid; dispel. Eagle (60%): Energy Storm damages anyone who casts a spell; four cyclones circle. Lynx (40%): Claw Rage and Lynx Rush on random players. Dragonhawk (20%): Flame Whirl, Flame Breath and fire pillars.",
    tank = "Hold him in the center; Overpower hits hard in bear phase.",
    healer = "Heal Grievous Throw targets to full. Dispel Creeping Paralysis.",
    dps = "Eagle phase: avoid the cyclones. Dragonhawk: avoid fire pillars.",
    abilities = {
        H("Troll (100%)"),
        A(17207, "deadly", "Whirlwind that hits everyone near him."),
        A(43093, "healer", "Bleed that lasts until healed to full."),
        H("Bear (80%)"),
        A(43095, "magic", "Paralysis on the raid."),
        A(43456, "tank", "Overpower: a heavy hit on the tank."),
        H("Eagle (60%)"),
        A(43983, "important", "Casting spells causes lightning damage."),
        A(43112, "deadly", "Cyclones circle the area."),
        H("Lynx (40%)"),
        A(43150, "healer", "Claw Rage on a random player."),
        A(43153, "healer", "Lynx Rush hits several players."),
        H("Dragonhawk (20%)"),
        A(43213, "healer", "Flame whirl around him."),
        A(43215, "deadly", "Flame breath in front."),
        A(43216, "deadly", "Fire pillars. Move out."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}

-- Sunwell Plateau
T.SPKalecgos = {
    summary = "Two fights at once. Kalecgos (the dragon) is tanked in the normal realm: Arcane Buffet, Frost Breath, Tail Lash and Wild Magic. Spectral Blast sends a few players to the Spectral Realm to fight Sathrovarr the Corruptor, and they cannot return for 60 seconds. Sathrovarr casts Corrupting Strike and Curse of Boundless Agony. Keep the damage on both even: when either drops to 10%, both go into Crazed Rage, so push them down together. Kalecgos stops at 1% and waits; the fight ends when Sathrovarr dies.",
    tank = "One tank on Kalecgos facing away, one in the Spectral Realm on Sathrovarr. Swap tanks as Spectral Exhaustion allows.",
    healer = "Arcane Buffet stacks over time. Curse of Boundless Agony spreads; remove it carefully.",
    dps = "Balance damage on both bosses. Take turns in the Spectral Realm.",
    abilities = {
        H("Kalecgos"),
        A(45018, "healer", "Stacking arcane damage to everyone."),
        A(44799, "tank", "Frost breath in front."),
        A(45122, "important", "Tail lash hits players behind."),
        A(44869, "important", "Sends players to the Spectral Realm."),
        A(44867, "important", "Players can't return to the Spectral Realm for 60 seconds."),
        H("Sathrovarr"),
        A(45029, "tank", "Corrupting Strike on the tank."),
        A(45032, "curse", "Curse that spreads. Remove carefully."),
        A(45031, "healer", "Shadow bolt."),
        A(44807, "enrage", "Both bosses enrage when either reaches 10%."),
    },
}
T.SPBrutallus = {
    summary = "A pure gear check. Brutallus uses Meteor Slash on players in front of him, split among them and stacking a debuff, so two or three groups rotate in front. Burn sets a random player on fire, spreading to those near; they run away from the raid. Stomp knocks the tank down and adds a debuff; tanks swap. Berserk at 6 minutes.",
    tank = "Two tanks swap after every Stomp; both stay in front to soak Meteor Slash with a group.",
    healer = "Meteor Slash stacks; heal the soakers. Burn victims need steady healing.",
    dps = "With Burn, run away from others. Rotate Meteor Slash soak groups. Burn him fast.",
    abilities = {
        A(45150, "deadly", "Split among players in front; stacking debuff."),
        A(45141, "important", "Sets a player on fire; it spreads to those nearby."),
        A(45185, "tank", "Stomp on the tank."),
        A(26662, "enrage", "Berserk after 6 minutes."),
    },
}
T.SPFelmyst = {
    summary = "Ground phase: Felmyst cleaves, puts Corrosion on the tank and Gas Nova on the raid (dispel). Encapsulate lifts a player; others step away. Air phase: Demonic Vapor follows players and leaves skeletons (Unyielding Dead) behind; kill them. Then she breathes Fog of Corruption in lanes across the room: anyone in it is mind-controlled. Move out of the lane she flies along. Berserk at 10 minutes.",
    tank = "Ground phase: hold her; use cooldowns for Corrosion. Air phase: pick up the skeletons.",
    healer = "Noxious Fumes aura hurts everyone. Dispel Gas Nova.",
    dps = "Kite Demonic Vapor and kill skeletons. Avoid Fog of Corruption lanes.",
    abilities = {
        H("Ground phase"),
        A(47002, "healer", "Damaging aura around her."),
        A(45866, "tank", "Corrosion on the tank."),
        A(45855, "magic", "Gas nova on the raid. Dispel."),
        A(45661, "important", "Lifts a player; others step away."),
        H("Air phase"),
        A(45402, "deadly", "Demonic vapor follows a player."),
        A(45400, "dps", "Skeletons rise from the vapor trail."),
        A(45582, "deadly", "Fog of corruption mind-controls anyone caught."),
        A(45078, "enrage", "Berserk after 10 minutes."),
    },
}
T.SPEredarTwins = {
    summary = "Lady Sacrolash (shadow, melee) and Grand Warlock Alythess (fire, ranged) fight together. Sacrolash's Shadow Nova and Shadow Blades leave Dark Touched; Alythess's Conflagration and Flame Sear leave Flame Touched. A player with both gets Dark Flame and takes huge damage, so keep them apart. Purge Pyrogenics from Alythess. When one dies, the other gains her abilities.",
    tank = "Main tank on Sacrolash; a warlock tanks Alythess at range.",
    healer = "Dark Flame does big damage. Dispel Flame Sear.",
    dps = "Kill Sacrolash first. Avoid mixing debuffs.",
    abilities = {
        H("Lady Sacrolash"),
        A(45248, "healer", "Shadow blades hit players near her."),
        A(45256, "tank", "Confounding blow on the tank."),
        A(45329, "important", "Shadow nova; gives Dark Touched."),
        A(45347, "important", "Dark Touched debuff."),
        H("Grand Warlock Alythess"),
        A(45230, "magic", "Pyrogenics buff. Purge it."),
        A(45342, "deadly", "Conflagration; gives Flame Touched."),
        A(46771, "magic", "Flame sear on several players."),
        A(45348, "important", "Flame Touched debuff."),
        A(45345, "deadly", "Dark Flame when a player has both debuffs."),
        A(46587, "enrage", "Enrage after 6 minutes."),
    },
}
T.SPMuru = {
    summary = "Phase 1: M'uru stands still while portals open on both sides, sending Shadowsword Berserkers and Fury Mages, and Void Sentinels that split into Void Spawns. Kill adds as they come. Darkness creates void zones that spawn Dark Fiends. Negative Energy hits the raid. Phase 2: Entropius appears: Black Holes pull players in, Darkness, and Negative Energy. Burn him.",
    tank = "Tank adds as they come from the portals.",
    healer = "Negative Energy is constant. Move out of Darkness.",
    dps = "Kill adds at once. Phase 2: burn Entropius.",
    abilities = {
        H("M'uru"),
        A(46009, "healer", "Negative energy on the raid."),
        A(45998, "deadly", "Darkness spawns dark fiends."),
        A(46041, "dps", "Blood elves come from the portals."),
        A(46000, "dps", "Dark fiends chase players."),
        H("Entropius"),
        A(46282, "deadly", "Black hole pulls players in."),
        A(46269, "deadly", "Darkness on the ground."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.SPKiljaeden = {
    summary = "Kil'jaeden is an encounter in phases. First kill the Hand of the Deceivers. Phase 2: Soul Flay on the tank, Legion Lightning on random players, Fire Bloom (spread out) and Shield Orbs. Phase 3 (85%): Sinister Reflections copy players; Flame Dart; Darkness of a Thousand Souls: players use the blue dragon orbs to become dragons and cast Shield of the Blue to protect the raid. Phase 4 (55%) and 5 (25%) add Shadow Spikes and Armageddon meteors.",
    tank = "Hold Kil'jaeden and handle the Sinister Reflections.",
    healer = "Darkness of a Thousand Souls wipes the raid without a dragon shield.",
    dps = "Kill reflections fast. Use dragons for Darkness.",
    abilities = {
        A(45442, "tank", "Soul flay on the tank."),
        A(45664, "healer", "Lightning on random players."),
        A(45641, "deadly", "Fire bloom on players. Spread out."),
        A(45892, "dps", "Copies of players appear. Kill them."),
        A(45737, "healer", "Flame dart on the raid."),
        A(46605, "deadly", "Huge raid damage. Use a blue dragon shield."),
        A(46680, "deadly", "Shadow spikes. Avoid them."),
        A(45921, "deadly", "Meteors rain down. Move out."),
        A(45839, "important", "Become a blue dragon from the orbs."),
    },
}
