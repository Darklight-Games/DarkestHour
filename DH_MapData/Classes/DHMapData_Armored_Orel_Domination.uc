//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Orel_Domination.
//==============================================================================

class DHMapData_Armored_Orel_Domination extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Orel: Operation Kutuzov; no units named.
    Year=1943
    Month=7
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=60
    TempFahrenheit=80
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=6)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=4)
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunLateConstruction'
}
