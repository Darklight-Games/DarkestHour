//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Chambois_Push.
//==============================================================================

class DHMapData_Chambois_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    // Date (high confidence): 90th Division at Chambois: Falaise Gap.
    Year=1944
    Month=8
    AxisUnitName="Various Units of 5. Armee and 7. Armee"
    AlliesUnitName="359th Infantry Regiment, 90th Infantry Division"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=40
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
