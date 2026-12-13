//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Jurques_Advance.
//==============================================================================

class DHMapData_Jurques_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: August 3 1944, Tiger Hill near Jurques.
    Year=1944
    Month=8
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="Panzeraufklärungs-Abteilung 21 and Sturmgeschütz-Abteilung 200, 21. Panzer-Division"
    AlliesUnitName="7th Battalion, 130th Brigade, Hampshire Regiment and Sherwood Rangers Yeomanry"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=5

    // --- Environment ---
    TempFahrenheit=75
    Season=SEASON_Autumn

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_M116GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.

    // Allies constructions
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Britain',Limit=-1,MaxActive=7) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=85
    PhaseEndReinforcements=(AxisReinforcements=32,AlliesReinforcements=29)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(4)=(Tag=marder,VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds.
    VehiclePools(5)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIILTank_Camo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1) // Respawn 1:20, unlimited spawns.
    VehiclePools(6)=(Tag=pzivspawn,VehicleClass=Class'DH_PanzerIVHTank_21stPanzerDiv_Normandy',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20.
    VehiclePools(8)=(Tag=stummel,VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(9)=(VehicleClass=Class'DH_WespeTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(11)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=99.0,MaxSpawns=255,MaxActive=3) // Respawn 1:39, unlimited spawns.
    VehiclePools(14)=(Tag=fireflspawn,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(15)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1) // Respawn 3:00.
    VehiclePools(16)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_BritishAntiTankHampshires: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankHampshires',Setting=ROLE_Limit,Value=2)

    // DH_BritishEngineerHampshires: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_BritishEngineerHampshires',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(11)=(Role=Class'DH_BritishEngineerHampshires',Setting=ROLE_LimitOver44,Value=2)

    // DH_BritishLanceCorporalHampshires: Lance Corporal
    RoleSettings(20)=(Role=Class'DH_BritishLanceCorporalHampshires',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_BritishLanceCorporalHampshires',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(22)=(Role=Class'DH_BritishLanceCorporalHampshires',Setting=ROLE_LimitOver44,Value=3)

    // DH_BritishSergeantHampshires: Corporal
    RoleSettings(30)=(Role=Class'DH_BritishSergeantHampshires',Setting=ROLE_Limit,Value=3)
    RoleSettings(31)=(Role=Class'DH_BritishSergeantHampshires',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(32)=(Role=Class'DH_BritishSergeantHampshires',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(30)=(Role=Class'DH_BritishSergeantHampshires',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(31)=(Role=Class'DH_BritishSergeantHampshires',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(32)=(Role=Class'DH_BritishSergeantHampshires',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_BritishSniperHampshires: Sniper
    RoleSettings(40)=(Role=Class'DH_BritishSniperHampshires',Setting=ROLE_Limit,Value=2)

    // DH_BritishSquadMGHampshires: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_BritishSquadMGHampshires',Setting=ROLE_Limit,Value=3)
    RoleSettings(51)=(Role=Class'DH_BritishSquadMGHampshires',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(52)=(Role=Class'DH_BritishSquadMGHampshires',Setting=ROLE_LimitOver44,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=4)
    RoleItems(60)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(61)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(70)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(71)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_LimitOver44,Value=1)

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(100)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_LimitOver44,Value=2)

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(110)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=4)
    RoleItems(120)=(Role=Class'DH_WHGunnerC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')

    // DH_WHMarksmanC: Marksman
    RoleGivenItems(130)=(Role=Class'DH_WHMarksmanC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHRiflemanC: Rifleman
    RoleItems(140)=(Role=Class'DH_WHRiflemanC',Slot=SLOT_Primary,Index=2,Item=Class'DH_G98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSniperC: Sniper
    RoleItems(150)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')
    RoleGivenItems(150)=(Role=Class'DH_WHSniperC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(160)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(160)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(161)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')

    // DH_WHTanker: Tank Crewman
    RoleItems(170)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
