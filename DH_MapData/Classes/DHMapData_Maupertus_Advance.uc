//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Maupertus_Advance.
//==============================================================================

class DHMapData_Maupertus_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: June 26th, 1944.
    Year=1944
    Month=6
    AxisUnitName="Kampfgruppe Rohrbach, 709. Infanterie-Division"
    AlliesUnitName="3rd Battalion, 22nd Infantry Regiment, 4th ID"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=72
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_M5GunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak38ATGunConstruction'
}
