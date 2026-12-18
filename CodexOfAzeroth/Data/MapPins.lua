local _, journal = ...

-- Normalized positions on the 3.3.5 dungeon maps, grouped by map and floor.
-- Derived from the client map bounds and AzerothCore spawn and encounter script data.
-- The trial dungeon and raid share a map name but use separate map area IDs.
journal.mapPins = {
    -- Classic
    BlackfathomDeeps = {
        [1] = {
            ["BlackfathomDeeps1:1"] = { { 0.3283, 0.6048 } },
            ["BlackfathomDeeps1:10"] = { { 0.5429, 0.5704 } },
            ["BlackfathomDeeps1:5"] = { { 0.1128, 0.3982 } },
        },
        [2] = {
            ["BlackfathomDeeps1:21"] = { { 0.5269, 0.8204 } },
            ["BlackfathomDeeps2:1"] = { { 0.8573, 0.8653 } },
        },
        [3] = {
            ["BlackfathomDeeps1:26"] = { { 0.5878, 0.3054 } },
        },
    },
    BlackrockDepths = {
        [1] = {
            BRDBaelGar = { { 0.2555, 0.5299 } },
            BRDFineousDarkvire = { { 0.6337, 0.2096 } },
            BRDHighInterrogatorGerstahn = { { 0.4750, 0.9237 } },
            BRDHoundmaster = { { 0.5050, 0.6317 } },
            BRDLordIncendius = { { 0.5649, 0.3114 } },
            BRDLordRoccor = { { 0.5613, 0.6089 } },
            BRDPyromantLoregrain = { { 0.5599, 0.6707 } },
        },
        [2] = {
            BRDPrincess = { { 0.9152, 0.1183 } },
            BRDArena = { { 0.5040, 0.9012 } },
            BRDFlamelash = { { 0.5389, 0.4865 } },
            BRDGeneralAngerforge = { { 0.3653, 0.8293 } },
            BRDGolemLordArgelmach = { { 0.3633, 0.6497 } },
            BRDGuzzler = { { 0.4970, 0.6362 } },
            BRDImperatorDagranThaurissan = { { 0.9152, 0.1183 } },
            BRDMagmus = { { 0.8014, 0.1168 } },
            BRDPanzor = { { 0.4879, 0.3628 } },
            BRDTomb = { { 0.5349, 0.2470 } },
            BRDVerek = { { 0.5948, 0.6587 } },
            BRDWarderStilgiss = { { 0.5948, 0.6587 } },
        },
    },
    BlackrockSpire = {
        [1] = {
            LBRSGrimaxe = { { 0.5230, 0.5494 } },
            LBRSVoone = { { 0.5230, 0.5494 } },
        },
        [2] = {
            LBRSSmolderweb = { { 0.6178, 0.7425 } },
            LBRSVosh = { { 0.5539, 0.6961 } },
        },
        [3] = {
            LBRSLordMagus = { { 0.3852, 0.5898 } },
            LBRSOmokk = { { 0.3852, 0.5898 } },
            LBRSSpirestoneButcher = { { 0.5102, 0.5767 } },
            LBRSSpirestoneLord = { { 0.4822, 0.5739 } },
        },
        [5] = {
            LBRSBashguud = { { 0.3404, 0.6671 } },
            LBRSHalycon = { { 0.3792, 0.8383 } },
            LBRSZigris = { { 0.5399, 0.8473 } },
        },
        [6] = {
            LBRSWyrmthalak = { { 0.5749, 0.6078 } },
            UBRSEmberseer = { { 0.3014, 0.2710 } },
        },
        [7] = {
            UBRSBeast = { { 0.6427, 0.3144 } },
            UBRSDrakkisath = { { 0.3483, 0.5000 } },
            UBRSRend = { { 0.4860, 0.2560 } },
            UBRSRunewatcher = { { 0.3975, 0.2356 } },
        },
        [4] = {
            LBRSCrystalFang = { { 0.4531, 0.5539 } },
        },
    },
    BlackwingLair = {
        [1] = {
            BWLRazorgore = { { 0.4162, 0.6048 } },
            BWLVaelastrasz = { { 0.3303, 0.2784 } },
        },
        [3] = {
            BWLFiremaw = { { 0.4611, 0.4311 } },
            BWLFlamegor = { { 0.3473, 0.2126 } },
            BWLLashlayer = { { 0.5010, 0.6198 } },
        },
        [4] = {
            BWLChromaggus = { { 0.3932, 0.7231 } },
            BWLEbonroc = { { 0.3533, 0.3757 } },
            BWLNefarian1 = { { 0.7016, 0.7275 } },
            BWLNefarian2 = { { 0.7016, 0.7275 } },
        },
    },
    DireMaul = {
        [1] = {
            DMNThimblejack = { { 0.2635, 0.5734 } },
            DMNChoRush = { { 0.3174, 0.2665 } },
            DMNCaptainKromcrush = { { 0.3184, 0.5000 } },
            DMNGuardFengus = { { 0.4950, 0.7814 } },
            DMNGuardMoldar = { { 0.6936, 0.7575 } },
            DMNGuardSlipkik = { { 0.2635, 0.5734 } },
            DMNKingGordok = { { 0.3174, 0.2665 } },
            DMNStomperKreeg = { { 0.6088, 0.6841 } },
        },
        [2] = {
            DMWIllyannaRavenoak = { { 0.2076, 0.7829 } },
            DMWTendrisWarpwood = { { 0.3323, 0.5344 } },
        },
        [3] = {
            DMWMagisterKalendris = { { 0.3373, 0.4476 } },
        },
        [4] = {
            DMWImmolthar = { { 0.3483, 0.5749 } },
            DMWPrinceTortheldrin = { { 0.6208, 0.2335 } },
            DMWShendralarProvisioner = { { 0.8211, 0.2587 } },
        },
        [5] = {
            DMELethtendris = { { 0.4381, 0.4775 } },
            DMEPimgib = { { 0.4381, 0.4775 } },
        },
        [6] = {
            DMEAlzzin = { { 0.5639, 0.2874 } },
            DMEHydro = { { 0.5359, 0.7141 } },
            DMEZevrimThornhoof = { { 0.5758, 0.7410 } },
        },
    },
    Gnomeregan = {
        [1] = {
            ["Gnomeregan1:8"] = { { 0.7735, 0.6677 } },
        },
        [2] = {
            ["Gnomeregan1:11"] = { { 0.7575, 0.4656 } },
            ["Gnomeregan1:16"] = { { 0.2415, 0.6811 } },
        },
        [3] = {
            ["Gnomeregan1:22"] = { { 0.4311, 0.8802 } },
        },
        [4] = {
            ["Gnomeregan1:26"] = { { 0.4340, 0.6219 } },
            ["Gnomeregan2:1"] = { { 0.3124, 0.2964 } },
        },
    },
    Maraudon = {
        [1] = {
            ["Maraudon2:7"] = { { 0.5040, 0.5240 } },
            ["Maraudon1:1"] = { { 0.3583, 0.1018 } },
            ["Maraudon1:16"] = { { 0.3772, 0.7111 } },
            ["Maraudon1:22"] = { { 0.2275, 0.6621 } },
            ["Maraudon1:7"] = { { 0.1627, 0.3413 } },
        },
        [2] = {
            ["Maraudon1:27"] = { { 0.2445, 0.1392 } },
            ["Maraudon2:1"] = { { 0.4112, 0.4910 } },
            ["Maraudon2:12"] = { { 0.4122, 0.8174 } },
            ["Maraudon2:16"] = { { 0.2585, 0.7874 } },
        },
    },
    MoltenCore = {
        [1] = {
            MCGarr = { { 0.3084, 0.7006 } },
            MCGeddon = { { 0.5230, 0.7784 } },
            MCGehennas = { { 0.3323, 0.4895 } },
            MCGolemagg = { { 0.6846, 0.5868 } },
            MCLucifron = { { 0.6577, 0.3802 } },
            MCMagmadar = { { 0.6886, 0.2395 } },
            MCMajordomo = { { 0.8383, 0.6602 } },
            MCRagnaros = { { 0.5579, 0.5419 } },
            MCShazzrah = { { 0.5509, 0.8488 } },
            MCSulfuron = { { 0.8263, 0.8308 } },
        },
    },
    Ragefire = {
        [1] = {
            ["RagefireChasm:7"] = { { 0.4192, 0.8653 } },
            ["RagefireChasm:1"] = { { 0.4072, 0.5778 } },
            ["RagefireChasm:16"] = { { 0.3423, 0.8174 } },
        },
    },
    RazorfenDowns = {
        [1] = {
            ["RazorfenDowns1:16"] = { { 0.3453, 0.6677 } },
            ["RazorfenDowns1:1"] = { { 0.5908, 0.3413 } },
            ["RazorfenDowns1:10"] = { { 0.8573, 0.4686 } },
            ["RazorfenDowns1:20"] = { { 0.5295, 0.6723 } },
            ["RazorfenDowns2:1"] = { { 0.4431, 0.6048 } },
        },
    },
    RazorfenKraul = {
        [1] = {
            ["RazorfenKraul1:1"] = { { 0.6437, 0.4251 } },
            ["RazorfenKraul1:16"] = { { 0.5729, 0.3099 } },
            ["RazorfenKraul1:20"] = { { 0.0788, 0.6826 } },
            ["RazorfenKraul1:24"] = { { 0.1096, 0.3032 } },
            ["RazorfenKraul1:4"] = { { 0.8054, 0.5180 } },
            ["RazorfenKraul1:7"] = { { 0.8733, 0.4162 } },
            ["RazorfenKraul2:1"] = { { 0.2176, 0.3099 } },
            ["RazorfenKraul2:9"] = { { 0.4937, 0.4706 } },
        },
    },
    RuinsofAhnQiraj = {
        [0] = {
            AQ20Ayamiss = { { 0.6158, 0.9027 } },
            AQ20Buru = { { 0.6986, 0.6228 } },
            AQ20Kurinnaxx = { { 0.5589, 0.3593 } },
            AQ20Moam = { { 0.3283, 0.3668 } },
            AQ20Ossirian = { { 0.4311, 0.6946 } },
            AQ20Rajaxx = { { 0.5838, 0.4955 } },
        },
    },
    ScarletMonastery = {
        [1] = {
            ["SMGraveyard:1"] = { { 0.7206, 0.5973 } },
            ["SMGraveyard:16"] = { { 0.2825, 0.4336 } },
            ["SMGraveyard:21"] = { { 0.3589, 0.6629 } },
            ["SMGraveyard:5"] = { { 0.2425, 0.5629 } },
            ["SMGraveyard:9"] = { { 0.5171, 0.6788 } },
        },
        [2] = {
            ["SMLibrary:1"] = { { 0.2934, 0.8443 } },
            ["SMLibrary:16"] = { { 0.8333, 0.7455 } },
        },
        [3] = {
            ["SMHerod:1"] = { { 0.7854, 0.1093 } },
        },
        [4] = {
            ["SMCathedral:1"] = { { 0.5539, 0.2515 } },
            ["SMCathedral:16"] = { { 0.4910, 0.1677 } },
            ["SMCathedral:6"] = { { 0.4890, 0.2784 } },
        },
    },
    Scholomance = {
        [1] = {
            SCHOLOBloodStewardofKirtonos = { { 0.7891, 0.7162 } },
        },
        [2] = {
            SCHOLOKirtonostheHerald = { { 0.4950, 0.1048 } },
            SCHOLOMarduk = { { 0.4436, 0.6386 } },
            SCHOLOVectus = { { 0.4825, 0.6620 } },
        },
        [3] = {
            SCHOLODoctorTheolenKrastinov = { { 0.8872, 0.4596 } },
            SCHOLOInstructorMalicia = { { 0.7255, 0.7051 } },
            SCHOLOJandiceBarov = { { 0.5409, 0.1467 } },
            SCHOLOLorekeeperPolkelt = { { 0.7226, 0.2231 } },
            SCHOLORattlegore = { { 0.3154, 0.6467 } },
        },
        [4] = {
            SCHOLODarkmasterGandling = { { 0.6737, 0.3069 } },
            SCHOLOLadyIlluciaBarov = { { 0.6717, 0.1527 } },
            SCHOLOLordAlexeiBarov = { { 0.7914, 0.2994 } },
            SCHOLORasFrostwhisper = { { 0.4032, 0.8114 } },
            SCHOLOTheRavenian = { { 0.6737, 0.4850 } },
        },
    },
    ShadowfangKeep = {
        [1] = {
            ["ShadowfangKeep1:12"] = { { 0.2784, 0.6018 } },
            ["ShadowfangKeep1:5"] = { { 0.6667, 0.7231 } },
        },
        [2] = {
            ["ShadowfangKeep1:16"] = { { 0.3024, 0.7695 } },
        },
        [4] = {
            ["ShadowfangKeep1:28"] = { { 0.5429, 0.5374 } },
        },
        [6] = {
            ["ShadowfangKeep2:4"] = { { 0.5905, 0.5327 } },
            ["ShadowfangKeep2:8"] = { { 0.6816, 0.3353 } },
        },
    },
    Stratholme = {
        [1] = {
            STRATMalorsStrongbox = { { 0.2974, 0.4087 } },
            STRATArchivistGalford = { { 0.2713, 0.7513 } },
            STRATBalnazzar = { { 0.2036, 0.8204 } },
            STRATCannonMasterWilley = { { 0.0409, 0.5105 } },
            STRATHearthsingerForresten = { { 0.8473, 0.4542 } },
            STRATSkull = { { 0.5754, 0.6967 } },
            STRATTheUnforgiven = { { 0.7345, 0.2036 } },
            STRATTimmytheCruel = { { 0.3862, 0.3787 } },
        },
        [2] = {
            STRATBaronRivendare = { { 0.3902, 0.2051 } },
            STRATBaronessAnastari = { { 0.7445, 0.4641 } },
            STRATMagistrateBarthilas = { { 0.6437, 0.7455 } },
            STRATMalekithePallid = { { 0.6756, 0.2171 } },
            STRATNerubenkan = { { 0.5709, 0.4626 } },
            STRATRamsteintheGorger = { { 0.4511, 0.2006 } },
            STRATStonespine = { { 0.6197, 0.2509 } },
        },
    },
    TheTempleOfAtalHakkar = {
        [1] = {
            STHazzas = { { 0.4980, 0.8698 } },
            STAvatarofHakkar = { { 0.2405, 0.4566 } },
            STDreamscythe = { { 0.4980, 0.8698 } },
            STEranikus = { { 0.6647, 0.8772 } },
            STJammalan = { { 0.7595, 0.4566 } },
            STMorphaz = { { 0.4980, 0.8698 } },
            STOgom = { { 0.7595, 0.4566 } },
            STWeaver = { { 0.4980, 0.8698 } },
            -- Six troll minibosses on the balcony coins around the ring.
            STTrollMinibosses = { { 0.4481, 0.3249 }, { 0.5499, 0.3263 }, { 0.3952, 0.4596 }, { 0.6028, 0.4596 }, { 0.4491, 0.5943 }, { 0.5519, 0.5943 } },
        },
        [3] = {
            STAtalalarion = { { 0.5010, 0.5913 } },
        },
    },
    AhnQiraj = {
        [1] = {
            AQ40Emperors = { { 0.6048, 0.7006 } },
            AQ40Fankriss = { { 0.6208, 0.2275 } },
            AQ40Huhuran = { { 0.4331, 0.5015 } },
            AQ40Ouro = { { 0.3024, 0.8159 } },
            AQ40Sartura = { { 0.4441, 0.3368 } },
            AQ40Vem = { { 0.2834, 0.4970 } },
            AQ40Viscidus = { { 0.7206, 0.1811 } },
        },
        [2] = {
            AQ40Skeram = { { 0.4581, 0.5165 } },
        },
        [3] = {
            AQ40CThun = { { 0.5689, 0.6287 } },
        },
    },
    TheDeadmines = {
        [1] = {
            ["TheDeadmines1:12"] = { { 0.3633, 0.6153 } },
            ["TheDeadmines1:16"] = { { 0.5169, 0.5039 } },
            ["TheDeadmines1:20"] = { { 0.5030, 0.8668 } },
        },
        [2] = {
            ["TheDeadmines2:1"] = { { 0.1228, 0.7590 } },
            ["TheDeadmines2:10"] = { { 0.5449, 0.2350 } },
            ["TheDeadmines2:16"] = { { 0.6756, 0.4042 } },
            ["TheDeadmines2:21"] = { { 0.6048, 0.4506 } },
            ["TheDeadmines2:5"] = { { 0.6048, 0.3757 } },
        },
    },
    TheStockade = {
        [1] = {
            ["TheStockade:21"] = { { 0.7824, 0.4581 } },
            ["TheStockade:1"] = { { 0.5000, 0.2141 } },
            ["TheStockade:11"] = { { 0.1437, 0.2081 } },
            ["TheStockade:16"] = { { 0.3811, 0.2403 } },
            ["TheStockade:4"] = { { 0.6896, 0.3054 } },
            ["TheStockade:8"] = { { 0.8563, 0.5180 } },
        },
    },
    Uldaman = {
        [1] = {
            UldAncientStoneKeeper = { { 0.4741, 0.4431 } },
            UldBaelog = { { 0.5848, 0.9222 } },
            UldGalgannFirehammer = { { 0.2655, 0.3263 } },
            UldGrimlok = { { 0.2196, 0.2605 } },
            UldIronaya = { { 0.3693, 0.7395 } },
            UldObsidianSentinel = { { 0.2884, 0.6018 } },
            UldRevelosh = { { 0.5319, 0.7260 } },
        },
        [2] = {
            UldArchaedas = { { 0.5519, 0.5075 } },
        },
    },
    WailingCaverns = {
        [1] = {
            ["WailingCaverns1:16"] = { { 0.1587, 0.5689 } },
            ["WailingCaverns1:21"] = { { 0.2812, 0.3185 } },
            ["WailingCaverns1:26"] = { { 0.3064, 0.4326 } },
            ["WailingCaverns2:1"] = { { 0.8563, 0.2904 } },
            ["WailingCaverns2:16"] = { { 0.5509, 0.4671 } },
            ["WailingCaverns2:21"] = { { 0.3433, 0.1392 } },
            ["WailingCaverns2:27"] = { { 0.6583, 0.3430 } },
            ["WailingCaverns2:5"] = { { 0.9281, 0.7904 } },
            ["WailingCaverns2:9"] = { { 0.6148, 0.5374 } },
        },
    },
    ZulFarrak = {
        [0] = {
            ZFSergeantBly = { { 0.2934, 0.1707 } },
            ZFDustwraith = { { 0.2934, 0.1707 } },
            ZFAntusul = { { 0.6427, 0.2769 } },
            ZFChiefUkorzSandscalp = { { 0.4222, 0.3368 } },
            ZFGahzrilla = { { 0.3124, 0.4117 } },
            ZFHydromancerVelratha = { { 0.3124, 0.4117 } },
            ZFNekrumGutchewer = { { 0.2934, 0.1707 } },
            ZFSandfury = { { 0.2934, 0.1707 } },
            ZFSezzziz = { { 0.2934, 0.1707 } },
            ZFThekatheMartyr = { { 0.5269, 0.2650 } },
            ZFWitchDoctorZumrah = { { 0.4411, 0.1766 } },
            ZFZerillis = { { 0.5206, 0.4094 } },
        },
    },
    ZulGurub = {
        [0] = {
            ZGEdgeofMadness = { { 0.5968, 0.4641 } },
            ZGGahzranka = { { 0.5589, 0.3623 } },
            ZGArlokk = { { 0.4750, 0.2081 } },
            ZGHakkar = { { 0.4980, 0.3982 } },
            ZGJeklik = { { 0.3792, 0.7380 } },
            ZGJindo = { { 0.3154, 0.2485 } },
            ZGMandokir = { { 0.6168, 0.6766 } },
            ZGMarli = { { 0.4741, 0.7769 } },
            ZGThekal = { { 0.6168, 0.3488 } },
            ZGVenoxis = { { 0.5080, 0.5449 } },
        },
    },
    -- Burning Crusade
    AuchenaiCrypts = {
        [2] = {
            AuchCryptsExarch = { { 0.7375, 0.4985 } },
            AuchCryptsShirrak = { { 0.4621, 0.6722 } },
        },
    },
    BlackTemple = {
        -- This map patch counts the outdoor overview as level 1, so every floor is one higher than in DungeonMap.dbc.
        [1] = {
            BTSupremus = { { 0.6637, 0.4760 } },
        },
        [2] = {
            BTNajentus = { { 0.4391, 0.1916 } },
        },
        [3] = {
            BTAkama = { { 0.4092, 0.8892 } },
        },
        [4] = {
            BTBloodboil = { { 0.5369, 0.4716 } },
            BTEssencofSouls = { { 0.6168, 0.8548 } },
        },
        [5] = {
            BTGorefiend = { { 0.3922, 0.1213 } },
        },
        [6] = {
            BTShahraz = { { 0.6727, 0.3713 } },
        },
        [7] = {
            BTCouncil = { { 0.4711, 0.4386 } },
        },
        [8] = {
            BTIllidanStormrage = { { 0.5269, 0.7051 } },
        },
    },
    GruulsLair = {
        [1] = {
            GruulGruul = { { 0.2016, 0.2874 } },
            GruulsLairHighKingMaulgar = { { 0.5499, 0.5763 } },
        },
    },
    HellfireRamparts = {
        [1] = {
            HCRampOmor = { { 0.3892, 0.2051 } },
            HCRampVazruden = { { 0.3533, 0.8263 } },
            HCRampWatchkeeper = { { 0.7305, 0.3159 } },
        },
    },
    CoTMountHyjal = {
        [0] = {
            MountHyjalAnetheron = { { 0.0828, 0.6841 } },
            MountHyjalArchimonde = { { 0.7695, 0.2859 } },
            MountHyjalAzgalor = { { 0.4212, 0.3593 } },
            MountHyjalKazrogal = { { 0.4212, 0.3593 } },
            MountHyjalWinterchill = { { 0.0828, 0.6841 } },
        },
    },
    Karazhan = {
        [1] = {
            KaraAttumen = { { 0.4531, 0.8249 } },
        },
        [3] = {
            KaraMoroes = { { 0.2695, 0.6362 } },
        },
        [4] = {
            KaraMaiden = { { 0.8343, 0.5000 } },
            KaraOperaEvent = { { 0.1776, 0.3473 } },
        },
        [6] = {
            KaraNightbane = { { 0.4701, 0.9177 } },
        },
        [9] = {
            KaraCurator = { { 0.4930, 0.3668 } },
        },
        [10] = {
            KaraAran = { { 0.7156, 0.2635 } },
        },
        [11] = {
            KaraIllhoof = { { 0.5259, 0.6991 } },
        },
        [13] = {
            KaraNetherspite = { { 0.3603, 0.4192 } },
        },
        [14] = {
            KaraChess = { { 0.3593, 0.6198 } },
        },
        [17] = {
            KaraPrince = { { 0.5150, 0.3129 } },
        },
    },
    MagistersTerrace = {
        [1] = {
            SMTDelrissa = { { 0.3952, 0.5614 } },
            SMTKaelthas = { { 0.0838, 0.5015 } },
        },
        [2] = {
            SMTFireheart = { { 0.4261, 0.2231 } },
            SMTVexallus = { { 0.8333, 0.2650 } },
        },
    },
    MagtheridonsLair = {
        [1] = {
            HCMagtheridon = { { 0.6896, 0.7440 } },
        },
    },
    ManaTombs = {
        [1] = {
            AuchManaNexusPrince = { { 0.3253, 0.4910 } },
            AuchManaPandemonius = { { 0.4800, 0.2919 } },
            AuchManaTavarok = { { 0.6068, 0.7395 } },
        },
    },
    CoTHillsbradFoothills = {
        [0] = {
            CoTHillsbradDrake = { { 0.7515, 0.6617 } },
            CoTHillsbradHunter = { { 0.5050, 0.3219 } },
            CoTHillsbradSkarloc = { { 0.6916, 0.6931 } },
        },
    },
    CoilfangReservoir = {
        [1] = {
            CFRSerpentHydross = { { 0.3643, 0.8488 } },
            CFRSerpentKarathress = { { 0.5040, 0.1766 } },
            CFRSerpentLeotheras = { { 0.4162, 0.2590 } },
            CFRSerpentLurker = { { 0.4002, 0.5868 } },
            CFRSerpentMorogrim = { { 0.5948, 0.2650 } },
            CFRSerpentVashj = { { 0.7206, 0.5913 } },
        },
    },
    SethekkHalls = {
        [1] = {
            AuchSethekkDarkweaver = { { 0.4870, 0.6781 } },
        },
        [2] = {
            AuchSethekkRavenGod = { { 0.3214, 0.5464 } },
            AuchSethekkTalonKing = { { 0.3253, 0.2769 } },
        },
    },
    ShadowLabyrinth = {
        [1] = {
            AuchShadowBlackheart = { { 0.2675, 0.7066 } },
            AuchShadowGrandmaster = { { 0.5339, 0.5389 } },
            AuchShadowHellmaw = { { 0.2196, 0.3922 } },
            AuchShadowMurmur = { { 0.8094, 0.3907 } },
        },
    },
    SunwellPlateau = {
        -- This map patch counts the outdoor overview as level 1 and the Shrine of the Eclipse as level 2.
        [1] = {
            SPBrutallus = { { 0.6597, 0.8668 } },
            SPEredarTwins = { { 0.6397, 0.3249 } },
            SPFelmyst = { { 0.6597, 0.8668 } },
            SPKalecgos = { { 0.3054, 0.5135 } },
        },
        [2] = {
            SPKiljaeden = { { 0.4591, 0.6183 } },
            SPMuru = { { 0.4641, 0.2395 } },
        },
    },
    TheArcatraz = {
        [1] = {
            TKArcUnbound = { { 0.5908, 0.2395 } },
        },
        [2] = {
            TKArcDalliah = { { 0.3603, 0.7844 } },
            TKArcScryer = { { 0.1986, 0.7859 } },
        },
        [3] = {
            TKArcHarbinger = { { 0.6158, 0.3054 } },
        },
    },
    CoTTheBlackMorass = {
        [0] = {
            CoTMorassAeonus = { { 0.4780, 0.7455 } },
            CoTMorassDeja = { { 0.4780, 0.7455 } },
            CoTMorassTemporus = { { 0.4780, 0.7455 } },
        },
    },
    TheBloodFurnace = {
        [1] = {
            HCFurnaceBreaker = { { 0.5838, 0.4132 } },
            HCFurnaceBroggok = { { 0.4311, 0.2171 } },
            HCFurnaceMaker = { { 0.3832, 0.4177 } },
        },
    },
    TheBotanica = {
        [1] = {
            TKBotFreywinn = { { 0.2415, 0.2275 } },
            TKBotLaj = { { 0.3413, 0.8653 } },
            TKBotSarannis = { { 0.4441, 0.2275 } },
            TKBotSplinter = { { 0.3403, 0.3653 } },
            TKBotThorngrin = { { 0.0679, 0.4820 } },
        },
    },
    TempestKeep = {
        [1] = {
            TKEyeAlar = { { 0.5000, 0.5883 } },
            TKEyeKaelthas = { { 0.5000, 0.1467 } },
            TKEyeSolarian = { { 0.7385, 0.4910 } },
            TKEyeVoidReaver = { { 0.2625, 0.4925 } },
        },
    },
    TheMechanar = {
        [1] = {
            TKMechCapacitus = { { 0.5120, 0.3159 } },
        },
        [2] = {
            TKMechCalc = { { 0.2695, 0.6153 } },
            TKMechSepethrea = { { 0.4760, 0.1976 } },
        },
    },
    TheShatteredHalls = {
        [1] = {
            HCHallsKargath = { { 0.6727, 0.5464 } },
            HCHallsNethekurse = { { 0.3313, 0.6198 } },
            HCHallsOmrogg = { { 0.5379, 0.3428 } },
            HCHallsPorung = { { 0.2964, 0.1527 } },
        },
    },
    TheSlavePens = {
        [1] = {
            CFRSlaveMennu = { { 0.4880, 0.2680 } },
            CFRSlaveQuagmirran = { { 0.8194, 0.7710 } },
            CFRSlaveRokmar = { { 0.5768, 0.4057 } },
        },
    },
    TheSteamvault = {
        [1] = {
            CFRSteamSteamrigger = { { 0.3383, 0.8234 } },
            CFRSteamThespia = { { 0.5419, 0.1362 } },
            CFRSteamWarlord = { { 0.7625, 0.4386 } },
        },
    },
    TheUnderbog = {
        [1] = {
            CFRUnderGhazan = { { 0.7834, 0.2889 } },
            CFRUnderHungarfen = { { 0.6916, 0.9042 } },
            CFRUnderStalker = { { 0.2475, 0.4566 } },
            CFRUnderSwamplord = { { 0.4142, 0.2470 } },
        },
    },
    ZulAman = {
        [0] = {
            ZAAkilZon = { { 0.3493, 0.2290 } },
            ZAHalazzi = { { 0.5798, 0.2365 } },
            ZAJanAlai = { { 0.5539, 0.7111 } },
            ZAMalacrass = { { 0.7126, 0.5344 } },
            ZANalorakk = { { 0.4092, 0.7680 } },
            ZAZuljin = { { 0.9062, 0.5314 } },
        },
    },
    -- Wrath
    Ahnkahet = {
        [1] = {
            AhnkahetAmanitarHEROIC = { { 0.6677, 0.7844 } },
            AhnkahetJedoga = { { 0.4820, 0.7350 } },
            AhnkahetNadox = { { 0.6926, 0.2740 } },
            AhnkahetTaldaram = { { 0.6277, 0.4955 } },
            AhnkahetVolazj = { { 0.2355, 0.5060 } },
        },
        [2] = {
            AhnkahetJedoga = { { 0.6747, 0.7590 } },
            AhnkahetVolazj = { { 0.3982, 0.5105 } },
        },
    },
    AzjolNerub = {
        [1] = {
            AzjolNerubAnubarak = { { 0.6198, 0.4835 } },
        },
        [2] = {
            AzjolNerubHadronox = { { 0.4321, 0.5928 } },
        },
        [3] = {
            AzjolNerubKrikthir = { { 0.5020, 0.4476 } },
        },
    },
    DrakTharonKeep = {
        [1] = {
            DrakTharonKeepKingDred = { { 0.6088, 0.8653 } },
            DrakTharonKeepNovos = { { 0.6956, 0.4746 } },
            DrakTharonKeepTrollgore = { { 0.5659, 0.1796 } },
        },
        [2] = {
            DrakTharonKeepTharonja = { { 0.4750, 0.1332 } },
        },
    },
    Gundrak = {
        [1] = {
            GundrakColossus = { { 0.4641, 0.6542 } },
            GundrakEckHEROIC = { { 0.2525, 0.7021 } },
            GundrakGaldarah = { { 0.4651, 0.2784 } },
            GundrakMoorabi = { { 0.3952, 0.4940 } },
            GundrakSladran = { { 0.5369, 0.4880 } },
        },
    },
    HallsofLightning = {
        [1] = {
            HallsofLightningBjarngrim = { { 0.4351, 0.3713 } },
        },
        [2] = {
            HallsofLightningIonar = { { 0.6098, 0.7754 } },
            HallsofLightningLoken = { { 0.1916, 0.5195 } },
            HallsofLightningVolkhan = { { 0.3762, 0.2126 } },
        },
    },
    HallsofReflection = {
        [1] = {
            HoRFalric = { { 0.3493, 0.7500 } },
            HoRLichKing = { { 0.0998, 0.2754 } },
            HoRMarwyn = { { 0.4281, 0.6272 } },
        },
    },
    Ulduar77 = {
        [1] = {
            HallsofStoneKrystallus = { { 0.3992, 0.6063 } },
            HallsofStoneMaiden = { { 0.5010, 0.8623 } },
            HallsofStoneSjonnir = { { 0.4980, 0.1332 } },
            HallsofStoneTribunal = { { 0.8473, 0.7620 } },
        },
    },
    IcecrownCitadel = {
        [1] = {
            ICCLadyDeathwhisper = { { 0.3892, 0.8668 } },
            ICCLordMarrowgar = { { 0.3892, 0.5988 } },
        },
        [3] = {
            ICCSaurfang = { { 0.5130, 0.2186 } },
        },
        [4] = {
            ICCSindragosa = { { 0.3653, 0.2335 } },
        },
        [5] = {
            ICCCouncil = { { 0.5180, 0.1437 } },
            ICCFestergut = { { 0.1976, 0.6542 } },
            ICCPutricide = { { 0.1317, 0.5359 } },
            ICCRotface = { { 0.1976, 0.4192 } },
            ICCValithria = { { 0.7665, 0.7380 } },
        },
        [6] = {
            ICCLanathel = { { 0.5110, 0.4386 } },
        },
        [7] = {
            ICCLichKing = { { 0.4980, 0.5284 } },
        },
    },
    Naxxramas = {
        [1] = {
            Naxx80Gluth1 = { { 0.4581, 0.4431 } },
            Naxx80Grobbulus = { { 0.6158, 0.5269 } },
            Naxx80Patchwerk = { { 0.5389, 0.4207 } },
            Naxx80Thaddius = { { 0.2645, 0.1497 } },
        },
        [2] = {
            Naxx80AnubRekhan = { { 0.3054, 0.4701 } },
            Naxx80Faerlina = { { 0.4391, 0.3623 } },
            Naxx80Maexxna = { { 0.6846, 0.1557 } },
        },
        [3] = {
            Naxx80FourHorsemen = { { 0.3014, 0.7695 } },
            Naxx80Gothik = { { 0.6737, 0.5988 } },
            Naxx80Razuvious = { { 0.4261, 0.4581 } },
        },
        [4] = {
            Naxx80Heigan = { { 0.4970, 0.4581 } },
            Naxx80Loatheb = { { 0.7565, 0.2859 } },
            Naxx80Noth = { { 0.3463, 0.5659 } },
        },
        [6] = {
            Naxx80KelThuzad = { { 0.3653, 0.2275 } },
            Naxx80Sapphiron = { { 0.5649, 0.6751 } },
        },
    },
    OnyxiasLair = {
        [1] = {
            Onyxia_1 = { { 0.6727, 0.3099 } },
        },
    },
    PitofSaron = {
        [0] = {
            PoSGarfrost = { { 0.6756, 0.5509 } },
            PoSKrickIck = { { 0.4731, 0.4027 } },
            PoSTyrannus = { { 0.4411, 0.2620 } },
        },
    },
    CoTStratholme = {
        -- The terrain overview is level 1, so the city artwork is level 2.
        [2] = {
            CoTStratholmeEpoch = { { 0.6567, 0.2545 } },
            CoTStratholmeInfiniteCorruptorHEROIC = { { 0.5149, 0.4171 } },
            CoTStratholmeMalGanis = { { 0.3224, 0.4611 } },
            CoTStratholmeMeathook = { { 0.5852, 0.3872 } },
            CoTStratholmeSalramm = { { 0.5852, 0.3872 } },
        },
    },
    TheEyeofEternity = {
        [1] = {
            Malygos = { { 0.3852, 0.5000 } },
        },
    },
    TheForgeofSouls = {
        [1] = {
            FoSBronjahm = { { 0.4341, 0.5000 } },
            FoSDevourer = { { 0.4361, 0.1257 } },
        },
    },
    TheNexus = {
        [1] = {
            TheNexusAnomalus = { { 0.6148, 0.2186 } },
            TheNexusKeristrasza = { { 0.3603, 0.6766 } },
            TheNexusKolurgStoutbeardHEROIC = { { 0.1896, 0.5075 } },
            TheNexusOrmorok = { { 0.5619, 0.7275 } },
            TheNexusTelestra = { { 0.2745, 0.4012 } },
        },
    },
    TheObsidianSanctum = {
        [0] = {
            Sartharion = { { 0.5050, 0.4775 } },
        },
    },
    Nexus80 = {
        [1] = {
            OcuDrakos = { { 0.4890, 0.7590 } },
        },
        [2] = {
            OcuCloudstrider = { { 0.4601, 0.1916 } },
        },
        [3] = {
            OcuUrom = { { 0.7056, 0.2754 } },
        },
        [4] = {
            OcuEregos = { { 0.4711, 0.2081 } },
        },
    },
    TheRubySanctum = {
        [0] = {
            Halion = { { 0.4920, 0.5389 } },
        },
    },
    VioletHold = {
        [1] = {
            VioletHoldCyanigosa = { { 0.4573, 0.3155 } },
            VioletHoldErekem = { { 0.1972, 0.6598 } },
            VioletHoldIchoron = { { 0.6715, 0.2466 } },
            VioletHoldLavanthor = { { 0.6747, 0.8173 } },
            VioletHoldMoragg = { { 0.7550, 0.5285 } },
            VioletHoldXevozz = { { 0.2955, 0.4434 } },
            VioletHoldZuramat = { { 0.2366, 0.2928 } },
        },
    },
    [542] = {
        [1] = {
            TrialoftheChampionBlackKnight = { { 0.5100, 0.5250 } },
            TrialoftheChampionChampions = { { 0.5100, 0.5250 } },
            TrialoftheChampionConfessorPaletress = { { 0.5100, 0.5250 } },
            TrialoftheChampionEadricthePure = { { 0.5100, 0.5250 } },
        },
    },
    [543] = {
        [1] = {
            TrialoftheCrusaderFactionChampions = { { 0.5100, 0.5250 } },
            TrialoftheCrusaderLordJaraxxus = { { 0.5100, 0.5250 } },
            TrialoftheCrusaderNorthrendBeasts = { { 0.5100, 0.5250 } },
            TrialoftheCrusaderTwinValkyrs = { { 0.5100, 0.5250 } },
        },
        [2] = {
            TrialoftheCrusaderAnubarak = { { 0.5300, 0.3510 } },
        },
    },
    Ulduar = {
        -- This map patch counts the outdoor overview as level 1, so every floor is one higher than in DungeonMap.dbc.
        [1] = {
            UlduarDeconstructor = { { 0.4850, 0.1452 } },
            UlduarIgnis = { { 0.3822, 0.2665 } },
            UlduarLeviathan = { { 0.4920, 0.3892 } },
            UlduarRazorscale = { { 0.5429, 0.2680 } },
        },
        [2] = {
            UlduarAlgalon = { { 0.7914, 0.4626 } },
            UlduarIronCouncil = { { 0.1547, 0.5704 } },
            UlduarKologarn = { { 0.3723, 0.1243 } },
        },
        [3] = {
            UlduarAuriaya = { { 0.5120, 0.5704 } },
            UlduarFreya = { { 0.5319, 0.2305 } },
            UlduarHodir = { { 0.6687, 0.6407 } },
            UlduarThorim = { { 0.7186, 0.4865 } },
        },
        [4] = {
            UlduarVezax = { { 0.5679, 0.6063 } },
            UlduarYoggSaron = { { 0.6802, 0.4072 } },
        },
        [5] = {
            UlduarMimiron = { { 0.4351, 0.4147 } },
        },
        [6] = {
            UlduarYoggSaron = { { 0.5389, 0.6467 } },
        },
    },
    UtgardeKeep = {
        [1] = {
            UtgardeKeepKeleseth = { { 0.2874, 0.6272 } },
        },
        [2] = {
            UtgardeKeepSkarvald = { { 0.5818, 0.6138 } },
        },
        [3] = {
            UtgardeKeepIngvar = { { 0.7226, 0.3802 } },
        },
    },
    UtgardePinnacle = {
        [1] = {
            UPSorrowgrave = { { 0.3613, 0.6991 } },
        },
        [2] = {
            UPPalehoof = { { 0.6058, 0.6886 } },
            UPSkadi = { { 0.6856, 0.3638 } },
            UPYmiron = { { 0.4092, 0.5344 } },
        },
    },
    VaultofArchavon = {
        [1] = {
            VaultofArchavonArchavon1 = { { 0.4910, 0.1707 } },
            VaultofArchavonEmalon1 = { { 0.6248, 0.5524 } },
            VaultofArchavonKoralon1_A = { { 0.3593, 0.5539 } },
            VaultofArchavonToravon1 = { { 0.6248, 0.3668 } },
        },
    },
}

-- These maps can expose the first floor artwork as level zero.
journal.levelZeroUsesFirstFloor = {
    MoltenCore = true,
    Ragefire = true,
    RazorfenDowns = true,
    RazorfenKraul = true,
    TheStockade = true,
    WailingCaverns = true,
    GruulsLair = true,
    HellfireRamparts = true,
    MagtheridonsLair = true,
    ManaTombs = true,
    CoilfangReservoir = true,
    ShadowLabyrinth = true,
    TheBloodFurnace = true,
    TheBotanica = true,
    TempestKeep = true,
    TheShatteredHalls = true,
    TheSlavePens = true,
    TheUnderbog = true,
    Ahnkahet = true,
    Gundrak = true,
    HallsofReflection = true,
    Ulduar77 = true,
    OnyxiasLair = true,
    TheEyeofEternity = true,
    TheForgeofSouls = true,
    TheNexus = true,
    VioletHold = true,
    [542] = true,
    [543] = true,
    VaultofArchavon = true,
}

-- WorldMapArea IDs accepted by SetMapByID. The Coliseum IDs are in the catalog.
journal.instanceMapAreas = {
    Ahnkahet = 522,
    AhnQiraj = 766,
    AuchenaiCrypts = 722,
    AzjolNerub = 533,
    BlackfathomDeeps = 688,
    BlackrockDepths = 704,
    BlackrockSpire = 721,
    BlackTemple = 796,
    BlackwingLair = 755,
    CoilfangReservoir = 780,
    CoTHillsbradFoothills = 734,
    CoTMountHyjal = 775,
    CoTStratholme = 521,
    CoTTheBlackMorass = 733,
    DireMaul = 699,
    DrakTharonKeep = 534,
    Gnomeregan = 691,
    GruulsLair = 776,
    Gundrak = 530,
    HallsofLightning = 525,
    HallsofReflection = 603,
    HellfireRamparts = 797,
    IcecrownCitadel = 604,
    Karazhan = 799,
    MagistersTerrace = 798,
    MagtheridonsLair = 779,
    ManaTombs = 732,
    Maraudon = 750,
    MoltenCore = 696,
    Naxxramas = 535,
    Nexus80 = 528,
    OnyxiasLair = 718,
    PitofSaron = 602,
    Ragefire = 680,
    RazorfenDowns = 760,
    RazorfenKraul = 761,
    RuinsofAhnQiraj = 717,
    ScarletMonastery = 762,
    Scholomance = 763,
    SethekkHalls = 723,
    ShadowfangKeep = 764,
    ShadowLabyrinth = 724,
    Stratholme = 765,
    SunwellPlateau = 789,
    TempestKeep = 782,
    TheArcatraz = 731,
    TheBloodFurnace = 725,
    TheBotanica = 729,
    TheDeadmines = 756,
    TheEyeofEternity = 527,
    TheForgeofSouls = 601,
    TheMechanar = 730,
    TheNexus = 520,
    TheObsidianSanctum = 531,
    TheRubySanctum = 609,
    TheShatteredHalls = 710,
    TheSlavePens = 728,
    TheSteamvault = 727,
    TheStockade = 690,
    TheTempleOfAtalHakkar = 687,
    TheUnderbog = 726,
    Uldaman = 692,
    Ulduar = 529,
    Ulduar77 = 526,
    UtgardeKeep = 523,
    UtgardePinnacle = 524,
    VaultofArchavon = 532,
    VioletHold = 536,
    WailingCaverns = 749,
    ZulAman = 781,
    ZulFarrak = 686,
    ZulGurub = 697,
}
