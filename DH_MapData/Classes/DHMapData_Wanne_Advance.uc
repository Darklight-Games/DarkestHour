//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Wanne_Advance.
//==============================================================================

class DHMapData_Wanne_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 16 December 1944.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1. SS-Panzer-Division “Leibstandarte SS Adolf Hitler”"
    AlliesUnitName="505th Infantry Regiment"
    AxisUnitDescription="1. SS-Panzer-Division “Leibstandarte SS Adolf Hitler” (LSSAH) began as Adolf Hitler's personal bodyguard. It eventually grew into an elite division-sized unit during World War II and became part of the Waffen-SS. It participated in many different battles during the war."
    AlliesUnitDescription="German panzers and infantry crashed through the American lines on 16 December 1944, beginning their Ardennes offensive, and catching the Allies by surprise.  Elements of the 82d Airborne, including the 505th PIR, were rushed forward from bases in France to Belgium despite their lack of ammunition, suitable antitank weapons, and cold weather equipment and clothing.  Regardless of these supply shortcomings, the 505th continued to epitomize the airborne spirit; engaged in a life-or-death struggle with the 1st SS Panzer Division, elements of the 505th badly mangled the attacking Germans and held their advance on the vital river crossing at Trois Ponts."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=70.0 // Allies.

    // --- Environment ---
    TempFahrenheit=25
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=14,AlliesReinforcements=29)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=330.0,MaxSpawns=1,MaxActive=1) // Respawn 5:30.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=260.0,MaxSpawns=5,MaxActive=1,OnDepleteActivatePool=PIV) // Respawn 4:20.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(3)=(Tag=Sdkfz105,VehicleClass=Class'DH_Sdkfz105Transport',RespawnTime=50.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(Tag=StuH,VehicleClass=Class'DH_StuH42Destroyer_Snow',RespawnTime=350.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:50, unlimited spawns.
    VehiclePools(7)=(Tag=wirbel,VehicleClass=Class'DH_WirbelwindTank_Snow',RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(8)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_SnowOne_Bushes',RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(9)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',RespawnTime=400.0,MaxSpawns=1,MaxActive=1) // Respawn 6:40.

    // Allies vehicles
    VehiclePools(10)=(Tag=sherm,VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2) // Respawn 1:20, unlimited spawns.
    VehiclePools(12)=(Tag=jacks,VehicleClass=Class'DH_JacksonTank_Snow',RespawnTime=700.0,MaxSpawns=2,MaxActive=1) // Respawn 11:40.
    VehiclePools(13)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1) // Respawn 6:40, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(15)=(Tag=m16,VehicleClass=Class'DH_M16Halftrack_Snow',RespawnTime=400.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 6:40.
    VehiclePools(16)=(Tag=m3a1,VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_WillysJeep_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(18)=(Tag=Hellcat,VehicleClass=Class'DH_HellcatTank_Snow',RespawnTime=360.0,MaxSpawns=2,MaxActive=1) // Respawn 6:00.
    VehiclePools(19)=(Tag=easy8,VehicleClass=Class'DH_ShermanTank_M4A3E8_Snow',RespawnTime=360.0,MaxSpawns=2,MaxActive=1) // Respawn 6:00.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)

    // DH_USCorporalWinter: Corporal
    RoleItems(20)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(30)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USRadioOperatorWinter: Radio Operator
    RoleItems(40)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USSergeantWinter: Sergeant
    RoleItems(50)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleItems(60)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=4)
    RoleItems(90)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleSettings(100)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WSSMarksman_Snow: Marksman
    RoleSettings(120)=(Role=Class'DH_WSSMarksman_Snow',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_WSSMarksman_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSSniper_Snow: Sniper
    RoleItems(130)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(132)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(140)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(142)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(143)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(144)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleGivenItems(140)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
