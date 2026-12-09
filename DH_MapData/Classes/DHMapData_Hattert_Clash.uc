//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hattert_Clash.
//==============================================================================

class DHMapData_Hattert_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=10
    AxisUnitName="Panzer-Brigade 107"
    AlliesUnitName="Task Force Wemple, Combat Command R, 7th Armored Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    Season=SEASON_Autumn
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=26)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,RespawnTime=360.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=700.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoTwo',RespawnTime=400.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',RespawnTime=600.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_USSergeant3rd',Setting=ROLE_Limit,Value=1)
    RoleSettings(3)=(Role=Class'DH_WSSMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon',Amount=1)
    RoleItems(1)=(Role=Class'DH_USCorporal3rd',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(2)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon',Amount=18,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(5)=(Role=Class'DH_WSSCombatEngineer_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(6)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(7)=(Role=Class'DH_WSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTank3rd',Item="DH_weapons.DH_BazookaM9Weapon")
    RoleGivenItems(1)=(Role=Class'DH_WSSAntiTank_Autumn',Item="DH_weapons.DH_PanzerschreckWeapon_Camo")
    RoleGivenItems(2)=(Role=Class'DH_WSSFireteamLeader_Autumn',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(3)=(Role=Class'DH_WSSSquadLeader_Autumn',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(4)=(Role=Class'DH_WSSSquadLeader_Autumn',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
