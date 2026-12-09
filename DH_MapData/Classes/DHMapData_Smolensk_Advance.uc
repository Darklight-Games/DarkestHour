//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Smolensk_Advance.
//==============================================================================

class DHMapData_Smolensk_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Smolensk offensive from 7 August 1943 (lead leveler confirmed summer 1943).
    Year=1943
    Month=8
    AxisUnitDescription="The Axis forces were trying to hold on to the Smolensk region near Moscow at all costs. They had 40% of their units tied at Smolensk at the cost of possibly loosing southern regions to the Soviets. Now it's time to attack and recapture Smolensk!"
    AlliesUnitDescription="Even though the Axis are suffering heavy casualties, they are preparing for an assault to capture the villages and our main point of defence which is the ridge. Repel the Axis counterattack at all costs!"
    AxisReinforcementInterval=7
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=50.0
    TempFahrenheit=75
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_USSR',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DHConstruction_PlatoonHQ_USSR'
    RestrictedConstructions(1)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(2)=Class'DH_Bofors40mmGunConstruction'
    RestrictedConstructions(3)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(4)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(5)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(6)=Class'DH_Zis3GunLateConstruction'
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=17,AlliesReinforcements=18)
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=7,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
