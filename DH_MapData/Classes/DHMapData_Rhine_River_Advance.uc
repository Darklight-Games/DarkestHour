//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rhine_River_Advance.
//==============================================================================

class DHMapData_Rhine_River_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (low confidence): Rhine; but its units are 352nd ID vs 29th ID.
    Year=1945
    Month=3

    // --- Briefing ---
    AxisUnitName="German 352.ID, supported by local Volkssturm militias"
    AlliesUnitName="29th Infantry Division supported by 747th Tank Battalion"
    AxisUnitDescription="352. Infanterie-Division fought the allied invasion from day one on Omaha beach. On Omaha Beach alone they lost close to 1200 man. The 352 was shattered during the fighting that followed during June and July and on 30 July it was withdrawn from the front and reformed in September into the 352 Volksgrenadier Division and fought in the Battle of the Bulge. After the failed offensive they fought on the defense until they once again was considered not strong enough to be an active division and its remains fled across the Rhine. It was then one a again reconstructed as a battlegroup together with other ad hoc formations to defend the Rhine crossings. The battlegroup was a mixture of battle hardened veterans from the western front that has fought since day one to young boys and old men from the Volkssturm."
    AlliesUnitDescription="The 29th landed on Omaha beach and fought its way inlands. The division fought fiercly in some of the bloodies battles in France. After 3 months of heavy fighting the battleharded but tirred solidiers got some rest before once again being thrown into the frontline to prepare for the next major offensive. This time attacking across the ruhr river, after ruhr came the Rhine. Germans had blown almost all river crossings across the river and the once that were left had to be hard fought for. Forward units of the 29th infantry found two unblwon bridges. Now the 29th have to throw everything they have into the battle to secure these vital crossings but they are unavare off this is infact what the Germans want. The Germans have blown as many bridges as they can and left a few that can be easly defended and turnede them into death traps for the advancing Americans. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=48
    Season=SEASON_Spring

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=1,MaxActive=1)

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=4,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=35,AlliesReinforcements=32)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(5)=(Tag=Jagdtiger,VehicleClass=Class'DH_JagdtigerTank',RespawnTime=600.0,MaxSpawns=3,MaxActive=1) // Respawn 10:00.
    VehiclePools(6)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=255,MaxActive=1) // Respawn 3:40, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(9)=(Tag=JagdpantherUnlock,VehicleClass=Class'DH_JagdpantherTank_ArdennesOne',RespawnTime=420.0,MaxSpawns=2,MaxActive=1) // Respawn 7:00.

    // Allies vehicles
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=255,MaxActive=2) // Respawn 3:40, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 6:40.
    VehiclePools(14)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(16)=(VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(18)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1) // Respawn 6:40, unlimited spawns.
    VehiclePools(19)=(Tag=Jumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1) // Respawn 10:00, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineerAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleSettings(30)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')
    RoleItems(41)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_G98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(72)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleItems(80)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHAssault_Greatcoat: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_WHAssault_Greatcoat',Setting=ROLE_Limit,Value=4)
    RoleItems(90)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(102)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(103)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ViSWeapon')
    RoleItems(104)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_C96Weapon')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHGunnerC',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ColtM1914Weapon')
    RoleItems(111)=(Role=Class'DH_WHGunnerC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleGivenItems(110)=(Role=Class'DH_WHGunnerC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHMarksmanC: Marksman
    RoleItems(120)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleItems(130)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHRiflemanC: Rifleman
    RoleSettings(140)=(Role=Class'DH_WHRiflemanC',Setting=ROLE_Limit,Value=10)

    // DH_WHSniperC: Sniper
    RoleItems(150)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(152)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleGivenItems(150)=(Role=Class'DH_WHSniperC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(160)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_Limit,Value=3)
    RoleItems(160)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(161)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon')
    RoleItems(162)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WHTanker: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
}
