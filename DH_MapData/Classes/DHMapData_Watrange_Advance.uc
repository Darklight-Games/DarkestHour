//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Watrange_Advance.
//==============================================================================

class DHMapData_Watrange_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): Level description: 3rd Army racing to relieve the 101st at Bastogne.
    Year=1944
    Month=12
    AxisUnitName="1. SS-PzDiv LSSAH"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="The 1st SS Panzer Divsion approaches the area from the Northeast. Blitz the Northeast Village and setup a small defense. Utilize the additional armor you are granted for controlling objectives. Make use of the heavier armor and mortars. The deployment area can be serviced to quickly get to areas you control. The enemy will be constantly moving so ambushing and counter-attacking tactics should prevail."
    AlliesUnitDescription="The 4th Armored and 35th Infantry Divisions approach the area from the South. Quickly take and keep control of the Southwest Village. Defense of the areas you control are just as important as taking the areas. Additional armor is obtained for controlling objectives. Take advantage of the deployment area to quickly get to areas you control. You have an abundance of artillery so make use of it."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=36,AlliesReinforcements=34)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=AlliesTank75,VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(Tag=AlliesTankJumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(2)=(Tag=AlliesTank76,VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(4)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,InitialSpawnTimer=100,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_SnowOne',RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(Tag=Stug,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(7)=(Tag=Stug,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
}
