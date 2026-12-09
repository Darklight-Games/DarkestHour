//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Arnhem_Bridge_Push.
//==============================================================================

class DHMapData_Arnhem_Bridge_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    AlliedNation=NATION_Britain
    // Date (high confidence): Arnhem: 1st Airborne vs II SS Panzer Corps.
    Year=1944
    Month=9
    AxisUnitName="II SS Panzer Corps"
    AlliesUnitName="1st Airborne Division 'Red Devils'"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=30
    AlliesToAxisRatio=0.45
    BaseMunitionPercentages(1)=45.0
    bIsDangerZoneInitiallyEnabled=false
    Season=SEASON_Autumn
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(Tag=recon,VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=recon,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(Tag=tank,VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=tank,VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Amount=8,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(1)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(2)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Amount=6,Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WSSGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(4)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleItems(5)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedWeapon')
    RoleItems(6)=(Role=Class'DH_WSSSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(7)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(8)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6)
    RoleItems(9)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=8,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WSSTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateAmmo',Amount=6)
}
