//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ramelle_Push.
//==============================================================================

class DHMapData_Ramelle_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=6
    AxisUnitName="2nd SS Panzer Division"
    AlliesUnitName="2nd Ranger Battalion, 101st Airborne Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=15
    RoundDuration=17
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,RespawnTime=14.0,MaxSpawns=1,MaxActive=1)
}
