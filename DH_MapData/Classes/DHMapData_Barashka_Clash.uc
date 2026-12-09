//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Barashka_Clash.
//==============================================================================

class DHMapData_Barashka_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Barashka, Hungary, 25 January 1945.
    Year=1945
    Month=1
    AxisUnitName="5.SS.Panzer Division 'Wiking'"
    AlliesUnitName="135th Tank Brigade of 23rd Tank Corps"
    AxisUnitDescription="The 5.SS.Panzer Regiment, with support from some panzergrenadiers of the 'Westland' Regiment. These are battle-hardened troops, mostly volunteers, sent to relieve the Hungarian capital of Budapest and halt the Soviet offensive.||Objectives:||Start by taking the South Bank of the river and then the two river crossings. Be careful that the Soviets do not cross the river and get behind you. With the crossings taken, push on and take the North Bank. You have Tigers in support, as well as artillery."
    AlliesUnitDescription="A tank brigade, with soldiers of the Motorised Rifle Battalion assisting. The unit is fresh and well-trained, with good equipment, although many of the soldiers are inexperienced. However, 23rd Tank Corps has a long and successful history to live up to.||Objectives:||Consolidate the North Bank of the Buda river, before moving on to take the two river crossings. You have IS-2s from a Heavy Tank Battalion supporting, so make use of their firepower, as well as the available artillery, to hold the Germans back. Finally, cross the river and take the South Bank."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    bHardTeamRatio=true
    TempFahrenheit=16
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=2,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=4,MaxActive=2)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'
}
