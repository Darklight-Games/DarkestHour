//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Yaryshivka_Advance.
//==============================================================================

class DHMapData_Yaryshivka_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates August 1943.
    Year=1943
    Month=8
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="15. Luftwaffen-Felddivision, 6. Armee"
    AlliesUnitName="44th Soviet Army"
    AxisUnitDescription="Set in August 1943, this event features a clash between the German 6th Army and the Soviet 44th Army during Donbass Strategic Offensive."
    AlliesUnitDescription="Set in August 1943, this event features a clash between the German 6th Army and the Soviet 44th Army during the Donbass Strategic Offensive."

    // --- Round ---
    RoundDuration=0 // No time limit.
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=82

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_PanzerfaustCrateConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.

    // Allies constructions
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=4,MaxActive=2)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=3,MaxActive=2)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=7) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=29,AlliesReinforcements=29)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzTransport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_ShermanTank_M4A275W_Soviet',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.

    // --- Roles ---
    // DH_LWAntiTank: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_LWAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_LWAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(1)=(Role=Class'DH_LWAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(2)=(Role=Class'DH_LWAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_GLWeapon')
    RoleGivenItems(0)=(Role=Class'DH_LWAntiTank',Item="")

    // DH_LWFireteamLeader: Corporal
    RoleSettings(10)=(Role=Class'DH_LWFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_LWFireteamLeader',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeWeapon')

    // DH_LWFireteamLeader (instance 1): Corporal
    RoleItems(20)=(Role=Class'DH_LWFireteamLeader',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_MP41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(21)=(Role=Class'DH_LWFireteamLeader',Instance=1,Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(22)=(Role=Class'DH_LWFireteamLeader',Instance=1,Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeWeapon')

    // DH_LWGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_LWGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_LWGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27Weapon')
    RoleItems(31)=(Role=Class'DH_LWGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_MG42Weapon')
    RoleItems(32)=(Role=Class'DH_LWGunner',Slot=SLOT_Primary,Index=2,Item=Class'DH_MG34Weapon')
    RoleItems(33)=(Role=Class'DH_LWGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_LWSquadLeader: Sergeant
    RoleSettings(40)=(Role=Class'DH_LWSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_LWSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(41)=(Role=Class'DH_LWSquadLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_RKKA_Leaf1942EngineerLate: Combat Engineer
    RoleSettings(50)=(Role=Class'DH_RKKA_Leaf1942EngineerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_RKKA_Leaf1942EngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_Leaf1942EngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')

    // DH_RKKA_Leaf1942FireteamLeaderLate: Fireteam Leader
    RoleSettings(60)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(61)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_RKKA_StandardAntiTankLate: Anti-Tank Soldier
    RoleSettings(70)=(Role=Class'DH_RKKA_StandardAntiTankLate',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSquadLeaderLate: Squad Leader
    RoleSettings(90)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleItems(100)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleItems(110)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
