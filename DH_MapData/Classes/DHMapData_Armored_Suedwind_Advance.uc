//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Suedwind_Advance.
//==============================================================================

class DHMapData_Armored_Suedwind_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Operation Südwind (map units differ from history).
    Year=1945
    Month=2
    AxisUnitName="Schwere SS-Panzer-Abteilung 101, 9. SS-Panzer-Division Hohenstaufen"
    AlliesUnitName="4th Guards Mechanized Corps"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=32
    Season=SEASON_Winter
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=2)
}
