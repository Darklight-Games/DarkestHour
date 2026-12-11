//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-HedgeHog_Push.
//==============================================================================

class DHMapData_HedgeHog_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Hedgehog, Ukraine, 28 June 1944.
    Year=1944
    Month=6
    AxisUnitName="Kampfgruppe 18"
    AlliesUnitName="8 Guards Mechanised Brigade"
    AxisUnitDescription="Another German Kampfgruppe, based on units from the 18th PanzerGrenadier Division, retreating in the face of massive Soviet assaults as Army Group Centre is destroyed around them.||Objectives:||You have 3 sets of buildings to defend and you must retain control of at least one of them until the end. If the Soviets should take one you will need to try and retake it or the Soviets will inevitably win. Remember that you have artillery support and can use it as a 'curtain' to hold the Soviet attacks back."
    AlliesUnitDescription="A Rifle Battalion of 8th Guards Mechanised Brigade, as the lead elements of 3rd Guards Mechanised Corps. The unit is pursuing the retreating Germans as rapidly as possible with the clear aim of preventing any from escaping the vast encirclements taking place.||Objectives:||You need to take all 3 of the sets of buildings. The Germans are spread thinly trying to hold them all and it becomes a question of coordinating your efforts to chew off one Objective after another, without losing any to German counterattacks."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15
    RoundDuration=20
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
