//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Watrange_Advance.
//==============================================================================

class DHMapData_Watrange_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): Level description: 3rd Army racing to relieve the 101st at Bastogne.
    Year=1944
    Month=12
    AxisUnitName="1. SS-PzDiv LSSAH"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="The 1st SS Panzer Divsion approaches the area from the Northeast. Blitz the Northeast Village and setup a small defense. Utilize the additional armor you are granted for controlling objectives. Make use of the heavier armor and mortars. The deployment area can be serviced to quickly get to areas you control. The enemy will be constantly moving so ambushing and counter-attacking tactics should prevail."
    AlliesUnitDescription="The 4th Armored and 35th Infantry Divisions approach the area from the South. Quickly take and keep control of the Southwest Village. Defense of the areas you control are just as important as taking the areas. Additional armor is obtained for controlling objectives. Take advantage of the deployment area to quickly get to areas you control. You have an abundance of artillery so make use of it."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
}
