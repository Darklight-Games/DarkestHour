//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Iskra_Advance.
//==============================================================================

class DHMapData_Armored_Iskra_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Operation Iskra: 2nd Shock Army vs 18th Army.
    Year=1943
    Month=1
    AxisUnitName="18th Army"
    AlliesUnitName="2nd Shock Army"
    AxisUnitDescription="Your orders are to hold the positions you have occupied around Leningrad. The Russians are trying to break through to the city and lift the seige. Do not let them! While Ivan has the numbers, we have have heavy tanks, so use them well."
    AlliesUnitDescription="Your goal is to break the seige of Leningrad, by cutting through the German encirclement and re-opening the land connections with the rest of the Motherland. We have the numerical advantage so use it well!"
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=45
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=22
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=5)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=5)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=3)
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_PanzerfaustCrateConstruction'
}
