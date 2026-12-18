local _, journal = ...

-- Boss tactics: short, original strategy notes plus each boss's abilities, keyed by encounter ID.
-- Spell IDs come from the AzerothCore boss scripts (GPL-2.0). Names, icons and the full
-- spell tooltip text are read from the game client at runtime with GetSpellInfo and
-- spell hyperlinks; the "name" and "icon" fields here are only fallbacks.
-- Tag keys are defined in CodexOfAzeroth/UI/TacticsView.lua (journal.tacticTags).

-- Entries in "abilities" are either { header = "..." } or an ability:
--   spell  = spell ID (optional, for name, icon and the in-game tooltip)
--   name   = fallback name, icon = fallback icon under Interface\Icons
--   tags   = list of keys from journal.tacticTags
--   text   = what it does and how to handle it, in our own words
journal.tactics = {
    -- Utgarde Keep
    UtgardeKeepKeleseth = {
        summary = "Tank the prince where he stands. Skeletons join a few seconds into the fight and get back up 20 sec after dying for as long as he lives, so do not waste time on them. When a player is frozen in a Frost Tomb, everyone switches to the tomb and breaks it.",
        tank = "Gather the skeletons together with the prince so they don't spread over the room.",
        healer = "Shadow Bolt is steady damage on the tank. The player in a Frost Tomb takes frost damage until it breaks.",
        dps = "Break Frost Tomb right away, then go back to the prince. Only hit the skeletons with area damage that is already landing on him.",
        abilities = {
            { header = "Prince Keleseth" },
            { spell = 43667, name = "Shadow Bolt", icon = "Spell_Shadow_ShadowBolt", tags = { "healer", "interrupt" },
              text = "Repeated shadow damage on his current target. Interrupt it to make the tank easier to heal." },
            { spell = 42672, name = "Frost Tomb", icon = "Spell_Frost_Glacier", tags = { "dps", "important" },
              text = "Encases a random player in ice. They cannot act and take frost damage until the tomb is destroyed." },
            { header = "Vrykul Skeleton" },
            { name = "Endless Ranks", icon = "Spell_Shadow_RaiseDead", tags = { "important" },
              text = "Skeletons rise again 20 sec after they die while the prince is alive. They all fall when he dies." },
            { spell = 42702, name = "Decrepify", icon = "Spell_Shadow_CurseOfMannoroth", tags = { "disease" },
              text = "Stacking debuff that weakens and slows its target. Cure it if you can." },
            { spell = 59386, name = "Bone Armor", icon = "Spell_Shadow_AntiShadow", tags = { "heroic", "interrupt" },
              text = "A skeleton shields the prince with a damage absorb. Interrupt the cast or burn through the shield." },
        },
    },
    UtgardeKeepSkarvald = {
        summary = "Two bosses fight together. When one falls he comes back as a ghost that cannot be killed and keeps attacking until his partner is dead, so finish the second boss quickly. Interrupt Dalronn's casts and taunt Skarvald back after every Charge.",
        tank = "Skarvald drops you when he charges someone else. Taunt him back at once and keep both bosses facing away from the group.",
        healer = "Charge stuns random players anywhere in the room. Remove Debilitate when it lands on a caster or the tank.",
        dps = "Interrupt Shadow Bolt and Debilitate. On Heroic, kill the skeletons Dalronn raises before they reach the healer.",
        abilities = {
            { header = "Skarvald the Constructor" },
            { spell = 43651, name = "Charge", icon = "Ability_Warrior_Charge", tags = { "tank", "important" },
              text = "Rushes a random player, stuns them and turns his attention to them. On Heroic he can pick anyone in the room." },
            { spell = 48583, name = "Stone Strike", icon = "Ability_Warrior_Sunder", tags = { "tank" },
              text = "Heavy melee hit that knocks the tank back." },
            { spell = 48193, name = "Enrage", icon = "Ability_Druid_ChallangingRoar", tags = { "heroic", "enrage" },
              text = "Below 60% health he enrages for more attack speed and damage. Soothe Animal or Tranquilizing Shot removes it." },
            { header = "Dalronn the Controller" },
            { spell = 43649, name = "Shadow Bolt", icon = "Spell_Shadow_ShadowBolt", tags = { "interrupt" },
              text = "Shadow damage on a random player, cast often. Interrupt as many as you can." },
            { spell = 43650, name = "Debilitate", icon = "Spell_Shadow_GatherShadows", tags = { "interrupt", "curse" },
              text = "Slows attack, cast and movement speed and deals shadow damage over time. Interrupt it or remove the curse." },
            { spell = 52611, name = "Summon Skeletons", icon = "Spell_Shadow_RaiseDead", tags = { "heroic", "tank", "dps" },
              text = "Raises skeletons every 20 to 30 sec. Pick them up and kill them." },
            { header = "Both" },
            { name = "Restless Ghost", icon = "Spell_Shadow_Haunting", tags = { "important" },
              text = "The first boss to die returns as a ghost with his abilities. The ghost goes away when the other boss dies." },
        },
    },
    UtgardeKeepIngvar = {
        summary = "Two phases. When Ingvar falls the first time a Val'kyr raises him as an undead with shadow versions of his attacks. Never stand in front of him: both Smashes hit a frontal cone. Roars silence casters, so finish or hold casts when he roars.",
        tank = "Face him away from the group. He roots himself before each Smash, so step to his side to avoid it.",
        healer = "Top everyone up before roars. In phase two, healing a target with Woe Strike hurts you, so remove the curse first.",
        dps = "Stay behind him. In phase two move away from the spinning Shadow Axe.",
        abilities = {
            { header = "Phase 1: Ingvar the Plunderer" },
            { spell = 42724, name = "Cleave", icon = "Ability_Warrior_Cleave", tags = { "tank" },
              text = "Hits the tank and one more player beside them." },
            { spell = 42669, name = "Smash", icon = "Ability_Smash", tags = { "deadly" },
              text = "He roots himself and smashes the ground in front of him. Leave the frontal cone." },
            { spell = 42708, name = "Staggering Roar", icon = "Ability_GolemThunderClap", tags = { "healer", "important" },
              text = "Damages everyone nearby and silences spellcasting for a few seconds." },
            { spell = 42705, name = "Enrage", icon = "Spell_Shadow_UnholyFrenzy", tags = { "enrage" },
              text = "Gains attack speed in stacks over time, so a long first phase gets harder for the tank." },
            { header = "Phase 2: Undead Ingvar" },
            { spell = 42723, name = "Dark Smash", icon = "Spell_Shadow_ShadowWordPain", tags = { "deadly", "tank" },
              text = "Shadow version of Smash that also knocks down. Leave the frontal cone." },
            { spell = 42729, name = "Dreadful Roar", icon = "Spell_Shadow_DeathScream", tags = { "healer", "important" },
              text = "Shadow damage to everyone nearby, a longer silence, and a stacking debuff that raises shadow damage taken." },
            { spell = 42730, name = "Woe Strike", icon = "Spell_Shadow_CurseOfTounges", tags = { "healer", "curse" },
              text = "Curses the tank so that healing them damages the healer. Remove the curse, then heal." },
            { spell = 42749, name = "Shadow Axe", icon = "INV_Axe_68", tags = { "deadly" },
              text = "Throws his axe at a player, where it spins for 10 sec and damages anyone close. Move away from it." },
        },
    },
}

-- Short constructors for the data below.
-- A(spell, "tag tag", text, fallbackName, fallbackIcon); spell may be nil for passive mechanics.
local function A(spell, tags, text, name, icon)
    local list = {}
    for key in (tags or ""):gmatch("%S+") do list[#list + 1] = key end
    return { spell = spell, tags = list, text = text, name = name, icon = icon }
end
local function H(title) return { header = title } end
local T = journal.tactics

-- The Nexus
T.TheNexusTelestra = {
    summary = "A caster who splits into three copies of herself (fire, frost and arcane) at half health, and once more near the end on Heroic. Kill the copies quickly; she returns when all three are dead. Interrupt Ice Nova when you can.",
    tank = "Pick up the copies when she splits and keep them together.",
    healer = "Gravity Well pulls everyone in for damage, and Firebomb splashes around its target.",
    dps = "Interrupt Ice Nova. During the split, burn the copies down one by one.",
    abilities = {
        A(47772, "interrupt healer", "Frost damage to everyone around her and a slow."),
        A(47773, "healer", "Fire damage on a target and those near them."),
        A(47756, "important", "Pulls players toward her and damages them."),
        A(nil, "important", "At half health (and again on Heroic) she vanishes and three magi appear: fire, frost and arcane. Kill all three to bring her back.", "Split Personality", "Spell_Arcane_Blink"),
    },
}
T.TheNexusAnomalus = {
    summary = "Anomalus opens rifts that spit out mana wraiths. At half health he shields himself and charges a rift: kill that rift to break the shield. Area damage handles the wraiths.",
    tank = "Hold Anomalus in place and grab wraiths that reach the healer.",
    healer = "Spark hits random players for arcane damage. Wraith packs add pressure while the shield is up.",
    dps = "Kill the charged rift as soon as he shields himself. Use area damage on the wraiths.",
    abilities = {
        A(47751, "healer", "Arcane damage on a random player."),
        A(47743, "dps", "Opens a rift that keeps summoning Crazed Mana Wraiths until it closes."),
        A(47748, "important", "At half health he becomes immune while one rift is charged. Destroy that rift to end it."),
        A(57063, "heroic", "Pulls a player to him."),
    },
}
T.TheNexusOrmorok = {
    summary = "Ormorok sends lines of crystal spikes through the ground. Step out of their path. Casters stop casting into Spell Reflection. On Heroic, kill the tanglers he summons before they root everyone.",
    tank = "Trample hits everyone in melee, so keep the group out of it if you can.",
    healer = "Frenzy at low health makes the last part of the fight hit much harder.",
    dps = "Stop casting while Spell Reflection is up. On Heroic, switch to the Crystalline Tanglers.",
    abilities = {
        A(47958, "deadly", "Crystal spikes erupt from the ground in a line. Move out of their path."),
        A(47981, "important", "Reflects spells back at the caster for a few seconds."),
        A(48016, "tank", "Damages everyone close to him."),
        A(48017, "enrage", "Below 25% health he hits harder and faster."),
        A(61564, "heroic dps", "Summons Crystalline Tanglers that root nearby players. Kill them quickly."),
    },
}
T.TheNexusKolurgStoutbeardHEROIC = {
    summary = "A warrior commander from the opposing faction. Spread a little so Whirlwind only reaches melee, and be ready for his fear.",
    tank = "He charges random players; taunt him back.",
    healer = "Frightening Shout scatters the group for a few seconds. Fear protection helps.",
    dps = "Move out of Whirlwind if you are in melee.",
    abilities = {
        A(60067, "important", "Charges a random player."),
        A(19134, "healer", "Fears nearby players."),
        A(38618, "deadly", "Spins and hits everyone in melee range. Step out."),
        A(31403, nil, "Raises his attack power."),
    },
}
T.TheNexusKeristrasza = {
    summary = "Intense Cold stacks on everyone; keep moving or jumping to clear the stacks. Stay away from her front (breath) and her tail. On Heroic, Crystallize roots the whole group, so anyone with high stacks takes heavy damage.",
    tank = "Keep her turned away from the group. Move on the spot to keep Intense Cold low.",
    healer = "Damage grows with Intense Cold stacks. Watch the tank once she enrages at 25%.",
    dps = "Stand at her side, not in front or behind. Keep moving between casts.",
    abilities = {
        A(48094, "important", "Stacking frost damage that grows while you stand still. Moving or jumping clears it."),
        A(48096, "deadly", "Frost breath in front of her."),
        A(50155, nil, "Knocks back anyone behind her."),
        A(50997, nil, "Roots a random player in place."),
        A(48179, "heroic deadly", "Roots everyone in crystal, so Intense Cold stacks build."),
        A(8599, "enrage", "At low health she enrages."),
    },
}

-- Azjol-Nerub
T.AzjolNerubKrikthir = {
    summary = "First you face three watchers with their nerubian guards. Then Krik'thir himself, who summons swarms of small spiders. Use area damage on the swarms and interrupt Mind Flay.",
    tank = "Collect the swarm adds on top of the boss.",
    healer = "Curse of Fatigue slows players; remove it if you can. He frenzies near the end.",
    dps = "Interrupt Mind Flay and use area damage on the swarms.",
    abilities = {
        A(52586, "interrupt", "Channels shadow damage on a target and slows them."),
        A(52592, "curse", "Slows attack and movement speed."),
        A(52440, "dps", "Calls a swarm of skittering spiders."),
        A(28747, "enrage", "Frenzies at 10% health."),
    },
}
T.AzjolNerubHadronox = {
    summary = "Hadronox climbs the tunnel and fights the nerubians on the way. Fight him on the ledge when he reaches you. Stay out of Acid Cloud and cure poisons.",
    tank = "Pierce Armor lowers your armor heavily. Keep him facing away.",
    healer = "Leech Poison drains health from a player. Web Grab pulls a player and makes them take more damage.",
    dps = "Move out of acid clouds. Kill adds only if they reach the group.",
    abilities = {
        A(53400, "deadly", "Leaves an acid cloud on the ground. Move out."),
        A(53030, "poison healer", "Drains health from a player to heal Hadronox."),
        A(53406, "important", "Pulls a player to him."),
        A(53418, "tank", "Greatly reduces the tank's armor for a while."),
    },
}
T.AzjolNerubAnubarak = {
    summary = "Anub'arak submerges three times and sends adds while spikes burst from the ground. Kill the adds and keep moving away from the impale markers. Never stand in front of him during Pound.",
    tank = "Face him away. Pick up the guardians when he submerges.",
    healer = "Leeching Swarm drains everyone and heals him over time, so expect steady group damage.",
    dps = "Kill venomancers and assassins first while he is under the ground.",
    abilities = {
        A(53472, "deadly tank", "Pounds the ground in front of him after a short delay. Step out."),
        A(53467, "healer", "Drains health from everyone and heals him."),
        A(53520, nil, "Summons beetles."),
        A(53456, "deadly", "While submerged, spikes rise under a player. Move off the marked spot."),
        A(53421, "important", "At 75%, 50% and 25% health he burrows and sends adds."),
    },
}

-- Ahn'kahet: The Old Kingdom
T.AhnkahetNadox = {
    summary = "Nadox calls swarmers and a bigger guardian from the eggs. Kill the guardian at once, since it protects him. Area damage clears the swarmers.",
    tank = "Grab the guardian as it spawns. Do not pull Nadox off his platform; he enrages.",
    healer = "Brood Plague ticks on random players.",
    dps = "Guardian first, then the boss. Area damage on swarmers.",
    abilities = {
        A(56130, "healer", "Nature damage over time on a random player."),
        A(56120, "dps important", "A swarm guard joins the fight and shields Nadox. Kill it."),
        A(56119, "dps", "Swarmers hatch from the eggs."),
        A(59465, "heroic enrage", "Enrages a nearby swarmer."),
    },
}
T.AhnkahetTaldaram = {
    summary = "Break the two spheres in the room to lower his shield and start the fight. Flame spheres float out from him; move away from them. When he vanishes he grabs a player and drains them until he takes enough damage.",
    tank = "He leaves you during Embrace, so pick him back up after.",
    healer = "Heal the embraced player through the drain.",
    dps = "When he embraces someone, burst him to break it.",
    abilities = {
        A(55968, "tank", "Melee strike that heals him."),
        A(55931, "deadly", "Spawns flame spheres that drift outward and burn nearby players. One on Normal, three on Heroic."),
        A(55959, "important dps", "Vanishes, then holds a player and drains them. Enough damage on him breaks it."),
    },
}
T.AhnkahetAmanitarHEROIC = {
    summary = "Mushrooms grow around the room. Mini shrinks everyone and makes you take more damage: eat a healthy mushroom to remove it. Avoid the poisonous ones; they burst when killed.",
    tank = "Bash interrupts spellcasting.",
    healer = "Venom Bolt Volley poisons the group. Entangling Roots holds random players.",
    dps = "Kill a healthy mushroom near you when Mini lands, and stay away from the poisonous ones.",
    abilities = {
        A(57094, "tank", "Stuns and interrupts the target."),
        A(57095, "magic", "Roots a random player."),
        A(57088, "poison healer", "Poison bolts at everyone."),
        A(57055, "important", "Shrinks everyone, lowering damage and raising damage taken. Eat a healthy mushroom to clear it."),
    },
}
T.AhnkahetJedoga = {
    summary = "Jedoga fights on the ground, then rises and calls a volunteer from her cultists. Kill that volunteer before it reaches her circle, or she gains a large buff.",
    tank = "Cyclone Strike knocks people back. Keep her away from edges.",
    healer = "Thundershock and Lightning Bolt hit random players.",
    dps = "Switch to the volunteer as soon as it starts walking.",
    abilities = {
        A(56855, "tank", "Spins and knocks back nearby players."),
        A(56891, nil, "Nature damage on a random player."),
        A(56926, "healer", "Damages and stuns nearby players."),
        A(56219, "deadly", "If the volunteer is sacrificed she gains much more damage and speed."),
    },
}
T.AhnkahetVolazj = {
    summary = "At about 66% and 33% health Insanity puts each player in their own phase, fighting shadow copies of their party members. Kill your copies to return. Otherwise interrupt Mind Flay and spread out for Shiver.",
    tank = "During Insanity, copies of the others attack you. Pull them together.",
    healer = "Shiver hurts the target and those near them; spread out.",
    dps = "Interrupt Mind Flay. In Insanity, kill the copies fast.",
    abilities = {
        A(57941, "interrupt", "Channels shadow damage and slows the target."),
        A(57942, "healer", "Shadow bolts at everyone."),
        A(57949, "healer", "Damage over time on a player that hurts others nearby."),
        A(57496, "important", "Splits the group into phases, each player against copies of their party."),
    },
}

-- Drak'Tharon Keep
T.DrakTharonKeepTrollgore = {
    summary = "Trollgore grows stronger with every Consume, so kill him fast. Invaders jump down from the side; their corpses explode, so stay out of them.",
    tank = "Crush and his growing damage are the danger; use cooldowns late in the fight.",
    healer = "Consume hits everyone in sight. Infected Wound makes its target take more damage.",
    dps = "All damage on the boss. Step out of exploding corpses.",
    abilities = {
        A(49639, "tank", "Heavy melee strike."),
        A(49637, "healer", "A random target takes extra damage for a while."),
        A(49380, "important", "Shadow damage to everyone in line of sight. He gains damage for each player hit."),
        A(49555, "deadly", "Makes an invader corpse explode. Move away from corpses."),
    },
}
T.DrakTharonKeepNovos = {
    summary = "Novos sits shielded while undead adds run in. Kill the four Crystal Handlers as they appear; each one drops a crystal. After the last one he comes down and fights as a caster.",
    tank = "Hold the adds at the stairs and grab each Crystal Handler.",
    healer = "Steady add damage in phase one. Curse damage in phase two.",
    dps = "Crystal Handlers first. Then interrupt Frostbolt and leave Blizzard.",
    abilities = {
        A(47346, "important", "Shields him until all Crystal Handlers are dead."),
        A(49037, "interrupt", "Frost bolt at a random player."),
        A(49034, "deadly", "Blizzard on the ground. Move out."),
        A(49198, nil, "Arcane damage and knockback."),
        A(50089, "curse", "Shadow damage over time on a player."),
        A(59910, "heroic", "Summons more minions."),
    },
}
T.DrakTharonKeepKingDred = {
    summary = "A raptor king with bleeds and fears. Keep him facing away and heal through the bleeds. On Heroic he calls raptor adds.",
    tank = "Piercing Slash lowers your armor; use cooldowns when it is up.",
    healer = "Grievous Bite lasts until its target is healed to full.",
    dps = "Fear protection helps. Kill raptor adds on Heroic.",
    abilities = {
        A(48920, "healer", "Bleed that lasts until the target is at full health."),
        A(48873, "tank", "Bleed on the tank."),
        A(48878, "tank", "Lowers the tank's armor."),
        A(22686, "healer", "Fears nearby players."),
        A(48849, nil, "Lowers the damage of nearby players."),
        A(59416, "heroic dps", "Calls raptors to fight."),
    },
}
T.DrakTharonKeepTharonja = {
    summary = "The prophet switches between skeleton and flesh forms. When he turns to flesh, everyone becomes a skeleton and gets a new action bar: the tank uses Taunt and Bone Armor, the healer uses Touch of Life, and everyone else uses Slaying Strike.",
    tank = "As a skeleton, keep Taunt and Bone Armor up.",
    healer = "As a skeleton, spam Touch of Life on the tank.",
    dps = "As a skeleton, use Slaying Strike. In normal form, interrupt where you can.",
    abilities = {
        H("Skeleton form"),
        A(49527, "curse", "Damage over time on a player."),
        A(49528, "healer", "Shadow damage to everyone."),
        H("Flesh form"),
        A(49544, nil, "Beam on a random player."),
        A(49537, nil, "Breath that hits in front of him."),
        A(49548, "deadly", "Poison cloud on the ground. Move out."),
        A(49356, "important", "Turns him to flesh and the party into skeletons with new abilities."),
    },
}

-- The Violet Hold
T.VioletHoldErekem = {
    summary = "A shaman with two guards. Interrupt Chain Heal every time and purge Earth Shield and Bloodlust. Kill the guards first, then Erekem.",
    tank = "Hold both guards; they hit harder than Erekem.",
    healer = "Gushing Wound bleeds on the tank from the guards.",
    dps = "Interrupt Chain Heal. Purge his buffs.",
    abilities = {
        A(54481, "interrupt important", "Heals Erekem and his guards. Always interrupt it."),
        A(54479, "magic", "Shield that heals him when hit. Purge it."),
        A(54516, "magic", "Haste for Erekem and guards. Purge it."),
        A(53044, "interrupt", "Nature damage on a random player."),
        A(54511, nil, "Nature damage that interrupts spellcasting."),
        A(51876, "heroic tank", "Strong melee strike."),
        H("Erekem Guard"),
        A(54462, nil, "Lowers the attack speed of nearby players."),
        A(39215, "tank", "A bleed on the tank."),
    },
}
T.VioletHoldZuramat = {
    summary = "Players hit by Void Shift go to the void and can see Void Sentries there. Shifted players should kill the sentries, which bombard everyone. Stop attacking while Shroud of Darkness is up.",
    tank = "Shroud makes attackers heal for less, so pause your attacks briefly when it is up.",
    healer = "Void Shift deals damage before the player arrives in the void.",
    dps = "Stop attacking during Shroud of Darkness. Kill sentries while shifted.",
    abilities = {
        A(54524, "important", "Attacking him while this is up reduces the healing you receive, stacking."),
        A(54361, "important", "Shadow damage, then the player can see and attack Void Sentries for a while."),
        A(54369, "dps", "Summons Void Sentries that only void-shifted players can see."),
    },
}
T.VioletHoldXevozz = {
    summary = "Xevozz summons ethereal spheres that float toward him and empower him. Drag him away from each sphere until it fades. On Heroic two spheres appear at once.",
    tank = "Move him away from the spheres.",
    healer = "Arcane Buffet stacks and raises arcane damage taken.",
    dps = "Follow the boss; do not stand between him and a sphere.",
    abilities = {
        A(54202, "healer", "Arcane damage to everyone."),
        A(54226, nil, "Increases arcane damage taken, stacking."),
        A(54102, "important", "Spheres move toward him. If they reach him he gets Arcane Power."),
    },
}
T.VioletHoldIchoron = {
    summary = "Ichoron is protected by a bubble. When it pops he splits into water globules that crawl back to heal him. Kill the globules with area damage.",
    tank = "Hold him; Water Blast hits the target hard.",
    healer = "Water Bolt Volley hits everyone. He frenzies at low health.",
    dps = "Kill globules before they merge back into him.",
    abilities = {
        A(54306, "important", "Bubble that splits him into globules when broken."),
        A(54268, "dps", "Globules move toward Ichoron and heal him. Kill them."),
        A(54241, "healer", "Frost bolts at everyone."),
        A(54237, "tank", "Frost damage on the target."),
        A(54312, "enrage", "Frenzies at low health."),
    },
}
T.VioletHoldMoragg = {
    summary = "Moragg uses two damage-over-time rays and Optic Link, which grows stronger the longer it lasts. Break the link by moving out of his line of sight.",
    tank = "Corrosive Saliva is a nature effect on you.",
    healer = "Watch the Optic Link target; damage ramps up.",
    dps = "If linked, run behind a pillar or out of range.",
    abilities = {
        A(54396, "important", "Beam that deals growing damage until line of sight is broken."),
        A(54438, nil, "Damage over time ray."),
        A(54442, nil, "Damage over time ray."),
        A(54527, "tank", "Nature damage over time on the tank."),
    },
}
T.VioletHoldLavanthor = {
    summary = "A fire hound. Keep him turned away from the group and heal through the burns.",
    tank = "Face him away so Flame Breath only hits you.",
    healer = "Lava Burn and Firebolt hit random players.",
    dps = "Stay at his side.",
    abilities = {
        A(54282, "tank", "Fire breath in front of him."),
        A(54235, nil, "Fire damage on a random player."),
        A(54249, "healer", "Fire damage on a player and those near them."),
        A(59466, "heroic", "Removes a slow or root from himself."),
    },
}
T.VioletHoldCyanigosa = {
    summary = "Cyanigosa pulls everyone to her with Arcane Vacuum, often followed by Blizzard. Step out of the blizzard right after the pull. Keep away from her tail.",
    tank = "Face her away from the group.",
    healer = "Arcane Vacuum resets threat on the tank. Mana Destruction drains mana on Heroic.",
    dps = "Stand at her side and move out of Blizzard.",
    abilities = {
        A(58694, "important", "Pulls everyone to her."),
        A(58693, "deadly", "Blizzard on the ground. Move out."),
        A(58690, nil, "Knocks back players behind her."),
        A(58688, nil, "Arcane damage in front of her."),
        A(59374, "heroic magic", "Mana drain on a random player."),
    },
}

-- Gundrak
T.GundrakSladran = {
    summary = "Slad'ran calls snakes from the altars. Constrictors wrap players: kill them. Run out of Poison Nova when he casts it.",
    tank = "Powerful Bite hits hard. Pull snakes onto you.",
    healer = "Poison Nova and Venom Bolt poison the group; cure if you can.",
    dps = "Kill constrictors that hold a player. Leave melee range during Poison Nova.",
    abilities = {
        A(55081, "deadly poison", "Poison damage to everyone nearby after a short cast. Run away."),
        A(48287, "tank", "Heavy bite on the tank."),
        A(54970, "poison", "Poison bolt on a random player."),
        A(55126, "dps", "A constrictor holds a player. Kill it to free them."),
    },
}
T.GundrakColossus = {
    summary = "The Colossus releases an elemental at half health. When the elemental reaches half health it merges back. Stay out of the mojo puddles and kill both parts.",
    tank = "Mortal Strike lowers healing. Pick up the elemental when it appears.",
    healer = "Surge hits whoever the elemental charges.",
    dps = "Kill the small mojo adds before the boss if they reach the group.",
    abilities = {
        H("Drakkari Colossus"),
        A(54715, "tank", "Strike that lowers healing received."),
        A(54719, "tank", "Big melee hit."),
        H("Drakkari Elemental"),
        A(54801, "important", "Charges a random player."),
        A(54849, "healer", "Damage to everyone around it."),
        A(55627, "deadly", "Mojo puddles on the ground. Do not stand in them."),
    },
}
T.GundrakMoorabi = {
    summary = "Moorabi tries to turn into a mammoth. Interrupt Transformation every time; the mammoth form hits much harder. His casts get faster as his health drops.",
    tank = "Determined Stab and Gore are big hits. Keep him facing away.",
    healer = "Numbing Shout slows cast speed. Ground Tremor stuns.",
    dps = "Interrupt Transformation. Keep an interrupt ready all fight.",
    abilities = {
        A(55098, "interrupt important", "Turns him into a mammoth. Interrupt it."),
        A(55104, "tank", "Strong strike on the tank."),
        A(55142, nil, "Shakes the ground and stuns nearby players."),
        A(55106, "magic", "Slows casting of nearby players."),
        A(55163, "enrage", "Casts get faster as his health drops."),
    },
}
T.GundrakEckHEROIC = {
    summary = "A pure damage race: Eck goes berserk after about 90 seconds. He jumps to random players and spits a cone of poison.",
    tank = "Taunt him back after every Spring.",
    healer = "Save mana for the end; the berserk phase is very hard to heal.",
    dps = "All cooldowns from the start.",
    abilities = {
        A(55813, "tank", "Heavy bite on the tank."),
        A(55814, nil, "Nature damage and mana drain in front of him."),
        A(55815, "important", "Leaps to a player and attacks them."),
        A(55816, "deadly enrage", "Berserk after about 90 seconds."),
    },
}
T.GundrakGaldarah = {
    summary = "Gal'darah switches between troll and rhino form. In troll form he spins and calls stampeding rhinos; in rhino form he charges and impales players.",
    tank = "Puncture is a bleed on you.",
    healer = "Impaling Charge hits a random player hard.",
    dps = "Move out of Whirling Slash and the stampede path.",
    abilities = {
        H("Troll form"),
        A(55250, "deadly", "Spins and hits everyone around him."),
        A(55276, "tank", "A bleed on the tank."),
        A(55218, nil, "Rhino spirits charge across the room."),
        H("Rhino form"),
        A(54956, "important", "Charges and impales a random player."),
        A(55292, nil, "Damages and stuns nearby players."),
    },
}

-- Halls of Stone
T.HallsofStoneMaiden = {
    summary = "Stay out of Storm of Grief. Shock of Sorrow stuns the group; top everyone up before it. On Heroic, Parting Sorrow drains a healer's mana.",
    tank = "Pillar of Woe hits the tank and those near them.",
    healer = "Heal people up before Shock of Sorrow.",
    dps = "Move out of the storm.",
    abilities = {
        A(50752, "deadly", "A cloud of grief on the ground. Move out."),
        A(50760, "healer", "Stuns everyone for a few seconds."),
        A(50761, "tank", "A beam that hits the target area."),
        A(59723, "heroic magic", "Drains mana from a player."),
    },
}
T.HallsofStoneKrystallus = {
    summary = "Ground Slam pulls everyone in and turns you to stone. Right after, Shatter deals damage based on how close you are to others, so spread as soon as you can move.",
    tank = "Stay where you are when stoned; others spread from you.",
    healer = "Boulder Toss hits random players.",
    dps = "Spread right after Ground Slam.",
    abilities = {
        A(50827, "important", "Pulls everyone to him and turns them to stone."),
        A(50810, "deadly", "Shatters the stone; players close together take more damage."),
        A(50843, nil, "Throws a boulder at a random player."),
        A(50868, nil, "Damage and stun near him."),
        A(59750, "heroic", "Spikes from the ground at a player."),
    },
}
T.HallsofStoneTribunal = {
    summary = "An escort event. Brann works on the console while dwarves and constructs attack. Protect Brann, kill adds, and stay out of the fire from the stone faces.",
    tank = "Grab each wave before it reaches Brann.",
    healer = "Damage builds as the faces wake up one by one.",
    dps = "Kill adds fast; casters and dark rune adds first.",
    abilities = {
        A(50988, nil, "Kaddrak's glare damages random players."),
        A(51012, nil, "Marnak's dark matter hits players near the target."),
        A(51136, "deadly", "Abedneum's gaze leaves fire on the ground. Move out."),
    },
}
T.HallsofStoneSjonnir = {
    summary = "Brann helps you here. Sjonnir summons oozes and dwarves from the pipes. Run away from Lightning Ring and step away from others when you have Static Charge.",
    tank = "Collect adds; oozes merge into larger sludges.",
    healer = "Lightning Ring and Chain Lightning deal heavy group damage.",
    dps = "Kill Iron Sludges quickly. Run out of the ring.",
    abilities = {
        A(50840, "deadly", "A ring of lightning around him. Run out."),
        A(50830, "interrupt", "Lightning that jumps between players."),
        A(50834, "important", "Damage to the target and others nearby. Move away from the group."),
        A(50831, nil, "Damages melee attackers."),
        A(50838, "poison", "Iron Sludges spit poison at everyone."),
        A(28747, "enrage", "Frenzies at low health."),
    },
}

-- Halls of Lightning
T.HallsofLightningBjarngrim = {
    summary = "General Bjarngrim switches stances. Pull him when he is not carrying a temporary electrical charge (the glowing aura), and kill his lieutenants first.",
    tank = "In Berserker stance his hits are strongest; use cooldowns then.",
    healer = "Mortal Strike reduces healing on the tank. Lieutenants heal each other with Renew Steel.",
    dps = "Lieutenants first. Interrupt Renew Steel. Melee steps out of Whirlwind.",
    abilities = {
        H("Defensive stance"),
        A(36096, "important", "Reflects spells for a few seconds."),
        A(12555, nil, "Interrupts a caster."),
        A(52029, "tank", "Knocks the tank back."),
        H("Berserker stance"),
        A(16856, "tank", "Lowers healing received."),
        A(52027, "deadly", "Spins and hits melee. Step out."),
        H("Battle stance"),
        A(15284, "tank", "Cleave on the tank and those beside them."),
        H("Stormforged Lieutenant"),
        A(52774, "interrupt", "Heals a lieutenant."),
        A(59085, nil, "Lightning damage."),
    },
}
T.HallsofLightningVolkhan = {
    summary = "Volkhan creates molten golems at his anvil. When a golem dies it turns brittle; his Shattering Stomp breaks all brittle golems and hurts anyone near them. Kill golems away from the group.",
    tank = "Keep Volkhan away from where golems die.",
    healer = "Shatter damage depends on how close players are to brittle golems.",
    dps = "Kill golems, then step away from their remains before the stomp.",
    abilities = {
        A(52238, "dps", "Forges molten golems."),
        A(52237, "deadly", "Shatters brittle golems; nearby players take heavy damage."),
        A(52387, nil, "Raises his attack speed."),
        A(52433, "tank", "Golem fire strike on the tank."),
        A(23113, "heroic", "Dying golems unleash a blast wave."),
    },
}
T.HallsofLightningIonar = {
    summary = "Ionar disperses into sparks that chase players. Run from the sparks until he reforms. Anyone with Static Overload must move away from the group.",
    tank = "Pick him up after he reforms.",
    healer = "Ball Lightning hits random players.",
    dps = "Kite sparks; don't fight them.",
    abilities = {
        A(52770, "important", "Splits into sparks that follow players."),
        A(52658, "magic important", "Damages and knocks back nearby players. Move away from others."),
        A(52780, nil, "Lightning on a random player."),
    },
}
T.HallsofLightningLoken = {
    summary = "Pulsing Shockwave hurts more the farther you stand, so stay close. When he casts Lightning Nova, run out and come back.",
    tank = "Hold him where the group can stack.",
    healer = "Group damage is constant; Arc Lightning chains on Heroic.",
    dps = "Stack in melee. Run out for Lightning Nova.",
    abilities = {
        A(52961, "important", "Damage that grows with distance from him."),
        A(52960, "deadly", "Big lightning nova. Damage drops with distance."),
        A(52921, "heroic", "Lightning that jumps between players."),
    },
}

-- The Culling of Stratholme
T.CoTStratholmeMeathook = {
    summary = "A meat-wagon abomination. Heal through his disease and the chained player.",
    tank = "Hold him in place.",
    healer = "Constricting Chains stuns and hurts its target.",
    dps = "All damage on him before he frenzies.",
    abilities = {
        A(52696, "healer", "Binds a player and deals damage."),
        A(52666, "disease", "Disease that hurts nearby players."),
        A(58841, "enrage", "Frenzies at low health."),
    },
}
T.CoTStratholmeSalramm = {
    summary = "Salramm raises ghouls and makes them explode. Move away from ghouls. Interrupt his Shadow Bolt.",
    tank = "Grab the ghouls.",
    healer = "Steal Flesh weakens a player. Heroic adds a curse.",
    dps = "Interrupt Shadow Bolt.",
    abilities = {
        A(57725, "interrupt", "Shadow damage on a player."),
        A(52708, nil, "Lowers a player's damage and raises his."),
        A(52451, nil, "Raises ghouls."),
        A(52480, "deadly", "Explodes a ghoul. Move away from them."),
        A(58845, "heroic curse", "Curse that hurts and heals the target."),
    },
}
T.CoTStratholmeEpoch = {
    summary = "Chrono-Lord Epoch warps time to slow everyone, and on Heroic freezes the group briefly. Remove the curse and heal through it.",
    tank = "Wounding Strike lowers healing on you.",
    healer = "Curse of Exertion; remove it.",
    dps = "Steady damage; nothing to dodge.",
    abilities = {
        A(52771, "tank", "Strike that reduces healing received."),
        A(52772, "curse", "Slows a player."),
        A(52766, "important", "Slows everyone."),
        A(58848, "heroic", "Stops time for everyone briefly."),
    },
}
T.CoTStratholmeInfiniteCorruptorHEROIC = {
    summary = "The timed bonus boss. Reach him before the timer runs out. A simple fight.",
    tank = "Void Strike hits hard.",
    healer = "Corrupting Blight on random players.",
    dps = "Burn him.",
    abilities = {
        A(60590, "tank", "Strong strike."),
        A(60588, "curse", "Damage over time."),
    },
}
T.CoTStratholmeMalGanis = {
    summary = "Mal'Ganis sleeps a player and casts a frontal swarm. Purge Vampiric Touch and dispel Sleep. He leaves at low health.",
    tank = "Face him away.",
    healer = "Dispel Sleep from teammates.",
    dps = "Interrupt Mind Blast.",
    abilities = {
        A(52720, "deadly", "Shadow damage in front of him."),
        A(52722, "interrupt", "Shadow damage on a player."),
        A(52721, "magic", "Puts a player to sleep."),
        A(52723, "magic", "Buff that heals him from damage he deals. Purge it."),
    },
}

-- Utgarde Pinnacle
T.UPSorrowgrave = {
    summary = "Svala periodically lifts a player onto the altar and summons three Ritual Channelers. Kill the channelers fast to free the player. Stay out of the flame balls.",
    tank = "She leaves you during the ritual; pick her up afterwards.",
    healer = "The paralyzed player takes damage from the ritual.",
    dps = "Channelers first, every time.",
    abilities = {
        A(48276, "important dps", "Paralyzes a player on the altar while channelers drain them. Kill the channelers."),
        A(48258, "deadly", "Flame balls from the braziers. Move out of their path."),
        A(15667, "tank", "Strong strike on the tank."),
    },
}
T.UPPalehoof = {
    summary = "First you fight beasts released from the orb: two on Normal, four on Heroic. Then Gortok himself. Stay out of his front arc.",
    tank = "Face each beast and Gortok away from the group.",
    healer = "Withering Roar lowers max health for everyone.",
    dps = "Kill each beast fast; the Furbolg and Jormungar hurt the most.",
    abilities = {
        H("Gortok Palehoof"),
        A(48260, "deadly", "Hits everyone in front of him."),
        A(48261, nil, "Impales a random player."),
        A(48256, "healer", "Damages everyone and lowers max health."),
        H("Beasts"),
        A(48140, "interrupt", "Ravenous Furbolg: chain lightning."),
        A(48137, "tank", "Frenzied Worgen: lowers healing received."),
        A(48105, "tank", "Ferocious Rhino: bleed until healed to full."),
        A(48133, "poison", "Massive Jormungar: poison breath."),
    },
}
T.UPSkadi = {
    summary = "Ride the gauntlet while Grauf breathes freezing cloud down one side of the hall. Grab harpoons from the floor and fire them at Grauf from the launchers when it flies past. Three hits bring Skadi down for the real fight.",
    tank = "Hold the adds during the gauntlet, then Skadi.",
    healer = "Poisoned Spear needs curing or healing.",
    dps = "Melee steps out of Whirlwind.",
    abilities = {
        A(47579, "deadly", "Freezing cloud along one side of the hall. Move to the other side."),
        A(48642, "important", "Fire harpoons at Grauf from the launchers."),
        A(50234, "tank", "Heavy strike on the tank."),
        A(50255, "poison", "Poison damage over time."),
        A(50228, "deadly", "Spins and hits melee. Step out."),
    },
}
T.UPYmiron = {
    summary = "At 80%, 60%, 40% and 20% Ymiron runs to a boat and channels a dead king's spirit, gaining a new ability. Stop attacking while Bane is up; it hurts anyone who hits him.",
    tank = "Dark Slash cuts your health in half. Heal up after it.",
    healer = "Fetid Rot is a disease that lowers healing; cure it.",
    dps = "Stop attacking during Bane. Avoid the spirit orb, and kill avenging spirits.",
    abilities = {
        A(48294, "important magic", "Anyone who hits him while it is up takes shadow damage."),
        A(48292, "tank", "Halves the target's current health."),
        A(48291, "disease", "Nature damage over time and reduced healing."),
        A(51750, "important", "At set health thresholds he channels a king's spirit and gains its power."),
        A(48386, "deadly", "Bjorn: a shadow orb that hurts anyone near it."),
        A(48423, "tank", "Haldor: strike that raises physical damage taken."),
        A(48529, "healer", "Ranulf: shadow burst around him."),
        A(48592, "dps", "Tor: summons avenging spirits."),
    },
}

-- The Oculus
T.OcuDrakos = {
    summary = "Drakos pulls everyone to him and spawns unstable spheres that explode. After a pull, move away from the spheres.",
    tank = "Stay in the middle; he pulls everyone in.",
    healer = "Thundering Stomp damages everyone close.",
    dps = "Move away from spheres.",
    abilities = {
        A(51336, "important", "Pulls everyone to him."),
        A(50774, nil, "Damage around him."),
        A(50756, "deadly", "Spheres that explode and knock back nearby players."),
    },
}
T.OcuCloudstrider = {
    summary = "A drake fight. Varos is shielded by Centrifuge Constructs; use your drakes to destroy them. Dodge the beams that sweep across.",
    tank = "Use an Amber or Ruby drake depending on your group.",
    healer = "Emerald drakes heal.",
    dps = "Kill constructs to drop the shield, then the boss.",
    abilities = {
        A(51054, "magic", "Increases spell damage taken."),
        A(50785, "deadly", "Beams across the platform. Move."),
        A(51002, "important", "A captain marks a player for an arcane beam."),
    },
}
T.OcuUrom = {
    summary = "Urom teleports around the platforms. Time Bomb deals damage based on missing health when it ends, so heal the target to full. Move away when he teleports to the center for an explosion.",
    tank = "Hold him and his summoned adds.",
    healer = "Heal Time Bomb targets to full.",
    dps = "Get out of range of Empowered Arcane Explosion.",
    abilities = {
        A(51121, "magic important", "Damage based on missing health when it ends."),
        A(51103, nil, "Frost damage on a player."),
        A(51110, "deadly", "Arcane explosion from the center."),
    },
}
T.OcuEregos = {
    summary = "Fought on drakes. Eregos becomes immune at 60% and 20% and summons planar anomalies that explode. Fly away from them. Use Amber drakes to slow him when he enrages.",
    tank = "Ruby drakes taunt and survive well.",
    healer = "Emerald drakes keep the team up.",
    dps = "Amber drakes slow him with Time Stop during Enraged Assault.",
    abilities = {
        A(50804, nil, "Arcane damage on a drake."),
        A(51153, "healer", "Arcane damage to all drakes."),
        A(51170, "enrage", "Enrages and hits harder."),
        A(51162, "important", "Becomes immune; anomalies seek players and explode."),
    },
}

-- Trial of the Champion
T.TrialoftheChampionChampions = {
    summary = "First a mounted joust: use Shield-Breaker to strip their shield and charge to hit them. Then the champions fight on foot with their class skills.",
    tank = "Collect them and interrupt key casts.",
    healer = "Expect burst from the rogue and warrior.",
    dps = "Interrupt healing and polymorph. Kill one at a time.",
    abilities = {
        A(66042, "interrupt", "Mage: fireball."),
        A(66043, "interrupt magic", "Mage: polymorph."),
        A(67528, "interrupt", "Shaman: healing wave."),
        A(67534, "magic", "Shaman: hex that heals attackers."),
        A(66081, nil, "Hunter: shot to several players."),
        A(67706, nil, "Rogue: knives around her."),
        A(63784, "deadly", "Warrior: spins and hits everyone near."),
    },
}
T.TrialoftheChampionConfessorPaletress = {
    summary = "At half health Paletress shields herself and summons a Memory. Kill the Memory to drop the shield. Dispel Holy Fire.",
    tank = "Pick up the Memory when it appears.",
    healer = "Dispel Holy Fire. Watch the Memory's fear.",
    dps = "Switch to the Memory.",
    abilities = {
        A(66538, "magic", "Fire damage over time."),
        A(66536, "interrupt", "Holy damage on a player."),
        A(66546, "healer", "Holy damage around her."),
        A(66515, "important", "Shields her until the Memory dies."),
        A(66552, "magic", "The Memory fears players."),
    },
}
T.TrialoftheChampionEadricthePure = {
    summary = "Turn away when he casts Radiance. When he stuns a player with Hammer of Justice, that player receives the hammer and can throw it back for big damage.",
    tank = "Hold him; Vengeance makes him hit harder.",
    healer = "Radiance hurts anyone who looks at him.",
    dps = "Face away during Radiance.",
    abilities = {
        A(66935, "important", "Blinding light; face away from him."),
        A(66863, nil, "Stuns a player and gives them a hammer to throw."),
        A(66867, "dps", "Throw the hammer back."),
        A(66865, "tank", "Raises his damage."),
    },
}
T.TrialoftheChampionBlackKnight = {
    summary = "Three phases. Ghouls explode, so move away. In the last phase Death's Bite hurts everyone.",
    tank = "Hold him and his ghouls.",
    healer = "Group damage grows in phase 3.",
    dps = "Kill ghouls before they explode.",
    abilities = {
        A(67724, "disease", "Disease on a player."),
        A(67718, nil, "Frost damage and slow."),
        A(67761, "important", "Army of the dead."),
        A(67778, "deadly", "Desecration on the ground."),
        A(67808, "healer", "Shadow damage to everyone."),
        A(67823, nil, "Marks a player for death."),
    },
}


-- The Forge of Souls
T.FoSBronjahm = {
    summary = "Corrupt Soul marks a player; when it ends a soul fragment spawns from them and drifts toward Bronjahm to heal him. The marked player should step away from the boss so the fragment has far to travel, and everyone kills it. At 35% he teleports to the middle and starts Soulstorm: stand close to him, inside the storm.",
    tank = "Magic's Bane burns mana; it matters most for paladin tanks.",
    healer = "Soulstorm phase has steady damage and fears. Fear protection helps.",
    dps = "Kill soul fragments before they reach him. Stay in melee range during Soulstorm.",
    abilities = {
        A(68839, "important dps", "After a few seconds a soul fragment spawns from the target and moves to heal him. Kill it."),
        A(68872, "deadly", "At 35% a storm of souls circles the room. Stand close to him."),
        A(68950, "healer", "Fears a player during Soulstorm."),
        A(70043, "interrupt", "Shadow damage on a random player."),
        A(68793, "tank", "Damage that also burns mana."),
    },
}
T.FoSDevourer = {
    summary = "Stop all damage on him while Mirrored Soul is up, since damage to him is passed on to its target. When he channels Wailing Souls a beam sweeps around him: move with it to stay behind. Stay out of the Wells of Souls.",
    tank = "Keep him away from wells; he keeps facing you during the beam.",
    healer = "Phantom Blast hits the tank hard. Heal the Mirrored Soul target.",
    dps = "Interrupt Phantom Blast. Pause during Mirrored Soul.",
    abilities = {
        A(68982, "interrupt tank", "Big shadow hit on his target."),
        A(69051, "important", "Damage dealt to him is also dealt to the target. Stop attacking."),
        A(68820, "deadly", "A well of souls on the ground that hurts and slows. Avoid it."),
        A(68939, "dps", "Releases souls that attack players."),
        A(68899, "deadly", "A sweeping beam in front of him. Stay behind it."),
    },
}

-- Pit of Saron
T.PoSGarfrost = {
    summary = "Permafrost stacks on everyone in line of sight. Garfrost throws saronite boulders around the room; hide behind one to break line of sight and let the stacks fall off. At 66% and 33% he forges a new weapon.",
    tank = "His hits grow with each weapon. Use the boulders too.",
    healer = "Deep Freeze stuns and damages a player; dispel it.",
    dps = "Hide behind a boulder when Permafrost reaches 8 to 10 stacks.",
    abilities = {
        A(70326, "important", "Stacking frost damage and slow for everyone who can see him."),
        A(68788, nil, "Throws a boulder at a player. Boulders block line of sight."),
        A(68771, "healer", "Damage to everyone nearby."),
        A(68778, "deadly", "With the mace: a frost wave in front of him."),
        A(70381, "magic", "With the mace: freezes a player."),
    },
}
T.PoSKrickIck = {
    summary = "Krick rides Ick. When Ick pursues a player, that player runs away until it ends. When Krick shouts Poison Nova, everyone runs out of range. Explosive Barrage covers the area in orbs; dodge them.",
    tank = "Keep Ick turned away. Toxic Waste spawns under him.",
    healer = "Poison Nova and the orbs cause the big damage spikes.",
    dps = "Run during Pursuit and Poison Nova. Back in right after.",
    abilities = {
        A(68987, "important", "Ick fixates on a player and chases them."),
        A(68989, "deadly poison", "Poison around Ick after a cast. Run out of range."),
        A(69012, "deadly", "Orbs fall around the room and explode. Dodge them."),
        A(69021, "tank", "Big kick on the tank."),
        A(69024, nil, "Toxic pools on the ground."),
        A(69028, "interrupt", "Krick's shadow bolt."),
    },
}
T.PoSTyrannus = {
    summary = "Tyrannus fights on the ground while Rimefang circles above. A player with Overlord's Brand should stop healing and attacking for a few seconds, as both help him. Rimefang marks a player and covers their spot in ice; move away from the group.",
    tank = "Forceful Smash is followed by Unholy Power. Use a cooldown then.",
    healer = "If you are branded, stop healing until it ends.",
    dps = "If you are branded, stop damage. Move out of the ice patches.",
    abilities = {
        A(69172, "important", "The branded player's damage also hits the tank and their healing heals Tyrannus."),
        A(69155, "tank", "Huge hit on the tank."),
        A(69167, "tank enrage", "Increases his damage after Forceful Smash."),
        A(69275, "important", "Rimefang marks a player and follows them with frost."),
        A(69232, "deadly", "Ice on the ground. Move out."),
    },
}

-- Halls of Reflection
T.HoRFalric = {
    summary = "Waves of spirits come first, then Falric after the fifth wave. Kill each wave together. Falric fears the group at 66% and 33% health.",
    tank = "Hold each wave; Quivering Strike hits hard and lowers your health.",
    healer = "Dispel Impending Despair.",
    dps = "Kill priests and mages in each wave first.",
    abilities = {
        A(72422, "tank", "Strong strike on the tank."),
        A(72426, "magic healer", "Damage on a player when it ends."),
        A(72435, "important", "Fears everyone."),
    },
}
T.HoRMarwyn = {
    summary = "Marwyn joins after five more waves. Stay out of the Well of Corruption and do not stand in front of her. A player with Shared Suffering should move away from others before it is dispelled.",
    tank = "Obliterate hits very hard.",
    healer = "Shared Suffering spreads its remaining damage to nearby players when it ends or is dispelled.",
    dps = "Avoid the wells and her front.",
    abilities = {
        A(72360, "tank", "Strong strike on the tank."),
        A(72362, "deadly", "A pool on the ground. Move out."),
        A(72363, "deadly", "Shadow damage in front of her."),
        A(72368, "magic important", "Damage over time that spreads to nearby players."),
    },
}
T.HoRLichKing = {
    summary = "An escape. Follow Jaina or Sylvanas through the halls. At each ice wall she stops and undead attack you; kill every wave so she can break the wall. The Lich King follows behind, so speed matters.",
    tank = "Grab each wave fast; abominations hit hard.",
    healer = "Waves get bigger near the end.",
    dps = "Witch doctors first, then ghouls and abominations.",
    abilities = {
        A(nil, "important", "The Lich King walks after you the whole way. Keep up with your escort.", "The Escape", "Spell_Frost_Frost"),
        A(nil, "dps", "Raging ghouls, witch doctors and abominations attack at each wall.", "Ice Wall Waves", "Spell_Shadow_RaiseDead"),
    },
}


-- Vault of Archavon
T.VaultofArchavonArchavon1 = {
    summary = "A short tank-and-spank with a 5-minute berserk. The dangerous combo is Stomp followed by Impale: Stomp stuns everyone in melee range, then Impale hits the stunned tank very hard, so the second tank taunts right after each Impale. Rock Shards channel on a random player, and Crushing Leap sends him to a far ranged player.",
    tank = "Two tanks. Taunt after every Impale; use a cooldown if Stomp is coming and you are low.",
    healer = "Top the tank before Stomp, since the stun leads straight into Impale. Rock Shards can kill a ranged player on its own.",
    dps = "Ranged spread out at the edge so Crushing Leap and Rock Shards hit one player only. Full damage, the timer is short.",
    abilities = {
        A(58663, "tank", "Damages and stuns everyone in melee range. Impale on the tank follows."),
        A(58666, "tank deadly", "Big hit and bleed on the stunned tank. The other tank taunts at once."),
        A(58678, "healer", "Channels a stream of rock shards on one random player."),
        A(58960, "important", "Leaps to a distant player and hits everyone near the landing spot. Spread out."),
        A(47008, "enrage", "Berserk after 5 minutes."),
    },
}
T.VaultofArchavonEmalon1 = {
    summary = "Emalon fights with four Tempest Minions around him. About every 45 seconds he Overcharges one minion: it grows, gains a stack every couple of seconds and explodes for heavy raid damage at 10 stacks, so the raid kills it before then. Spread out for Chain Lightning and run away when he starts casting Lightning Nova. Dead minions are replaced. Berserk after 6 minutes.",
    tank = "One tank on Emalon, one or two on the minions. Keep the minions stacked and away from Emalon so area damage on them is safe.",
    healer = "Chain Lightning jumps between close players, so it hurts most when people bunch up. Save cooldowns for a minion that gets near 10 stacks.",
    dps = "Switch to the Overcharged minion right away. Melee run out before Lightning Nova finishes.",
    abilities = {
        A(64213, "healer", "Lightning that jumps between nearby players. Ranged stay spread."),
        A(64216, "deadly", "A big lightning nova around him after a cast. Get out of melee range."),
        A(64218, "important dps", "Overcharges a minion. It gains stacks and explodes at 10, hitting the whole raid."),
        A(64219, "deadly", "The Overcharged minion's explosion. Kill it before it happens."),
        A(26662, "enrage", "Berserk after 6 minutes."),
    },
}
T.VaultofArchavonKoralon1_A = {
    summary = "Koralon gets stronger over the fight from Burning Fury, so it is a damage race. Meteor Fists makes his melee hits huge, but the damage is split among everyone standing in front of him, so melee stand together at his front with the tank. Flaming Cinders rain on random players and leave fire on the ground; move out. Burning Breath is a channeled cone that roasts anyone in front.",
    tank = "Stack with the melee in front of him during Meteor Fists so the hits are shared. Turn him so Burning Breath faces only the melee stack.",
    healer = "Damage climbs over time from Burning Fury. Heal the front stack during Meteor Fists and anyone standing in cinders.",
    dps = "Melee: stand in front with the tank to share Meteor Fists. Ranged: spread and step out of fire right away.",
    abilities = {
        A(66725, "tank important", "His hits become very large and are split among all players in front of him. Share them."),
        A(66665, "healer", "A channeled fire breath in front of him."),
        A(66681, "deadly", "Cinders land on random players and leave burning ground. Move out."),
        A(68168, "enrage", "Stacks on Koralon over time and makes him hit harder."),
    },
}
T.VaultofArchavonToravon1 = {
    summary = "Toravon summons Frozen Orbs that pulse frost damage on the whole raid until they die, so ranged kill the orbs as soon as they appear while an off-tank holds them. Whiteout hits the whole raid every half minute and leaves a stacking frost debuff. Freezing Ground roots and damages players in an area; walk out before it freezes you. His Frozen Mallet buff adds frost damage to every melee hit.",
    tank = "Main tank holds Toravon. Off-tank picks up the orbs and brings them to the ranged.",
    healer = "Whiteout stacks; damage rises the longer orbs stay alive. Plan cooldowns for Whiteouts late in the fight.",
    dps = "Ranged switch to Frozen Orbs at once. Move out of Freezing Ground.",
    abilities = {
        A(72091, "dps important", "Summons orbs that pulse frost damage on the raid. Kill them fast."),
        A(72034, "healer", "Frost damage to everyone plus a stacking frost debuff."),
        A(72090, "deadly", "Freezes and damages players in an area. Move out quickly."),
        A(71993, "tank", "His melee hits deal extra frost damage."),
    },
}

-- Naxxramas
T.Naxx80AnubRekhan = {
    summary = "Anub'Rekhan casts Locust Swarm about every 90 seconds: a silencing, damaging cloud around him that also slows him. The tank kites him around the room while the raid stays ahead of him. Impale sends a line of spikes toward a random player and knocks up everyone in the line. Crypt Guards join (two in 25-man at the start, then one with each swarm); when a guard or player dies, Corpse Scarabs crawl out. Berserk after 10 minutes.",
    tank = "Main tank kites him in a circle during Locust Swarm. Off-tank holds the Crypt Guards away from the raid and away from the swarm path.",
    healer = "Impale does heavy fall damage; spread out so one line hits few people. Heal the kiting tank, who takes swarm damage if caught.",
    dps = "Kill Crypt Guards first, then scarabs with area damage. Stay away from him during the swarm and don't stand in a line with others.",
    abilities = {
        A(28785, "deadly", "A swarm around him that silences and damages. Stay well clear; tank kites."),
        A(28783, "important", "Spikes erupt in a line toward a player and toss everyone in it. Spread out."),
        A(28864, "dps", "Scarabs crawl out of dead players and Crypt Guards. Area damage them."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.Naxx80Faerlina = {
    summary = "Grand Widow Faerlina comes with Worshippers (and Followers in 25-man). She enrages with Frenzy every minute or so. When a Worshipper dies near her she gains Widow's Embrace: it removes the Frenzy and silences her nature spells, including Poison Bolt Volley, for a while. Kill one Worshipper each time she frenzies. Rain of Fire lands under players; move out. Followers charge players and silence nearby casters.",
    tank = "Main tank holds Faerlina; off-tanks hold the Worshippers and Followers. Bring a Worshipper next to her before it dies.",
    healer = "Poison Bolt Volley hits several players near her; cure poison. Frenzy without a Worshipper kill can kill the tank.",
    dps = "Kill Followers first in 25-man. Kill a Worshipper only when she frenzies, and only next to her. Move out of Rain of Fire.",
    abilities = {
        A(28796, "poison healer", "Poison bolts at several players. Stops while Widow's Embrace is up."),
        A(28794, "deadly", "Fire raining under a player. Move out."),
        A(28798, "enrage tank", "Frenzy that greatly raises her damage. Remove it with a Worshipper kill."),
        A(28732, "important", "A Worshipper dying near her removes Frenzy and silences her nature spells."),
    },
}
T.Naxx80Maexxna = {
    summary = "Every 40 seconds Web Spray stuns the whole raid for several seconds, so everyone must be topped off before it. Web Wrap throws players to the wall in cocoons; ranged kill the cocoons to free them. Spiderlings swarm out after each spray; kill them with area damage. Necrotic Poison on the tank cuts healing received and must be cured. At 30% she frenzies.",
    tank = "Face her away from the raid. Ask for a poison cure on Necrotic Poison; use cooldowns when she frenzies at 30%.",
    healer = "Heal everyone, especially the tank, to full right before each Web Spray. Cure Necrotic Poison fast.",
    dps = "Ranged free wrapped players on the wall. Area damage the spiderlings right after each spray.",
    abilities = {
        A(29484, "healer important", "Stuns the whole raid in webs for several seconds. Top everyone up before it."),
        A(28622, "dps", "Wraps a player into a cocoon on the wall. Kill the cocoon to free them."),
        A(54121, "poison tank", "Lowers healing on the tank. Cure it."),
        A(28741, "healer", "Poison damage to players near her."),
        A(54123, "enrage", "Frenzy at 30% health. Tank cooldowns."),
    },
}
T.Naxx80Noth = {
    summary = "Noth alternates ground phases with balcony phases. On the ground he curses players with Curse of the Plaguebringer, which must be removed or it pulses shadow damage on everyone near them, and summons Plagued Warriors. In 25-man he also Blinks, which drops all threat. About every 110 seconds he teleports to his balcony while waves of champions and guardians attack; kill them, then he returns. After the third balcony trip he berserks.",
    tank = "Pick him up again right after Blink. During balcony phases, gather adds in one spot for area damage.",
    healer = "Decurse fast; an undispelled curse damages everyone around the target.",
    dps = "Kill Plagued Warriors and balcony waves with area damage. Push him hard before the third balcony.",
    abilities = {
        A(29213, "curse", "Curse on several players. If it is not removed, it damages everyone near them."),
        A(29212, "tank", "Slows movement and attacks, and lowers strength of nearby players."),
        A(29208, "important", "25-man: teleports and drops all threat. Tank taunts back."),
        A(29237, "dps", "Plagued Warriors join the fight."),
        A(68378, "enrage", "Berserk after his third return from the balcony."),
    },
}
T.Naxx80Heigan = {
    summary = "The dance. The room is cut into four slices and Heigan erupts them in a moving pattern. Stay in the slice that is about to be safe and move as the eruptions sweep. After about 90 seconds he teleports to his platform, channels Plague Cloud and the eruptions speed up a lot. Ranged and healers can stand on the platform during phase 1, but everyone dances in phase 2.",
    tank = "Tank him near the entrance side so he stays in the first slice, and dance with him.",
    healer = "Decrepit Fever lowers max health; cure disease. Spell Disruption slows casting near him, so heal from range.",
    dps = "Melee dance with the tank. In phase 2 everyone dances fast; don't fall behind the pattern.",
    abilities = {
        A(nil, "deadly", "Eruptions sweep across the floor slices. Step into the safe slice as the wave passes.", "Eruption", "Spell_Fire_Volcano"),
        A(29998, "disease healer", "Disease that deals damage and lowers max health."),
        A(29310, "healer", "Slows casting of players near him."),
        A(29350, "important", "Phase 2: he channels a plague cloud from his platform and the dance speeds up."),
    },
}
T.Naxx80Loatheb = {
    summary = "Necrotic Aura blocks all healing for 17 seconds, then lifts for a few seconds: healers burst-heal in those short windows. Inevitable Doom hits every player hard after a delay and comes more often over time. Deathbloom ticks on everyone and blooms for a heal-able hit. Spores spawn regularly: a group stands near a spore when it dies to gain Fungal Creep, which boosts critical strikes. Berserk after 12 minutes.",
    tank = "Steady damage only. Use cooldowns late in the fight when Doom comes faster.",
    healer = "Heal only in the window when the aura is down. Pre-cast big heals to land the moment it ends.",
    dps = "Rotate groups on spores so damage dealers get the critical strike buff.",
    abilities = {
        A(55593, "important healer", "No healing for 17 seconds, then a short window. Heal in the window."),
        A(29865, "healer", "Damage over time on everyone, then a burst at the end."),
        A(29204, "deadly", "Shadow damage on every player after a delay. Comes faster as the fight goes on."),
        A(29234, "dps", "A spore spawns. Kill it near your group for the critical strike buff."),
        A(26662, "enrage", "Berserk after 12 minutes."),
    },
}
T.Naxx80Patchwerk = {
    summary = "A pure damage and healing race with a 6-minute berserk. Hateful Strike hits one of the highest-health players in melee range (not the main tank) for a huge amount, so two or three tanks stand in melee as soakers. At 5% he frenzies. Nobody else should be the highest-health melee target.",
    tank = "Main tank holds him; two soak tanks (one in 10-man) stand in melee with high health to take Hateful Strike.",
    healer = "Assign healers to the soakers; Hateful Strike lands every second or so. Keep them full at all times.",
    dps = "Maximum damage. Melee must have lower health than the soak tanks. Save cooldowns for the 5% frenzy.",
    abilities = {
        A(28308, "tank important", "Huge hit on the highest-health melee player other than the main tank."),
        A(28131, "enrage", "Frenzy at 5% health."),
        A(26662, "enrage", "Berserk after 6 minutes."),
    },
}
T.Naxx80Grobbulus = {
    summary = "Mutating Injection marks a player; when it expires or is cured, they explode and leave a poison cloud. The marked player runs to the edge of the room before it ends. The tank moves Grobbulus slowly around the edge so the clouds are left behind and the middle stays clean. Slime Spray in front of him spawns Fallout Slimes. Berserk after 12 minutes (9 in 25-man).",
    tank = "Kite him slowly around the edge of the room, away from the clouds. Off-tank picks up slimes.",
    healer = "Do not cure the injection until the player is away from the raid. Slime Spray hits everyone in front.",
    dps = "When injected, run to the edge behind the tank's path. Kill slimes quickly.",
    abilities = {
        A(28169, "important disease", "Marked player explodes and drops a poison cloud. Run to the edge first."),
        A(28240, "deadly", "Poison cloud left on the floor. Stay out."),
        A(28157, "tank", "Slime spray in front of him that spawns slimes."),
        A(26662, "enrage", "Berserk after 12 minutes (9 in 25-man)."),
    },
}

T.Naxx80Gluth1 = {
    summary = "Zombie chows pour in and walk toward Gluth; each one he eats heals him. A kiter (often a frost mage or hunter) slows the zombies and kites them around the room. Every 90 seconds Decimate drops every player and zombie to 5% health: healers top everyone up while ranged and area damage finish the weakened zombies before they reach him. Tanks swap on Mortal Wound stacks. Berserk after 6 minutes.",
    tank = "Two tanks swap at a few stacks of Mortal Wound. Tank him in place so the zombies have to walk far.",
    healer = "Burst-heal the whole raid after each Decimate. A hunter's Tranquilizing Shot removes his Enrage.",
    dps = "After Decimate, kill all zombies with area damage before they reach him. Otherwise stay on Gluth.",
    abilities = {
        A(25646, "tank", "Stacking healing reduction on the tank. Swap tanks."),
        A(28374, "important healer", "Drops every player and zombie to 5% health. Heal up and kill the zombies."),
        A(28371, "enrage", "Raises his attack speed. Tranquilizing Shot removes it."),
        A(29306, "disease", "Zombies' stacking disease on whoever they hit."),
        A(26662, "enrage", "Berserk after 6 minutes."),
    },
}
T.Naxx80Thaddius = {
    summary = "Phase 1: Stalagg and Feugen on two platforms. Kill them within a few seconds of each other or the dead one revives. Magnetic Pull swaps their tanks across the gap. Phase 2: Thaddius wakes. Polarity Shift gives every player a positive or negative charge; stand only with players who share your charge (one group left, one right) to gain stacking damage, since mixed charges hurt each other. If nobody is in melee range he casts Ball Lightning. Berserk after 6 minutes.",
    tank = "Phase 1: one tank per platform, be ready for Magnetic Pull. Phase 2: tank him where both charge groups can reach his sides.",
    healer = "Chain Lightning hits groups. Anyone on the wrong side after a shift takes big damage fast.",
    dps = "Phase 1: balance damage so both die together. Phase 2: after each Polarity Shift, check your charge and move to its side.",
    abilities = {
        H("Stalagg and Feugen"),
        A(28337, "tank", "Swaps the two tanks between the platforms."),
        A(28135, "healer", "Feugen: mana-burning shock on players around him."),
        A(54529, "tank", "Stalagg: greatly raises his damage for a while."),
        H("Thaddius"),
        A(28089, "important", "Gives each player a positive or negative charge. Stand with your own charge."),
        A(28167, "healer", "Lightning that jumps between players."),
        A(28299, "deadly", "Hits the raid hard if nobody is in melee range."),
        A(27680, "enrage", "Berserk after 6 minutes."),
    },
}
T.Naxx80Razuvious = {
    summary = "Razuvious hits far too hard for players to tank. Use the Obedience Crystals (anyone in 10-man) to mind control a Death Knight Understudy; it taunts him and uses Bone Barrier to absorb his blows. Swap between Understudies as Bone Barrier runs out. Disrupting Shout burns mana and damages everyone near him, so ranged stay back. Jagged Knife is a bleed on a random player. Players do the damage.",
    tank = "Controllers taunt with the Understudy, shield with Bone Barrier, then hand over to the next one. Real tanks hold the free Understudies.",
    healer = "Heal the controlled Understudy. Stay out of Disrupting Shout range.",
    dps = "All damage on Razuvious. Don't kill the Understudies you still need.",
    abilities = {
        A(55470, "tank", "Massive hit that lowers the target's defense."),
        A(55543, "healer", "Damages and burns mana of players near him. Keep range."),
        A(55550, "healer", "Bleed on a random player."),
        A(55520, "important", "Use the crystal to control an Understudy so it can tank him."),
    },
}
T.Naxx80Gothik = {
    summary = "The raid splits into the living side and the dead side, with the gate closed between them. Living trainees, death knights and riders come in waves on the living side; when they die, their spectral versions appear on the dead side, so both sides must keep up. After about four minutes Gothik teleports between sides, and later the gate opens and the whole raid kills him. He casts Harvest Soul on everyone, which stacks and lowers stats.",
    tank = "A tank on each side. Riders and their spectral versions hit hardest; pick them up first.",
    healer = "Keep healers on both sides. Harvest Soul stacks up over the boss phase, so kill him fast.",
    dps = "Living side: don't kill faster than the dead side can handle. Kill riders and knights first. Interrupt Gothik's Shadow Bolt.",
    abilities = {
        A(28679, "healer", "Stacking shadow debuff on everyone that lowers all stats."),
        A(29317, "interrupt", "Shadow bolt on his target."),
        A(nil, "important", "Living adds come on one side; their spectral copies appear on the other.", "Two Sides", "Spell_Shadow_RaiseDead"),
        A(27831, "healer", "Living riders: shadow bolt volley on the living side."),
        A(56408, "deadly", "Spectral death knights: whirlwind around them. Melee step out."),
        A(27989, "healer", "Spectral trainees: arcane explosion around them. Kill them with area damage."),
        A(55648, "dps", "Spectral riders frenzy and drain life. Kill them first on the dead side."),
    },
}
T.Naxx80FourHorsemen = {
    summary = "Four horsemen in the corners. Each one stacks its own mark on everyone nearby; every mark deals damage, and the damage grows with each stack. Tanks rotate between bosses before their marks get too high. Most raids kill the front two (Thane Korth'azz and Baron Rivendare) first while the back two are tanked at their corners. Lady Blaumeux and Sir Zeliek cast spells at their target; if nobody is in range, they hit the whole raid instead, so keep someone at each back corner. Berserk after 10 minutes.",
    tank = "Rotate bosses in an agreed order at about 3 marks. Back bosses need a tank in range at all times (ranged can do it in 10-man).",
    healer = "Damage climbs with mark stacks. Spread healers to cover every corner, and rotate with the tanks.",
    dps = "Move out of Blaumeux's void zones. Spread near Zeliek so Holy Wrath doesn't chain. Melee move together on the front bosses.",
    abilities = {
        A(28832, "important", "Each horseman marks players near it. Every stack hurts more. Rotate before it gets high."),
        A(28884, "tank", "Korth'azz: meteor whose damage is split among players near the target. Stack."),
        A(28882, "tank healer", "Rivendare: shadow damage and a damage over time on the tank."),
        A(28863, "deadly", "Blaumeux: void zone under a player. Move out."),
        A(57381, "important", "Blaumeux: hits the raid if no player is in her range."),
        A(28883, "healer", "Zeliek: holy chain that jumps between close players. Spread."),
        A(57377, "important", "Zeliek: hits the raid if no player is in his range."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.Naxx80Sapphiron = {
    summary = "Frost Aura damages everyone all fight; frost resistance helps. Ground phase: Cleave and Tail Sweep, Life Drain on several players (a curse, remove it) and Blizzards that wander the room. Every 45 seconds he flies: Icebolt encases several players in ice blocks, then Frost Breath kills anyone not behind a block. Hide behind an ice block from his point of view. Below 10% he stops flying. Berserk after 15 minutes.",
    tank = "Hold him facing away from the raid so cleave and tail hit only the tank.",
    healer = "Life Drain is a curse; decurse fast. Heal everyone up before the air phase, since the ice-blocked players can't be healed.",
    dps = "Stand at his sides, out of the Blizzards. In the air phase, hide behind an ice block and stay there until the breath lands.",
    abilities = {
        A(28531, "healer", "Frost damage to everyone, all fight."),
        A(28542, "curse healer", "Drains health from several players. Remove it."),
        A(28560, "deadly", "A wandering blizzard. Stay out."),
        A(55697, "important", "Knocks back anyone behind him."),
        A(28526, "important", "In the air: encases several players in ice."),
        A(28524, "deadly", "Frost breath that kills anyone not hidden behind an ice block."),
        A(26662, "enrage", "Berserk after 15 minutes."),
    },
}
T.Naxx80KelThuzad = {
    summary = "Phase 1 (just under 4 minutes): waves of skeletons, abominations and soul weavers come from the alcoves; tanks and area damage handle them in the middle. Phase 2: Kel'Thuzad himself. Interrupt his single-target Frostbolt, move out of Shadow Fissure at once, run away from others with Detonate Mana, and heal Frost Blast targets quickly. In 25-man Chains of Kel'Thuzad mind controls players. Phase 3 at 45%: Guardians of Icecrown join (two in 10-man, more in 25-man); tank them or shackle them.",
    tank = "Phase 1: pick up abominations. Phase 3: pick up the guardians; their Mortal Wound stacks and they frenzy at 35%.",
    healer = "Frost Blast freezes a few players and drains a share of their health; heal them right away. Keep healing range spread.",
    dps = "Interrupt Frostbolt in a rotation. Detonate Mana targets run out. Shackle Undead on guardians in phase 3.",
    abilities = {
        H("Kel'Thuzad"),
        A(28478, "interrupt", "Strong frostbolt on his target. Interrupt it."),
        A(28479, "healer", "Frostbolts at many players."),
        A(27810, "deadly", "A void opens under a player and erupts after a few seconds. Move at once."),
        A(27819, "magic", "Burns the target's mana and damages players near them. Run away."),
        A(27808, "healer", "Freezes a few players and deals damage based on their max health."),
        A(28410, "important", "25-man: mind controls several players. Crowd control them."),
        H("Guardian of Icecrown"),
        A(28467, "tank", "Stacking healing reduction on the tank."),
        A(28468, "enrage", "Frenzy at 35% health."),
        A(28498, "enrage", "Kel'Thuzad: berserk after 15 minutes."),
    },
}

-- Onyxia's Lair
T.Onyxia_1 = {
    summary = "Phase 1 (to 65%): tank her at the back of the room with her side to the raid; her front breathes fire and her tail knocks players into the whelp caves. Phase 2 (65% to 40%): she flies, casts Fireballs at random players and sometimes Deep Breath across the room; move out of the line she faces. Whelps pour out of the side caves and Onyxian Lair Guards drop in; kill them. Phase 3: she lands, Bellowing Roar fears the raid and lava erupts from cracks in the floor; whelps keep coming.",
    tank = "Phase 1: face her away. Phase 2: pick up Lair Guards and whelps. Phase 3: grab her quickly and use fear protection.",
    healer = "Fireballs splash nearby players in phase 2; spread out. Fear Ward, Tremor Totem or Berserker Rage help in phase 3.",
    dps = "Stay at her sides, never front or tail. Phase 2: kill whelps and guards, then hit her. Ranged spread for Fireballs.",
    abilities = {
        A(18435, "deadly", "Fire breath in front of her."),
        A(68867, "important", "Tail sweep that knocks back players behind her."),
        A(68868, "tank", "Cleave in front of her."),
        A(18500, "tank", "Wing buffet that knocks back and drops threat."),
        A(18392, "healer", "Phase 2: fireballs at random players that splash nearby."),
        A(18351, "deadly", "Phase 2: deep breath across the room. Get out of the line she faces."),
        A(68968, "dps", "Phase 2: Onyxian Lair Guards join. Tank and kill them."),
        A(68958, "healer", "Lair Guard: fire nova around it."),
        A(18431, "important", "Phase 3: fears everyone. Lava erupts from the floor right after."),
    },
}

-- The Obsidian Sanctum
T.Sartharion = {
    summary = "Sartharion fights in a lava room where waves of Flame Tsunami cross the floor; move to the side of the room the wave isn't heading for. Lava Strike rains fire under players. Three drakes guard the room: Tenebron, Shadron and Vesperon. Each living drake joins the fight on a timer and gives him a buff, so most groups kill them first. Leaving them alive is the hard mode (1, 2 or 3 drakes). Each drake opens a portal into the twilight realm, where a team must kill its eggs or acolyte. At 30% he goes berserk if drakes are still alive.",
    tank = "Face Sartharion and the drakes away from the raid; their tails hit behind them. Each drake needs its own tank.",
    healer = "Flame Tsunami and Lava Strike spike the raid. In the twilight realm, the team there needs a healer.",
    dps = "Stay at his side. Move away from the tsunami early. Send a team into the twilight portal for eggs or the acolyte.",
    abilities = {
        H("Sartharion"),
        A(56908, "deadly", "Fire breath in front of him."),
        A(56910, "important", "Knocks back players behind him."),
        A(57492, "deadly", "Lava waves cross the room. Move to the safe side before they reach you."),
        A(57571, "important", "Fire strikes the ground under random players and spawns lava blazes."),
        A(61632, "enrage", "At 30%, berserk if any drake is still alive."),
        A(60639, "enrage", "Each drake that dies raises his damage."),
        H("Drakes"),
        A(61248, "dps", "Tenebron: eggs in the twilight realm hatch into whelps. Kill the eggs."),
        A(58105, "important", "Shadron: an acolyte in the twilight realm makes Sartharion immune. Kill it."),
        A(61251, "important", "Vesperon: an acolyte makes players take damage when they deal damage. Kill it."),
        A(57579, "deadly", "Drakes: shadow fissure under a player. Move out."),
        A(57570, "tank", "Drakes: shadow breath in front."),
    },
}

-- The Eye of Eternity
T.Malygos = {
    summary = "Phase 1 (to 50%): tank Malygos while Power Sparks float toward him; kill each spark away from him so it drops a pool that boosts the raid's damage, never letting one reach him. Vortex lifts the raid into the air and spins it. Phase 2: he flies above the platform and Nexus Lords and Scions of Eternity attack on hover disks; kill the scions to take their disks. Hide inside Arcane Overload bubbles when he Deep Breathes. Phase 3: the platform breaks and everyone rides red drakes, using drake abilities to fight him in the sky.",
    tank = "Phase 1: turn him so Arcane Breath only hits you. Phase 2: tank the Nexus Lords.",
    healer = "Arcane Storm and Vortex hit everyone in phase 1. Phase 3: drakes heal with Revivify and Life Burst.",
    dps = "Kill Power Sparks away from him and stand in their pool. Phase 2: scions first, then lords. Phase 3: build combo points with Flame Spike, spend them on Engulf in Flames.",
    abilities = {
        H("Phase 1"),
        A(56272, "deadly", "Arcane breath in front of him."),
        A(61693, "healer", "Arcane missiles at several players."),
        A(56237, "important", "Lifts everyone and spins them for damage. Heal through it."),
        A(56152, "dps", "A spark that reaches him buffs his damage. Kill sparks away from him."),
        H("Phase 2"),
        A(56430, "important", "A bubble on the ground that protects from Deep Breath. Get inside."),
        A(56505, "deadly", "Deep breath across the platform. Stand in a bubble."),
        A(57058, "interrupt", "Nexus Lord: arcane shock on its target."),
        A(56397, "dps", "Scion of Eternity: arcane barrage. Kill it to use its disk."),
        H("Phase 3: drakes"),
        A(56091, "dps", "Drake attack that builds combo points."),
        A(56092, "dps", "Spends combo points on fire damage over time."),
        A(57090, "healer", "Heal over time on a drake. Stacks."),
        A(57108, "important", "Shield that cuts damage taken. Use before Surge of Power."),
        A(57430, "deadly", "A static field in the sky. Fly out of it."),
        A(57407, "deadly", "Surge of Power on a drake. Use Flame Shield."),
        A(64238, "enrage", "Berserk after the time limit."),
    },
}

-- The Ruby Sanctum
T.Halion = {
    summary = "Phase 1 (to 75%): Halion in the physical realm. Meteor Strike marks a spot, lands, and sends fire spreading outward in four lines; move away. Fiery Combustion marks a player who runs out before it is dispelled or ends, leaving a fire pool that grows with how long it lasted. Phase 2 (to 50%): he moves to the twilight realm; take the portal. Two orbs connected by the Twilight Cutter beam rotate around the room; stay out of the beam. Soul Consumption works like Combustion with shadow pools. Phase 3: he is in both realms at once and their damage is compared; keep both realms' damage even. Berserk after 8 minutes.",
    tank = "Tank him with his breath and tail away from the raid in both realms.",
    healer = "Combustion and Consumption tick hard on the marked player. Phase 3: split healers between realms.",
    dps = "Run out when marked. Watch the Twilight Cutter. In phase 3 follow the corporeality call: slow down in the realm that's ahead.",
    abilities = {
        H("Physical realm"),
        A(74525, "deadly", "Flame breath in front."),
        A(74531, "important", "Tail lash behind him."),
        A(74637, "deadly", "Meteor that lands on a marked spot and spreads fire outward. Move away."),
        A(74562, "important magic", "Mark that leaves a fire pool when dispelled or expired. Run out first."),
        H("Twilight realm"),
        A(74806, "deadly", "Dark breath in front."),
        A(74792, "important magic", "Mark that leaves a shadow pool. Run out first."),
        A(74768, "deadly", "A beam rotating between two orbs. Stay out of it."),
        H("Phase 3"),
        A(74826, "important", "Damage in each realm is compared. The realm that deals more makes him take and deal more there."),
    },
}

-- Trial of the Crusader
T.TrialoftheCrusaderNorthrendBeasts = {
    summary = "Three beast encounters in a row. Gormok the Impaler throws snobolds onto players; they stun and hit their target, so kill them. The worms Acidmaw and Dreadscale take turns being stationary and mobile. Acidmaw's Paralytic Toxin slows and finally paralyzes its target; Dreadscale's Burning Bile on a player removes toxin from those near them, so bile and toxin targets meet up. Kill both worms close together, since the survivor enrages. Icehowl knocks everyone down with Massive Crash, then charges a player: run sideways. If he hits the wall he is stunned and takes extra damage; if he hits a player he enrages.",
    tank = "Gormok: swap on Impale stacks. Worms: one tank each, face the stationary worm away. Icehowl: run during Trample too.",
    healer = "Snobolds and Fire Bomb puddles spike damage. Burning Bile hurts its carrier. Icehowl's Whirl hits everyone.",
    dps = "Kill snobolds on Gormok. Balance worm damage. During Icehowl's charge, run sideways, then burst while he is stunned.",
    abilities = {
        H("Gormok the Impaler"),
        A(66331, "tank", "Stacking bleed on the tank. Swap."),
        A(67648, "important", "Damages nearby players and interrupts casting."),
        A(66406, "dps", "Throws a snobold onto a player. Kill it."),
        A(66313, "deadly", "Snobolds throw fire bombs on the ground. Move out."),
        H("Acidmaw and Dreadscale"),
        A(66824, "important", "Acidmaw: toxin that slowly paralyzes. Get to a Burning Bile player."),
        A(66879, "important", "Dreadscale: burning bile. It clears toxin from players near you."),
        A(66880, "tank", "Acid spit from the stationary worm."),
        A(66821, "deadly", "Mobile Dreadscale: molten spew in front of it."),
        A(68335, "enrage", "The second worm enrages when the first dies."),
        H("Icehowl"),
        A(66770, "tank", "Head butt that stuns the tank."),
        A(66688, "deadly", "Frost breath in front that freezes."),
        A(67345, "healer", "Whirl that damages and knocks back everyone near him."),
        A(66683, "important", "Knocks everyone down before Trample."),
        A(66734, "deadly", "Charges the marked spot. Run sideways."),
        A(66758, "dps", "Stunned after hitting the wall. Takes extra damage."),
        A(66759, "enrage", "If Trample hits a player he enrages."),
    },
}
T.TrialoftheCrusaderLordJaraxxus = {
    summary = "Interrupt Fel Fireball every time. A player with Legion Flame runs away from the raid; fire trails behind them. Incinerate Flesh puts a large healing absorb on a player: heal it away before it ends or it explodes as Burning Inferno on the whole raid. He gains stacks of Nether Power; purge or spellsteal them. He opens Nether Portals that bring a Mistress of Pain and Infernal Volcanoes that release fel infernals. Berserk after 10 minutes.",
    tank = "Main tank on Jaraxxus. Off-tank picks up each Mistress of Pain; Shivan Slash hits hard.",
    healer = "Heal through Incinerate Flesh's absorb fast. Fel Lightning chains between close players.",
    dps = "Interrupt Fel Fireball. Purge Nether Power. Kill portals and volcanoes, or the adds they make.",
    abilities = {
        A(66532, "interrupt", "Fel fire on the tank. Interrupt it."),
        A(66528, "healer", "Fel lightning that jumps between players."),
        A(66237, "healer important", "Absorbs healing on a player. If not healed off, it burns the whole raid."),
        A(66197, "important", "Flames follow the player. Run away from the raid."),
        A(66228, "magic", "Stacking power buff. Purge or spellsteal it."),
        A(66269, "dps", "Nether portal that summons a Mistress of Pain."),
        A(66258, "dps", "Infernal volcano that releases infernals."),
        A(66378, "tank", "Mistress of Pain: heavy slash on her tank."),
        A(66283, "important", "Mistress of Pain: throws a player and stuns them."),
        A(66336, "heroic interrupt", "Mistress of Pain: a kiss that locks out the next spell cast. Stop casting."),
        A(66494, "deadly", "Infernals leave fel streaks. Move out."),
        A(64238, "enrage", "Berserk after 10 minutes."),
    },
}
T.TrialoftheCrusaderFactionChampions = {
    summary = "A PvP-style fight against healers and damage dealers of the other faction. They use crowd control, trinkets and dispels like players and switch targets often. Use your own crowd control, interrupt heals, purge their shields and buffs, and kill one healer at a time. Area damage is weak here: they take much less of it. Their warriors and death knights hit casters, so peel for healers.",
    tank = "Hold and control the melee champions. Disarm or stun warriors and rogues when they go for healers.",
    healer = "Dispel crowd control fast, especially on other healers. Expect sudden burst on whoever they focus.",
    dps = "Focus one target together. Interrupt heals; purge shields. Switch off Divine Shield and Ice Block targets.",
    abilities = {
        A(66104, "interrupt", "Priest: fast heal."),
        A(66055, "interrupt", "Shaman: big heal."),
        A(66112, "interrupt", "Paladin: big heal."),
        A(66066, "interrupt", "Druid: heal."),
        A(66010, "magic", "Paladin: immune bubble. Switch target or Mass Dispel."),
        A(65543, "important", "Priest: fears nearby players."),
        A(65801, "magic", "Mage: polymorph. Dispel it."),
        A(65809, "magic", "Warlock: fear. Dispel it."),
        A(65947, "deadly", "Warrior: bladestorm. Move away."),
        A(65983, "important", "Shaman: Heroism or Bloodlust on the champions. Purge or survive it."),
        A(68595, "important", "They take much less area damage."),
    },
}
T.TrialoftheCrusaderTwinValkyrs = {
    summary = "Two Val'kyr: Fjola Lightbane (light) and Eydis Darkbane (dark). Click a portal to take light or dark essence; your essence makes you hurt the twin of the other color more. Light and dark orbs roam the room: touch orbs of your own color to gain Empowered stacks, and avoid the other color. When a twin casts her vortex, have that twin's essence. When a twin shields herself and casts Twin's Pact, break the shield and interrupt the heal. In heroic, Touch of Light and Touch of Darkness debuff players who must match their essence to it.",
    tank = "One tank for each twin, each with the essence that hurts that twin.",
    healer = "Vortex on the wrong essence and the shield phase are the big damage moments. Watch players with Touch debuffs in heroic.",
    dps = "Switch essence for a vortex if needed. Break the shield together and interrupt Twin's Pact.",
    abilities = {
        A(65686, "important", "Light essence: resist light, deal more damage to the dark twin."),
        A(65684, "important", "Dark essence: resist dark, deal more damage to the light twin."),
        A(65724, "dps", "Touching orbs of your own color gives stacking damage."),
        A(66046, "deadly", "Light vortex. Only safe with light essence."),
        A(66058, "deadly", "Dark vortex. Only safe with dark essence."),
        A(65876, "interrupt important", "Light twin shields herself and heals. Break the shield, then interrupt."),
        A(65875, "interrupt important", "Dark twin shields herself and heals. Break the shield, then interrupt."),
        A(67297, "heroic", "Touch of Light: hurts unless you have light essence. Switch."),
        A(67282, "heroic", "Touch of Darkness: hurts unless you have dark essence. Switch."),
        A(64238, "enrage", "Berserk after 8 minutes (6 in heroic)."),
    },
}
T.TrialoftheCrusaderAnubarak = {
    summary = "Phase 1: tank Anub'arak while Nerubian Burrowers spawn; tanks hold them on Permafrost patches (made by shooting down frost spheres), which stops them from burrowing to heal. Phase 2: he submerges, swarm scarabs attack, and Pursuing Spikes chase one player; that player runs over a Permafrost patch to break the spike. Phase 1 and 2 alternate. Phase 3 at 30%: Leeching Swarm drains everyone and heals him, so burn him down. In heroic, burrowers keep coming in phase 3 and nobody can be resurrected.",
    tank = "Swap on Freezing Slash. Off-tank holds burrowers on Permafrost and keeps them apart from each other.",
    healer = "Penetrating Cold hits random players. Phase 3 is very heavy: use cooldowns early.",
    dps = "Shoot frost spheres down where Permafrost is needed. Kill burrowers on it. Interrupt their Shadow Strike in heroic.",
    abilities = {
        A(66012, "tank", "Freezes the tank in place."),
        A(66013, "healer", "Frost damage over time on several players."),
        A(66193, "important", "Frost sphere remains on the ground. It stops burrowers and spikes."),
        A(66332, "dps", "Nerubian Burrowers join the fight."),
        A(66128, "important", "Burrowers grouped together gain damage. Keep them apart."),
        A(66134, "heroic interrupt", "Burrower: big shadow strike. Interrupt it."),
        A(65919, "deadly", "Phase 2: spikes chase a player. Run over Permafrost."),
        A(65774, "dps", "Phase 2 scarabs: stacking armor debuff. Kill them."),
        A(66118, "deadly", "Phase 3: drains everyone and heals him. Burn him."),
        A(26662, "enrage", "Berserk after the time limit."),
    },
}

-- Ulduar
T.UlduarLeviathan = {
    summary = "A vehicle fight. Siege Engines ram him and interrupt Flame Vents with Electroshock; Demolishers hurl pyrite barrels (fuel for everyone) and boulders, and can throw their passenger onto Leviathan; Choppers lay tar and pick up pyrite. Leviathan pursues one vehicle at a time, which must run away. Passengers thrown up kill his four turrets, which overloads him: Systems Shutdown stuns him and he takes extra damage for 20 seconds. Every tower of the Storm Peaks left standing on the way in adds a hard mode ability.",
    tank = "Siege Engine drivers take the hits: Electroshock every Flame Vents cast and ram during Systems Shutdown. Steam Rush away when pursued.",
    healer = "Vehicles repair at the pyrite. Siege Engine passengers protect the vehicle; keep everyone fueled.",
    dps = "Demolishers keep pyrite flowing and Hurl Boulder. When launched, kill the turrets fast and jump back down.",
    abilities = {
        H("Flame Leviathan"),
        A(62374, "important", "Chases one vehicle. That vehicle must run."),
        A(62396, "interrupt deadly", "Fire vents around him that damage and silence vehicles. Siege Engines interrupt with Electroshock."),
        A(62400, "healer", "Rockets at vehicles."),
        A(62376, "tank", "Ram on a vehicle in front of him."),
        A(62475, "important dps", "After his turrets die: stunned and takes extra damage."),
        H("Your vehicles"),
        A(62522, "interrupt", "Siege Engine: interrupts Flame Vents."),
        A(62490, "important", "Demolisher: throws pyrite that fuels nearby vehicles and burns Leviathan."),
        A(62324, "dps", "Demolisher: launches its passenger onto Leviathan to kill the turrets."),
        A(62286, "important", "Chopper: tar that slows Leviathan."),
        H("Hard mode towers"),
        A(62533, "heroic", "Tower of Frost: Hodir's Fury freezes vehicles."),
        A(62909, "heroic", "Tower of Flame: Mimiron's Inferno leaves a trail of fire."),
        A(62911, "heroic", "Tower of Storms: Thorim's Hammer strikes the ground."),
        A(62906, "heroic", "Tower of Life: Freya's Ward summons adds."),
    },
}
T.UlduarIgnis = {
    summary = "Ignis activates an Iron Construct every 30 seconds or so, and each living construct makes him stronger. The off-tank drags constructs through the Scorch fire until Heat stacks turn them Molten, then pulls them into one of the water pools so they become Brittle, then a big hit shatters them, which also damages other constructs nearby. Slag Pot grabs a player and burns them for several seconds. Flame Jets hits everyone and interrupts casting. Berserk after 10 minutes.",
    tank = "Main tank turns Scorch away from the raid. Off-tank kites constructs through Scorch, then into the water.",
    healer = "Slag Pot target takes heavy fire damage for 10 seconds. Stop casting before Flame Jets or lose the spell.",
    dps = "Burst Brittle constructs right away to shatter them. Stay out of Scorch and Scorched Ground.",
    abilities = {
        A(62680, "important", "Flames around him that interrupt and damage. Don't be mid-cast."),
        A(62546, "tank", "Fire in front of him that leaves burning ground. Constructs heat up in it."),
        A(62717, "healer", "Puts a player in a slag pot and burns them."),
        A(62488, "dps", "Activates an Iron Construct."),
        A(62373, "important", "Construct: Molten after enough heat. Pull it into water."),
        A(62382, "dps", "Construct: Brittle after the water. A big hit shatters it."),
        A(64473, "enrage", "Each living construct raises his damage."),
        A(64238, "enrage", "Berserk after 10 minutes."),
    },
}
T.UlduarRazorscale = {
    summary = "Razorscale flies over the arena and breathes fireballs and Devouring Flame while Dark Rune dwarves come up from mole machines: kill the Guardians, Watchers and Sentinels. Engineers rebuild the harpoon turrets; when they are ready, fire them to chain her to the ground, then burst her. When she breaks free she breathes and knocks everyone back with Wing Buffet. At 50% she stays on the ground for good: Fuse Armor stacks on the tank and Flame Buffet hits the raid.",
    tank = "Air phase: pick up the dwarf adds. Ground phase: swap on Fuse Armor stacks; don't get fused at 5 stacks.",
    healer = "Devouring Flame on the ground hurts a lot; get players out. Flame Buffet ramps up in the last phase.",
    dps = "Kill Sentinels and Watchers first, then the Guardians. Burst her while chained. Interrupt Watchers' Lightning Bolt.",
    abilities = {
        A(63236, "deadly", "Flame on the ground. Move out at once."),
        A(63815, "healer", "Fireball at a random player while she flies."),
        A(63317, "deadly", "Flame breath when she is grounded."),
        A(62666, "important", "Knocks everyone back when she takes off."),
        A(64821, "tank", "Stacking armor and speed reduction. At 5 stacks the tank is fused. Swap."),
        A(64016, "healer", "Last phase: stacking fire damage on the whole raid."),
        A(63809, "interrupt", "Dark Rune Watcher: lightning bolt."),
        A(63808, "deadly", "Dark Rune Sentinel: whirlwind. Melee step out."),
        A(47008, "enrage", "Berserk after 10 minutes."),
    },
}
T.UlduarDeconstructor = {
    summary = "Searing Light and Gravity Bomb mark players, who run away from the raid until the debuff ends. Tympanic Tantrum hits everyone for a while; heal through it. At 75%, 50% and 25% his heart is exposed for a short time and takes extra damage, while scrapbots, pummellers and boombots come out of the scrap piles. Scrapbots that reach him heal him. Destroying the heart enables hard mode: he heals to full, Searing Light leaves Life Sparks and Gravity Bomb leaves void zones.",
    tank = "Main tank holds XT. Off-tanks pick up the Pummellers.",
    healer = "Tantrum and marked players keep raid damage high. Marked players take heavy damage over time.",
    dps = "Burst the heart while it is exposed. Kill Scrapbots before they reach him and Boombots away from the raid.",
    abilities = {
        A(63018, "important", "Damages around a marked player. Run away from the raid."),
        A(63024, "important", "Bomb on a marked player that pulls in and damages others. Run away."),
        A(62776, "healer", "Damages everyone for a while."),
        A(63849, "dps", "The heart is exposed and takes extra damage."),
        A(62832, "dps", "Scrapbots repair him if they reach him. Kill them."),
        A(65737, "heroic", "Hard mode: the heart was destroyed. He gains health and damage, and his bombs leave adds and void zones."),
        A(64210, "heroic", "Hard mode: Searing Light leaves a Life Spark. Tank and kill it."),
        A(64203, "heroic deadly", "Hard mode: Gravity Bomb leaves a void zone. Stay out."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.UlduarIronCouncil = {
    summary = "Three bosses at once: Steelbreaker, Runemaster Molgeim and Stormcaller Brundir. When one dies, the others heal to full and gain a new ability, so the kill order sets the difficulty. The easy order is Brundir, Molgeim, Steelbreaker; killing Steelbreaker last is the hard mode and gives the best loot. Stand in Rune of Power, move out of Rune of Death, and run far away from Brundir when he casts Overload. Berserk after 15 minutes.",
    tank = "One tank each for Steelbreaker and Molgeim, standing in Rune of Power. Brundir is held by interrupts or a ranged tank.",
    healer = "Dispel Fusion Punch from the tank. High Voltage hurts the whole raid all fight.",
    dps = "Interrupt Chain Lightning and Lightning Whirl. Purge or spellsteal Shield of Runes. Run from Overload and Tendrils.",
    abilities = {
        H("Steelbreaker"),
        A(61903, "tank magic", "Heavy punch that leaves a dispellable burn on the tank."),
        A(61890, "healer", "Damage to the whole raid every few seconds, all fight."),
        A(61911, "important", "After one death: lightning on a random player and those near them."),
        A(64637, "tank deadly", "After two deaths: stacking debuff on the tank. Swap before it kills them."),
        A(61902, "enrage", "Every player death gives him a damage buff."),
        H("Runemaster Molgeim"),
        A(62274, "magic", "Shield that absorbs damage. Purge or spellsteal it."),
        A(61973, "important", "A rune that raises damage dealt. Stand in it with the bosses."),
        A(62269, "deadly", "After one death: a rune that deals shadow damage. Move out."),
        A(62273, "dps", "After two deaths: lightning elementals that explode on contact."),
        H("Stormcaller Brundir"),
        A(61879, "interrupt", "Lightning that jumps between players."),
        A(61869, "deadly", "Lightning explosion around him after a cast. Run far away."),
        A(61915, "interrupt", "After one death: spinning lightning around him."),
        A(61887, "deadly", "After two deaths: he flies up and chases players with lightning. Run."),
        A(47008, "enrage", "Berserk after 15 minutes."),
    },
}
T.UlduarKologarn = {
    summary = "Kologarn stays in place with two huge arms. Someone must be in melee range at all times or he breathes on the raid. Killing an arm damages him and drops rubble adds; arms regrow after a while. The right arm grabs players with Stone Grip: damage the arm to free them. The left arm's Arm Sweep sends a shockwave. Focused Eyebeam fixes two beams on a player who walks them away from the raid. When both arms are gone he casts Stone Shout on everyone. Berserk after 8 minutes.",
    tank = "Two tanks swap after Overhead Smash. Stay in melee range or he breathes on the raid.",
    healer = "Gripped players take heavy damage until freed. Arm Sweep and Stone Shout hit everyone.",
    dps = "Damage the right arm to free gripped players. Kill rubble with area damage. Walk Eyebeams away from others.",
    abilities = {
        A(63356, "tank", "Huge smash on the tank."),
        A(63573, "tank", "Weaker smash after one arm is lost."),
        A(62030, "deadly", "Breath on the raid if nobody is in melee range."),
        A(62166, "important dps", "Right arm grips players. Damage the arm to free them."),
        A(63766, "healer", "Left arm shockwave on the raid."),
        A(63347, "deadly", "Two beams follow a player. Walk them away from others."),
        A(63818, "dps", "Rubble from a dead arm attacks the raid."),
        A(63716, "healer", "Raid damage while both arms are gone."),
        A(64238, "enrage", "Berserk after 8 minutes."),
    },
}
T.UlduarAuriaya = {
    summary = "Auriaya comes with Sanctum Sentries; kill them first, since they buff each other with Strength of the Pack. Sonic Screech splits its damage among everyone in front of her, so most of the raid stacks in front to share it. Terrifying Screech fears the raid and is followed by Sentinel Blast, which must be interrupted. Guardian Swarm sends cats after a random player. After about a minute the Feral Defender joins: it has nine lives and leaves a void pool every time it dies. Berserk after 10 minutes.",
    tank = "Hold Auriaya with the sentries at the start. Later, pick up the Feral Defender and move it off its void pools.",
    healer = "Fear protection helps. Swarm cats and Rip Flesh bleeds need spot healing.",
    dps = "Stand in front for Sonic Screech. Interrupt Sentinel Blast. Kill the Defender away from where it last died.",
    abilities = {
        A(64422, "important", "Damage split among everyone in front of her. Share it."),
        A(64386, "healer", "Fears everyone nearby."),
        A(64389, "interrupt", "Shadow damage to everyone, cast right after the fear."),
        A(64396, "dps", "Summons cats on a random player."),
        A(64449, "dps important", "The Feral Defender joins. It revives several times."),
        A(64478, "important", "Feral Defender: pounces a random player."),
        A(64375, "tank", "Sentries: bleed on the tank."),
        A(64369, "dps", "Sentries buff each other while close. Kill them first."),
        A(47008, "enrage", "Berserk after 10 minutes."),
    },
}

T.UlduarHodir = {
    summary = "Biting Cold stacks on anyone who stands still, so keep moving a little or jump. Icicles fall all fight. Before Flash Freeze, icicles leave Snowdrifts: stand in one or be frozen in an ice block (and killed if you are already frozen). Free the NPC helpers from their ice blocks; their buffs are a big part of your damage: the mage's Toasty Fire, the shaman's Storm Power cloud, the druid's Starlight and the priest's heals. Frozen Blows makes his attacks hit much harder for a while. Killing him within 3 minutes is the hard mode and keeps the Rare Cache. Berserk after 8 minutes.",
    tank = "Use cooldowns during Frozen Blows. Keep moving to clear Biting Cold.",
    healer = "Biting Cold damage grows fast if people stand still. Frozen Blows is the big tank damage window.",
    dps = "Free NPC helpers. Stand in Toasty Fire and Starlight, take Storm Power. Break frozen players out of ice.",
    abilities = {
        A(62038, "important", "Stacking frost damage that grows while you stay in place. Move or jump."),
        A(61968, "deadly", "Freezes everyone not standing in a snowdrift. Frozen players die."),
        A(62457, "deadly", "Falling icicles. Move out of the shadow on the ground."),
        A(62463, "important", "Snowdrift left before Flash Freeze. Stand in it."),
        A(62469, "magic", "Freezes random players in place. The priest helper dispels it."),
        A(62478, "tank", "His attacks hit much harder for a while."),
        A(62821, "dps", "Mage helper's fire. Stand in it to stop Biting Cold."),
        A(63711, "dps", "Shaman helper's cloud gives a critical strike buff."),
        A(62807, "dps", "Druid helper's starlight gives haste."),
        A(26662, "enrage", "Berserk after 8 minutes."),
    },
}
T.UlduarThorim = {
    summary = "Phase 1: Thorim watches from his balcony and hits players with Stormhammer. Most of the raid kills waves of Dark Rune adds in the arena, while a small team runs the gauntlet tunnel past the Runic Colossus and the Ancient Rune Giant to reach him. Phase 2: he jumps down. Chain Lightning hits groups, Lightning Charge blasts a cone in front of him (keep the raid out of it), and Unbalancing Strike forces tank swaps. Reaching him within 3 minutes is the hard mode: Sif stays and fights too. He berserks if phase 1 takes too long.",
    tank = "Arena: hold the add waves. Gauntlet: tank the Colossus and the Rune Giant. Phase 2: swap after Unbalancing Strike.",
    healer = "Arena adds and gauntlet both need healing. Chain Lightning hurts stacked groups in phase 2.",
    dps = "Arena: kill Acolytes (healers) first and interrupt Evokers. Gauntlet: dodge the Colossus's Runic Smash. Phase 2: stay out of his front.",
    abilities = {
        H("Phase 1"),
        A(62042, "important", "Throws a hammer that stuns a player and those near them."),
        A(62016, "healer", "Charges an orb that strikes players in the arena with lightning."),
        A(62276, "important", "Shielded on the balcony until the gauntlet team arrives."),
        A(62327, "interrupt", "Dark Rune Evoker: lightning on a player."),
        A(62334, "interrupt", "Dark Rune Acolyte: big heal."),
        A(62057, "deadly", "Runic Colossus: smash that runs down one side of the hall."),
        A(62411, "healer", "Ancient Rune Giant: stomp around it."),
        H("Phase 2"),
        A(62131, "healer", "Lightning that jumps between players."),
        A(62130, "tank", "Hits the tank and lowers defense. Swap."),
        A(62279, "deadly", "Blasts a cone toward a charged pillar. Stay out of his front."),
        A(62577, "heroic", "Hard mode: Sif casts blizzards and frost spells. Move out."),
        A(62560, "enrage", "Berserk if phase 1 takes too long."),
    },
}
T.UlduarFreya = {
    summary = "Phase 1: Freya starts with 150 stacks of Attuned to Nature and summons six add waves; each add death removes stacks. Wave types: Detonating Lashers (explode on death), the Ancient Conservator (stand in Healthy Spores to clear its grip) and three elementals (water, storm, snaplasher) that must die within a few seconds of each other or they revive. Sunbeams, and Lifebinder's Gift grows a seed that heals her and her adds; kill it. Phase 2: after the waves she fights alone and drops Nature Bombs. Each Elder left alive on the way in adds a hard mode ability. Berserk after 10 minutes.",
    tank = "Hold Freya and the add waves. In the elemental wave, pick up the Snaplasher and Storm Lasher and keep them near the water spirit.",
    healer = "Spread out for Sunbeam. Nature Bombs and hard mode abilities raise raid damage a lot.",
    dps = "Kill Lifebinder's Gift. Bring all three elementals low, then kill them together. Kill the Conservator inside spores.",
    abilities = {
        A(62519, "important", "Buffs her healing and damage; each add death removes stacks."),
        A(62623, "healer", "Sun beam on a random player and those near them."),
        A(62619, "dps", "A seed that grows and then heals Freya and her adds. Kill it."),
        A(64587, "deadly", "Phase 2: nature bombs fall and explode. Move away."),
        A(62532, "important", "Conservator: slows casting and damage. Stand in a Healthy Spore."),
        A(62589, "deadly", "Conservator: player explodes with nature. Run out."),
        A(62653, "deadly", "Ancient Water Spirit: tidal wave in a line."),
        A(62664, "dps", "Snaplasher gains armor every time it is hit. Burst it down."),
        A(62450, "heroic", "Elder Brightleaf alive: unstable sun beams that heal her."),
        A(62862, "heroic", "Elder Ironbranch alive: roots a player. Kill the roots."),
        A(62437, "heroic interrupt", "Elder Stonebark alive: stuns and interrupts everyone."),
        A(47008, "enrage", "Berserk after 10 minutes."),
    },
}
T.UlduarMimiron = {
    summary = "Four phases. Leviathan Mk II: Plasma Blast hits the tank very hard, Shock Blast hits everyone near him (melee run out), and Proximity Mines cover the floor. VX-001: Rapid Burst hits a player and those near them, and Laser Barrage spins a deadly beam; get behind it. Aerial Command Unit: Bomb Bots chase and explode, Assault Bots drop Magnetic Cores; place a core under the unit to pull it down. Phase 4: all three return together and must die within a few seconds of each other or they repair. Pushing the self-destruct button is the hard mode: fires spread across the room and must be put out with VX-001's Frost Bombs. Berserk after 15 minutes (10 in hard mode).",
    tank = "Leviathan: two tanks swap after Plasma Blast; use cooldowns. Phase 4: keep all three parts close together.",
    healer = "Plasma Blast on the tank needs big heals. Napalm Shell and Rapid Burst spike the ranged.",
    dps = "Run from Shock Blast. Spread for Rapid Burst. Kill Assault Bots and use their cores. Phase 4: balance damage.",
    abilities = {
        H("Leviathan Mk II"),
        A(62997, "tank", "Plasma blast on the tank. Huge damage over a few seconds."),
        A(63631, "deadly", "Shock blast around him. Run out of melee range."),
        A(63027, "deadly", "Mines on the floor. Don't walk over them."),
        A(63666, "healer", "Napalm shell on a ranged player and those near them. Spread."),
        H("VX-001"),
        A(63382, "healer", "Rapid fire on a random player. Spread out."),
        A(63414, "deadly", "Spins up and fires a sweeping laser. Get behind it."),
        A(63036, "deadly", "Rocket strike on a marked spot. Move."),
        H("Aerial Command Unit"),
        A(63689, "healer", "Plasma ball at its target."),
        A(63811, "dps", "Bomb bots chase players and explode. Kill them."),
        A(64436, "important", "Magnetic core from Assault Bots. Place it under the unit to ground it."),
        H("Phase 4 and hard mode"),
        A(64383, "important", "Each part repairs unless all three die close together."),
        A(64561, "heroic deadly", "Hard mode: flames spread across the floor. Frost Bombs put them out."),
        A(64623, "heroic", "Hard mode: VX-001 drops a frost bomb that clears nearby fire."),
        A(64238, "enrage", "Berserk after 15 minutes (10 in hard mode)."),
    },
}
T.UlduarVezax = {
    summary = "Aura of Despair stops mana regeneration for the whole raid. Saronite Vapors appear regularly; killing a vapor releases a cloud that restores mana but deals growing shadow damage, so mana users take a few stacks only. Move away from Shadow Crash. Mark of the Faceless drains health from players near the marked player and heals Vezax, so the marked player runs away. Interrupt Searing Flames every time. Surge of Darkness makes his hits huge: tanks kite or use cooldowns. Hard mode: leave six vapors alive until they merge into a Saronite Animus, then kill it. Berserk after 10 minutes.",
    tank = "Surge of Darkness makes his hits huge. Kite him or use cooldowns.",
    healer = "Use vapors for mana, but not too many stacks. Mark of the Faceless victims need fast heals.",
    dps = "Interrupt Searing Flames in a rotation. Run from Shadow Crash. Marked players move away.",
    abilities = {
        A(62692, "important", "No mana regeneration for the raid."),
        A(63081, "important", "Vapors that restore mana when killed, with stacking shadow damage."),
        A(62660, "deadly", "Shadow crash at a player that leaves a dark pool. Move."),
        A(63276, "important", "Marked player drains health from nearby players. Move away."),
        A(62661, "interrupt", "Fire damage to everyone. Interrupt it."),
        A(62662, "tank", "Big damage boost and slow. Kite him."),
        A(63145, "heroic", "Hard mode: vapors merge into a Saronite Animus. Kill it."),
        A(63364, "heroic", "Hard mode: Vezax shielded while the Animus lives."),
        A(63420, "heroic", "Hard mode: Animus damage on the whole raid."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.UlduarYoggSaron = {
    summary = "Watch your Sanity all fight; refill it at Freya's Sanity Wells and never let it reach zero. Phase 1: Guardians of Yogg-Saron spawn when someone touches the ominous clouds; kill them next to Sara so their Shadow Nova damages her. Phase 2: tentacles spawn and Sara casts Malady of the Mind, Brain Link and Death Rays. Portals open: a team goes into Yogg's brain, kills the illusion's skulls and tentacles, damages the brain, and leaves before Induce Madness. Phase 3: Yogg-Saron himself; turn away from Lunatic Gaze and handle Immortal Guardians. Fewer keepers helping is the hard mode.",
    tank = "Phase 1: guardians. Phase 2: Crusher Tentacles. Phase 3: Immortal Guardians.",
    healer = "Keep Sanity in mind; Malady, Brain Link and Lunatic Gaze drain it. Dispel Corruptor Tentacle effects.",
    dps = "Kill Constrictor Tentacles holding players. Portal team: brain damage, then out in time. Phase 3: look away during Gaze.",
    abilities = {
        A(63050, "important", "At zero Sanity you are mind controlled for the rest of the fight."),
        H("Phase 1"),
        A(62714, "important", "Guardian death explodes and damages Sara. Kill them next to her."),
        A(63038, "healer", "Guardian: shadow volley on nearby players."),
        H("Phase 2"),
        A(63830, "important", "Fears the target and spreads to nearby players."),
        A(63802, "important", "Two players linked; stay close or both take damage and lose Sanity."),
        A(63891, "deadly", "Moving death rays. Avoid them."),
        A(64125, "dps", "Constrictor Tentacle squeezes a player. Kill it."),
        A(64145, "tank", "Crusher Tentacle: drains power. Tank it."),
        A(64059, "deadly", "Brain room: madness when the portal timer ends. Leave in time."),
        H("Phase 3"),
        A(64167, "deadly", "Drains Sanity from anyone facing Yogg-Saron. Turn away."),
        A(64465, "important", "Marks an Immortal Guardian, which heals Yogg-Saron. Bring it low."),
        A(64189, "heroic", "25-man with three or fewer keepers: roar that silences and drains Sanity."),
        A(64166, "enrage", "Berserk after 15 minutes."),
    },
}
T.UlduarAlgalon = {
    summary = "A 6-minute timed fight. Algalon stacks Phase Punch on the tank; at five stacks the tank is phased out, so tanks swap at four. Collapsing Stars lose health over time and create black holes when they die. Living Constellations shoot Arcane Barrage; pull them into a black hole to close both. About every 90 seconds he casts Big Bang: step into a black hole to survive it, then step out. Cosmic Smash hits marked spots after a delay. At 20% the stars stop and black holes release Unleashed Dark Matter.",
    tank = "Swap at four stacks of Phase Punch. Quantum Strike hits very hard.",
    healer = "Big Bang and Cosmic Smash are the big hits. Players in the black hole still need healing.",
    dps = "Kill Collapsing Stars where you want black holes. Pull Constellations into holes. Move from Cosmic Smash.",
    abilities = {
        A(64395, "tank", "Huge strike on the tank."),
        A(64412, "tank", "Stacking debuff; at five the tank is sent away. Swap."),
        A(64443, "deadly", "Kills anyone not inside a black hole."),
        A(62301, "deadly", "Strikes a marked spot after a delay. Move."),
        A(64599, "healer", "Living Constellation: arcane barrage on a player."),
        A(62018, "dps", "Collapsing Star loses health and becomes a black hole when it dies."),
        A(64450, "dps", "At 20%: black holes release dark matter adds."),
        A(64487, "enrage", "Ends the fight after 6 minutes."),
    },
}

-- Icecrown Citadel
T.ICCLordMarrowgar = {
    summary = "Two tanks (three in 25-man) stand in front of Marrowgar to share Bone Slice. Coldflame runs along the floor in a line from a player; step out of it sideways. Bone Spike Graveyard impales random players on spikes: switch to the spikes at once to free them. About every 90 seconds he spins in Bone Storm, moving between players and hitting hard close to him; spread out and keep away from him. In heroic, Bone Spikes keep coming during Bone Storm. Berserk after 10 minutes.",
    tank = "Both (or all three) tanks stay in front of him to split Bone Slice. Pick him up again right after Bone Storm.",
    healer = "Impaled players take damage over time and can't move. Bone Storm hits anyone near his path.",
    dps = "Switch to Bone Spikes immediately. Step out of Coldflame lines. Spread out during Bone Storm.",
    abilities = {
        A(69055, "tank", "Cleaving hit split among the closest players."),
        A(69140, "deadly", "A line of cold fire along the floor. Step out sideways."),
        A(69057, "dps important", "Impales players on spikes. Kill the spike to free them."),
        A(69076, "deadly", "Spins through the room for a while. Stay away from him."),
        A(72705, "deadly", "During Bone Storm, Coldflame comes out in four directions."),
        A(nil, "heroic", "Heroic: Bone Spikes keep coming during Bone Storm.", "Bone Spikes in Bone Storm", "Ability_Warrior_Sunder"),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.ICCLadyDeathwhisper = {
    summary = "Phase 1: Mana Barrier makes all damage drain her mana instead of health. Every minute adds come from the sides and the back: Cult Adherents (casters) and Cult Fanatics (melee). She empowers or reanimates some of them; empowered adds can't be interrupted, reanimated ones are immune to physical or magic damage. Kill the adds while burning her mana. Phase 2 when her mana is gone: tank her, interrupt Frostbolt, and move away from Vengeful Shades. Touch of Insignificance forces tank swaps. Death and Decay all fight. Dominate Mind in 25-man and heroic. In heroic adds keep coming in phase 2. Berserk after 10 minutes.",
    tank = "Phase 1: collect each add wave. Phase 2: swap on Touch of Insignificance stacks.",
    healer = "Remove Curse of Torpor. Necrotic Strike puts a healing absorb on the tanks. Frostbolt Volley in phase 2.",
    dps = "Phase 1: kill adds, then burn her barrier. Spellsteal or purge Shroud of the Occult. Phase 2: interrupt Frostbolt.",
    abilities = {
        H("Lady Deathwhisper"),
        A(70842, "important", "Phase 1: damage is taken from her mana first."),
        A(71001, "deadly", "Death and Decay on the floor. Move out."),
        A(71254, "healer", "Phase 1: shadow bolt on a random player."),
        A(71289, "important", "25-man and heroic: mind controls a player. Crowd control them."),
        A(71420, "interrupt", "Phase 2: big frostbolt. Interrupt it."),
        A(72905, "healer", "Phase 2: frostbolt volley on everyone."),
        A(71204, "tank", "Phase 2: stacking threat reduction. Swap tanks."),
        A(71363, "deadly", "Phase 2: a shade that chases a player and explodes. Move away."),
        H("Cult adds"),
        A(71237, "curse", "Adherent: curse that delays your abilities. Remove it."),
        A(70768, "magic", "Adherent: shield that absorbs damage. Spellsteal or purge."),
        A(70659, "tank", "Fanatic: healing absorb on the tank."),
        A(70670, "tank", "Fanatic: shadow cleave."),
        A(71236, "important", "Adds explode and come back stronger. Stay away from them."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.ICCGunshipBattle = {
    summary = "You fight from your own gunship. Cannon players fire at the enemy ship and use the stronger second shot when heat allows; firing too fast overheats the cannon. Rocket packs let a boarding team jump to the enemy deck, kill the Battle-Mage (who freezes your cannons with Below Zero) and the Sergeants, then jump back. Everyone else kills the boarders that land on your deck. Rocketeers and riflemen or axe throwers on the enemy ship shoot your crew until the cannons kill them.",
    tank = "One tank boards and holds the enemy captain; one stays home for boarding Sergeants and Marines.",
    healer = "Split healers between the home deck and the boarding team. The boarding team takes a lot of damage.",
    dps = "Cannons: don't overheat. Boarding team: Battle-Mage first, then sergeants. Get home before the captain overwhelms you.",
    abilities = {
        A(69705, "important", "The enemy Battle-Mage freezes your cannons. Kill the mage."),
        A(69487, "important", "Cannons overheat if you fire too fast."),
        A(70609, "deadly", "Rocket strikes land on your deck. Move out of the marked spots."),
        A(70162, "healer", "Enemy riflemen shoot players on your deck until the cannons kill them."),
        A(69637, "tank", "Enemy captain gains damage with every hit."),
        A(69652, "deadly", "Sergeants spin on the deck. Move away."),
        A(69651, "tank", "Sergeants: wounding strike on the tank."),
    },
}
T.ICCSaurfang = {
    summary = "Saurfang builds Blood Power from every hit he and his Blood Beasts land. At full power he places Mark of the Fallen Champion on a player; marked players take damage whenever he attacks, and heal him to a large degree if they die. Keep marks low: kill Blood Beasts fast and spread out for Blood Nova. Rune of Blood on the tank makes his hits heal him, so tanks swap. Frenzy at 30%. Berserk after 8 minutes (6 in heroic).",
    tank = "Swap when Rune of Blood lands on you. Off-tank or ranged slow and hold Blood Beasts.",
    healer = "Boiling Blood ticks on random players. Marked players need constant healing; don't let them die.",
    dps = "Slow, stun and kill Blood Beasts quickly. Ranged spread out for Blood Nova.",
    abilities = {
        A(72371, "important", "He gains power from every hit. At full power he marks a player."),
        A(72256, "deadly", "Marked players take damage every time he attacks. Keep them alive."),
        A(72410, "tank", "Rune on the tank; his hits heal him. Swap tanks."),
        A(72385, "healer", "Bleed on random players."),
        A(72380, "important", "Damage to a player and those near them. Spread out."),
        A(72172, "dps", "Summons Blood Beasts that give him power. Kill them."),
        A(72769, "heroic", "Heroic: Blood Beasts gain Scent of Blood. Slow and kite them."),
        A(72737, "enrage", "Frenzy at 30% health."),
        A(26662, "enrage", "Berserk after 8 minutes (6 in heroic)."),
    },
}
T.ICCFestergut = {
    summary = "Festergut inhales the room's blight three times, getting stronger each time. After the third, Pungent Blight hits the whole raid very hard and the cycle restarts. Gas Spores mark a few players; when they explode, players next to them gain Inoculated, which cuts blight damage and stacks up to three. Spread the raid in groups around the spore targets. Vile Gas hits ranged players, so ranged spread. Gastric Bloat stacks on the tank; swap before 10 or it explodes. In heroic Putricide throws Malleable Goo from his balcony. Berserk after 5 minutes.",
    tank = "Swap at about nine stacks of Gastric Bloat.",
    healer = "Pungent Blight is the big hit; use cooldowns then. Vile Gas hits the ranged.",
    dps = "Gather with a spore target when spores land. Ranged keep spread for Vile Gas. Dodge goo in heroic.",
    abilities = {
        A(69165, "important", "Inhales blight. Each inhale raises his damage."),
        A(69195, "deadly healer", "After three inhales, huge damage to everyone."),
        A(72219, "tank", "Stacking debuff on the tank. It explodes at 10. Swap."),
        A(69278, "important", "Spores on players. Stand next to them to gain Inoculated."),
        A(69291, "important", "Less blight damage taken. Up to three stacks."),
        A(69240, "healer", "Gas on random ranged players."),
        A(72296, "heroic deadly", "Heroic: Putricide throws Malleable Goo. Move out."),
        A(47008, "enrage", "Berserk after 5 minutes."),
    },
}
T.ICCRotface = {
    summary = "Mutated Infection marks a player; when it ends or is dispelled, a Little Ooze spawns on them. The infected player runs to the off-tank, who kites the big ooze around the edge of the room, so the little oozes merge into it. A Big Ooze that merges five times starts casting Unstable Ooze Explosion: dodge the splats that fall. Slime Spray is a channeled cone in front of Rotface. Sticky Ooze puddles appear under players, and Ooze Flood puddles come from the pipes at the sides. In heroic Putricide throws Vile Gas from his balcony.",
    tank = "Main tank holds Rotface in the middle. Off-tank kites the oozes around the edge and merges them.",
    healer = "Dispel Mutated Infection once the player is with the off-tank. Radiating Ooze damages everyone near the big ooze.",
    dps = "Move away from Slime Spray. When infected, run to the off-tank. Dodge falling ooze from explosions.",
    abilities = {
        A(69674, "important disease", "When removed, an ooze spawns. Bring it to the big ooze."),
        A(69508, "deadly", "Slime spray in front of him. Move out."),
        A(69774, "important", "Puddle under a player that slows and damages. Move out."),
        A(69788, "important", "Ooze puddles flood from the pipes. Stay out."),
        A(69760, "healer", "Big ooze pulses damage around it."),
        A(69558, "deadly", "Big ooze explodes after merging five times. Dodge the impacts."),
        A(69240, "heroic", "Heroic: Putricide throws Vile Gas on ranged players."),
    },
}
T.ICCPutricide = {
    summary = "Phase 1: Unstable Experiment releases a Volatile Ooze or a Gas Cloud in turn. The ooze roots a player with Volatile Ooze Adhesive and runs to them: everyone stacks on that player to share the explosion. The Gas Cloud chases a player with Gaseous Bloat: that player kites it while others kill it. Slime Puddles grow on the floor. At 80% he uses Tear Gas and drinks a potion. Phase 2 adds Malleable Goo and Choking Gas Bombs. At 35% he turns into an abomination and puts Mutated Plague on tanks; swap often. A player can drink the abomination potion to eat puddles and slow oozes. Heroic: Unbound Plague jumps between players, and he keeps fighting during transitions. Berserk after 10 minutes.",
    tank = "Phase 3: swap on Mutated Plague stacks. Pick up the oozes and gas clouds if needed.",
    healer = "Phase transitions put Tear Gas on everyone; heal up after. Choking Gas Bombs and goo hurt a lot.",
    dps = "Stack with the ooze target. Kite the gas cloud if it chases you. Dodge goo, move out of bombs.",
    abilities = {
        A(70351, "important", "Releases an ooze or a gas cloud."),
        A(70447, "important", "Ooze roots a player and explodes on them. Stack with them."),
        A(70672, "important", "Gas cloud chases a player who must kite it."),
        A(70341, "deadly", "Slime puddles on the floor that grow. Step out."),
        A(71617, "important", "Transition: stuns everyone briefly."),
        A(70852, "deadly", "Phase 2: goo thrown at a spot. Move."),
        A(71255, "deadly", "Phase 2: gas bombs that explode. Move away."),
        A(72451, "tank", "Phase 3: stacking plague. Swap tanks."),
        A(70311, "important", "Abomination potion: eat puddles and slow oozes."),
        A(70911, "heroic", "Heroic: plague that jumps to a nearby player. Pass it on in time."),
        A(47008, "enrage", "Berserk after 10 minutes."),
    },
}
T.ICCCouncil = {
    summary = "The three Blood Princes share one health pool, and only the one with Invocation of Blood takes real damage; it moves to another prince about every 45 seconds, so switch targets. Keleseth casts Shadow Lance and spawns Dark Nuclei; his tank (often a ranged class) collects the nuclei for shadow resistance. Taldaram's Ball of Flame chases a player; the empowered version grows as it travels, so kite it far. Valanar spawns Kinetic Bombs that fall slowly; ranged keep hitting them up. Shock Vortex is a whirlwind; the empowered one hits everyone, so spread. Heroic: Shadow Prison damages you whenever you move. Berserk after 10 minutes.",
    tank = "Keleseth tank collects Dark Nuclei. Two melee tanks on Taldaram and Valanar.",
    healer = "Empowered Shock Vortex and the flame balls are the big damage moments.",
    dps = "Switch to the empowered prince. Hit Kinetic Bombs up. Spread out for Empowered Shock Vortex.",
    abilities = {
        A(70981, "important", "The empowered prince takes full damage. Switch to him."),
        A(71405, "tank", "Keleseth: shadow lance on his target."),
        A(71943, "tank", "Keleseth: dark nuclei that reduce shadow damage. His tank collects them."),
        A(71718, "important", "Taldaram: flame ball that chases a player."),
        A(72040, "deadly", "Taldaram empowered: the ball grows as it moves. Kite it far."),
        A(72080, "dps", "Valanar: bombs fall slowly. Keep hitting them up."),
        A(72037, "deadly", "Valanar: shock vortex. Move out."),
        A(72039, "healer", "Valanar empowered: damage to everyone. Spread out."),
        A(72998, "heroic", "Heroic: moving deals damage."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.ICCLanathel = {
    summary = "She bites a player early on. That player gets a large damage boost, but later Frenzied Bloodthirst forces them to bite someone else within 15 seconds or they are mind controlled. Plan a bite order. Players linked by Pact of the Darkfallen take damage until they gather in one spot. Swarming Shadows trail behind a player; drop them at the edge. Spread for Twilight Bloodbolt. Every two minutes she flies up, fears everyone and showers the room with bloodbolts. Blood Mirror copies damage from the main tank to the off-tank. Berserk after 5 and a half minutes.",
    tank = "Blood Mirror copies damage from the main tank to the off-tank. Both need healing. Delirious Slash bleeds the off-tank.",
    healer = "Air phase and Bloodbolts are the big raid damage. Shroud of Sorrow ticks on everyone all fight.",
    dps = "Follow the bite plan. Stack with your Pact partners. Stay spread for Bloodbolt.",
    abilities = {
        A(71726, "important", "Bites a player and gives them her essence."),
        A(70877, "deadly", "Bite another player within 15 seconds or be mind controlled."),
        A(71340, "important", "Linked players take damage until they stand together."),
        A(71264, "deadly", "Shadows trail a player. Run to the edge and drop them."),
        A(71818, "healer", "Bolts at random players and those near them. Spread out."),
        A(70821, "tank", "Damage to the main tank is copied to the off-tank."),
        A(71623, "tank", "Bleed on the off-tank."),
        A(73070, "important", "Air phase: fears everyone."),
        A(71772, "healer", "Air phase: bolts in every direction."),
        A(70986, "healer", "Shadow damage to everyone, all fight."),
        A(26662, "enrage", "Berserk after 5 and a half minutes."),
    },
}
T.ICCValithria = {
    summary = "A healing fight: heal Valithria Dreamwalker from half health to full while waves of adds attack. If she dies, the raid wipes. Healers enter the dream portals and fly through the green orbs to gain Emerald Vigor, which boosts healing on her. Tanks and damage dealers kill the adds: Suppressers (they lower her healing) and Blazing Skeletons first, Risen Archmages interrupted, abominations and zombies carefully. In heroic the portals hold Nightmare Clouds that hurt, and she takes damage over time.",
    tank = "Pick up abominations and zombies; keep them off the healers. Zombies explode on death.",
    healer = "Enter the portals, collect orbs, then heal Valithria. Keep the tanks alive between portals.",
    dps = "Kill Suppressers and Blazing Skeletons first. Interrupt Archmages' Frostbolt Volley.",
    abilities = {
        A(70873, "important", "Orbs in the dream boost your healing on Valithria."),
        A(70588, "dps important", "Suppressers reduce healing on her. Kill them."),
        A(69325, "deadly", "Blazing Skeleton: fire on the ground."),
        A(70754, "healer", "Blazing Skeleton: fireball on a player."),
        A(70744, "deadly", "Blistering Zombie bursts into acid on death. Stay away."),
        A(70633, "tank", "Abomination: spray in front of it. Rot worms spawn on death."),
        A(70759, "interrupt", "Risen Archmage: frostbolt volley."),
        A(71179, "deadly", "Risen Archmage: void that burns mana. Move out."),
        A(70704, "deadly", "Risen Archmage: frost column. Move."),
        A(71941, "heroic", "Heroic: nightmare clouds in the portals."),
    },
}
T.ICCSindragosa = {
    summary = "Phase 1 on the ground: stand at her side, away from her breath and tail. Unchained Magic makes spellcasters build Instability, which backlashes when it ends; cast in short bursts. Icy Grip pulls everyone in, then Blistering Cold explodes around her: run out at once. Air phase: Frost Beacons mark players who become ice tombs; hide behind the tombs from Frost Bombs, then break the tombs. Phase 3 at 35%: she stays on the ground, Ice Tombs keep coming, and Mystic Buffet stacks magic damage taken; hide behind a tomb to clear it. Berserk after 10 minutes.",
    tank = "Swap when her chilling debuff gets high. Face her away from the raid.",
    healer = "Unchained Magic: heal in bursts with pauses. Frost Aura hurts everyone all fight.",
    dps = "Run out after Icy Grip. Air phase: hide behind tombs. Phase 3: line of sight her with a tomb to reset Mystic Buffet.",
    abilities = {
        A(70084, "healer", "Frost damage to everyone, all fight."),
        A(69649, "deadly", "Frost breath in front of her."),
        A(71077, "important", "Tail smash behind her."),
        A(70109, "tank", "Her attacks chill melee attackers with a stacking debuff."),
        A(69762, "important", "Spells you cast build Instability, which backlashes. Pause casting."),
        A(70117, "important", "Pulls everyone to her. Blistering Cold follows."),
        A(70123, "deadly", "Huge damage near her after Icy Grip. Run out."),
        A(70126, "important", "Marks players to be turned into ice tombs."),
        A(69845, "deadly", "Air phase: bombs. Hide behind an ice tomb."),
        A(70128, "important", "Phase 3: stacking magic damage taken. Hide behind a tomb to reset it."),
        A(26662, "enrage", "Berserk after 10 minutes."),
    },
}
T.ICCLichKing = {
    summary = "Phase 1: kill Shambling Horrors and Drudge Ghouls. Dispel Necrotic Plague when its target stands next to an add, so it jumps there. Transitions at 70% and 40%: Remorseless Winter in the middle; move to the edge, kill Raging Spirits and Ice Spheres, then go back to the middle when Quake starts breaking the edge. Phase 2: Defile grows if anyone stands in it; drop it at the edge. Val'kyr Shadowguards carry players toward the edge; stun, slow and kill them. Phase 3: Harvest Soul sends players into Frostmourne; help Terenas kill the Spirit Warden to get out. Vile Spirits float out and explode. At 10% the fight ends. Heroic: Shadow Traps and Harvest Souls. Berserk after 15 minutes.",
    tank = "Phase 1: Shambling Horrors; face Shockwave away. Phases 2 and 3: swap after every Soul Reaper.",
    healer = "Infest: heal players above 90% to remove it. Defile and Pain and Suffering are the big damage.",
    dps = "Val'kyr first, then Raging Spirits and Vile Spirits, then the boss.",
    abilities = {
        H("Phase 1"),
        A(70541, "healer", "Damage that stops when the player is healed above 90%."),
        A(70337, "important disease", "Jumps when dispelled; dispel it when the target is next to an add."),
        A(72149, "tank", "Shambling Horror: shockwave in front."),
        A(72143, "enrage", "Shambling Horror enrage. Tranquilizing Shot removes it."),
        A(73539, "heroic deadly", "Heroic: shadow traps knock players off the platform."),
        H("Transitions"),
        A(68981, "deadly", "Freezing storm around him. Move to the edge."),
        A(72133, "healer", "Cone of shadow damage at a random player."),
        A(69200, "dps", "Raging Spirits. Kill them."),
        A(69090, "dps", "Ice spheres chase players. Kill them before they reach you."),
        A(72262, "important", "The outer edge breaks. Move back to the middle first."),
        H("Phases 2 and 3"),
        A(72762, "deadly", "Defile grows when anyone stands in it. Drop it at the edge."),
        A(69037, "dps important", "Val'kyr carry players off the platform. Kill them."),
        A(69409, "tank", "Big shadow hit after a delay. Swap tanks."),
        A(70498, "deadly", "Phase 3: spirits float toward players and explode."),
        A(68980, "important", "Phase 3: sends a player into Frostmourne. Help Terenas to get out."),
        A(47008, "enrage", "Berserk after 15 minutes."),
    },
}
