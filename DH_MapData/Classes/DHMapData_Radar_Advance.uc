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
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=30)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(Tag=sdkfz,VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=m3at1,VehicleClass=Class'DH_M3A1HalftrackTransport',RespawnTime=100.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=trcc,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=supp_extra,VehicleClass=Class'DH_GMCTruckSupport',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIINTank_CamoTwo',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(Tag=priest,VehicleClass=Class'DH_M7Priest',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_USAntiTank3rd: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=2)

    // DH_USEngineer3rd: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineer3rd',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_USSergeant3rd: Sergeant
    RoleSettings(20)=(Role=Class'DH_USSergeant3rd',Setting=ROLE_Limit,Value=1)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(30)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleItems(40)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleGivenItems(50)=(Role=Class'DH_WHFireteamLeader',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHMarksman: Marksman
    RoleItems(60)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleItems(70)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
