//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Cagny_Recon_Clash.
//==============================================================================

class DHMapData_Armored_Cagny_Recon_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: VIII Corps armoured advance through Cagny (Operation Goodwood).
    Year=1944
    Month=7
    AxisUnitDescription="Kampfgruppe von Luck"
    AlliesUnitDescription="11th Armoured Division"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=30
    bHardTeamRatio=true
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=8)
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=8)
    VehiclePools(2)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=16)
    VehiclePools(5)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)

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
