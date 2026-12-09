//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Yaryshivka_Domination.
//==============================================================================

class DHMapData_Armored_Yaryshivka_Domination extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Spring 1943, dying days of the Donets campaign (fictional clash).
    Year=1943
    Month=3
    AxisUnitName="Großdeutschland Panzergrenadier Division"
    AlliesUnitName="69th Soviet Army"
    AxisUnitDescription="Your objective is to continue the offensive in the direction of Belgorod and continue to push the Soviet 40th and 69th armies in front of you. We have been engaged with these armies since the start of March. The offensive will not last much longer as our troops are exhausted and the weather is turning for the worst, so make the best of the time and resources you have."
    AlliesUnitDescription="We have been engaged with the Germans since the the start of March and are falling back on Belgorod. Target their heavy Tiger tanks first, as if we can dent them here and the rains arrive as expected, their offensive will grind to a halt."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=60
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    Season=SEASON_Spring
}
