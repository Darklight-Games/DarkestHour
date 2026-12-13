//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hattert_Advance.
//==============================================================================

class DHMapData_Hattert_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=10

    // --- Briefing ---
    AxisUnitName="Panzer-Brigade 107, supported by Luftwaffen-Festungs-Bataillon X"
    AlliesUnitName="Task Force Wemple, Combat Command R, 7th Armored Division"
    AxisUnitDescription="Battered and weary following the hard fighting during Operation Market Garden, Panzer-Brigade 107 is pulled back to defend the Venray - Overloon sector. While depleted, the brigade is still well-equipped and has prepared strong defensive positions, supported by Flak guns of Luftwaffen-Festungs-Bataillon X, in the vicinity of Hattert Kasteel."
    AlliesUnitDescription="Recently reassigned from Patton's Third Army, the US 7th Armored is rushed to secure the Allies' eastern flank in the Netherlands following the failure of Operation Market Garden. After a week of fighting in the Dutch countryside, Task Force Wemple is formed and given the job of assaulting a German strongpoint on the eastern flank of Overloon."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=70.0 // Allies.

    // --- Environment ---
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=300.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(3)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=200.0,MaxSpawns=4,MaxActive=1) // Respawn 3:20.
    VehiclePools(4)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',RespawnTime=200.0,MaxSpawns=3,MaxActive=1) // Respawn 3:20.
    VehiclePools(5)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=90.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(6)=(Tag=Flakpanzer,VehicleClass=Class'DH_WirbelwindTank',RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(10)=(Tag=priest,VehicleClass=Class'DH_M7Priest',RespawnTime=200.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20.
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(12)=(Tag=M476W,VehicleClass=Class'DH_ShermanTank_M4A376W',RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.

    // --- Roles ---
    // DH_LWRifleman: Rifleman
    RoleSettings(0)=(Role=Class'DH_LWRifleman',Setting=ROLE_Limit,Value=4)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(11)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)
    RoleItems(10)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=0,Item=None)
    RoleGivenItems(10)=(Role=Class'DH_USAntiTankAutumn',Item="DH_Weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)
    RoleItems(20)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(22)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USEngineerAutumn: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_USEngineerAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USMortarmanAutumn: Mortar Operator
    RoleSettings(40)=(Role=Class'DH_USMortarmanAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(51)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleSettings(60)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(61)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USRiflemanAutumn: Rifleman
    RoleSettings(70)=(Role=Class'DH_USRiflemanAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(80)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(81)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)
    RoleItems(80)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(81)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSniperAutumn: Sniper
    RoleSettings(90)=(Role=Class'DH_USSniperAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=6)
    RoleItems(100)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(101)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(110)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(110)=(Role=Class'DH_WHFireteamLeaderC',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHMarksmanC: Marksman
    RoleGivenItems(120)=(Role=Class'DH_WHMarksmanC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(130)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(130)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
