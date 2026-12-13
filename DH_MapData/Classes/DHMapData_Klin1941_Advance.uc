//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Klin1941_Advance.
//==============================================================================

class DHMapData_Klin1941_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: November 1941, Operation Typhoon.
    Year=1941
    Month=11
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="7th Panzer Division of the 56th Motorized Corps, 3rd Panzer Army"
    AlliesUnitName="127th Tank Brigade & 214th Rifle Division of the 16th Army"
    AxisUnitDescription="Operation 'Typhoon' is in progress as 3rd Panzer Army is struggling forward, pressing into the outer defense ring which separates it from the ultimate goal, the capital of the collapsing Bolshevik empire -- Moscow. Here, near the Klin-Moscow Highway, German forces are attempting to breach the newly-constructed defences, sever the communications between Moscow to the southeast and Klin to the north.||Soldaten! Moscow -- is Victory! Moscow -- is the End of War! Moscow -- is Everything!||Vorwärts! With Führer we will win! Heil Hitler!"
    AlliesUnitDescription="The Soviet 16th Army struggles to man an extensive front covering the city of Klin. Every soldier capable of holding arms is brought to the defenses, including injured and poorly equipped local militias. This is the first defensive ring, newly constructed, covering the Soviet capital of Moscow. Furious German attacks are occurring all along the front in an effort to sever the Klin-Moscow highway, a few kilometers east of this position. Use time and strategic withdrawals to hold your defensive lines, comrades!||Otstoim Moskvy! Za Rodiny! Za Stalina!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=8
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true

    // --- Environment ---
    TempFahrenheit=25
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(5)=Class'DH_45mmM1942GunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(7)=Class'DH_Pak40ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=8) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=34)

    // --- Vehicles ---
    MaxTeamVehicles(0)=4 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIIJTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:10, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(3)=(Tag=sdf,VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=14,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(6)=(Tag=T34,VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.
    VehiclePools(7)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(8)=(Tag=kv1e,VehicleClass=Class'DH_KV1ETank_Snow',RespawnTime=1200.0,MaxSpawns=255,MaxActive=1) // Respawn 20:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:10, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2) // Respawn 3:20, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_GreatcoatAntiTankEarly_Winter: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly_Winter',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_RKKA_GreatcoatSquadLeaderEarly_Winter: Squad Leader
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_SnowEngineer: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_SnowEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')

    // DH_RKKA_SnowSniperEarly: Sniper
    RoleItems(40)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleItems(50)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(51)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_M38Weapon')

    // DH_RKKA_TanTelogreikaAssaultEarly_Winter: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer_Greatcoat_Winter: Combat Engineer
    RoleSettings(70)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Setting=ROLE_Limit,Value=4)
    RoleGivenItems(70)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(71)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(72)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Item="DH_weapons.dh_GLweapon")

    // DH_WHFireteamLeader_Greatcoat_Winter: Corporal
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(82)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner_Greatcoat_Winter: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(91)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')

    // DH_WHRadioman: Radio Operator
    RoleSettings(100)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(101)=(Role=Class'DH_WHRadioman',Setting=ROLE_CustomHandTexture,Texture=Texture'Weapons1st_tex.Arms.hands_gergloves')

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(110)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')
    RoleItems(111)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHSniper_SnowTwo: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(141)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
