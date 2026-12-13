//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Schijndel_Advance.
//==============================================================================

class DHMapData_Schijndel_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (low confidence): 9th Para Battalion and Royal Scots Greys vs 275th Division near Schijndel.
    Year=1944
    Month=10
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="1/948 Regiment 275 Grenadier Division"
    AlliesUnitName="9th Battalion, Parachute Regiment/ Royal Scots Greys"
    AxisUnitDescription="From: HQ 275th Infanterie Division||To: 1. Abteilung, 984 Grenadiere Regiment||British Paratroopers have executed landings all around your position at Schijndel. Be prepared for them to link up with medium armored forces reported moving into your sector.||Schijndel is a critical element to disrupt their supply lines needed for the invasion landings. You must destroy the enemy forces and retain control of Schijndel.||A detachment of assault guns is moving now to your support. Hold your positions!||Made by Cpl. van den Dungen [29th ID], 6.0 Port and Edit by Pvt. Kreidelheim [29th ID]"
    AlliesUnitDescription="From: HQ 3rd Parachute Brigade||To: 9th Battalion, Parachute Regiment||Advance on Schijndel with utmost speed and take control of the village.||You will link up on the West side with tanks of Royal Scots Greys.||Aerial reconaissance reports German self-propelled guns in the immediate area. Larger German units are moving toward Schijndel from the East so speed is of the essence.||Use your armoured support well, it is likely the key to victory.||Made by Cpl. van den Dungen [29th ID], 6.0 Port and Edit by Pvt. Kreidelheim [29th ID]"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=22
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.51

    // --- Setup phase ---
    SetupPhaseDuration=125
    SpawningEnabledTime=40
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true,OnVehicleSpawnedEvent=5) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1) // Respawn 3:20, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(4)=(Tag=sdzd,VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Marder3MDestroyer',bIsInitiallyActive=true,RespawnTime=66.0,MaxSpawns=3,MaxActive=1) // Respawn 1:06.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=210.0,MaxSpawns=3,MaxActive=1) // Respawn 3:30.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Cromwell6PdrTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=210.0,MaxSpawns=255,MaxActive=1) // Respawn 3:30, unlimited spawns.

    // --- Roles ---
    // DH_12thSSAntiTank: Tank Hunter
    RoleItems(0)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(1)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon')
    RoleItems(2)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=None)

    // DH_12thSSAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_12thSSAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleItems(10)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon')
    RoleItems(11)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_12thSSCombatEngineer: Combat Engineer
    RoleGivenItems(20)=(Role=Class'DH_12thSSCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(21)=(Role=Class'DH_12thSSCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_12thSSSquadLeader: Sergeant
    RoleItems(30)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(31)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(32)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(33)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Grenade,Index=2,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(30)=(Role=Class'DH_12thSSSquadLeader',Item="DH_Equipment.DH_GerBinocularsItem")

    // DH_BritishAntiTankOx_Bucks: Tank Hunter
    RoleItems(40)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(41)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(42)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(43)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_BritishEngineerOx_Bucks: Combat Engineer
    RoleSettings(50)=(Role=Class'DH_BritishEngineerOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(51)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Primary,Index=1,Item=Class'DH_EnfieldNo4Weapon')
    RoleItems(52)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleGivenItems(50)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(51)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleItems(60)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')
    RoleItems(61)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_BritishRiflemanOx_Bucks: Rifleman
    RoleItems(70)=(Role=Class'DH_BritishRiflemanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleItems(80)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon')
    RoleItems(81)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon')
    RoleGivenItems(80)=(Role=Class'DH_BritishSergeantOx_Bucks',Item="DH_Equipment.DHBinocularsItem")

    // DH_BritishSquadMGOx_Bucks: Light Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_BritishSquadMGOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(100)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=4)
}
