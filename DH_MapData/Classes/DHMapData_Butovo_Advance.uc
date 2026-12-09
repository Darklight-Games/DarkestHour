//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Butovo_Advance.
//==============================================================================

class DHMapData_Butovo_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Grossdeutschland at Butovo: start of Kursk.
    Year=1943
    Month=7
    AxisUnitName="Panzer-Regiment von Lauchert and Panzer-Regiment GD, Panzergrenadier-Division Großdeutschland"
    AlliesUnitName="73rd Guards Antitank Battalion, Elements of Fifth Guards Tank Army"
    AxisUnitDescription="Our units have overcome the last of the Red Army's stubborn resistance of his frontline positions. We are only a little behind schedule, but the losses we suffered were heavier than expected. Our Kampfgruppe, initially held back, is now ready to burst forward and seize several important operational objectives over the next 2 days.||For this first phase we shall advance at top speed and seize a critical road junction while our infantry mops up pockets of resistance. Because of the need for speed and the favourable terrain ahead, which is largely featureless, we shall move on without accompanying infantry. They will follow us probably within the hour and join us later on today for our next objective, a small town, which is expected to be defended well, If it turns out that more than light resistance is found, we shall halt and await the infantry to arrive before moving on further. However, we must remember speed is our greatest weapon and therefore only heavy resistance can be allowed to slow us down!||We do not know much about the enemy's rear positions. We have determined that they were not unaware of our intentions to launch an attack in this sector, so it should be assumed that there is at least a screening force of some sort in between us and our objectives. Aerial recon was conducted just prior to our assault and did not find substantial forces or fortifications."
    AlliesUnitDescription="Early this morning the vanguard of a German Panzer Division was spotted advancing in our general direction. It must be assumed that they intend to storm our positions as their numbers indicate nothing less than a full attack. Fortunately most of our Battalion is deployed and lying in wait.||Our mission is to maintain control of an important supply road through a prehistoric riverbed. There are ample places to defend, but it is expected of us to retain control of both banks of the old river since they afford strategic control of the crossroads area.||All our units are dug in and command superior firing positions along the expected advance route. Many of our comrades are veterans of Stalingrad and have not forgotten what they have learned. This will help those of our ranks who have not had the honor to fight for the Mothrland before today!"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=80
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=6,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=4)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=4)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=4,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak36ATGunConstruction'
}
