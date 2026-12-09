//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Radar_Advance.
//==============================================================================

class DHMapData_Radar_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler: shortly after D-Day.
    Year=1944
    Month=6
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.505
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
}
