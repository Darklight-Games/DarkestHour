//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Suedwind_Advance.
//==============================================================================

class DHMapData_Armored_Suedwind_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Operation Südwind (map units differ from history).
    Year=1945
    Month=2
    AxisUnitName="Schwere SS-Panzer-Abteilung 101, 9. SS-Panzer-Division Hohenstaufen"
    AlliesUnitName="4th Guards Mechanized Corps"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=32
    Season=SEASON_Winter
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=2)
    SetupPhaseDuration=180
    PhaseEndReinforcements=(AxisReinforcements=35,AlliesReinforcements=62)
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_Snow502',bIsInitiallyActive=true,RespawnTime=1200.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_ArdennesTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(17)=(VehicleClass=Class'DH_TigerTank_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_IS2Tank_Late_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(19)=(VehicleClass=Class'DH_ISU152Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(20)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(21)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=20)
    VehiclePools(22)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(23)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(24)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(25)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(26)=(VehicleClass=Class'DH_WirbelwindTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(27)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(28)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(29)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(30)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_RKKA_GreatcoatAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RPG43GrenadeWeapon')

    // DH_RKKA_GreatcoatAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=8)

    // DH_RKKA_GreatcoatEngineerLate: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_GreatcoatFireteamLeader: Fireteam Leader
    RoleItems(30)=(Role=Class'DH_RKKA_GreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_GreatcoatGunner: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_RKKA_GreatcoatGunner',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_GreatcoatSniper: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_GreatcoatSniper',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=25)

    // DH_WSSAntiTank_Autumn: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WSSAntiTank_Autumn',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault_Autumn: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WSSAssault_Autumn',Setting=ROLE_Limit,Value=6)

    // DH_WSSCombatEngineer_Autumn: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WSSCombatEngineer_Autumn',Setting=ROLE_Limit,Value=3)

    // DH_WSSGunner_Autumn: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner_Autumn',Setting=ROLE_Limit,Value=3)

    // DH_WSSRadioman: Radio Operator
    RoleItems(110)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSSquadLeader_Autumn: Sergeant
    RoleGivenItems(120)=(Role=Class'DH_WSSSquadLeader_Autumn',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=25)
}
