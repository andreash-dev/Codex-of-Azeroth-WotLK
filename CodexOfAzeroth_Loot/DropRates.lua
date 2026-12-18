local _, journal = ...

-- Observed rates from mode-specific Wowhead Wrath Classic boss and chest loot tables.
-- Item-page rates can use a different sample, so only include verified modes here.
journal.wowheadDropRates = {
    Malygos = {
        -- https://www.wowhead.com/wotlk/object=193905/alexstraszas-gift
        ["10 Normal"] = {
            condition = "Wrath Classic records span phases with different loot tables.",
            [40474] = { rate = 7, drops = 99, sampleSize = 1345 },
            [40475] = { rate = 9, drops = 121, sampleSize = 1345 },
            [40486] = { rate = 8, drops = 109, sampleSize = 1345 },
            [40488] = { rate = 10, drops = 138, sampleSize = 1345 },
            [40489] = { rate = 11, drops = 149, sampleSize = 1345 },
            [40491] = { rate = 7, drops = 96, sampleSize = 1345 },
            [40497] = { rate = 9, drops = 121, sampleSize = 1345 },
            [40511] = { rate = 7, drops = 90, sampleSize = 1345 },
            [40519] = { rate = 7, drops = 94, sampleSize = 1345 },
            [40526] = { rate = 7, drops = 95, sampleSize = 1345 },
            [43952] = { rate = 2, drops = 30, sampleSize = 1345 },
        },
        -- https://www.wowhead.com/wotlk/object=193967/alexstraszas-gift
        ["25 Normal"] = {
            [40194] = { rate = 18, drops = 96, sampleSize = 535 },
            [40531] = { rate = 17, drops = 93, sampleSize = 535 },
            [40532] = { rate = 20, drops = 109, sampleSize = 535 },
            [40539] = { rate = 23, drops = 125, sampleSize = 535 },
            [40541] = { rate = 17, drops = 92, sampleSize = 535 },
            [40543] = { rate = 20, drops = 105, sampleSize = 535 },
            [40549] = { rate = 21, drops = 112, sampleSize = 535 },
            [40555] = { rate = 21, drops = 113, sampleSize = 535 },
            [40558] = { rate = 18, drops = 96, sampleSize = 535 },
            [40560] = { rate = 24, drops = 127, sampleSize = 535 },
            [40561] = { rate = 16, drops = 87, sampleSize = 535 },
            [40562] = { rate = 21, drops = 113, sampleSize = 535 },
            [40564] = { rate = 16, drops = 85, sampleSize = 535 },
            [40566] = { rate = 20, drops = 106, sampleSize = 535 },
            [40588] = { rate = 19, drops = 99, sampleSize = 535 },
            [40589] = { rate = 25, drops = 132, sampleSize = 535 },
            [40590] = { rate = 22, drops = 118, sampleSize = 535 },
            [40591] = { rate = 21, drops = 114, sampleSize = 535 },
            [40592] = { rate = 19, drops = 99, sampleSize = 535 },
            [40594] = { rate = 17, drops = 93, sampleSize = 535 },
            [43952] = { rate = 2, drops = 11, sampleSize = 535 },
        },
    },
    Sartharion = {
        -- https://www.wowhead.com/wotlk/npc=28860/sartharion
        ["10 Normal"] = {
            condition = "Wrath Classic observations combine kills with different numbers of drakes.",
            [40426] = { rate = 7, drops = 143, sampleSize = 2072 },
            [40427] = { rate = 6, drops = 126, sampleSize = 2072 },
            [40428] = { rate = 6, drops = 131, sampleSize = 2072 },
            [40429] = { rate = 6, drops = 119, sampleSize = 2072 },
            [40430] = { rate = 6, drops = 125, sampleSize = 2072 },
            [40613] = { rate = 10, drops = 214, sampleSize = 2072 },
            [40614] = { rate = 8, drops = 173, sampleSize = 2072 },
            [40615] = { rate = 12, drops = 249, sampleSize = 2072 },
            [43988] = { rate = 6, drops = 114, sampleSize = 2072 },
            [43989] = { rate = 5, drops = 100, sampleSize = 2072 },
            [43990] = { rate = 5, drops = 109, sampleSize = 2072 },
            [43991] = { rate = 4, drops = 89, sampleSize = 2072 },
            [43992] = { rate = 5, drops = 105, sampleSize = 2072 },
            [43993] = { rate = 3, drops = 55, sampleSize = 2072 },
            [43994] = { rate = 3, drops = 68, sampleSize = 2072 },
            [43995] = { rate = 3, drops = 58, sampleSize = 2072 },
            [43996] = { rate = 3, drops = 61, sampleSize = 2072 },
            [43998] = { rate = 3, drops = 58, sampleSize = 2072 },
        },
        -- https://www.wowhead.com/wotlk/npc=28860/sartharion
        ["25 Normal"] = {
            condition = "Wrath Classic observations combine kills with different numbers of drakes.",
            [40431] = { rate = 19, drops = 378, sampleSize = 1985 },
            [40432] = { rate = 22, drops = 433, sampleSize = 1985 },
            [40433] = { rate = 21, drops = 418, sampleSize = 1985 },
            [40437] = { rate = 25, drops = 495, sampleSize = 1985 },
            [40438] = { rate = 23, drops = 452, sampleSize = 1985 },
            [40439] = { rate = 21, drops = 421, sampleSize = 1985 },
            [40446] = { rate = 21, drops = 417, sampleSize = 1985 },
            [40451] = { rate = 24, drops = 479, sampleSize = 1985 },
            [40453] = { rate = 23, drops = 464, sampleSize = 1985 },
            [40455] = { rate = 23, drops = 450, sampleSize = 1985 },
            [40628] = { rate = 45, drops = 890, sampleSize = 1985 },
            [40629] = { rate = 44, drops = 864, sampleSize = 1985 },
            [40630] = { rate = 61, drops = 1203, sampleSize = 1985 },
            [44000] = { rate = 20, drops = 399, sampleSize = 1985 },
            [44002] = { rate = 20, drops = 400, sampleSize = 1985 },
            [44003] = { rate = 20, drops = 401, sampleSize = 1985 },
            [44004] = { rate = 21, drops = 425, sampleSize = 1985 },
            [44005] = { rate = 14, drops = 272, sampleSize = 1985 },
            [44006] = { rate = 16, drops = 316, sampleSize = 1985 },
            [44007] = { rate = 16, drops = 312, sampleSize = 1985 },
            [44008] = { rate = 16, drops = 309, sampleSize = 1985 },
            [44011] = { rate = 14, drops = 274, sampleSize = 1985 },
        },
    },
    -- https://www.wowhead.com/wotlk/npc=38113
    ["HoRMarwyn"] = {
        ["Normal"] = {
            [49833] = { rate = 37, drops = 25, sampleSize = 67 },
            [49834] = { rate = 15, drops = 10, sampleSize = 67 },
            [49835] = { rate = 13, drops = 9, sampleSize = 67 },
            [49836] = { rate = 16, drops = 11, sampleSize = 67 },
            [49837] = { rate = 6, drops = 4, sampleSize = 67 },
            [49838] = { rate = 12, drops = 8, sampleSize = 67 },
        },
        ["Heroic"] = {
            [50260] = { rate = 15, drops = 202, sampleSize = 1335 },
            [50296] = { rate = 29, drops = 381, sampleSize = 1335 },
            [50297] = { rate = 13, drops = 176, sampleSize = 1335 },
            [50298] = { rate = 15, drops = 204, sampleSize = 1335 },
            [50299] = { rate = 13, drops = 171, sampleSize = 1335 },
            [50300] = { rate = 14, drops = 182, sampleSize = 1335 },
        },
    },
    PoSGarfrost = {
        -- https://www.wowhead.com/wotlk/npc=36494/forgemaster-garfrost
        Normal = {
            [49801] = { rate = 21, drops = 19, sampleSize = 90 },
            [49802] = { rate = 28, drops = 25, sampleSize = 90 },
            [49803] = { rate = 10, drops = 9, sampleSize = 90 },
            [49804] = { rate = 14, drops = 13, sampleSize = 90 },
            [49805] = { rate = 9, drops = 8, sampleSize = 90 },
            [49806] = { rate = 18, drops = 16, sampleSize = 90 },
        },
        -- https://www.wowhead.com/wotlk/npc=36494/forgemaster-garfrost
        Heroic = {
            [50227] = { rate = 33, drops = 362, sampleSize = 1089 },
            [50228] = { rate = 14, drops = 155, sampleSize = 1089 },
            [50229] = { rate = 13, drops = 144, sampleSize = 1089 },
            [50230] = { rate = 13, drops = 140, sampleSize = 1089 },
            [50233] = { rate = 12, drops = 126, sampleSize = 1089 },
            [50234] = { rate = 13, drops = 145, sampleSize = 1089 },
        },
    },
    PoSKrickIck = {
        -- https://www.wowhead.com/wotlk/npc=36476/ick
        Normal = {
            [49807] = { rate = 25, drops = 23, sampleSize = 93 },
            [49808] = { rate = 19, drops = 18, sampleSize = 93 },
            [49809] = { rate = 17, drops = 16, sampleSize = 93 },
            [49810] = { rate = 16, drops = 15, sampleSize = 93 },
            [49811] = { rate = 11, drops = 10, sampleSize = 93 },
            [49812] = { rate = 11, drops = 10, sampleSize = 93 },
        },
        -- https://www.wowhead.com/wotlk/npc=36476/ick
        Heroic = {
            [50235] = { rate = 13, drops = 154, sampleSize = 1154 },
            [50262] = { rate = 32, drops = 370, sampleSize = 1154 },
            [50263] = { rate = 11, drops = 129, sampleSize = 1154 },
            [50264] = { rate = 13, drops = 149, sampleSize = 1154 },
            [50265] = { rate = 16, drops = 186, sampleSize = 1154 },
            [50266] = { rate = 13, drops = 149, sampleSize = 1154 },
        },
    },
    PoSTyrannus = {
        -- https://www.wowhead.com/wotlk/npc=36658/scourgelord-tyrannus
        Normal = {
            [49813] = { rate = 30, drops = 27, sampleSize = 90 },
            [49816] = { rate = 10, drops = 9, sampleSize = 90 },
            [49817] = { rate = 14, drops = 13, sampleSize = 90 },
            [49818] = { rate = 11, drops = 10, sampleSize = 90 },
            [49819] = { rate = 18, drops = 16, sampleSize = 90 },
            [49820] = { rate = 16, drops = 14, sampleSize = 90 },
            [49821] = { rate = 11, drops = 10, sampleSize = 90 },
            [49822] = { rate = 12, drops = 11, sampleSize = 90 },
            [49823] = { rate = 21, drops = 19, sampleSize = 90 },
            [49824] = { rate = 19, drops = 17, sampleSize = 90 },
            [49825] = { rate = 19, drops = 17, sampleSize = 90 },
            [49826] = { rate = 17, drops = 15, sampleSize = 90 },
        },
        -- https://www.wowhead.com/wotlk/npc=36658/scourgelord-tyrannus
        Heroic = {
            [50259] = { rate = 13, drops = 229, sampleSize = 1825 },
            [50267] = { rate = 25, drops = 459, sampleSize = 1825 },
            [50268] = { rate = 25, drops = 448, sampleSize = 1825 },
            [50269] = { rate = 9, drops = 164, sampleSize = 1825 },
            [50270] = { rate = 11, drops = 194, sampleSize = 1825 },
            [50271] = { rate = 10, drops = 189, sampleSize = 1825 },
            [50272] = { rate = 10, drops = 190, sampleSize = 1825 },
            [50273] = { rate = 28, drops = 516, sampleSize = 1825 },
            [50283] = { rate = 11, drops = 198, sampleSize = 1825 },
            [50284] = { rate = 11, drops = 206, sampleSize = 1825 },
            [50285] = { rate = 14, drops = 256, sampleSize = 1825 },
            [50286] = { rate = 12, drops = 220, sampleSize = 1825 },
        },
    },
    FoSBronjahm = {
        -- https://www.wowhead.com/wotlk/npc=36497/bronjahm
        Normal = {
            [49783] = { rate = 30, drops = 53, sampleSize = 174 },
            [49784] = { rate = 13, drops = 22, sampleSize = 174 },
            [49785] = { rate = 16, drops = 28, sampleSize = 174 },
            [49786] = { rate = 9, drops = 15, sampleSize = 174 },
            [49787] = { rate = 17, drops = 29, sampleSize = 174 },
            [49788] = { rate = 16, drops = 27, sampleSize = 174 },
        },
        -- https://www.wowhead.com/wotlk/npc=36497/bronjahm
        Heroic = {
            [50169] = { rate = 27, drops = 1146, sampleSize = 4241 },
            [50191] = { rate = 27, drops = 1141, sampleSize = 4241 },
            [50193] = { rate = 11, drops = 483, sampleSize = 4241 },
            [50194] = { rate = 10, drops = 438, sampleSize = 4241 },
            [50196] = { rate = 11, drops = 477, sampleSize = 4241 },
            [50197] = { rate = 12, drops = 492, sampleSize = 4241 },
            [50316] = { rate = 5, drops = 226, sampleSize = 4241 },
            [50317] = { rate = 24, drops = 1010, sampleSize = 4241 },
        },
    },
    FoSDevourer = {
        -- https://www.wowhead.com/wotlk/npc=36502/devourer-of-souls
        Normal = {
            [49789] = { rate = 26, drops = 36, sampleSize = 137 },
            [49790] = { rate = 26, drops = 35, sampleSize = 137 },
            [49791] = { rate = 3, drops = 4, sampleSize = 137 },
            [49792] = { rate = 8, drops = 11, sampleSize = 137 },
            [49793] = { rate = 25, drops = 34, sampleSize = 137 },
            [49794] = { rate = 10, drops = 14, sampleSize = 137 },
            [49795] = { rate = 15, drops = 20, sampleSize = 137 },
            [49796] = { rate = 16, drops = 22, sampleSize = 137 },
            [49797] = { rate = 12, drops = 16, sampleSize = 137 },
            [49798] = { rate = 23, drops = 32, sampleSize = 137 },
            [49799] = { rate = 21, drops = 29, sampleSize = 137 },
            [49800] = { rate = 13, drops = 18, sampleSize = 137 },
        },
        -- https://www.wowhead.com/wotlk/npc=36502/devourer-of-souls
        Heroic = {
            [50198] = { rate = 12, drops = 638, sampleSize = 5471 },
            [50203] = { rate = 27, drops = 1465, sampleSize = 5471 },
            [50206] = { rate = 13, drops = 734, sampleSize = 5471 },
            [50207] = { rate = 12, drops = 665, sampleSize = 5471 },
            [50208] = { rate = 13, drops = 704, sampleSize = 5471 },
            [50209] = { rate = 13, drops = 697, sampleSize = 5471 },
            [50210] = { rate = 28, drops = 1506, sampleSize = 5471 },
            [50211] = { rate = 13, drops = 698, sampleSize = 5471 },
            [50212] = { rate = 13, drops = 705, sampleSize = 5471 },
            [50213] = { rate = 12, drops = 668, sampleSize = 5471 },
            [50214] = { rate = 13, drops = 687, sampleSize = 5471 },
            [50215] = { rate = 12, drops = 647, sampleSize = 5471 },
        },
    },
    HoRFalric = {
        -- https://www.wowhead.com/wotlk/npc=38112/falric
        Normal = {
            [49827] = { rate = 25, drops = 14, sampleSize = 57 },
            [49828] = { rate = 12, drops = 7, sampleSize = 57 },
            [49829] = { rate = 9, drops = 5, sampleSize = 57 },
            [49830] = { rate = 14, drops = 8, sampleSize = 57 },
            [49831] = { rate = 19, drops = 11, sampleSize = 57 },
            [49832] = { rate = 21, drops = 12, sampleSize = 57 },
        },
        -- https://www.wowhead.com/wotlk/npc=38112/falric
        Heroic = {
            [50290] = { rate = 31, drops = 373, sampleSize = 1201 },
            [50291] = { rate = 27, drops = 320, sampleSize = 1201 },
            [50292] = { rate = 9, drops = 109, sampleSize = 1201 },
            [50293] = { rate = 10, drops = 120, sampleSize = 1201 },
            [50294] = { rate = 12, drops = 147, sampleSize = 1201 },
            [50295] = { rate = 11, drops = 128, sampleSize = 1201 },
        },
    },
    HoRLichKing = {
        Alliance = {
            -- https://www.wowhead.com/wotlk/object=201710/the-captains-chest
            Normal = {
                [49839] = { rate = 30, drops = 6, sampleSize = 20 },
                [49840] = { rate = 5, drops = 1, sampleSize = 20 },
                [49841] = { rate = 10, drops = 2, sampleSize = 20 },
                [49842] = { rate = 10, drops = 2, sampleSize = 20 },
                [49843] = { rate = 5, drops = 1, sampleSize = 20 },
                [49844] = { rate = 35, drops = 7, sampleSize = 20 },
                [49845] = { rate = 35, drops = 7, sampleSize = 20 },
                [49846] = { rate = 15, drops = 3, sampleSize = 20 },
                [49847] = { rate = 10, drops = 2, sampleSize = 20 },
                [49848] = { rate = 10, drops = 2, sampleSize = 20 },
                [49851] = { rate = 5, drops = 1, sampleSize = 20 },
            },
            -- https://www.wowhead.com/wotlk/object=202336/the-captains-chest
            Heroic = {
                [50302] = { rate = 23, drops = 124, sampleSize = 545 },
                [50303] = { rate = 22, drops = 122, sampleSize = 545 },
                [50304] = { rate = 9, drops = 48, sampleSize = 545 },
                [50305] = { rate = 10, drops = 52, sampleSize = 545 },
                [50306] = { rate = 8, drops = 43, sampleSize = 545 },
                [50308] = { rate = 8, drops = 44, sampleSize = 545 },
                [50309] = { rate = 13, drops = 73, sampleSize = 545 },
                [50310] = { rate = 9, drops = 50, sampleSize = 545 },
                [50311] = { rate = 15, drops = 81, sampleSize = 545 },
                [50312] = { rate = 12, drops = 65, sampleSize = 545 },
                [50313] = { rate = 12, drops = 68, sampleSize = 545 },
                [50314] = { rate = 14, drops = 77, sampleSize = 545 },
            },
        },
        Horde = {
            -- https://www.wowhead.com/wotlk/object=202212/the-captains-chest
            Normal = {
                [49839] = { rate = 28, drops = 7, sampleSize = 25 },
                [49840] = { rate = 44, drops = 11, sampleSize = 25 },
                [49841] = { rate = 4, drops = 1, sampleSize = 25 },
                [49842] = { rate = 4, drops = 1, sampleSize = 25 },
                [49843] = { rate = 4, drops = 1, sampleSize = 25 },
                [49844] = { rate = 16, drops = 4, sampleSize = 25 },
                [49845] = { rate = 16, drops = 4, sampleSize = 25 },
                [49846] = { rate = 16, drops = 4, sampleSize = 25 },
                [49847] = { rate = 16, drops = 4, sampleSize = 25 },
                [49848] = { rate = 12, drops = 3, sampleSize = 25 },
                [49849] = { rate = 12, drops = 3, sampleSize = 25 },
                [49851] = { rate = 12, drops = 3, sampleSize = 25 },
            },
            -- https://www.wowhead.com/wotlk/object=202337/the-captains-chest
            Heroic = {
                [50302] = { rate = 24, drops = 125, sampleSize = 519 },
                [50303] = { rate = 21, drops = 108, sampleSize = 519 },
                [50304] = { rate = 6, drops = 29, sampleSize = 519 },
                [50305] = { rate = 8, drops = 42, sampleSize = 519 },
                [50306] = { rate = 12, drops = 63, sampleSize = 519 },
                [50308] = { rate = 12, drops = 62, sampleSize = 519 },
                [50309] = { rate = 13, drops = 65, sampleSize = 519 },
                [50310] = { rate = 18, drops = 91, sampleSize = 519 },
                [50311] = { rate = 13, drops = 69, sampleSize = 519 },
                [50312] = { rate = 15, drops = 77, sampleSize = 519 },
                [50313] = { rate = 9, drops = 47, sampleSize = 519 },
                [50314] = { rate = 15, drops = 80, sampleSize = 519 },
            },
        },
    },
    TrialoftheChampionBlackKnight = {
        -- https://www.wowhead.com/wotlk/npc=35451/the-black-knight
        Normal = {
            [47215] = { rate = 19, drops = 68, sampleSize = 363 },
            [47216] = { rate = 20, drops = 74, sampleSize = 363 },
            [47220] = { rate = 19, drops = 68, sampleSize = 363 },
            [47221] = { rate = 19, drops = 69, sampleSize = 363 },
            [47222] = { rate = 18, drops = 66, sampleSize = 363 },
            [47226] = { rate = 16, drops = 58, sampleSize = 363 },
            [47227] = { rate = 11, drops = 40, sampleSize = 363 },
            [47228] = { rate = 15, drops = 56, sampleSize = 363 },
            [47229] = { rate = 17, drops = 60, sampleSize = 363 },
            [47230] = { rate = 15, drops = 54, sampleSize = 363 },
            [47231] = { rate = 15, drops = 54, sampleSize = 363 },
            [47232] = { rate = 13, drops = 46, sampleSize = 363 },
        },
        -- https://www.wowhead.com/wotlk/npc=35451/the-black-knight
        Heroic = {
            [43102] = { rate = 67, drops = 2395, sampleSize = 3573 },
            [47527] = { rate = 12, drops = 419, sampleSize = 3573 },
            [47529] = { rate = 11, drops = 395, sampleSize = 3573 },
            [47560] = { rate = 12, drops = 422, sampleSize = 3573 },
            [47561] = { rate = 13, drops = 451, sampleSize = 3573 },
            [47562] = { rate = 11, drops = 409, sampleSize = 3573 },
            [47563] = { rate = 12, drops = 424, sampleSize = 3573 },
            [47564] = { rate = 10, drops = 350, sampleSize = 3573 },
            [47565] = { rate = 10, drops = 356, sampleSize = 3573 },
            [47566] = { rate = 11, drops = 386, sampleSize = 3573 },
            [47567] = { rate = 10, drops = 362, sampleSize = 3573 },
            [47568] = { rate = 10, drops = 356, sampleSize = 3573 },
            [47569] = { rate = 10, drops = 373, sampleSize = 3573 },
            [49682] = { rate = 10, drops = 351, sampleSize = 3573 },
        },
    },
    CoTStratholmeMeathook = {
        -- https://www.wowhead.com/wotlk/npc=26529/meathook
        Normal = {
            [37079] = { rate = 24, drops = 338, sampleSize = 1429 },
            [37081] = { rate = 25, drops = 356, sampleSize = 1429 },
            [37082] = { rate = 23, drops = 326, sampleSize = 1429 },
            [37083] = { rate = 23, drops = 329, sampleSize = 1429 },
        },
        -- https://www.wowhead.com/wotlk/npc=26529/meathook
        Heroic = {
            [37675] = { rate = 20, drops = 1556, sampleSize = 7717 },
            [37678] = { rate = 20, drops = 1527, sampleSize = 7717 },
            [37679] = { rate = 19, drops = 1484, sampleSize = 7717 },
            [37680] = { rate = 19, drops = 1499, sampleSize = 7717 },
        },
    },
    CoTStratholmeSalramm = {
        -- https://www.wowhead.com/wotlk/npc=26530/salramm-the-fleshcrafter
        Normal = {
            [37084] = { rate = 23, drops = 316, sampleSize = 1376 },
            [37086] = { rate = 24, drops = 335, sampleSize = 1376 },
            [37088] = { rate = 24, drops = 335, sampleSize = 1376 },
            [37095] = { rate = 22, drops = 303, sampleSize = 1376 },
        },
        -- https://www.wowhead.com/wotlk/npc=26530/salramm-the-fleshcrafter
        Heroic = {
            [37681] = { rate = 19, drops = 1407, sampleSize = 7435 },
            [37682] = { rate = 20, drops = 1498, sampleSize = 7435 },
            [37683] = { rate = 19, drops = 1384, sampleSize = 7435 },
            [37684] = { rate = 20, drops = 1463, sampleSize = 7435 },
        },
    },
    CoTStratholmeEpoch = {
        -- https://www.wowhead.com/wotlk/npc=26532/chrono-lord-epoch
        Normal = {
            [37096] = { rate = 23, drops = 346, sampleSize = 1490 },
            [37099] = { rate = 24, drops = 358, sampleSize = 1490 },
            [37105] = { rate = 21, drops = 316, sampleSize = 1490 },
            [37106] = { rate = 27, drops = 396, sampleSize = 1490 },
        },
        -- https://www.wowhead.com/wotlk/npc=26532/chrono-lord-epoch
        Heroic = {
            [37685] = { rate = 20, drops = 1649, sampleSize = 8400 },
            [37686] = { rate = 20, drops = 1656, sampleSize = 8400 },
            [37687] = { rate = 18, drops = 1540, sampleSize = 8400 },
            [37688] = { rate = 19, drops = 1594, sampleSize = 8400 },
        },
    },
    CoTStratholmeMalGanis = {
        -- https://www.wowhead.com/wotlk/object=190663/dark-runed-chest
        Normal = {
            [37107] = { rate = 22, drops = 192, sampleSize = 887 },
            [37108] = { rate = 23, drops = 203, sampleSize = 887 },
            [37109] = { rate = 21, drops = 186, sampleSize = 887 },
            [37110] = { rate = 25, drops = 218, sampleSize = 887 },
            [37111] = { rate = 20, drops = 175, sampleSize = 887 },
            [37112] = { rate = 26, drops = 230, sampleSize = 887 },
            [37113] = { rate = 23, drops = 208, sampleSize = 887 },
            [37114] = { rate = 24, drops = 211, sampleSize = 887 },
        },
        -- https://www.wowhead.com/wotlk/object=193597/dark-runed-chest
        Heroic = {
            [37689] = { rate = 14, drops = 1158, sampleSize = 8405 },
            [37690] = { rate = 14, drops = 1139, sampleSize = 8405 },
            [37691] = { rate = 15, drops = 1231, sampleSize = 8405 },
            [37692] = { rate = 13, drops = 1065, sampleSize = 8405 },
            [37693] = { rate = 10, drops = 837, sampleSize = 8405 },
            [37694] = { rate = 11, drops = 943, sampleSize = 8405 },
            [37695] = { rate = 11, drops = 949, sampleSize = 8405 },
            [37696] = { rate = 11, drops = 925, sampleSize = 8405 },
            [43085] = { rate = 11, drops = 952, sampleSize = 8405 },
        },
    },
    CoTStratholmeInfiniteCorruptorHEROIC = {
        -- https://www.wowhead.com/wotlk/npc=32273/infinite-corruptor
        Heroic = {
            [43951] = { rate = 98, drops = 6254, sampleSize = 6395 },
        },
    },
    UtgardeKeepKeleseth = {
        -- https://www.wowhead.com/wotlk/npc=23953/prince-keleseth
        Normal = {
            [35570] = { rate = 32, drops = 1175, sampleSize = 3626 },
            [35571] = { rate = 32, drops = 1164, sampleSize = 3626 },
            [35572] = { rate = 32, drops = 1168, sampleSize = 3626 },
        },
        -- https://www.wowhead.com/wotlk/npc=23953/prince-keleseth
        Heroic = {
            [37177] = { rate = 20, drops = 1159, sampleSize = 5896 },
            [37178] = { rate = 18, drops = 1075, sampleSize = 5896 },
            [37179] = { rate = 19, drops = 1142, sampleSize = 5896 },
            [37180] = { rate = 19, drops = 1131, sampleSize = 5896 },
        },
    },
    UtgardeKeepSkarvald = {
        -- https://www.wowhead.com/wotlk/npc=24200/skarvald-the-constructor
        Normal = {
            [35573] = { rate = 32, drops = 1027, sampleSize = 3197 },
            [35574] = { rate = 31, drops = 991, sampleSize = 3197 },
            [35575] = { rate = 33, drops = 1060, sampleSize = 3197 },
        },
        -- https://www.wowhead.com/wotlk/npc=24200/skarvald-the-constructor
        Heroic = {
            [37181] = { rate = 20, drops = 1116, sampleSize = 5679 },
            [37182] = { rate = 19, drops = 1057, sampleSize = 5679 },
            [37183] = { rate = 19, drops = 1061, sampleSize = 5679 },
            [37184] = { rate = 18, drops = 1042, sampleSize = 5679 },
        },
    },
    UtgardeKeepIngvar = {
        -- https://www.wowhead.com/wotlk/npc=23954/ingvar-the-plunderer
        Normal = {
            [35576] = { rate = 31, drops = 1181, sampleSize = 3769 },
            [35577] = { rate = 29, drops = 1101, sampleSize = 3769 },
            [35578] = { rate = 32, drops = 1217, sampleSize = 3769 },
        },
        -- https://www.wowhead.com/wotlk/npc=23954/ingvar-the-plunderer
        Heroic = {
            [37186] = { rate = 17, drops = 1323, sampleSize = 7857 },
            [37188] = { rate = 15, drops = 1206, sampleSize = 7857 },
            [37189] = { rate = 16, drops = 1269, sampleSize = 7857 },
            [37190] = { rate = 16, drops = 1232, sampleSize = 7857 },
            [37191] = { rate = 16, drops = 1240, sampleSize = 7857 },
            [37192] = { rate = 16, drops = 1246, sampleSize = 7857 },
            [37193] = { rate = 16, drops = 1251, sampleSize = 7857 },
            [37194] = { rate = 17, drops = 1324, sampleSize = 7857 },
            [41793] = { rate = 18, drops = 1453, sampleSize = 7857 },
            [43102] = { rate = 85, drops = 6678, sampleSize = 7857 },
        },
    },
    HallsofLightningLoken = {
        -- https://www.wowhead.com/wotlk/npc=28923/loken
        Normal = {
            [36988] = { rate = 25, drops = 783, sampleSize = 3173 },
            [36989] = { rate = 22, drops = 710, sampleSize = 3173 },
            [36991] = { rate = 24, drops = 764, sampleSize = 3173 },
            [36992] = { rate = 23, drops = 743, sampleSize = 3173 },
            [36993] = { rate = 24, drops = 769, sampleSize = 3173 },
            [36994] = { rate = 23, drops = 741, sampleSize = 3173 },
            [36995] = { rate = 23, drops = 728, sampleSize = 3173 },
            [36996] = { rate = 24, drops = 759, sampleSize = 3173 },
        },
        -- https://www.wowhead.com/wotlk/npc=28923/loken
        Heroic = {
            [37848] = { rate = 15, drops = 1339, sampleSize = 8665 },
            [37849] = { rate = 16, drops = 1412, sampleSize = 8665 },
            [37850] = { rate = 16, drops = 1398, sampleSize = 8665 },
            [37851] = { rate = 17, drops = 1451, sampleSize = 8665 },
            [37852] = { rate = 16, drops = 1416, sampleSize = 8665 },
            [37853] = { rate = 17, drops = 1451, sampleSize = 8665 },
            [37854] = { rate = 16, drops = 1349, sampleSize = 8665 },
            [37855] = { rate = 16, drops = 1381, sampleSize = 8665 },
        },
    },
    HallsofLightningBjarngrim = {
        -- https://www.wowhead.com/wotlk/npc=28586/general-bjarngrim
        Normal = {
            [36979] = { rate = 22, drops = 621, sampleSize = 2843 },
            [36980] = { rate = 24, drops = 675, sampleSize = 2843 },
            [36981] = { rate = 24, drops = 677, sampleSize = 2843 },
            [36982] = { rate = 26, drops = 749, sampleSize = 2843 },
        },
        -- https://www.wowhead.com/wotlk/npc=28586/general-bjarngrim
        Heroic = {
            [37814] = { rate = 20, drops = 1216, sampleSize = 6122 },
            [37818] = { rate = 20, drops = 1232, sampleSize = 6122 },
            [37825] = { rate = 20, drops = 1226, sampleSize = 6122 },
            [37826] = { rate = 19, drops = 1161, sampleSize = 6122 },
        },
    },
    HallsofLightningVolkhan = {
        -- https://www.wowhead.com/wotlk/npc=28587/volkhan
        Normal = {
            [36983] = { rate = 24, drops = 710, sampleSize = 2928 },
            [36984] = { rate = 25, drops = 719, sampleSize = 2928 },
            [36985] = { rate = 24, drops = 716, sampleSize = 2928 },
            [36986] = { rate = 24, drops = 691, sampleSize = 2928 },
        },
        -- https://www.wowhead.com/wotlk/npc=28587/volkhan
        Heroic = {
            [37840] = { rate = 19, drops = 1243, sampleSize = 6412 },
            [37841] = { rate = 19, drops = 1248, sampleSize = 6412 },
            [37842] = { rate = 19, drops = 1216, sampleSize = 6412 },
            [37843] = { rate = 19, drops = 1244, sampleSize = 6412 },
        },
    },
    HallsofLightningIonar = {
        -- https://www.wowhead.com/wotlk/npc=28546/ionar
        Normal = {
            [39534] = { rate = 22, drops = 612, sampleSize = 2768 },
            [39535] = { rate = 26, drops = 720, sampleSize = 2768 },
            [39536] = { rate = 23, drops = 649, sampleSize = 2768 },
            [39657] = { rate = 22, drops = 615, sampleSize = 2768 },
        },
        -- https://www.wowhead.com/wotlk/npc=28546/ionar
        Heroic = {
            [37844] = { rate = 19, drops = 1212, sampleSize = 6533 },
            [37845] = { rate = 18, drops = 1205, sampleSize = 6533 },
            [37846] = { rate = 19, drops = 1214, sampleSize = 6533 },
        },
    },
    TheNexusKeristrasza = {
        -- https://www.wowhead.com/wotlk/npc=26723/keristrasza
        Normal = {
            [35595] = { rate = 33, drops = 2023, sampleSize = 6148 },
            [35596] = { rate = 33, drops = 2012, sampleSize = 6148 },
            [35597] = { rate = 32, drops = 1990, sampleSize = 6148 },
        },
        -- https://www.wowhead.com/wotlk/npc=26723/keristrasza
        Heroic = {
            [37162] = { rate = 13, drops = 1240, sampleSize = 9641 },
            [37165] = { rate = 12, drops = 1195, sampleSize = 9641 },
            [37166] = { rate = 13, drops = 1242, sampleSize = 9641 },
            [37167] = { rate = 13, drops = 1207, sampleSize = 9641 },
            [37169] = { rate = 13, drops = 1258, sampleSize = 9641 },
            [37170] = { rate = 13, drops = 1210, sampleSize = 9641 },
            [37171] = { rate = 12, drops = 1187, sampleSize = 9641 },
            [37172] = { rate = 13, drops = 1219, sampleSize = 9641 },
            [41794] = { rate = 17, drops = 1618, sampleSize = 9641 },
        },
    },
    TheNexusAnomalus = {
        -- https://www.wowhead.com/wotlk/npc=26763/anomalus
        Normal = {
            [35598] = { rate = 32, drops = 2053, sampleSize = 6510 },
            [35599] = { rate = 34, drops = 2228, sampleSize = 6510 },
            [35600] = { rate = 32, drops = 2108, sampleSize = 6510 },
        },
        -- https://www.wowhead.com/wotlk/npc=26763/anomalus
        Heroic = {
            [37141] = { rate = 18, drops = 1130, sampleSize = 6307 },
            [37144] = { rate = 18, drops = 1143, sampleSize = 6307 },
            [37149] = { rate = 19, drops = 1187, sampleSize = 6307 },
            [37150] = { rate = 18, drops = 1109, sampleSize = 6307 },
        },
    },
    TheNexusOrmorok = {
        -- https://www.wowhead.com/wotlk/npc=26794/ormorok-the-tree-shaper
        Normal = {
            [35601] = { rate = 32, drops = 2153, sampleSize = 6643 },
            [35602] = { rate = 33, drops = 2217, sampleSize = 6643 },
            [35603] = { rate = 33, drops = 2170, sampleSize = 6643 },
        },
        -- https://www.wowhead.com/wotlk/npc=26794/ormorok-the-tree-shaper
        Heroic = {
            [37151] = { rate = 18, drops = 1214, sampleSize = 6679 },
            [37152] = { rate = 18, drops = 1208, sampleSize = 6679 },
            [37153] = { rate = 19, drops = 1244, sampleSize = 6679 },
            [37155] = { rate = 18, drops = 1205, sampleSize = 6679 },
        },
    },
    TheNexusTelestra = {
        -- https://www.wowhead.com/wotlk/npc=26731/grand-magus-telestra
        Normal = {
            [35604] = { rate = 31, drops = 1770, sampleSize = 5688 },
            [35605] = { rate = 34, drops = 1922, sampleSize = 5688 },
            [35617] = { rate = 33, drops = 1882, sampleSize = 5688 },
        },
        -- https://www.wowhead.com/wotlk/npc=26731/grand-magus-telestra
        Heroic = {
            [37134] = { rate = 19, drops = 1065, sampleSize = 5712 },
            [37135] = { rate = 18, drops = 1017, sampleSize = 5712 },
            [37138] = { rate = 18, drops = 1029, sampleSize = 5712 },
            [37139] = { rate = 18, drops = 1031, sampleSize = 5712 },
        },
    },
    VioletHoldXevozz = {
        -- https://www.wowhead.com/wotlk/npc=29266/xevozz
        Normal = {
            [35642] = { rate = 46, drops = 164, sampleSize = 356 },
            [35644] = { rate = 48, drops = 172, sampleSize = 356 },
        },
        -- https://www.wowhead.com/wotlk/npc=29266/xevozz
        Heroic = {
            [37861] = { rate = 25, drops = 542, sampleSize = 2175 },
            [37867] = { rate = 26, drops = 565, sampleSize = 2175 },
            [37868] = { rate = 26, drops = 570, sampleSize = 2175 },
        },
    },
    VioletHoldIchoron = {
        -- https://www.wowhead.com/wotlk/npc=29313/ichoron
        Normal = {
            [35643] = { rate = 49, drops = 154, sampleSize = 315 },
            [35647] = { rate = 40, drops = 125, sampleSize = 315 },
        },
        -- https://www.wowhead.com/wotlk/npc=29313/ichoron
        Heroic = {
            [37862] = { rate = 25, drops = 465, sampleSize = 1881 },
            [37869] = { rate = 24, drops = 453, sampleSize = 1881 },
            [43401] = { rate = 24, drops = 445, sampleSize = 1881 },
        },
    },
    VioletHoldLavanthor = {
        -- https://www.wowhead.com/wotlk/npc=29312/lavanthor
        Normal = {
            [35645] = { rate = 52, drops = 194, sampleSize = 372 },
            [35646] = { rate = 45, drops = 169, sampleSize = 372 },
        },
        -- https://www.wowhead.com/wotlk/npc=29312/lavanthor
        Heroic = {
            [37870] = { rate = 25, drops = 588, sampleSize = 2398 },
            [37871] = { rate = 25, drops = 597, sampleSize = 2398 },
            [37872] = { rate = 26, drops = 624, sampleSize = 2398 },
        },
    },
    VioletHoldCyanigosa = {
        -- https://www.wowhead.com/wotlk/npc=31134/cyanigosa
        Normal = {
            [35649] = { rate = 33, drops = 400, sampleSize = 1205 },
            [35650] = { rate = 32, drops = 384, sampleSize = 1205 },
            [35651] = { rate = 33, drops = 399, sampleSize = 1205 },
        },
        -- https://www.wowhead.com/wotlk/npc=31134/cyanigosa
        Heroic = {
            [37873] = { rate = 17, drops = 1551, sampleSize = 8865 },
            [37874] = { rate = 18, drops = 1582, sampleSize = 8865 },
            [37875] = { rate = 18, drops = 1602, sampleSize = 8865 },
            [37876] = { rate = 17, drops = 1542, sampleSize = 8865 },
            [37883] = { rate = 17, drops = 1546, sampleSize = 8865 },
            [37884] = { rate = 17, drops = 1530, sampleSize = 8865 },
            [37886] = { rate = 18, drops = 1574, sampleSize = 8865 },
            [41791] = { rate = 19, drops = 1683, sampleSize = 8865 },
            [43500] = { rate = 18, drops = 1566, sampleSize = 8865 },
        },
    },
    VioletHoldZuramat = {
        -- https://www.wowhead.com/wotlk/npc=29314/zuramat-the-obliterator
        Normal = {
            [43353] = { rate = 43, drops = 177, sampleSize = 412 },
            [43358] = { rate = 53, drops = 219, sampleSize = 412 },
        },
        -- https://www.wowhead.com/wotlk/npc=29314/zuramat-the-obliterator
        Heroic = {
            [43402] = { rate = 24, drops = 623, sampleSize = 2564 },
            [43403] = { rate = 26, drops = 660, sampleSize = 2564 },
            [43404] = { rate = 27, drops = 682, sampleSize = 2564 },
        },
    },
    DrakTharonKeepTrollgore = {
        -- https://www.wowhead.com/wotlk/npc=26630/trollgore
        Normal = {
            [35618] = { rate = 34, drops = 742, sampleSize = 2176 },
            [35619] = { rate = 32, drops = 694, sampleSize = 2176 },
            [35620] = { rate = 32, drops = 703, sampleSize = 2176 },
        },
        -- https://www.wowhead.com/wotlk/npc=26630/trollgore
        Heroic = {
            [37712] = { rate = 21, drops = 944, sampleSize = 4515 },
            [37714] = { rate = 22, drops = 988, sampleSize = 4515 },
            [37715] = { rate = 22, drops = 971, sampleSize = 4515 },
            [37717] = { rate = 20, drops = 919, sampleSize = 4515 },
        },
    },
    DrakTharonKeepNovos = {
        -- https://www.wowhead.com/wotlk/npc=26631/novos-the-summoner
        Normal = {
            [35630] = { rate = 34, drops = 611, sampleSize = 1779 },
            [35631] = { rate = 32, drops = 576, sampleSize = 1779 },
            [35632] = { rate = 32, drops = 565, sampleSize = 1779 },
        },
        -- https://www.wowhead.com/wotlk/npc=26631/novos-the-summoner
        Heroic = {
            [37718] = { rate = 21, drops = 815, sampleSize = 3938 },
            [37721] = { rate = 22, drops = 864, sampleSize = 3938 },
            [37722] = { rate = 22, drops = 867, sampleSize = 3938 },
        },
    },
    DrakTharonKeepKingDred = {
        -- https://www.wowhead.com/wotlk/npc=27483/king-dred
        Normal = {
            [35633] = { rate = 32, drops = 662, sampleSize = 2079 },
            [35634] = { rate = 30, drops = 631, sampleSize = 2079 },
            [35635] = { rate = 33, drops = 682, sampleSize = 2079 },
        },
        -- https://www.wowhead.com/wotlk/npc=27483/king-dred
        Heroic = {
            [37723] = { rate = 22, drops = 772, sampleSize = 3533 },
            [37724] = { rate = 21, drops = 747, sampleSize = 3533 },
            [37725] = { rate = 21, drops = 737, sampleSize = 3533 },
            [37726] = { rate = 21, drops = 738, sampleSize = 3533 },
        },
    },
    DrakTharonKeepTharonja = {
        -- https://www.wowhead.com/wotlk/npc=26632/the-prophet-tharonja
        Normal = {
            [35636] = { rate = 32, drops = 729, sampleSize = 2310 },
            [35637] = { rate = 33, drops = 756, sampleSize = 2310 },
            [35638] = { rate = 35, drops = 797, sampleSize = 2310 },
        },
        -- https://www.wowhead.com/wotlk/npc=26632/the-prophet-tharonja
        Heroic = {
            [37732] = { rate = 17, drops = 1171, sampleSize = 6698 },
            [37733] = { rate = 18, drops = 1184, sampleSize = 6698 },
            [37734] = { rate = 18, drops = 1202, sampleSize = 6698 },
            [37735] = { rate = 18, drops = 1215, sampleSize = 6698 },
            [37784] = { rate = 18, drops = 1232, sampleSize = 6698 },
            [37788] = { rate = 18, drops = 1206, sampleSize = 6698 },
            [37791] = { rate = 18, drops = 1197, sampleSize = 6698 },
            [37798] = { rate = 17, drops = 1135, sampleSize = 6698 },
            [41795] = { rate = 25, drops = 1683, sampleSize = 6698 },
        },
    },
    AhnkahetNadox = {
        -- https://www.wowhead.com/wotlk/npc=29309/elder-nadox
        Normal = {
            [35606] = { rate = 33, drops = 1594, sampleSize = 4858 },
            [35607] = { rate = 33, drops = 1603, sampleSize = 4858 },
            [35608] = { rate = 32, drops = 1537, sampleSize = 4858 },
        },
        -- https://www.wowhead.com/wotlk/npc=29309/elder-nadox
        Heroic = {
            [37591] = { rate = 19, drops = 985, sampleSize = 5146 },
            [37592] = { rate = 17, drops = 882, sampleSize = 5146 },
            [37593] = { rate = 20, drops = 1022, sampleSize = 5146 },
            [37594] = { rate = 18, drops = 936, sampleSize = 5146 },
        },
    },
    AhnkahetTaldaram = {
        -- https://www.wowhead.com/wotlk/npc=29308/prince-taldaram
        Normal = {
            [35609] = { rate = 33, drops = 2000, sampleSize = 6039 },
            [35610] = { rate = 33, drops = 1980, sampleSize = 6039 },
            [35611] = { rate = 33, drops = 1980, sampleSize = 6039 },
        },
        -- https://www.wowhead.com/wotlk/npc=29308/prince-taldaram
        Heroic = {
            [37595] = { rate = 18, drops = 1115, sampleSize = 6284 },
            [37612] = { rate = 18, drops = 1105, sampleSize = 6284 },
            [37613] = { rate = 18, drops = 1108, sampleSize = 6284 },
            [37614] = { rate = 18, drops = 1121, sampleSize = 6284 },
        },
    },
    AhnkahetVolazj = {
        -- https://www.wowhead.com/wotlk/npc=29311/herald-volazj
        Normal = {
            [35612] = { rate = 32, drops = 2029, sampleSize = 6362 },
            [35613] = { rate = 33, drops = 2085, sampleSize = 6362 },
            [35614] = { rate = 34, drops = 2139, sampleSize = 6362 },
        },
        -- https://www.wowhead.com/wotlk/npc=29311/herald-volazj
        Heroic = {
            [37615] = { rate = 16, drops = 1274, sampleSize = 7950 },
            [37616] = { rate = 16, drops = 1253, sampleSize = 7950 },
            [37617] = { rate = 16, drops = 1301, sampleSize = 7950 },
            [37618] = { rate = 16, drops = 1236, sampleSize = 7950 },
            [37619] = { rate = 17, drops = 1333, sampleSize = 7950 },
            [37620] = { rate = 16, drops = 1289, sampleSize = 7950 },
            [37622] = { rate = 16, drops = 1249, sampleSize = 7950 },
            [37623] = { rate = 15, drops = 1208, sampleSize = 7950 },
            [41790] = { rate = 21, drops = 1700, sampleSize = 7950 },
        },
    },
    AhnkahetJedoga = {
        -- https://www.wowhead.com/wotlk/npc=29310/jedoga-shadowseeker
        Normal = {
            [43277] = { rate = 33, drops = 1231, sampleSize = 3752 },
            [43278] = { rate = 34, drops = 1257, sampleSize = 3752 },
            [43279] = { rate = 32, drops = 1201, sampleSize = 3752 },
        },
        -- https://www.wowhead.com/wotlk/npc=29310/jedoga-shadowseeker
        Heroic = {
            [43280] = { rate = 18, drops = 719, sampleSize = 3953 },
            [43281] = { rate = 20, drops = 806, sampleSize = 3953 },
            [43282] = { rate = 19, drops = 745, sampleSize = 3953 },
            [43283] = { rate = 20, drops = 783, sampleSize = 3953 },
        },
    },
    AhnkahetAmanitarHEROIC = {
        -- https://www.wowhead.com/wotlk/npc=30258/amanitar
        Heroic = {
            [43284] = { rate = 19, drops = 766, sampleSize = 4062 },
            [43285] = { rate = 19, drops = 754, sampleSize = 4062 },
            [43286] = { rate = 19, drops = 765, sampleSize = 4062 },
            [43287] = { rate = 19, drops = 789, sampleSize = 4062 },
        },
    },
    OcuDrakos = {
        -- https://www.wowhead.com/wotlk/npc=27654/drakos-the-interrogator
        Normal = {
            [36943] = { rate = 21, drops = 69, sampleSize = 331 },
            [36944] = { rate = 24, drops = 81, sampleSize = 331 },
            [36945] = { rate = 21, drops = 71, sampleSize = 331 },
            [36946] = { rate = 33, drops = 109, sampleSize = 331 },
        },
        -- https://www.wowhead.com/wotlk/npc=27654/drakos-the-interrogator
        Heroic = {
            [37255] = { rate = 18, drops = 1146, sampleSize = 6213 },
            [37256] = { rate = 19, drops = 1160, sampleSize = 6213 },
            [37257] = { rate = 19, drops = 1163, sampleSize = 6213 },
            [37258] = { rate = 18, drops = 1108, sampleSize = 6213 },
        },
    },
    OcuCloudstrider = {
        -- https://www.wowhead.com/wotlk/npc=27447/varos-cloudstrider
        Normal = {
            [36947] = { rate = 27, drops = 81, sampleSize = 298 },
            [36948] = { rate = 24, drops = 71, sampleSize = 298 },
            [36949] = { rate = 21, drops = 63, sampleSize = 298 },
            [36950] = { rate = 27, drops = 80, sampleSize = 298 },
        },
        -- https://www.wowhead.com/wotlk/npc=27447/varos-cloudstrider
        Heroic = {
            [37260] = { rate = 18, drops = 1078, sampleSize = 5970 },
            [37261] = { rate = 19, drops = 1137, sampleSize = 5970 },
            [37262] = { rate = 18, drops = 1074, sampleSize = 5970 },
            [37263] = { rate = 18, drops = 1104, sampleSize = 5970 },
        },
    },
    OcuUrom = {
        -- https://www.wowhead.com/wotlk/npc=27655/mage-lord-urom
        Normal = {
            [36951] = { rate = 26, drops = 63, sampleSize = 242 },
            [36952] = { rate = 24, drops = 58, sampleSize = 242 },
            [36953] = { rate = 22, drops = 53, sampleSize = 242 },
            [36954] = { rate = 28, drops = 68, sampleSize = 242 },
        },
        -- https://www.wowhead.com/wotlk/npc=27655/mage-lord-urom
        Heroic = {
            [37195] = { rate = 20, drops = 943, sampleSize = 4768 },
            [37264] = { rate = 19, drops = 890, sampleSize = 4768 },
            [37288] = { rate = 17, drops = 831, sampleSize = 4768 },
            [37289] = { rate = 18, drops = 863, sampleSize = 4768 },
        },
    },
    HallsofStoneKrystallus = {
        -- https://www.wowhead.com/wotlk/npc=27977/krystallus
        Normal = {
            [35670] = { rate = 29, drops = 251, sampleSize = 869 },
            [35672] = { rate = 34, drops = 293, sampleSize = 869 },
            [35673] = { rate = 32, drops = 276, sampleSize = 869 },
        },
        -- https://www.wowhead.com/wotlk/npc=27977/krystallus
        Heroic = {
            [37650] = { rate = 23, drops = 911, sampleSize = 3985 },
            [37651] = { rate = 23, drops = 903, sampleSize = 3985 },
            [37652] = { rate = 22, drops = 867, sampleSize = 3985 },
        },
    },
    HallsofStoneTribunal = {
        -- https://www.wowhead.com/wotlk/object=190586/tribunal-chest
        Normal = {
            [35675] = { rate = 33, drops = 117, sampleSize = 356 },
            [35676] = { rate = 34, drops = 121, sampleSize = 356 },
            [35677] = { rate = 33, drops = 116, sampleSize = 356 },
        },
        -- https://www.wowhead.com/wotlk/object=193996/tribunal-chest
        Heroic = {
            [37653] = { rate = 17, drops = 453, sampleSize = 2665 },
            [37654] = { rate = 17, drops = 465, sampleSize = 2665 },
            [37655] = { rate = 18, drops = 469, sampleSize = 2665 },
            [37656] = { rate = 18, drops = 470, sampleSize = 2665 },
        },
    },
    HallsofStoneSjonnir = {
        -- https://www.wowhead.com/wotlk/npc=27978/sjonnir-the-ironshaper
        Normal = {
            [35678] = { rate = 34, drops = 211, sampleSize = 612 },
            [35679] = { rate = 30, drops = 186, sampleSize = 612 },
            [35680] = { rate = 30, drops = 185, sampleSize = 612 },
        },
        -- https://www.wowhead.com/wotlk/npc=27978/sjonnir-the-ironshaper
        Heroic = {
            [37657] = { rate = 15, drops = 998, sampleSize = 6819 },
            [37658] = { rate = 14, drops = 941, sampleSize = 6819 },
            [37660] = { rate = 15, drops = 1005, sampleSize = 6819 },
            [37666] = { rate = 14, drops = 943, sampleSize = 6819 },
            [37667] = { rate = 14, drops = 954, sampleSize = 6819 },
            [37668] = { rate = 14, drops = 944, sampleSize = 6819 },
            [37669] = { rate = 14, drops = 937, sampleSize = 6819 },
            [37670] = { rate = 14, drops = 964, sampleSize = 6819 },
            [41792] = { rate = 18, drops = 1205, sampleSize = 6819 },
        },
    },
    HallsofStoneMaiden = {
        -- https://www.wowhead.com/wotlk/npc=27975/maiden-of-grief
        Normal = {
            [38611] = { rate = 33, drops = 297, sampleSize = 913 },
            [38613] = { rate = 34, drops = 308, sampleSize = 913 },
            [38614] = { rate = 30, drops = 272, sampleSize = 913 },
        },
        -- https://www.wowhead.com/wotlk/npc=27975/maiden-of-grief
        Heroic = {
            [38615] = { rate = 18, drops = 845, sampleSize = 4661 },
            [38616] = { rate = 18, drops = 828, sampleSize = 4661 },
            [38617] = { rate = 18, drops = 831, sampleSize = 4661 },
            [38618] = { rate = 19, drops = 896, sampleSize = 4661 },
        },
    },
    UPYmiron = {
        -- https://www.wowhead.com/wotlk/npc=26861/king-ymiron
        Normal = {
            [37058] = { rate = 22, drops = 137, sampleSize = 619 },
            [37060] = { rate = 22, drops = 136, sampleSize = 619 },
            [37061] = { rate = 24, drops = 149, sampleSize = 619 },
            [37062] = { rate = 29, drops = 180, sampleSize = 619 },
            [37064] = { rate = 23, drops = 145, sampleSize = 619 },
            [37065] = { rate = 27, drops = 168, sampleSize = 619 },
            [37066] = { rate = 26, drops = 160, sampleSize = 619 },
            [37067] = { rate = 21, drops = 128, sampleSize = 619 },
        },
        -- https://www.wowhead.com/wotlk/npc=26861/king-ymiron
        Heroic = {
            [37390] = { rate = 18, drops = 1497, sampleSize = 8247 },
            [37395] = { rate = 18, drops = 1445, sampleSize = 8247 },
            [37397] = { rate = 17, drops = 1381, sampleSize = 8247 },
            [37398] = { rate = 17, drops = 1426, sampleSize = 8247 },
            [37401] = { rate = 18, drops = 1473, sampleSize = 8247 },
            [37407] = { rate = 16, drops = 1345, sampleSize = 8247 },
            [37408] = { rate = 18, drops = 1469, sampleSize = 8247 },
            [37409] = { rate = 18, drops = 1484, sampleSize = 8247 },
        },
    },
    UPSorrowgrave = {
        -- https://www.wowhead.com/wotlk/npc=26668/svala-sorrowgrave
        Normal = {
            [37037] = { rate = 28, drops = 184, sampleSize = 669 },
            [37038] = { rate = 24, drops = 160, sampleSize = 669 },
            [37040] = { rate = 26, drops = 175, sampleSize = 669 },
            [37043] = { rate = 20, drops = 137, sampleSize = 669 },
        },
        -- https://www.wowhead.com/wotlk/npc=26668/svala-sorrowgrave
        Heroic = {
            [37367] = { rate = 20, drops = 1307, sampleSize = 6451 },
            [37368] = { rate = 21, drops = 1356, sampleSize = 6451 },
            [37369] = { rate = 21, drops = 1374, sampleSize = 6451 },
            [37370] = { rate = 21, drops = 1347, sampleSize = 6451 },
        },
    },
    UPPalehoof = {
        -- https://www.wowhead.com/wotlk/npc=26687/gortok-palehoof
        Normal = {
            [37048] = { rate = 23, drops = 153, sampleSize = 655 },
            [37050] = { rate = 24, drops = 158, sampleSize = 655 },
            [37051] = { rate = 27, drops = 174, sampleSize = 655 },
            [37052] = { rate = 24, drops = 158, sampleSize = 655 },
        },
        -- https://www.wowhead.com/wotlk/npc=26687/gortok-palehoof
        Heroic = {
            [37371] = { rate = 21, drops = 1398, sampleSize = 6691 },
            [37373] = { rate = 20, drops = 1317, sampleSize = 6691 },
            [37374] = { rate = 21, drops = 1436, sampleSize = 6691 },
            [37376] = { rate = 21, drops = 1427, sampleSize = 6691 },
        },
    },
    UPSkadi = {
        -- https://www.wowhead.com/wotlk/npc=26693/skadi-the-ruthless
        Normal = {
            [37053] = { rate = 23, drops = 172, sampleSize = 744 },
            [37055] = { rate = 25, drops = 184, sampleSize = 744 },
            [37056] = { rate = 25, drops = 184, sampleSize = 744 },
            [37057] = { rate = 25, drops = 183, sampleSize = 744 },
        },
        -- https://www.wowhead.com/wotlk/npc=26693/skadi-the-ruthless
        Heroic = {
            [37377] = { rate = 20, drops = 1503, sampleSize = 7493 },
            [37379] = { rate = 20, drops = 1512, sampleSize = 7493 },
            [37384] = { rate = 19, drops = 1402, sampleSize = 7493 },
            [37389] = { rate = 21, drops = 1555, sampleSize = 7493 },
            [44151] = { rate = 1.8, drops = 132, sampleSize = 7493 },
        },
    },
    GundrakSladran = {
        -- https://www.wowhead.com/wotlk/npc=29304/sladran
        Normal = {
            [35583] = { rate = 34, drops = 786, sampleSize = 2298 },
            [35584] = { rate = 31, drops = 712, sampleSize = 2298 },
            [35585] = { rate = 33, drops = 748, sampleSize = 2298 },
        },
        -- https://www.wowhead.com/wotlk/npc=29304/sladran
        Heroic = {
            [37626] = { rate = 17, drops = 911, sampleSize = 5474 },
            [37627] = { rate = 18, drops = 979, sampleSize = 5474 },
            [37628] = { rate = 17, drops = 944, sampleSize = 5474 },
            [37629] = { rate = 19, drops = 1055, sampleSize = 5474 },
        },
    },
    GundrakMoorabi = {
        -- https://www.wowhead.com/wotlk/npc=29305/moorabi
        Normal = {
            [35587] = { rate = 32, drops = 769, sampleSize = 2406 },
            [35588] = { rate = 33, drops = 794, sampleSize = 2406 },
            [35589] = { rate = 33, drops = 802, sampleSize = 2406 },
        },
        -- https://www.wowhead.com/wotlk/npc=29305/moorabi
        Heroic = {
            [37630] = { rate = 18, drops = 1111, sampleSize = 6330 },
            [37631] = { rate = 18, drops = 1136, sampleSize = 6330 },
            [37632] = { rate = 18, drops = 1108, sampleSize = 6330 },
            [37633] = { rate = 19, drops = 1184, sampleSize = 6330 },
        },
    },
    GundrakColossus = {
        -- https://www.wowhead.com/wotlk/npc=29573/drakkari-elemental
        Normal = {
            [35590] = { rate = 33, drops = 784, sampleSize = 2344 },
            [35591] = { rate = 30, drops = 705, sampleSize = 2344 },
            [35592] = { rate = 30, drops = 699, sampleSize = 2344 },
        },
        -- https://www.wowhead.com/wotlk/npc=29573/drakkari-elemental
        Heroic = {
            [37634] = { rate = 17, drops = 821, sampleSize = 4736 },
            [37635] = { rate = 17, drops = 800, sampleSize = 4736 },
            [37636] = { rate = 18, drops = 830, sampleSize = 4736 },
            [37637] = { rate = 17, drops = 824, sampleSize = 4736 },
        },
    },
    GundrakGaldarah = {
        -- https://www.wowhead.com/wotlk/npc=29306/galdarah
        Normal = {
            [43305] = { rate = 32, drops = 748, sampleSize = 2366 },
            [43306] = { rate = 33, drops = 781, sampleSize = 2366 },
            [43309] = { rate = 34, drops = 801, sampleSize = 2366 },
        },
        -- https://www.wowhead.com/wotlk/npc=29306/galdarah
        Heroic = {
            [37638] = { rate = 16, drops = 1128, sampleSize = 7113 },
            [37639] = { rate = 17, drops = 1199, sampleSize = 7113 },
            [37640] = { rate = 15, drops = 1080, sampleSize = 7113 },
            [37641] = { rate = 15, drops = 1074, sampleSize = 7113 },
            [37642] = { rate = 16, drops = 1154, sampleSize = 7113 },
            [37643] = { rate = 16, drops = 1117, sampleSize = 7113 },
            [37644] = { rate = 15, drops = 1094, sampleSize = 7113 },
            [37645] = { rate = 16, drops = 1118, sampleSize = 7113 },
        },
    },
    GundrakEckHEROIC = {
        -- https://www.wowhead.com/wotlk/npc=29932/eck-the-ferocious
        Heroic = {
            [43310] = { rate = 18, drops = 1012, sampleSize = 5543 },
            [43311] = { rate = 17, drops = 940, sampleSize = 5543 },
            [43312] = { rate = 18, drops = 981, sampleSize = 5543 },
            [43313] = { rate = 18, drops = 1019, sampleSize = 5543 },
        },
    },
    AzjolNerubKrikthir = {
        -- https://www.wowhead.com/wotlk/npc=28684/krikthir-the-gatewatcher
        Normal = {
            [35655] = { rate = 34, drops = 458, sampleSize = 1365 },
            [35656] = { rate = 30, drops = 410, sampleSize = 1365 },
            [35657] = { rate = 34, drops = 459, sampleSize = 1365 },
        },
        -- https://www.wowhead.com/wotlk/npc=28684/krikthir-the-gatewatcher
        Heroic = {
            [37216] = { rate = 18, drops = 1171, sampleSize = 6514 },
            [37217] = { rate = 18, drops = 1165, sampleSize = 6514 },
            [37218] = { rate = 18, drops = 1165, sampleSize = 6514 },
            [37219] = { rate = 18, drops = 1164, sampleSize = 6514 },
        },
    },
    AzjolNerubHadronox = {
        -- https://www.wowhead.com/wotlk/npc=28921/hadronox
        Normal = {
            [35658] = { rate = 33, drops = 466, sampleSize = 1411 },
            [35659] = { rate = 31, drops = 439, sampleSize = 1411 },
            [35660] = { rate = 33, drops = 462, sampleSize = 1411 },
        },
        -- https://www.wowhead.com/wotlk/npc=28921/hadronox
        Heroic = {
            [37220] = { rate = 17, drops = 1010, sampleSize = 5808 },
            [37221] = { rate = 19, drops = 1084, sampleSize = 5808 },
            [37222] = { rate = 19, drops = 1111, sampleSize = 5808 },
            [37230] = { rate = 18, drops = 1062, sampleSize = 5808 },
        },
    },
    AzjolNerubAnubarak = {
        -- https://www.wowhead.com/wotlk/npc=29120/anubarak
        Normal = {
            [35661] = { rate = 32, drops = 690, sampleSize = 2134 },
            [35662] = { rate = 30, drops = 638, sampleSize = 2134 },
            [35663] = { rate = 32, drops = 682, sampleSize = 2134 },
        },
        -- https://www.wowhead.com/wotlk/npc=29120/anubarak
        Heroic = {
            [37232] = { rate = 16, drops = 1181, sampleSize = 7171 },
            [37235] = { rate = 17, drops = 1187, sampleSize = 7171 },
            [37236] = { rate = 16, drops = 1160, sampleSize = 7171 },
            [37237] = { rate = 17, drops = 1228, sampleSize = 7171 },
            [37238] = { rate = 17, drops = 1214, sampleSize = 7171 },
            [37240] = { rate = 16, drops = 1132, sampleSize = 7171 },
            [37241] = { rate = 17, drops = 1231, sampleSize = 7171 },
            [37242] = { rate = 16, drops = 1171, sampleSize = 7171 },
            [41796] = { rate = 20, drops = 1464, sampleSize = 7171 },
        },
    },
    VioletHoldErekem = {
        -- https://www.wowhead.com/wotlk/npc=29315/erekem
        Normal = {
            [43363] = { rate = 48, drops = 210, sampleSize = 436 },
            [43375] = { rate = 49, drops = 215, sampleSize = 436 },
        },
        -- https://www.wowhead.com/wotlk/npc=29315/erekem
        Heroic = {
            [43405] = { rate = 26, drops = 676, sampleSize = 2644 },
            [43406] = { rate = 24, drops = 625, sampleSize = 2644 },
            [43407] = { rate = 25, drops = 648, sampleSize = 2644 },
        },
    },
    VioletHoldMoragg = {
        -- https://www.wowhead.com/wotlk/npc=29316/moragg
        Normal = {
            [43382] = { rate = 52, drops = 225, sampleSize = 431 },
            [43387] = { rate = 46, drops = 199, sampleSize = 431 },
        },
        -- https://www.wowhead.com/wotlk/npc=29316/moragg
        Heroic = {
            [43408] = { rate = 26, drops = 723, sampleSize = 2795 },
            [43409] = { rate = 25, drops = 691, sampleSize = 2795 },
            [43410] = { rate = 27, drops = 758, sampleSize = 2795 },
        },
    },
    OcuEregos = {
        -- https://www.wowhead.com/wotlk/object=191349/cache-of-eregos
        Normal = {
            [36961] = { rate = 23, drops = 52, sampleSize = 226 },
            [36962] = { rate = 29, drops = 66, sampleSize = 226 },
            [36969] = { rate = 15, drops = 35, sampleSize = 226 },
            [36971] = { rate = 15, drops = 35, sampleSize = 226 },
            [36972] = { rate = 20, drops = 46, sampleSize = 226 },
            [36973] = { rate = 20, drops = 45, sampleSize = 226 },
            [36974] = { rate = 23, drops = 52, sampleSize = 226 },
            [36975] = { rate = 19, drops = 44, sampleSize = 226 },
        },
        -- https://www.wowhead.com/wotlk/object=193603/cache-of-eregos
        Heroic = {
            [37291] = { rate = 10, drops = 662, sampleSize = 6382 },
            [37292] = { rate = 11, drops = 713, sampleSize = 6382 },
            [37293] = { rate = 10, drops = 659, sampleSize = 6382 },
            [37294] = { rate = 11, drops = 702, sampleSize = 6382 },
            [37360] = { rate = 10, drops = 641, sampleSize = 6382 },
            [37361] = { rate = 11, drops = 710, sampleSize = 6382 },
            [37362] = { rate = 12, drops = 741, sampleSize = 6382 },
            [37363] = { rate = 11, drops = 684, sampleSize = 6382 },
        },
    },
    TrialoftheChampionChampions = {
        -- https://www.wowhead.com/wotlk/object=195709/champions-cache
        Normal = {
            [47170] = { rate = 15, drops = 52, sampleSize = 356 },
            [47171] = { rate = 18, drops = 64, sampleSize = 356 },
            [47172] = { rate = 17, drops = 62, sampleSize = 356 },
            [47173] = { rate = 14, drops = 51, sampleSize = 356 },
            [47174] = { rate = 20, drops = 70, sampleSize = 356 },
            [47175] = { rate = 15, drops = 55, sampleSize = 356 },
        },
        -- https://www.wowhead.com/wotlk/object=195709/champions-cache
        Heroic = {
            [47243] = { rate = 5, drops = 340, sampleSize = 6798 },
            [47244] = { rate = 5, drops = 336, sampleSize = 6798 },
            [47248] = { rate = 5, drops = 355, sampleSize = 6798 },
            [47249] = { rate = 5, drops = 356, sampleSize = 6798 },
            [47250] = { rate = 5, drops = 349, sampleSize = 6798 },
            [47493] = { rate = 5, drops = 336, sampleSize = 6798 },
        },
    },
    TrialoftheChampionEadricthePure = {
        -- https://www.wowhead.com/wotlk/object=195374/eadrics-cache
        Normal = {
            [47176] = { rate = 13, drops = 22, sampleSize = 165 },
            [47177] = { rate = 21, drops = 34, sampleSize = 165 },
            [47178] = { rate = 16, drops = 26, sampleSize = 165 },
            [47181] = { rate = 17, drops = 28, sampleSize = 165 },
            [47185] = { rate = 11, drops = 18, sampleSize = 165 },
            [47197] = { rate = 22, drops = 36, sampleSize = 165 },
            [47199] = { rate = 13, drops = 21, sampleSize = 165 },
            [47200] = { rate = 13, drops = 22, sampleSize = 165 },
            [47201] = { rate = 16, drops = 26, sampleSize = 165 },
            [47202] = { rate = 15, drops = 25, sampleSize = 165 },
            [47210] = { rate = 16, drops = 26, sampleSize = 165 },
            [47213] = { rate = 15, drops = 25, sampleSize = 165 },
        },
        -- https://www.wowhead.com/wotlk/object=195374/eadrics-cache
        Heroic = {
            [47494] = { rate = 10, drops = 214, sampleSize = 2218 },
            [47495] = { rate = 8, drops = 173, sampleSize = 2218 },
            [47496] = { rate = 7, drops = 160, sampleSize = 2218 },
            [47497] = { rate = 7, drops = 161, sampleSize = 2218 },
            [47498] = { rate = 9, drops = 193, sampleSize = 2218 },
            [47500] = { rate = 8, drops = 185, sampleSize = 2218 },
            [47501] = { rate = 8, drops = 183, sampleSize = 2218 },
            [47502] = { rate = 7, drops = 162, sampleSize = 2218 },
            [47503] = { rate = 7, drops = 155, sampleSize = 2218 },
            [47504] = { rate = 9, drops = 192, sampleSize = 2218 },
            [47508] = { rate = 8, drops = 183, sampleSize = 2218 },
            [47509] = { rate = 8, drops = 187, sampleSize = 2218 },
        },
    },
    TrialoftheChampionConfessorPaletress = {
        -- https://www.wowhead.com/wotlk/object=195323/confessors-cache
        Normal = {
            [47176] = { rate = 12, drops = 21, sampleSize = 173 },
            [47177] = { rate = 16, drops = 27, sampleSize = 173 },
            [47178] = { rate = 16, drops = 28, sampleSize = 173 },
            [47181] = { rate = 17, drops = 29, sampleSize = 173 },
            [47185] = { rate = 13, drops = 22, sampleSize = 173 },
            [47211] = { rate = 23, drops = 40, sampleSize = 173 },
            [47212] = { rate = 10, drops = 17, sampleSize = 173 },
            [47213] = { rate = 9, drops = 16, sampleSize = 173 },
            [47214] = { rate = 18, drops = 31, sampleSize = 173 },
            [47217] = { rate = 13, drops = 22, sampleSize = 173 },
            [47218] = { rate = 14, drops = 25, sampleSize = 173 },
            [47219] = { rate = 10, drops = 17, sampleSize = 173 },
        },
        -- https://www.wowhead.com/wotlk/object=195323/confessors-cache
        Heroic = {
            [47245] = { rate = 7, drops = 158, sampleSize = 2279 },
            [47494] = { rate = 9, drops = 213, sampleSize = 2279 },
            [47495] = { rate = 10, drops = 219, sampleSize = 2279 },
            [47496] = { rate = 8, drops = 187, sampleSize = 2279 },
            [47497] = { rate = 8, drops = 179, sampleSize = 2279 },
            [47498] = { rate = 7, drops = 169, sampleSize = 2279 },
            [47500] = { rate = 9, drops = 199, sampleSize = 2279 },
            [47510] = { rate = 8, drops = 189, sampleSize = 2279 },
            [47511] = { rate = 8, drops = 189, sampleSize = 2279 },
            [47512] = { rate = 10, drops = 228, sampleSize = 2279 },
            [47514] = { rate = 9, drops = 199, sampleSize = 2279 },
            [47522] = { rate = 8, drops = 172, sampleSize = 2279 },
        },
    },
    TheNexusKolurgStoutbeardHEROIC = {
        Alliance = {
            -- https://www.wowhead.com/wotlk/npc=26798/commander-kolurg
            Heroic = {
                [37728] = { rate = 19, drops = 482, sampleSize = 2504 },
                [37729] = { rate = 17, drops = 432, sampleSize = 2504 },
                [37730] = { rate = 17, drops = 433, sampleSize = 2504 },
                [37731] = { rate = 17, drops = 436, sampleSize = 2504 },
            },
        },
        Horde = {
            -- https://www.wowhead.com/wotlk/npc=26796/commander-stoutbeard
            Heroic = {
                [37728] = { rate = 18, drops = 387, sampleSize = 2188 },
                [37729] = { rate = 16, drops = 342, sampleSize = 2188 },
                [37730] = { rate = 19, drops = 419, sampleSize = 2188 },
                [37731] = { rate = 20, drops = 435, sampleSize = 2188 },
            },
        },
    },
}
