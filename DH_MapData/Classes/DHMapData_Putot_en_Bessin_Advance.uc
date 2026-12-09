//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Putot-en-Bessin_Advance.
//==============================================================================

class DHMapData_Putot_en_Bessin_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): 12th SS vs Royal Winnipeg Rifles at Putot.
    Year=1944
    Month=6
    AxisUnitName="12th SS"
    AlliesUnitName="Royal Winnipeg Rifles"
    AxisUnitDescription="My young Soldiers, the Führer and the Reich needs you. You need to break through Putot-En-Bessin and push back the invasion toward the sea! Cap the town and break into the defensive positions surrounding the village. Expect some resistance points from newly arrived Canadian forces and support from their HQ in the north, that we just spotted. Use the just arrived tanks to eliminate the enemy out of Putot!"
    AlliesUnitDescription=" Hold up! Hold the railway, village and fields! The relief of 24th Lancer Tanks is coming. Make them pay every inch! Hold the railway, the town and the fields around and if you can't hold the line, fall back to the mansion area but not more! Our HQ is just build up in the north of Putot. If you hold, relief will come later. If the line breaks, the enemy force will have breach our defensive perimeter and will menace the beaches."
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.48
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=7)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=3)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_17PounderGunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=28)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_Camo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckTransport_LL',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
