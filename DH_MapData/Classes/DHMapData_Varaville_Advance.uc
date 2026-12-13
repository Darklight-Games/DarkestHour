//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Varaville_Advance.
//==============================================================================

class DHMapData_Varaville_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 1st Canadian Parachute Battalion; description dates 6 June.
    Year=1944
    Month=6
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="711th Infanry Division, 15th Army"
    AlliesUnitName="1st Canadian Parachute Battalion, ‘C’ Company"
    AxisUnitDescription="0600 6 June 1944, Varaville, There are reports from units in and around Varaville of suspected enemy actions, including unconfirmed reports of enemy paratroopers. The bridge over the Divette river at Varaville is a key objective and most not be allowed to fall into enemy hands. A composite force from 711th Division has been tasked to investigate and secure the approaches to the bridge. We are not sure of the makeup of enemy forces, it may be resistance fighters for all we know."
    AlliesUnitDescription="0600 6 June 1944, Varaville, 1st Canadian Parachute Battalion, 6th British Airborne Division has parachuted into normandy in preparation for the D-Day invasion. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.
    DangerZoneBalance=-50

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=3,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=21)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,RespawnTime=250.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 4:10.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=130.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:10, unlimited spawns.

    // --- Roles ---
    // DH_BritishEngineerOx_Bucks: Combat Engineer
    RoleSettings(0)=(Role=Class'DH_BritishEngineerOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleSettings(10)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleSettings(20)=(Role=Class'DH_BritishSergeantOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_BritishSergeantOx_Bucks',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(20)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkVWeapon')
    RoleItems(21)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_BritishSquadMGOx_Bucks: Light Machine-Gunner
    RoleItems(30)=(Role=Class'DH_BritishSquadMGOx_Bucks',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(40)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(41)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Secondary,Index=1,Item=Class'DH_BHPWeapon')
    RoleItems(42)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(43)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_WHGunnerC',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')

    // DH_WHMarksmanC: Marksman
    RoleSettings(60)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(70)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROMP40AmmoPouch')
}
