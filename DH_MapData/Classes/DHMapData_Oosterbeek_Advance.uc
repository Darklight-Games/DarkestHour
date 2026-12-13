//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Oosterbeek_Advance.
//==============================================================================

class DHMapData_Oosterbeek_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 1st Airborne at Oosterbeek.
    Year=1944
    Month=9
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="SS mixed Infantry Battalion (Kampfgruppe Harder & Kampfgruppe Allworden)"
    AlliesUnitName="1st Airborne Divsion"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=8
    AxisReinforcementInterval=14
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=85

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'

    // --- Setup phase ---
    SetupPhaseDuration=90
    SpawningEnabledTime=15
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank',RespawnTime=210.0,MaxSpawns=4,MaxActive=1) // Respawn 3:30.
    VehiclePools(1)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(3)=(Tag=Jagdpanther,VehicleClass=Class'DH_JagdpantherTank_CamoTwo',RespawnTime=240.0,MaxSpawns=4,MaxActive=1) // Respawn 4:00.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(8)=(Tag=churchill8,VehicleClass=Class'DH_ChurchillMkVIITank',RespawnTime=240.0,MaxSpawns=8,MaxActive=1) // Respawn 4:00.
    VehiclePools(9)=(VehicleClass=Class'DH_Cromwell95mmTank',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1) // Respawn 4:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_BritishAntiTankOx_Bucks: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=2)

    // DH_BritishEngineerOx_Bucks: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleGivenItems(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(11)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_BritishRiflemanOx_Bucks: Rifleman
    RoleItems(20)=(Role=Class'DH_BritishRiflemanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(40)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(40)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(41)=(Role=Class'DH_WSSAntiTank',Item="")

    // DH_WSSAssault: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(51)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSAssault (instance 1): Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WSSAssault',Instance=1,Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WSSAssault',Instance=1,Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSCombatEngineer: Combat Engineer
    RoleSettings(70)=(Role=Class'DH_WSSCombatEngineer',Setting=ROLE_Limit,Value=3)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(80)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(81)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')

    // DH_WSSRifleman: Rifleman
    RoleSettings(90)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')
    RoleItems(91)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSSquadLeader: Sergeant
    RoleItems(100)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')
    RoleItems(101)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_M712Weapon')
    RoleItems(102)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon')
    RoleItems(103)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleGivenItems(100)=(Role=Class'DH_WSSSquadLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSTanker: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(110)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(111)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(112)=(Role=Class'DH_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_C96Weapon')
}
