//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Butovo_Advance.
//==============================================================================

class DHMapData_Butovo_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Grossdeutschland at Butovo: start of Kursk.
    Year=1943
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Panzer-Regiment von Lauchert and Panzer-Regiment GD, Panzergrenadier-Division Großdeutschland"
    AlliesUnitName="73rd Guards Antitank Battalion, Elements of Fifth Guards Tank Army"
    AxisUnitDescription="Our units have overcome the last of the Red Army's stubborn resistance of his frontline positions. We are only a little behind schedule, but the losses we suffered were heavier than expected. Our Kampfgruppe, initially held back, is now ready to burst forward and seize several important operational objectives over the next 2 days.||For this first phase we shall advance at top speed and seize a critical road junction while our infantry mops up pockets of resistance. Because of the need for speed and the favourable terrain ahead, which is largely featureless, we shall move on without accompanying infantry. They will follow us probably within the hour and join us later on today for our next objective, a small town, which is expected to be defended well, If it turns out that more than light resistance is found, we shall halt and await the infantry to arrive before moving on further. However, we must remember speed is our greatest weapon and therefore only heavy resistance can be allowed to slow us down!||We do not know much about the enemy's rear positions. We have determined that they were not unaware of our intentions to launch an attack in this sector, so it should be assumed that there is at least a screening force of some sort in between us and our objectives. Aerial recon was conducted just prior to our assault and did not find substantial forces or fortifications."
    AlliesUnitDescription="Early this morning the vanguard of a German Panzer Division was spotted advancing in our general direction. It must be assumed that they intend to storm our positions as their numbers indicate nothing less than a full attack. Fortunately most of our Battalion is deployed and lying in wait.||Our mission is to maintain control of an important supply road through a prehistoric riverbed. There are ample places to defend, but it is expected of us to retain control of both banks of the old river since they afford strategic control of the crossroads area.||All our units are dug in and command superior firing positions along the expected advance route. Many of our comrades are veterans of Stalingrad and have not forgotten what they have learned. This will help those of our ranks who have not had the honor to fight for the Mothrland before today!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=70.0 // Allies.

    // --- Environment ---
    TempFahrenheit=80

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=6,MaxActive=3)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=4,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=40)

    // --- Vehicles ---
    MaxTeamVehicles(0)=6 // Axis.
    MaxTeamVehicles(1)=6 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGLateTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(Tag=Panther,VehicleClass=Class'DH_PantherDTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=10,MaxActive=2) // Respawn 2:00.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIILTank_Camo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(4)=(Tag=truck,VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(Tag=stug,VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_T3476Tank_German',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=2,MaxActive=1) // Respawn 3:40.
    VehiclePools(7)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank',RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(8)=(Tag=pzivvvverly,VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoOne',RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(9)=(Tag=pzivvvverly2,VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(10)=(Tag=Tiger,VehicleClass=Class'DH_PanzerIIINTank',RespawnTime=50.0,MaxSpawns=255,MaxActive=1) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(11)=(Tag=WespeBattery,VehicleClass=Class'DH_WespeTankCamoTwo',RespawnTime=180.0,MaxSpawns=6,MaxActive=3) // Respawn 3:00.

    // Allies vehicles
    VehiclePools(12)=(Tag=SovietLogi,VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(14)=(Tag=kvgreen,VehicleClass=Class'DH_KV1sTank_Green',RespawnTime=140.0,MaxSpawns=2,MaxActive=1) // Respawn 2:20.
    VehiclePools(15)=(Tag=t34cao,VehicleClass=Class'DH_T3476Tank_CamoA',RespawnTime=100.0,MaxSpawns=5,MaxActive=2) // Respawn 1:40.
    VehiclePools(16)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,InitialSpawnTimer=140,RespawnTime=255.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 4:15, unlimited spawns.
    VehiclePools(17)=(Tag=kvlate,VehicleClass=Class'DH_KV1sTank_Late',RespawnTime=180.0,MaxSpawns=3,MaxActive=1) // Respawn 3:00.
    VehiclePools(18)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,InitialSpawnTimer=140,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(19)=(Tag=T34,VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,InitialSpawnTimer=150,RespawnTime=120.0,MaxSpawns=255,MaxActive=4) // Respawn 2:00, unlimited spawns.
    VehiclePools(20)=(Tag=kv1e,VehicleClass=Class'DH_KV1ETank',RespawnTime=200.0,MaxSpawns=3,MaxActive=1) // Respawn 3:20.
    VehiclePools(21)=(Tag=isuu52,VehicleClass=Class'DH_ISU152Destroyer',RespawnTime=150.0,MaxSpawns=1,MaxActive=1) // Respawn 2:30.

    // --- Roles ---
    // DH_RKKA_StandardAntiTankLate: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Setting=ROLE_Limit,Value=4)
    RoleGivenItems(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Item="")

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_StandardEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_RKKA_StandardFireteamLeaderLate: Fireteam Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(31)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(32)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_StandardGunner: Machine-Gunner
    RoleItems(40)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSniper: Sniper
    RoleGivenItems(60)=(Role=Class'DH_RKKA_StandardSniper',Item="DH_Equipment.DHBinocularsItemSoviet")

    // DH_RKKA_StandardSquadLeader: Squad Leader
    RoleSettings(70)=(Role=Class'DH_RKKA_StandardSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=6)
    RoleItems(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon')
    RoleItems(81)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon')
    RoleItems(82)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(90)=(Role=Class'DH_WHAntiTankC',Item="dh_weapons.dh_glweapon")

    // DH_WHCombatEngineer: Combat Engineer
    RoleItems(100)=(Role=Class'DH_WHCombatEngineer',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleSettings(110)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksman: Marksman
    RoleItems(130)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleSettings(140)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleItems(140)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')
    RoleItems(141)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(142)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WHSniperC: Sniper
    RoleItems(150)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(151)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(152)=(Role=Class'DH_WHSniperC',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(160)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)

    // DH_WHTanker: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=6)
    RoleItems(170)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(171)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
