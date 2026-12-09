//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hedgerow_Hell_Advance.
//==============================================================================

class DHMapData_Hedgerow_Hell_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (low confidence): Level description: "1944 - Normandy Bocage Country"; month guessed.
    Year=1944
    Month=7
    AxisUnitName="352nd Infantry Division"
    AlliesUnitName="29th Infantry Division"
    AxisUnitDescription="German 352nd ID"
    AlliesUnitDescription="US 29th Infantry Division, 175th Regiment supported by the 747th Tank Battalion"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.51
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=-1,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=3,MaxActive=1)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=3)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=5)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=3)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak38GunConstruction'
}
