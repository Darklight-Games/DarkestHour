//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Caen_Advance.
//==============================================================================

class DHMapData_Caen_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Level description: July 9, 1944, Caen.
    Year=1944
    Month=7
    AxisUnitName="12th SS Hitlerjugend"
    AlliesUnitName="3rd Canadian Infantry"
    AxisUnitDescription="Anglo-American bombing has reduced the greater part of our defensive area to a mass of individual strongpoints against their infantry advance. They must be prevented at all cost from securing the bridgeheads at the canal by using all the firepower at our disposal.||If forward positions fail, withdrawal to a final defensive point near the abbatoirs is recommended to stave off their final advance."
    AlliesUnitDescription="Relentless bombing has crushed any organized German resistance in Caen, reducing the area into a warren of individual defensive positions.  The enemy is resilient and will harrass us at every turn so speed and thoroughness will be the key to keeping the momentum of this advance.||Our only chance to secure the bridgeheads at the river Orne is to push the Germans out of this sector and across the canal, where a concentration of resistance is expected near the abbatoirs in the Vaucelles district."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.55
    TempFahrenheit=75
    TeamConstructionLoadoutClasses(1)=Class'DHConstructionLoadout_Britain'
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DH_Pak43ATGunConstruction'
}
