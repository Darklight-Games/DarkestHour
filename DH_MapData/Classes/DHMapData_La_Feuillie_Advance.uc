//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Feuillie_Advance.
//==============================================================================

class DHMapData_La_Feuillie_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7
    AxisUnitName="2. SS Panzer-Division Das Reich"
    AlliesUnitName="4th Armored Division, Combat Command B"
    AxisUnitDescription="Axis forces attempt to defend their sectors around the commune of La Feuillie during the Allied breakout as part of Operation Cobra."
    AlliesUnitDescription="4th Armored Division pushes into German held lines at La Feuillie as part of the larger Operation Cobra breakout."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=70
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=5,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'
}
