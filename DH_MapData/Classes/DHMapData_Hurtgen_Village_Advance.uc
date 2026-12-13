//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgen_Village_Advance.
//==============================================================================

class DHMapData_Hurtgen_Village_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 8th Division takes Hürtgen.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="Elements of the 275. ID"
    AlliesUnitName="8th ID; 121st IR; 1st Bn/131st IR  "
    AxisUnitDescription="The remnants of the 275 ID are trying to hold Hürtgen Village."
    AlliesUnitDescription="The Americans are launching the final push to conquer Hürtgen Village."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=7
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=75.0 // Allies.

    // --- Environment ---
    TempFahrenheit=32
    Season=SEASON_Autumn

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(4)=Class'DH_M5GunConstruction'
    RestrictedConstructions(5)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(6)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(11)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(12)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_USPlatoonMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(41)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(42)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(40)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSniperAutumn: Sniper
    RoleItems(50)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(61)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(60)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleItems(80)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(82)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHAntiTank_Greatcoat: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(90)=(Role=Class'DH_WHAntiTank_Greatcoat',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=4)
    RoleItems(100)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleSettings(110)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(110)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(120)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSniper_Autumn: Sniper
    RoleItems(130)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(140)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(140)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
