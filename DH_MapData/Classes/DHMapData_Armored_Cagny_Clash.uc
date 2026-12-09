//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Cagny_Clash.
//==============================================================================

class DHMapData_Armored_Cagny_Clash extends DHMapData;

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
    TempFahrenheit=80
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=6)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=10)
    VehiclePools(9)=(VehicleClass=Class'DH_Cromwell6PdrTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    RoleSettings(0)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_BritishSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=255)
    RoleSettings(4)=(Role=Class'DH_LWRifleman',Setting=ROLE_Limit,Value=6)
    RoleSettings(5)=(Role=Class'DH_WHRiflemanC',Setting=ROLE_Limit,Value=12)
    RoleSettings(6)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=255)
    RoleItems(0)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIWeapon')
    RoleItems(1)=(Role=Class'DH_BritishSquadMG',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(2)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(4)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WHFireteamLeaderC',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
