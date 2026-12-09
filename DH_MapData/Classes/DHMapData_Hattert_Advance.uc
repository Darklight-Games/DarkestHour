//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hattert_Advance.
//==============================================================================

class DHMapData_Hattert_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=10
    AxisUnitName="Panzer-Brigade 107, supported by Luftwaffen-Festungs-Bataillon X"
    AlliesUnitName="Task Force Wemple, Combat Command R, 7th Armored Division"
    AxisUnitDescription="Battered and weary following the hard fighting during Operation Market Garden, Panzer-Brigade 107 is pulled back to defend the Venray - Overloon sector. While depleted, the brigade is still well-equipped and has prepared strong defensive positions, supported by Flak guns of Luftwaffen-Festungs-Bataillon X, in the vicinity of Hattert Kasteel."
    AlliesUnitDescription="Recently reassigned from Patton's Third Army, the US 7th Armored is rushed to secure the Allies' eastern flank in the Netherlands following the failure of Operation Market Garden. After a week of fighting in the Dutch countryside, Task Force Wemple is formed and given the job of assaulting a German strongpoint on the eastern flank of Overloon."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=70.0
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_LeIG18GunConstruction'
}
