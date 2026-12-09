//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Vossenack_Push.
//==============================================================================

class DHMapData_Vossenack_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): 109th Infantry at Vossenack.
    Year=1944
    Month=11
    AxisUnitName="II./PzGrenRgt 60; II./PzGrenRgt 156 "
    AlliesUnitName="109 Inf.Rgt.; 146th Engineer Combat Battalion; 707th Tank Battallion"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=5
    TempFahrenheit=35
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_Camo',bIsInitiallyActive=true,RespawnTime=144.0,MaxSpawns=8,MaxActive=1)
}
