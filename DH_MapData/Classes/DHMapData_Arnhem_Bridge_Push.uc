//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Arnhem_Bridge_Push.
//==============================================================================

class DHMapData_Arnhem_Bridge_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    // Date (high confidence): Arnhem: 1st Airborne vs II SS Panzer Corps.
    Year=1944
    Month=9
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="II SS Panzer Corps"
    AlliesUnitName="1st Airborne Division 'Red Devils'"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=30
    NumObjectiveWin=7
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.45
    BaseMunitionPercentages(1)=45.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    Season=SEASON_Autumn

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=recon,VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds.
    VehiclePools(1)=(Tag=recon,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(2)=(Tag=tank,VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:15.
    VehiclePools(3)=(Tag=tank,VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1) // Respawn 1:30.

    // --- Roles ---
    // DH_BritishAntiTankOx_Bucks: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleItems(10)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_WSSAssault: Assault Trooper
    RoleItems(20)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WSSGunner: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_WSSGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WSSSniper: Sniper
    RoleItems(40)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedWeapon')
    RoleItems(41)=(Role=Class'DH_WSSSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WSSSquadLeader: Sergeant
    RoleItems(50)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(51)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')

    // DH_WSSTanker: Tank Crewman
    RoleItems(60)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WSSTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateAmmo')
}
