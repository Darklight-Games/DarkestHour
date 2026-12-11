//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Orel_Domination.
//==============================================================================

class DHMapData_Armored_Orel_Domination extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Orel: Operation Kutuzov; no units named.
    Year=1943
    Month=7
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=60
    TempFahrenheit=80
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=6)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=4)
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunLateConstruction'
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_GAZ67Vehicle',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIIINTank_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoOne',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoOne',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(10)=(VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(13)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=5)
    VehiclePools(14)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_KV1ETank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(17)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(19)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(20)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=6)
    VehiclePools(21)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=6)
    VehiclePools(22)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(23)=(VehicleClass=Class'DH_SU76Destroyer_CamoA',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=5)
    VehiclePools(24)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(25)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(26)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=1)

    // DH_RKKA_Leaf1942AntiTankLate: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_Leaf1942AntiTankLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_Leaf1942EngineerLate: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_Leaf1942EngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_Leaf1942FireteamLeaderLate: Fireteam Leader
    RoleSettings(20)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_Leaf1942SquadLeaderLate: Squad Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_Leaf1942SquadLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_Leaf1942SquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(31)=(Role=Class'DH_RKKA_Leaf1942SquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_Leaf1944AssaultLate: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_RKKA_Leaf1944AssaultLate',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_Leaf1944AssaultLate',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=20)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_Wz35Weapon')
    RoleItems(61)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(62)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(63)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(64)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTank',Item="")

    // DH_WHAssault: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer: Combat Engineer
    RoleItems(80)=(Role=Class'DH_WHCombatEngineer',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleSettings(90)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSniper: Sniper
    RoleItems(100)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
}
