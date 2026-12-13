//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Gorlitz_Defence.
//==============================================================================

class DHMapData_Gorlitz_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (low confidence): 545th VGD vs 53rd Guards Tank Brigade near Görlitz.
    Year=1945
    Month=4
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="545th Volksgrenadier Division alongside 359th and 371st Infantry Divisions with supporting Volkssturm"
    AlliesUnitName="53rd Guards Tank Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=10
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.535
    BaseMunitionPercentages(0)=35.0 // Axis.

    // --- Environment ---
    TempFahrenheit=50
    Weather=WEATHER_Rainy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DHConstruction_Watchtower'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_PanzerfaustCrateConstruction',Limit=8,MaxActive=3)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=6,MaxActive=3)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=2,MaxActive=2)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_StielGranateCrateConstruction',Limit=8,MaxActive=4)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=5,MaxActive=2)
    Constructions(9)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)

    // Allies constructions
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=180
    PhaseEndReinforcements=(AxisReinforcements=32,AlliesReinforcements=44)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=444.0,MaxSpawns=2,MaxActive=1) // Respawn 7:24.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=1,MaxActive=1) // Respawn 6:40.
    VehiclePools(2)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(3)=(Tag=pantera,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.
    VehiclePools(5)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=1,MaxActive=1) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.
    VehiclePools(9)=(VehicleClass=Class'DH_IS2Tank_Late',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.
    VehiclePools(10)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=3,MaxActive=1) // Respawn 6:40.
    VehiclePools(11)=(VehicleClass=Class'DH_T_4GEarlyTank',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_SU76Destroyer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1) // Respawn 5:00.
    VehiclePools(13)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_GreatcoatAntiTankLate: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankLate',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_RKKA_GreatcoatAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=6)
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_GreatcoatEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(20)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(21)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Item="DH_Equipment.DHShovelItem_Russian")

    // DH_RKKA_GreatcoatFireteamLeaderLate: Fireteam Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_GreatcoatGunnerLate: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreatcoatRadioOperatorLate: Radio Operator
    RoleItems(50)=(Role=Class'DH_RKKA_GreatcoatRadioOperatorLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(60)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_GreatcoatSquadLeaderLate: Squad Leader
    RoleSettings(70)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Setting=ROLE_Limit,Value=3)

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(81)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(82)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(80)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_VSAssault: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_VSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41RWeapon')

    // DH_VSGunner: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(100)=(Role=Class'DH_VSGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(101)=(Role=Class'DH_VSGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_ZB30Weapon')
    RoleItems(102)=(Role=Class'DH_VSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')

    // DH_VSRifleman: Rifleman
    RoleSettings(110)=(Role=Class'DH_VSRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(111)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHCombatEngineer_Greatcoat: Combat Engineer
    RoleSettings(120)=(Role=Class'DH_WHCombatEngineer_Greatcoat',Setting=ROLE_Limit,Value=1)
    RoleGivenItems(120)=(Role=Class'DH_WHCombatEngineer_Greatcoat',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleItems(130)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleItems(140)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSGreatcoatAntiTank: Tank Hunter
    RoleItems(160)=(Role=Class'DH_WSSGreatcoatAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSGreatcoatAssault: Assault Trooper
    RoleSettings(170)=(Role=Class'DH_WSSGreatcoatAssault',Setting=ROLE_Limit,Value=4)
    RoleItems(170)=(Role=Class'DH_WSSGreatcoatAssault',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSGreatcoatGunner: Machine-Gunner
    RoleItems(180)=(Role=Class'DH_WSSGreatcoatGunner',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(181)=(Role=Class'DH_WSSGreatcoatGunner',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGreatcoatRifleman: Rifleman
    RoleSettings(190)=(Role=Class'DH_WSSGreatcoatRifleman',Setting=ROLE_Limit,Value=10)
}
