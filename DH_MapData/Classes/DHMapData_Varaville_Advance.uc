//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Varaville_Advance.
//==============================================================================

class DHMapData_Varaville_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): 1st Canadian Parachute Battalion; description dates 6 June.
    Year=1944
    Month=6
    AxisUnitName="711th Infanry Division, 15th Army"
    AlliesUnitName="1st Canadian Parachute Battalion, ‘C’ Company"
    AxisUnitDescription="0600 6 June 1944, Varaville, There are reports from units in and around Varaville of suspected enemy actions, including unconfirmed reports of enemy paratroopers. The bridge over the Divette river at Varaville is a key objective and most not be allowed to fall into enemy hands. A composite force from 711th Division has been tasked to investigate and secure the approaches to the bridge. We are not sure of the makeup of enemy forces, it may be resistance fighters for all we know."
    AlliesUnitDescription="0600 6 June 1944, Varaville, 1st Canadian Parachute Battalion, 6th British Airborne Division has parachuted into normandy in preparation for the D-Day invasion. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    DangerZoneBalance=-50
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=3,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_LeIG18GunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=21)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,RespawnTime=250.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=130.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
