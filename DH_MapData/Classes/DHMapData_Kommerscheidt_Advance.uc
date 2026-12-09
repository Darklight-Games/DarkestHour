//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kommerscheidt_Advance.
//==============================================================================

class DHMapData_Kommerscheidt_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 112th Infantry at Kommerscheidt.
    Year=1944
    Month=11
    AxisUnitName="Grenadier-Regiment 1055, 89. Infanterie-Division and Panzer-Regiment 16, 116. Panzer-Division (Windhund)"
    AlliesUnitName="28th Infantry Division, 112th Infantry Regiment Supported by 893rd Tank Destroyer Battalion and 707th Tank Battalion"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=32
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
}
