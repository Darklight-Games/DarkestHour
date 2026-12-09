//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Noville_Advance.
//==============================================================================

class DHMapData_Noville_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Team Desobry at Noville.
    Year=1944
    Month=12
    AxisUnitName="2. Panzerdivision"
    AlliesUnitName="Team Desobry, 10th Armored Division, Supported by Several TD Battalions and Paratroopers of 1st Battalion, 506th PIR, 101st Airborne"
    AxisUnitDescription="Forward reconnaissance units have encountered American resistance at Noville. Due to the significant fire received from the village, we believe it to be held by a large enemy force. We must remove this obstacle immediately and continue on the road towards our objective at the Meuse River. "
    AlliesUnitDescription="As the Germans are now rushing towards the vital crossroads at the town of Bastogne, we are tasked with holding the small village of Noville and delaying the enemy as long as possible. After initial contact with a full-strength Panzer division, we are now being reinforced by a paratrooper battalion and several battallions of Hellcat tank destroyers. Every second we hold here buys the boys in Bastogne more time to fortify their positions. "
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15
    RoundDuration=0
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
}
