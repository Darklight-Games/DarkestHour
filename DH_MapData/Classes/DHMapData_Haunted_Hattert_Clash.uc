//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Hattert_Clash.
//==============================================================================

class DHMapData_Haunted_Hattert_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AxisUnitName=""
    AlliesUnitName=""
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    Season=SEASON_Autumn
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=26)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,RespawnTime=360.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_GMCTruckTransport_Halloween',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=700.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoTwo',RespawnTime=400.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoTwo',RespawnTime=1000.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_SovietMadManHalloween: Mad Man
    RoleSettings(0)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=1)

    // DH_USAntiTank3rd: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=2)

    // DH_USSergeant3rd: Sergeant
    RoleSettings(20)=(Role=Class'DH_USSergeant3rd',Setting=ROLE_Limit,Value=1)

    // DH_ZAntiTank: Tank Hunter
    RoleItems(30)=(Role=Class'DH_ZAntiTank',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_ZAssault: Assault Trooper
    RoleItems(40)=(Role=Class'DH_ZAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_ZBerserker: Berserker
    RoleSettings(50)=(Role=Class'DH_ZBerserker',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(51)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Bone')

    // DH_ZTanker: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_ZTanker',Setting=ROLE_Limit,Value=2)
}
