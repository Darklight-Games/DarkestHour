//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Radar_Advance.
//==============================================================================

class DHMapData_Radar_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler: shortly after D-Day.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.505

    // --- Environment ---
    Season=SEASON_Autumn

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=30)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1) // Respawn 1:10, unlimited spawns.
    VehiclePools(2)=(Tag=sdkfz,VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(4)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIINTank_CamoTwo',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(8)=(Tag=m3at1,VehicleClass=Class'DH_M3A1HalftrackTransport',RespawnTime=100.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:40, unlimited spawns.
    VehiclePools(9)=(Tag=trcc,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(10)=(Tag=supp_extra,VehicleClass=Class'DH_GMCTruckSupport',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(11)=(Tag=priest,VehicleClass=Class'DH_M7Priest',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10:00, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank3rd: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=2)

    // DH_USEngineer3rd: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineer3rd',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_USSergeant3rd: Sergeant
    RoleSettings(20)=(Role=Class'DH_USSergeant3rd',Setting=ROLE_Limit,Value=1)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(30)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleItems(40)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleGivenItems(50)=(Role=Class'DH_WHFireteamLeader',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHMarksman: Marksman
    RoleItems(60)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleItems(70)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
