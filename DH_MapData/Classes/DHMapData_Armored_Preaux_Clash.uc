//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Preaux_Clash.
//==============================================================================

class DHMapData_Armored_Preaux_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'
    // Date (low confidence): Winter US map; no other evidence.
    Year=1944
    Month=12

    // --- Briefing ---
    AlliesUnitName="USA"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=6
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=12
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M116GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=6) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVHTank_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_WirbelwindTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(14)=(VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_M7Priest_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTankB_M4A176W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_StuartTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_GreyhoundArmoredCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_GMCTruckTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(28)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(29)=(VehicleClass=Class'DH_WillysJeep_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(30)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)

    // DH_USCorporalWinter: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon')

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(30)=(Role=Class'DH_USPlatoonMGWinter',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_USRadioOperatorWinter: Radio Operator
    RoleSettings(40)=(Role=Class'DH_USRadioOperatorWinter',Setting=ROLE_Limit,Value=2)

    // DH_USSergeantWinter: Sergeant
    RoleSettings(50)=(Role=Class'DH_USSergeantWinter',Setting=ROLE_Limit,Value=3)

    // DH_USSniperWinter: Sniper
    RoleGivenItems(60)=(Role=Class'DH_USSniperWinter',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(71)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=12)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WSSAntiTank_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=4)
    RoleItems(100)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleSettings(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(120)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=None)
    RoleGivenItems(120)=(Role=Class'DH_WSSGunner_Snow',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WSSRadioman: Radio Operator
    RoleSettings(130)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WSSSniper_Snow: Sniper
    RoleItems(140)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BerettaM1934Weapon')
    RoleGivenItems(140)=(Role=Class'DH_WSSSniper_Snow',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleSettings(150)=(Role=Class'DH_WSSSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(150)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(150)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSTanker: Tank Crewman
    RoleSettings(160)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=12)
    RoleItems(160)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(161)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
