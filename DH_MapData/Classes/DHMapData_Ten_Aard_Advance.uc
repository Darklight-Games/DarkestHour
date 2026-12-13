//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ten_Aard_Advance.
//==============================================================================

class DHMapData_Ten_Aard_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: Kempen Canal crossing before Market Garden.
    Year=1944
    Month=9
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="Luftwaffe Flieger-Ausbildungs-Regiment 51, 53 and Panzerjäger-Abteilung 559"
    AlliesUnitName="8th Battalion Royal Scots and Sherwood Rangers Yeomanry"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=62

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Britain',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=2,MaxActive=1)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(11)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=36,AlliesReinforcements=32)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 4:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_JagdpantherTank',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=240.0,MaxSpawns=3,MaxActive=1) // Respawn 4:00.
    VehiclePools(3)=(Tag=JagdpantherTwo,VehicleClass=Class'DH_JagdpantherTank_CamoTwo',RespawnTime=240.0,MaxSpawns=3,MaxActive=1) // Respawn 4:00.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(6)=(Tag=sturt,VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1) // Respawn 1:10, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(8)=(Tag=priest,VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=4,MaxActive=1) // Respawn 3:20.
    VehiclePools(9)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1) // Respawn 4:00, unlimited spawns.

    // --- Roles ---
    // DH_BritishAntiTank: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_BritishEngineer: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_BritishEngineer',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(11)=(Role=Class'DH_BritishEngineer',Setting=ROLE_LimitOver44,Value=2)

    // DH_BritishLanceCorporal: Lance Corporal
    RoleSettings(20)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(22)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(20)=(Role=Class'DH_BritishLanceCorporal',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(21)=(Role=Class'DH_BritishLanceCorporal',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_BritishSergeant: Corporal
    RoleSettings(30)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit,Value=3)
    RoleSettings(31)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(32)=(Role=Class'DH_BritishSergeant',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(30)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon')
    RoleItems(31)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(32)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=2,Item=None)
    RoleGivenItems(30)=(Role=Class'DH_BritishSergeant',Item="DH_Equipment.DHBinocularsItem")

    // DH_BritishSquadMG: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(41)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(42)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_LimitOver44,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleItems(50)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_LWAntiTank: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_LWAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_LWFireteamLeader: Corporal
    RoleSettings(70)=(Role=Class'DH_LWFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_LWFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(71)=(Role=Class'DH_LWFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(72)=(Role=Class'DH_LWFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_LWGunner: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_LWGunner',Setting=ROLE_Limit,Value=3)

    // DH_LWSquadLeader: Sergeant
    RoleSettings(90)=(Role=Class'DH_LWSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_WHCombatEngineerC: Combat Engineer
    RoleSettings(100)=(Role=Class'DH_WHCombatEngineerC',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(101)=(Role=Class'DH_WHCombatEngineerC',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(100)=(Role=Class'DH_WHCombatEngineerC',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHMarksmanC: Marksman
    RoleItems(110)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(121)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
