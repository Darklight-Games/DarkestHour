//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kriegstadt_Push_USA.
//==============================================================================

class DHMapData_Kriegstadt_Push_USA extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (confirmed confidence): Confirmed by lead leveler: Berlin, around the Moltke Bridge.
    Year=1945
    Month=4
    AxisUnitName="11.SS Division & XVIII Panzergrenadier Div."
    AlliesUnitName="29th Infantry Division, supported by the 4th AD"
    AxisUnitDescription="Defend Kriegstadt"
    AlliesUnitDescription="Assault Kriegstadt"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=15
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=35.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=57
}
