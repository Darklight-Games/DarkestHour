//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Cagny_Recon_Clash.
//==============================================================================

class DHMapData_Armored_Cagny_Recon_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: VIII Corps armoured advance through Cagny (Operation Goodwood).
    Year=1944
    Month=7
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitDescription="Kampfgruppe von Luck"
    AlliesUnitDescription="11th Armoured Division"

    // --- Round ---
    RoundDuration=30
    NumObjectiveWin=6
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    bHardTeamRatio=true

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=8) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=8) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=16) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.

    // --- Roles ---
    // DH_BritishAntiTank: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_BritishSergeant: Corporal
    RoleItems(10)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIWeapon')

    // DH_BritishSniper: Sniper
    RoleSettings(20)=(Role=Class'DH_BritishSniper',Setting=ROLE_Limit,Value=2)

    // DH_BritishSquadMG: Light Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_BritishSquadMG',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=255) // Unlimited.

    // DH_LWRifleman: Rifleman
    RoleSettings(50)=(Role=Class'DH_LWRifleman',Setting=ROLE_Limit,Value=6)

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleGivenItems(60)=(Role=Class'DH_WHFireteamLeaderC',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHRiflemanC: Rifleman
    RoleSettings(70)=(Role=Class'DH_WHRiflemanC',Setting=ROLE_Limit,Value=12)

    // DH_WHSquadLeaderC: Sergeant
    RoleItems(80)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROMP40AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=255) // Unlimited.
}
