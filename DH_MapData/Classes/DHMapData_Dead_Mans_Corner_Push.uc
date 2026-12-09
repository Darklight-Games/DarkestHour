//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Dead_Man's_Corner_Push.
//==============================================================================

class DHMapData_Dead_Mans_Corner_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    // Date (medium confidence): Dead Man's Corner near Carentan; no units named.
    Year=1944
    Month=6
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    RoundDuration=15
    AlliesToAxisRatio=0.55
    TempFahrenheit=78
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1)
}
