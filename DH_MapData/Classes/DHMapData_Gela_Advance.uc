//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Gela_Advance.
//==============================================================================

class DHMapData_Gela_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AxisNation=NATION_Italy
    // Date (high confidence): Description dates 10 July 1943.
    Year=1943
    Month=7
    AxisUnitName="18ª Brigata Costiera, 429ª Battaglione Costiero and 4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="1st Infantry Division “Big Red One”"
    AxisUnitDescription="The green but well equipped Livorno division, originally intended to see action in North Africa, was diverted to Sicily in preparation for an anticipated Allied invasion following the collapse of Italian and German forces in Tunisia. Together with the poorly equipped but determined 18ª Brigata Costiera and 429ª Battaglione Costiero, they are tasked with defending against any possible landings at Gela. As the attack began on July 10th, 1943, Livorno was thrust into action in an attempt to throw the Allies back into the sea."
    AlliesUnitDescription="With only a few months respite from combat following the hard fought Tunisian campaign, which resulted in the defeat of Axis forces in North Africa, The Big Red One is now tasked with spearheading the Allied invasion of Europe. The initial objectives are to seize a beachhead at the picturesque Sicilian town of Gela, secure a route inland and hold until reinforcements can be unloaded on the beach before proceeding deeper into the island."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=82
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Cannone4732GunConstruction',Limit=9,MaxActive=3)
    RestrictedConstructions(0)=Class'DH_M5GunConstruction'
}
