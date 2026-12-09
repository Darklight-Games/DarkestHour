//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Fury_Clash.
//==============================================================================

class DHMapData_Fury_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: April 1945.
    Year=1945
    Month=4
    AxisUnitName="Kampfgruppe Theel consisting of 38th Waffen SS company and remnants of 106th Panzer Brigade"
    AlliesUnitName="Rear guard units of 89th Infantry Division reinforced by TF Patison and 4th Armored Division"
    AxisUnitDescription="We are closing in on a vital crossroads threatening the flank of an American Infantry Division. Strike hard and push deep into the enemy territory. Our tanks are on their way and will be available shortly. The war is not over yet!"
    AlliesUnitDescription="Quickly! Our scouts have spotted rapidly advancing formation of enemy soldiers closing in on our flank! Take defensive positions and push them back to the place they came from."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=65.0
    BaseMunitionPercentages(1)=65.0
    TempFahrenheit=60
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
}
