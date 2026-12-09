//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Simonskall_Push.
//==============================================================================

class DHMapData_Simonskall_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Level description: 4th November 1944.
    Year=1944
    Month=11
    AxisUnitName="Luftwaffenfestungsbatallion XXIV."
    AlliesUnitName="110th Infantry Regiment"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    RoundDuration=40
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=58
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
}
