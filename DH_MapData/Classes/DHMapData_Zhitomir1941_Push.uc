//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Zhitomir1941_Push.
//==============================================================================

class DHMapData_Zhitomir1941_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: July 9th 1941.
    Year=1941
    Month=7
    AxisUnitName="62. Infanterie-Division, Heeresgruppe Süd"
    AlliesUnitName="12th Army"
    AxisUnitDescription="Part of Army Group South tasked with encircling Kiev after breaking through the Stalin Line. "
    AlliesUnitDescription="Remnants of the defeated army at the Stalin Line."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    RoundDuration=20
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=38.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=120
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
}
