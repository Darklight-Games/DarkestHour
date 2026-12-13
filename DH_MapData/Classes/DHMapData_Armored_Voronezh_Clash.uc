//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Voronezh_Clash.
//==============================================================================

class DHMapData_Armored_Voronezh_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (medium confidence): Voronezh: Case Blue; no units named.
    Year=1942
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=8
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=80

    // --- Setup phase ---
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=255 // Axis.
    MaxTeamVehicles(1)=255 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_SU76Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_GAZ67Vehicle',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_KV1sTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_StandardAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_StandardAssaultEarly: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardAssaultEarly',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_StandardGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSniperEarly: Sniper
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardSniperEarly',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=20)
    RoleItems(40)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon')
    RoleItems(41)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon')

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(52)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_GLWeapon')
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank',Item="")

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon')
    RoleItems(71)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleItems(80)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHSniper: Sniper
    RoleItems(90)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSquadLeader: Sergeant
    RoleItems(100)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
}
