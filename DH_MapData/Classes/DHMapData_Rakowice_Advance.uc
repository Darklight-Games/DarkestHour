//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rakowice_Advance.
//==============================================================================

class DHMapData_Rakowice_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Rakowice Airfield, Kraków, 25 January 1945.
    Year=1945
    Month=1
    AxisUnitName="Kampfgruppe 78. Sturm Division"
    AlliesUnitName="241st Rifle Division of the 38th Army"
    AxisUnitDescription="This is the remains of a heavily reinforced infantry division, that had found fame across the Eastern Front for the many times it had successfully assaulted heavy Soviet positions. Badly battered now, the Kampfgruppe that remains has to defend hard.||Objectives:||Hold on to as many of the Objectives as possible. The Soviets can be held at the outset, at the Forward Perimeter, for a significant time. But if that Objective falls, the rest must be held, especially the Control Tower."
    AlliesUnitDescription="This division had achieved fame in the liberation of Vinnitsa the previous year. This is a combat-hardened rifle unit, originally formed from one of the pre-war Soviet tank divisions.||Objectives:||The first Objective is to clear the German Forward Perimeter bunkers, to open the way onto the airfield proper. With that taken, there are two subsidiary Objectives to take: the Flak Gun Position and a second Bunker. These both need to be secured so that the final Objective at the Control Tower can be taken."
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=11
    RoundDuration=0
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0
    DangerZoneNeutral=156
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
}
