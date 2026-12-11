//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Fruhlingserwachen_Clash.
//==============================================================================

class DHMapData_Armored_Fruhlingserwachen_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (high confidence): Operation Spring Awakening; description dates March 1945.
    Year=1945
    Month=3
    AxisUnitName="HG.-Süd ; 6..Panzerarmee; s.SS Abt.501"
    AlliesUnitName="3rd Ukrainian Front; 6th Guards Tank Army"
    AxisUnitDescription="The 6th Panzer Army, under the command of SS-Oberstgruppenführer Josef 'Sepp' Dietrich, was supposed to lead the main strike against the 3rd Ukrainian Front, southeast of the Balaton-Velence Sea line, under the command of Marshal Fyodor Tolbuchin and, if necessary, push it back across the Danube. This army was reinforced by further divisions of Army Group South (44th and 356th Infantry Division, 23rd Panzer Division, 3rd and 4th Cavalry Division)."
    AlliesUnitDescription="The Soviet High Command (STAVKA) ordered the preparations for the offensive of the 2nd and 3rd Ukrainian Fronts against Bratislava (Pressburg) and Vienna on February 17, 1945. Three days later, information about the planned German attack was available and the 3rd Ukrainian Front was ordered to prepare for the defense. This completely eliminated the moment of surprise, as the Red Army was able to set up three lines of defense with several intermediate positions at the priority sections by March 3. In addition to the four war bridges, a cable car and an oil pipeline were run across the Danube in order to secure supplies during the defense and at the same time to provide the reserves for their own major offensive, which was planned for March 15."
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=75
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=35
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=3,MaxActive=3)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    SetupPhaseDuration=120
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_AmbushCamo212',bIsInitiallyActive=true,RespawnTime=1440.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(6)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_JagdpantherTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_T3485Tank_German',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(16)=(VehicleClass=Class'DH_SU76Destroyer_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8)
    VehiclePools(17)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=5)
    VehiclePools(18)=(VehicleClass=Class'DH_IS2Tank_Late_Green',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(19)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(20)=(VehicleClass=Class'DH_KubelwagenCarTwo_SS',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(21)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=20)
    VehiclePools(22)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(23)=(VehicleClass=Class'DH_GMCTruckTransport_LL',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(24)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(25)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(26)=(VehicleClass=Class'DH_WillysJeep_SovietRoof',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(27)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(28)=(VehicleClass=Class'DH_KV1sTank_Late',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(29)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(30)=(VehicleClass=Class'DH_WespeTankCamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
}
