//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Nuenen_Advance.
//==============================================================================

class DHMapData_Nuenen_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Easy Company at Nuenen.
    Year=1944
    Month=9

    // --- Briefing ---
    AxisUnitName="Panzer-Brigade 107"
    AlliesUnitName="Easy Company, 506th PIR, 101st AB supported by B Squadron, 44th Royal Tank Regiment"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=75.0 // Allies.

    // --- Environment ---
    TempFahrenheit=70
    Season=SEASON_Autumn

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_M5GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=12) // Unlimited total.
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=6,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=180
    PhaseEndReinforcements=(AxisReinforcements=37,AlliesReinforcements=33)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=ModifyTheseDownto1ActiveAfterFirstCap,VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(2)=(Tag=UnlockAfterFirstCap,VehicleClass=Class'DH_PantherGTank_CamoOne',RespawnTime=180.0,MaxSpawns=6,MaxActive=2,OnDepletedEvent=PantherDepletedEvent) // Respawn 3:00.
    VehiclePools(3)=(Tag=UnlockAfterThirdCap,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',RespawnTime=140.0,MaxSpawns=3,MaxActive=1) // Respawn 2:20.
    VehiclePools(4)=(Tag=UnlockAfterSecondCap,VehicleClass=Class'DH_Sdkfz105Transport_Camo',RespawnTime=120.0,MaxSpawns=7,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(5)=(Tag=UnlockAfterThirdCapStug,VehicleClass=Class'DH_Stug3GDestroyer_Late',RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1) // Respawn 1:30.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3) // Respawn 1:30, unlimited spawns.
    VehiclePools(8)=(Tag=ShermanFirefly,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.

    // --- Roles ---
    // DH_BritishTanker7th: Tank Crewman
    RoleItems(0)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USAntiTank506101st: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTank506101st',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USAntiTank506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleGivenItems(10)=(Role=Class'DH_USAntiTank506101st',Item="DH_Weapons.DH_BazookaM9Weapon")

    // DH_USCorporal506101st: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporal506101st',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(22)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineer506101st: Combat Engineer
    RoleItems(30)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USPlatoonMG506101st: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USPlatoonMG506101st',Setting=ROLE_Limit,Value=3)

    // DH_USRadioOperator506101st: Radio Operator
    RoleItems(50)=(Role=Class'DH_USRadioOperator506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USRadioOperator506101st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSergeant506101st: Sergeant
    RoleSettings(60)=(Role=Class'DH_USSergeant506101st',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(61)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USSniper506101st: Sniper
    RoleGivenItems(70)=(Role=Class'DH_USSniper506101st',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=6)
    RoleItems(80)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(90)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMarksmanC: Marksman
    RoleGivenItems(100)=(Role=Class'DH_WHMarksmanC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WHTanker: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(120)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
