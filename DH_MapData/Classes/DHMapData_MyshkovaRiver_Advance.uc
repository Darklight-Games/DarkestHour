//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-MyshkovaRiver_Advance.
//==============================================================================

class DHMapData_MyshkovaRiver_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Operation Winter Storm.
    Year=1942
    Month=12
    AxisUnitName="Army Group Hoth of 6th Panzer Division"
    AlliesUnitName="Soviet Second Guards Army"
    AxisUnitDescription="This unit was formed under Colonel-General Hermann Hoth to spearhead the breakthough to the encircled Sixth Army."
    AlliesUnitDescription="This unit played a major part in the success of Operation Uranus, but has now been diverted to prevent the 6th Panzer's attempt to relieve the Sixth Army."
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=22
    RoundDuration=0
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=50.0
    TempFahrenheit=16
    Season=SEASON_Winter
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=6)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=6,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=6,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(4)=Class'DHConstruction_VehiclePool'
}
