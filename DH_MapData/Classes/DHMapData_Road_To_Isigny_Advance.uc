//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Road_To_Isigny_Advance.
//==============================================================================

class DHMapData_Road_To_Isigny_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 175th Infantry towards Isigny.
    Year=1944
    Month=6
    AxisUnitName="Ost-Bataillon 439, 352. Infanterie-Division supported by various Luftwaffe Flaktruppen"
    AlliesUnitName="175th Regiment, 29th Infantry Division supported by the 747th Tank Battalion"
    AxisUnitDescription="If we can block the RN 13 highway we deny the enemy the best lateral communications route north of the Aure river valley.  If you can defeat the enemy forces here then a counter-attack towards Isigny could cut the link between the two American landings."
    AlliesUnitDescription="Grab the Route National 13 and we'll have done our part to form the line of communications from the Utah beachhead through Isigny and east all the way to the British sector."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=76
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=1)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=3)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=26)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=pziv,VehicleClass=Class'DH_Stug3GDestroyer',RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=Jeep,VehicleClass=Class'DH_WillysJeep',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(Tag=transport,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
