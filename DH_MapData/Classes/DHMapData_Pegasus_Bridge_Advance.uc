//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pegasus_Bridge_Advance.
//==============================================================================

class DHMapData_Pegasus_Bridge_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Pegasus Bridge: D-Day.
    Year=1944
    Month=6
    AxisUnitName="736. Grenadierregiment, 716. Infanterie-Division"
    AlliesUnitName=" 'D' Company, 2nd (Airborne) Battalion, Oxfordshire and Buckinghamshire Light Infantry, 6th Airlanding Brigade, 6th Airborne Division"
    AxisUnitDescription="Our objective is to hold the Caen canal bridge at all costs. The invasion is imminenent and this bridge is one of the most critical points in Normandy! If the Allies are allowed to capture it, then they will have a clear path to breakout from the beaches. Furthermore, our forces being held in reserve inland will have no route for a counter attack."
    AlliesUnitDescription="Our objective is to capture the vital road bridge over the Caen canal intact. Taking the bridge will be  crucial to ensuring the breakout of our landing forces at Sword beach and preventing the Germans from sending any reinforcements. Once secured, do everything you can to stop any German counter attacks. Hold until relieved!"
    AxisReinforcementInterval=40
    AlliesReinforcementInterval=5
    RoundDuration=0
    AlliesToAxisRatio=0.53
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    DangerZoneNeutral=255
    DangerZoneBalance=55
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(5)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_SupplyCache'
    RestrictedConstructions(7)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(8)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=90
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=23)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=UnlockLogi,VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=UnlockHalftrack,VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
