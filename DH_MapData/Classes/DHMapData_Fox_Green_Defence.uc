//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Fox_Green_Defence.
//==============================================================================

class DHMapData_Fox_Green_Defence extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Defence'
    // Date (high confidence): Description dates 6 June 1944.
    Year=1944
    Month=6
    AxisUnitName="Grenadier-Regiment 726, 716. Infanterie-Division"
    AlliesUnitName="16th Infantry Regiment, 1st Infantry Division"
    AxisUnitDescription="Static defense unit manning the Atlantic Wall along the Normandy Coast."
    AlliesUnitDescription="US 1st Infantry Division hits the beach at Omaha early on June 6th, 1944"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=120
}
