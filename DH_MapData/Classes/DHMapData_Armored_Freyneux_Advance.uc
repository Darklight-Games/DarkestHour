//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Freyneux_Advance.
//==============================================================================

class DHMapData_Armored_Freyneux_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (high confidence): 2nd SS Panzer vs 3rd Armored near Manhay/Freyneux.
    Year=1944
    Month=12
    AxisUnitName="2nd SS Panzer Division"
    AlliesUnitName="3rd Armored Division"
    AxisUnitDescription="“We will commence the attack with our platoon of Panthers leading the way. Take as many of the distant objectives as possible while we still have our greatest strength. The Americans will attempt to offset their weakness in tanks by using tank killer teams in the villages .||Our Panzergrenadiers are ordered to clear these villages in front of the Panzers. Enter them with extreme caution---expect a ”Bazooka“ man to be there unless our men have control!"
    AlliesUnitDescription="“Powerful enemy Panzer forces are reported moving into this sector. We have good tank support available but, the infantry and anti-tank gunners must hold the villages and strong points. The big Panzers have an advantage on the big stretches of open ground but, there are plenty of bottlenecks they'll have to pass through where tank killer teams can hit them hard.|| Good communication will be a key. We are trying to defend a lot of ground---we'll do it best if we work as a team.”"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=60
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=10
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
}
