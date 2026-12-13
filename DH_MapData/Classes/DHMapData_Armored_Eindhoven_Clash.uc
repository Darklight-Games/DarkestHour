//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Eindhoven_Clash.
//==============================================================================

class DHMapData_Armored_Eindhoven_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'
    // Date (medium confidence): Eindhoven: Market Garden; no units named.
    Year=1944
    Month=9
    AlliedNation=NATION_Britain

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=11
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=70

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Britain',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=40 // Axis.
    MaxTeamVehicles(1)=40 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGLateTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_WespeTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(15)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_Cromwell6PdrTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(21)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_GMCTruckTransport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_BritishAntiTankOx_Bucks: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishEngineerOx_Bucks: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleSettings(20)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishRadioOperatorOx_Bucks: Radio Operator
    RoleSettings(30)=(Role=Class'DH_BritishRadioOperatorOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_BritishRadioOperatorOx_Bucks',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleSettings(40)=(Role=Class'DH_BritishSergeantOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishSniperOx_Bucks: Sniper
    RoleSettings(50)=(Role=Class'DH_BritishSniperOx_Bucks',Setting=ROLE_Limit,Value=2)

    // DH_BritishSquadMGOx_Bucks: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_BritishSquadMGOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=255) // Unlimited.

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=3)

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=3)

    // DH_WHFireteamLeader: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHRadioman: Radio Operator
    RoleSettings(120)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleItems(120)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(130)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=255) // Unlimited.
}
