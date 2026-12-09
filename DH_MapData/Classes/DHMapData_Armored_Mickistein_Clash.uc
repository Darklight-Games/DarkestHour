//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Mickistein_Clash.
//==============================================================================

class DHMapData_Armored_Mickistein_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (medium confidence): 1st Panzer vs 12th Mechanized Corps: Raseiniai.
    Year=1941
    Month=6
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="1st Panzer Division"
    AlliesUnitName="12th Mechanized corps"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=50
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(3)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_KV1ETank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(12)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=25)

    // DH_RKKA_TanTelogreikaAntiTankEarly: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Slot=SLOT_Grenade,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')

    // DH_RKKA_TanTelogreikaAssaultEarly: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly',Setting=ROLE_Limit,Value=6)

    // DH_RKKA_TanTelogreikaEngineerLate: Combat Engineer
    RoleItems(30)=(Role=Class'DH_RKKA_TanTelogreikaEngineerLate',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_TanTelogreikaSniperEarly: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_TanTelogreikaSniperEarly',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank',Item="")

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)

    // DH_WHGunner: Machine-Gunner
    RoleItems(70)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHSniper: Sniper
    RoleItems(80)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSPCrew: Assault Gun Crewman
    RoleSettings(90)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=20)
}
