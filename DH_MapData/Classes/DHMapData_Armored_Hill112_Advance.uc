//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Hill112_Advance.
//==============================================================================

class DHMapData_Armored_Hill112_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Hill 112: Operation Jupiter.
    Year=1944
    Month=7
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="10th SS Panzer Division, Panzer Lehr, 102nd SS Heavy Panzer Battalion"
    AlliesUnitName="4th Armoured Brigade, 15th Infantry Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=7
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    AlliesToAxisRatio=0.6
    bHardTeamRatio=true

    // --- Environment ---
    TempFahrenheit=60

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=42,AlliesReinforcements=55)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_JagdpantherTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=5,MaxActive=1) // Respawn 2:00.
    VehiclePools(2)=(VehicleClass=Class'DH_HetzerDestroyer_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=2) // Respawn 1:15, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_Tiger2BTank_AmbushCamo212',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=2,MaxActive=1) // Respawn 5:00.

    // Allies vehicles
    VehiclePools(12)=(VehicleClass=Class'DH_Cromwell95mmTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=25) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // --- Roles ---
    // DH_BritishAntiTankHampshires: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankHampshires',Setting=ROLE_Limit,Value=3)

    // DH_BritishLanceCorporalHampshires: Lance Corporal
    RoleItems(10)=(Role=Class'DH_BritishLanceCorporalHampshires',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon')

    // DH_BritishSergeantHampshires: Corporal
    RoleItems(20)=(Role=Class'DH_BritishSergeantHampshires',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIIWeapon')
    RoleItems(21)=(Role=Class'DH_BritishSergeantHampshires',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_BritishSquadMGHampshires: Light Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_BritishSquadMGHampshires',Setting=ROLE_Limit,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=25)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSMortarman: Mortar Operator
    RoleItems(80)=(Role=Class'DH_WSSMortarman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSSniper: Sniper
    RoleItems(90)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSSquadLeader: Sergeant
    RoleItems(100)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(110)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
