//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Wanne_Advance.
//==============================================================================

class DHMapData_Wanne_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 16 December 1944.
    Year=1944
    Month=12
    AxisUnitName="1. SS-Panzer-Division “Leibstandarte SS Adolf Hitler”"
    AlliesUnitName="505th Infantry Regiment"
    AxisUnitDescription="1. SS-Panzer-Division “Leibstandarte SS Adolf Hitler” (LSSAH) began as Adolf Hitler's personal bodyguard. It eventually grew into an elite division-sized unit during World War II and became part of the Waffen-SS. It participated in many different battles during the war."
    AlliesUnitDescription="German panzers and infantry crashed through the American lines on 16 December 1944, beginning their Ardennes offensive, and catching the Allies by surprise.  Elements of the 82d Airborne, including the 505th PIR, were rushed forward from bases in France to Belgium despite their lack of ammunition, suitable antitank weapons, and cold weather equipment and clothing.  Regardless of these supply shortcomings, the 505th continued to epitomize the airborne spirit; engaged in a life-or-death struggle with the 1st SS Panzer Division, elements of the 505th badly mangled the attacking Germans and held their advance on the vital river crossing at Trois Ponts."
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=25
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2)
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=14,AlliesReinforcements=29)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=330.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=260.0,MaxSpawns=5,MaxActive=1,OnDepleteActivatePool=PIV)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(Tag=sherm,VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(Tag=jacks,VehicleClass=Class'DH_JacksonTank_Snow',RespawnTime=700.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(Tag=Sdkfz105,VehicleClass=Class'DH_Sdkfz105Transport',RespawnTime=50.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(Tag=m16,VehicleClass=Class'DH_M16Halftrack_Snow',RespawnTime=400.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(Tag=m3a1,VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(Tag=StuH,VehicleClass=Class'DH_StuH42Destroyer_Snow',RespawnTime=350.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(Tag=wirbel,VehicleClass=Class'DH_WirbelwindTank_Snow',RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_WillysJeep_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_SnowOne_Bushes',RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',RespawnTime=400.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(18)=(Tag=Hellcat,VehicleClass=Class'DH_HellcatTank_Snow',RespawnTime=360.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(19)=(Tag=easy8,VehicleClass=Class'DH_ShermanTank_M4A3E8_Snow',RespawnTime=360.0,MaxSpawns=2,MaxActive=1)
}
