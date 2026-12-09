//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Valko_Advance.
//==============================================================================

class DHMapData_Valko_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): III Panzer Corps vs 6th Guards Tank Army; description dates October 1944.
    Year=1944
    Month=10
    AxisUnitName="III Panzer Corps"
    AlliesUnitName="6th Guards Tank Army"
    AxisUnitDescription="Fearing encirclement, commander of Army Group South Ukraine Generaloberst (Colonel General) Johannes Friessner requested Hitler's permission to withdraw. Hitler refused to authorize it but promised additional forces for Friessner's army group. Hitler ordered Friessner to start a new offensive with the goal of a destruction of two of Malinovsky's Armies, the 27th Army and the 6th Guards Tank Army. In addition, he was ordered to retake two vital passes in the Southern Carpathians."
    AlliesUnitDescription="October 1944: The great Soviet drive of the summer crested in Hungary where desparate German units, far closer to their supply depots, finally slowed the Soviet spearheads in eastern Hungary. In late October, near the town of Debrecen two German Korps sought to cut off and destroy a Soviet Mechanized group that had outrun its infantry support. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    RoundDuration=0
    AlliesToAxisRatio=0.515
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=30
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
}
