//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Fiere_Advance.
//==============================================================================

class DHMapData_La_Fiere_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 6 June 1944.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Grenadier-Regiment 1058"
    AlliesUnitName="505th, 507th and 508th PIR, 82nd Airborne Division"
    AxisUnitDescription="Grenadier-Regiment 1058 has been assigned the defence of a vital river crossing in the small hamlet of La Fiere."
    AlliesUnitDescription="Mixed units of the 82nd Airborne must seize and hold a vital crossing over the Merderet river at the hamlet of La Fiere following a night drop in the early morning hours of June 6th, 1944."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=72

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(4)=Class'DH_AT57GunConstruction'
    RestrictedConstructions(5)=Class'DH_M5GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=1,MaxActive=1)

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=40
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=19)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(1)=(Tag=kubel,VehicleClass=Class'DH_KubelwagenCar_WH',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank82nd: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank82nd',Setting=ROLE_Limit,Value=2)

    // DH_USCorporal82nd: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal82nd',Setting=ROLE_Limit,Value=3)

    // DH_USEngineer82nd: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineer82nd',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USPlatoonMG82nd: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USPlatoonMG82nd',Setting=ROLE_Limit,Value=2)

    // DH_USRifleman82nd: Rifleman
    RoleItems(40)=(Role=Class'DH_USRifleman82nd',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_USSergeant82nd: Sergeant
    RoleSettings(50)=(Role=Class'DH_USSergeant82nd',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_WHAntiTank: Tank Hunter
    RoleItems(60)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleSettings(80)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMarksman: Marksman
    RoleItems(90)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(100)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
}
