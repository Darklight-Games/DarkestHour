//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-TulaOutskirts_Push.
//==============================================================================

class DHMapData_TulaOutskirts_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (medium confidence): Map has snow (lead leveler), so the second German attack on Tula (18 November to 5 December 1941) is assumed; the level description only gives the first arrival on 26 October.
    Year=1941
    Month=11
    AxisUnitName="550. Sicherungsabteilung"
    AlliesUnitName="Red Army"
    AxisUnitDescription="Elements of the 3rd and 4th Army.  The Weather and fuel supplies have prevented  armour reaching the front and an all out infantry attack must be staged to capture the railway line and thus completely encircling the town of Tula. |Objectives| Crossing an exposed valley the axis must secure 3 dug in bunkers which will allow reinforcements to  move up.  After this its a  hard fight through the woods clearing the way  ending with the capture of the local HQ."
    AlliesUnitDescription="Members of the Tula People's Militia.  Tasked with protecting  aTula from a German offensive this important  industrial town forms part of the defensive line of Moscow.  The allied forces must prevent the axis from capturing the last railway line into Tula a vital lifeline !|Objectives| The Axis have to approach from an exposed valley and this is the best chance of holding off the attack.  If they manage to break the lines defending the HQ will be a difficult task."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=25
    AlliesToAxisRatio=0.4
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=55.0
    BaseMunitionPercentages(1)=55.0
    TempFahrenheit=32
    Season=SEASON_Winter
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
}
