//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Balaton_Advance.
//==============================================================================

class DHMapData_Armored_Balaton_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: March 1945, Operation Spring Awakening.
    Year=1945
    Month=3
    AxisUnitName="6. Panzerarmee"
    AlliesUnitName="3rd Ukrainian Front"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=60
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    DangerZoneNeutral=255
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=10)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=3)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=5)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=5)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=6,MaxActive=2)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    RestrictedConstructions(0)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak38ATGunConstruction'
}
