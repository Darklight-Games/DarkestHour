//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Godolloi_Advance.
//==============================================================================

class DHMapData_Godolloi_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Hungarian Second Army vs 3rd Ukrainian Front near Budapest.
    Year=1944
    Month=12
    AxisUnitName="Remnants of Hungarian Second Army"
    AlliesUnitName="3rd Ukrainian Front"
    AxisUnitDescription="The Second Army had by this time in the war suffered heavy causilties. Especially after the tank battle at Debrecen. Eventhough the battle was a victory for the Axis powers, the Hungarian Second Army had lost most of its tanks which at this point the war were extremely outdated and now only had a handfull of tanks supplied by the Germans. The Second Army would meet its end in the encirclement of Budapest and in the forest surrounding the city. The few survivors would later join the Hungarian Third Army."
    AlliesUnitDescription="The 3rd Ukranian Front had been the spearhead of the Soviet offensives in 1944 and played a role in liberating most of the major cities in the Balkans. The next was to be Budapest. "
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.51
    bHardTeamRatio=true
    TempFahrenheit=28
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
}
