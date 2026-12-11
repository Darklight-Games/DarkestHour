//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Black_Day_July_Clash_Event.
//==============================================================================

class DHMapData_Armored_Black_Day_July_Clash_Event extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): Prokhorovka: LSSAH vs 5th Guards Tank Army.
    Year=1943
    Month=7
    AxisUnitName="LSSAH"
    AlliesUnitName="5th Guards Tank Army"
    AxisUnitDescription="The German forces involved are primarily from two Waffen-SS divisions, all of which have already suffered losses during the preceding days."
    AlliesUnitDescription="The Soviet 5th Guards Tank army morning assault has failed now pushing them back into a defensive position."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=5
    RoundDuration=0
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=85
    SetupPhaseDuration=240
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=35,AlliesReinforcements=70)
    VehiclePools(0)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(1)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=20)
    VehiclePools(2)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=10,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=15)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=15)
    VehiclePools(5)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIIILTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(7)=(VehicleClass=Class'DH_SU76Destroyer_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=40)
    RoleItems(0)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=32)
    RoleItems(10)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
