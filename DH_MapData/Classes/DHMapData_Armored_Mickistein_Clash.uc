//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Mickistein_Clash.
//==============================================================================

class DHMapData_Armored_Mickistein_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (medium confidence): 1st Panzer vs 12th Mechanized Corps: Raseiniai.
    Year=1941
    Month=6
    AxisUnitName="1st Panzer Division"
    AlliesUnitName="12th Mechanized corps"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=50
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(1)=(VehicleClass=Class'DH_KV1ETank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(3)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(4)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(5)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12)
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(9)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    RoleSettings(0)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=25)
    RoleSettings(1)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly',Setting=ROLE_Limit,Value=6)
    RoleSettings(3)=(Role=Class'DH_RKKA_TanTelogreikaSniperEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(6)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=20)
    RoleItems(0)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Slot=SLOT_Grenade,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(2)=(Role=Class'DH_RKKA_TanTelogreikaEngineerLate',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(4)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(5)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank',Item="")
}
