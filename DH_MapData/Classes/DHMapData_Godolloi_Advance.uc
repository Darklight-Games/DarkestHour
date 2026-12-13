//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Godolloi_Advance.
//==============================================================================

class DHMapData_Godolloi_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): Hungarian Second Army vs 3rd Ukrainian Front near Budapest.
    Year=1944
    Month=12
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Remnants of Hungarian Second Army"
    AlliesUnitName="3rd Ukrainian Front"
    AxisUnitDescription="The Second Army had by this time in the war suffered heavy causilties. Especially after the tank battle at Debrecen. Eventhough the battle was a victory for the Axis powers, the Hungarian Second Army had lost most of its tanks which at this point the war were extremely outdated and now only had a handfull of tanks supplied by the Germans. The Second Army would meet its end in the encirclement of Budapest and in the forest surrounding the city. The few survivors would later join the Hungarian Third Army."
    AlliesUnitDescription="The 3rd Ukranian Front had been the spearhead of the Soviet offensives in 1944 and played a role in liberating most of the major cities in the Balkans. The next was to be Budapest. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=10
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=8
    AlliesToAxisRatio=0.51
    bHardTeamRatio=true

    // --- Environment ---
    TempFahrenheit=28
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_SnowOne_Bushes',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:10, unlimited spawns.

    // Allies vehicles
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:10, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank_M4A275W_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_SnowAntiTankLate: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_SnowAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=6)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon')

    // DH_RKKA_SnowEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleItems(30)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(31)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowGunner',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_SnowRadioOperatorLate: Radio Operator
    RoleItems(50)=(Role=Class'DH_RKKA_SnowRadioOperatorLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_SnowSniperLate: Sniper
    RoleItems(60)=(Role=Class'DH_RKKA_SnowSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_SnowSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleGivenItems(60)=(Role=Class'DH_RKKA_SnowSniperLate',Item="DH_Equipment.DHBinocularsItemSoviet")

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleItems(70)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(71)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(81)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')
    RoleItems(82)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')

    // DH_WHAntiTank_Greatcoat: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(90)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(90)=(Role=Class'DH_WHAntiTank_Greatcoat',Item="DH_Weapons.DH_PanzerschreckWeapon_Winter")

    // DH_WHAssault_Greatcoat: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_WHAssault_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(100)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHCombatEngineer_Greatcoat: Combat Engineer
    RoleSettings(110)=(Role=Class'DH_WHCombatEngineer_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleSettings(120)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(120)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(120)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Item="dh_weapons.dh_panzerfaustweapon")

    // DH_WHGunner_Greatcoat: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit,Value=3)

    // DH_WHRadioman: Radio Operator
    RoleSettings(140)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRifleman_Greatcoat: Rifleman
    RoleSettings(150)=(Role=Class'DH_WHRifleman_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSniper_Greatcoat: Sniper
    RoleSettings(160)=(Role=Class'DH_WHSniper_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(160)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHSPCrew: Assault Gun Crewman
    RoleSettings(170)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=2)
    RoleSettings(171)=(Role=Class'DH_WHSPCrew',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSquadLeader_Greatcoat: Sergeant
    RoleSettings(180)=(Role=Class'DH_WHSquadLeader_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(180)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(181)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
}
