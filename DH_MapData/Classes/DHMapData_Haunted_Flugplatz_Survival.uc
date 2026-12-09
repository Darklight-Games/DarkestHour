//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Flugplatz_Survival.
//==============================================================================

class DHMapData_Haunted_Flugplatz_Survival extends DHMapData;

defaultproperties
{
    AlliedNation=NATION_Canada
    AxisUnitName="Army of the dead"
    AlliesUnitName="Survivors"
    AxisUnitDescription="1. Zombies have 300 health (headshot is insta death). 2. Zombies have more stamina. 3. Zombies can't block cap, so you have to kill the survivors to stop them from capping. 4. Zombies are melee only, no weapon pick ups. "
    AlliesUnitDescription="After escaping Berlin you and your fellow survivors have found an airfield. Your job is to find a plane to get out!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=6
    RoundDuration=22
    AlliesToAxisRatio=0.415
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0)))
    DangerZoneNeutral=77
    TempFahrenheit=122
    Season=SEASON_Autumn
    SetupPhaseDuration=30
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
}
