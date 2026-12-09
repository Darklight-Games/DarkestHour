//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Tractable_Advance.
//==============================================================================

class DHMapData_Armored_Tractable_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Operation Tractable.
    Year=1944
    Month=8
    AxisUnitName="89. Infanterie-Division and 116. Panzer-Division"
    AlliesUnitName="4th Canadian Armored Division"
    AxisUnitDescription="We must keep the gap open, so our comrades can escape the kessel and keep fighting - hold this area at all costs! Expect lots of opposing armor, but know that our own panzer forces are with you and outclass the enemy. You may fall back when absolutely necessary from outlying areas, trading a little space for precious time. But make the enemy bleed for every metre of ground, and under no circumstance may you give up Saint-Lambert-sur-Dives!"
    AlliesUnitDescription="Take the Saint-Lambert-sur-Dives area - and do it fast! We can't give the enemy time to breathe. Drive on and maintain the momentum at all costs. The longer this takes, the more Germans can escape encirclement in the Falaise pocket. This is a once only opportunity to cut the war short by trapping and destroying most of the enemy forces. We have plenty of armor, as well as good artillery support. The German units are certainly not beaten and we also expect them to have strong armored forces, but you must sweep them aside and seize your objective."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=75
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=78
}
