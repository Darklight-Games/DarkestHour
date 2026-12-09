//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Lemberg_Clash.
//==============================================================================

class DHMapData_Armored_Lemberg_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (low confidence): Lemberg (Lvov): Lvov-Sandomierz offensive; no units named.
    Year=1944
    Month=7
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=3
    AlliesReinforcementInterval=3
    RoundDuration=60
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(3)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(4)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_Soviet',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(11)=(VehicleClass=Class'DH_PanzerIIINTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_T3476Tank_GermanB',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(16)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(17)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(18)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(19)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,OnActivatedEvent=0)
    VehiclePools(20)=(VehicleClass=Class'DH_GAZ67Vehicle',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(21)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(22)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(23)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Setting=ROLE_Limit,Value=6)
    RoleSettings(2)=(Role=Class'DH_RKKA_GreenTelogreikaEngineerLate',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_RKKA_GreenTelogreikaSniperEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=16)
    RoleSettings(5)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=14)
    RoleItems(0)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(2)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon')
    RoleItems(3)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
