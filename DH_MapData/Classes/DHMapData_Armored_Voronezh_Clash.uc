//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Voronezh_Clash.
//==============================================================================

class DHMapData_Armored_Voronezh_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Voronezh: Case Blue; no units named.
    Year=1942
    Month=7
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=60
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=80
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=255
    MaxTeamVehicles(1)=255
    VehiclePools(0)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12)
    VehiclePools(2)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(3)=(VehicleClass=Class'DH_SU76Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_GAZ67Vehicle',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_KV1sTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(11)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(12)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(17)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardSniperEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=20)
    RoleSettings(5)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(7)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(0)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon')
    RoleItems(1)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon')
    RoleItems(2)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(4)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_GLWeapon')
    RoleItems(5)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon')
    RoleItems(6)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(7)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(8)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(9)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank',Item="")
}
