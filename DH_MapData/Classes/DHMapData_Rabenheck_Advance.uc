//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rabenheck_Advance.
//==============================================================================

class DHMapData_Rabenheck_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): 22nd Infantry in the Hürtgen Forest.
    Year=1944
    Month=11
    AxisUnitName="275. Infanterie-Division, Supported by 116. Panzer-Division and Static Defenses"
    AlliesUnitName=" 22nd Infantry Regiment, 4th Infantry Division"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=55
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
}
