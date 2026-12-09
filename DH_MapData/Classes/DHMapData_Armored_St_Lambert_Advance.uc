//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_St_Lambert_Advance.
//==============================================================================

class DHMapData_Armored_St_Lambert_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): St Lambert: Falaise Gap.
    Year=1944
    Month=8
    AxisUnitName="Remains of 2. Fs.Jg.-Div, 10. SS-Pz.-Div „Frundsberg''"
    AlliesUnitName="2nd Canadian Corps, 4th Tank Division"
    AxisUnitDescription="Try to keep the escape route from the falaise pocket open."
    AlliesUnitDescription="Try to close the falaise pocket"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=65
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=80.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=75
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=12)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=12)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=6)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(9)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(10)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1)
}
