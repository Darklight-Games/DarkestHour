//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Fiere_Day_Advance.
//==============================================================================

class DHMapData_La_Fiere_Day_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 82nd Airborne at La Fière.
    Year=1944
    Month=6
    AxisUnitName="Grenadier-Regiment 1057 and Panzer-Ersatz-Abteilung 100"
    AlliesUnitName="Composite of 505th, 507th and 508th PIR, 82nd Airborne"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    TempFahrenheit=72
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=2)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=2)
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(2)=Class'DH_M5GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(5)=Class'DHConstruction_DragonsTooth'
}
