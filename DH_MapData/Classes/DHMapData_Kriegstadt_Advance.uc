//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kriegstadt_Advance.
//==============================================================================

class DHMapData_Kriegstadt_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler: Berlin, around the Moltke Bridge.
    Year=1945
    Month=4
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="11.SS Division, XVIII Panzergrenadier Div. and Volkssturm elements"
    AlliesUnitName="12th Army, RKKA"
    AxisUnitDescription="Defend Kriegstadt"
    AlliesUnitDescription="Assault Kriegstadt"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=20
    AxisReinforcementInterval=40
    AlliesReinforcementInterval=15
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=30.0 // Axis.
    BaseMunitionPercentages(1)=65.0 // Allies.

    // --- Environment ---
    TempFahrenheit=48
    Weather=WEATHER_Rainy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(3)=Class'DH_Granatwerfer34MortarConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=6,MaxActive=3)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=4,MaxActive=2)

    // Allies constructions
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=110
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=1,MaxActive=1) // Respawn 1:20.
    VehiclePools(1)=(Tag=UnlockPanther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(2)=(Tag=UnlockTiger,VehicleClass=Class'DH_TigerTank_CamoOne',RespawnTime=10.0,MaxSpawns=1,MaxActive=1) // Respawn 10 seconds.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:33.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_Berlin',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=2,MaxActive=1) // Respawn 5:33.
    VehiclePools(5)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20.
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVJTank',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1) // Respawn 5:33.
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.

    // Allies vehicles
    VehiclePools(8)=(VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=280.0,MaxSpawns=5,MaxActive=1) // Respawn 4:40.
    VehiclePools(11)=(VehicleClass=Class'DH_ISU152Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=280.0,MaxSpawns=6,MaxActive=1) // Respawn 4:40.
    VehiclePools(12)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:33.
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Berlin',bIsInitiallyActive=true,RespawnTime=260.0,MaxSpawns=5,MaxActive=1) // Respawn 4:20.
    VehiclePools(14)=(VehicleClass=Class'DH_SU76Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=1) // Respawn 2:00.
    VehiclePools(15)=(Tag=awardlogi,VehicleClass=Class'DH_ZiS5vTruckSupport',RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.

    // --- Roles ---
    // DH_LWGunner: Machine-Gunner
    RoleItems(0)=(Role=Class'DH_LWGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_C96Weapon')

    // DH_RKKA_GreatcoatFireteamLeaderLate: Fireteam Leader
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(12)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')

    // DH_RKKA_GreatcoatGunnerLate: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(30)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')

    // DH_RKKA_GreatcoatSniperLate: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(41)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')
    RoleItems(42)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=8)
    RoleItems(50)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RolePawns(50)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)

    // DH_RKKA_StandardEngineerLate: Combat Engineer
    RoleSettings(60)=(Role=Class'DH_RKKA_StandardEngineerLate',Setting=ROLE_Limit,Value=4)
    RoleItems(60)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(62)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RoleItems(63)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_RPG43GrenadeWeapon')
    RoleItems(64)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(65)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(66)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleGivenItems(60)=(Role=Class'DH_RKKA_StandardEngineerLate',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(61)=(Role=Class'DH_RKKA_StandardEngineerLate',Item="dh_weapons.DH_satchelcharge10lb10sweapon")
    RolePawns(60)=(Role=Class'DH_RKKA_StandardEngineerLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)

    // DH_RKKA_StandardSquadLeaderLate: Squad Leader
    RoleItems(70)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleItems(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(81)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(82)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_VSAssault: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=2)

    // DH_VSGunner: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(100)=(Role=Class'DH_VSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_VSRifleman: Rifleman
    RoleSettings(110)=(Role=Class'DH_VSRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(111)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(112)=(Role=Class'DH_VSRifleman',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHAntiTankC: Tank Hunter
    RoleGivenItems(120)=(Role=Class'DH_WHAntiTankC',Item="DH_weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(121)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHFireteamLeader: Corporal
    RoleItems(130)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHRifleman: Rifleman
    RoleSettings(140)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=10)

    // DH_WHTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)

    // DH_WSSAssault: Assault Trooper
    RoleSettings(160)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)

    // DH_WSSSquadLeader: Sergeant
    RoleItems(170)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
}
