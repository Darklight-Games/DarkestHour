//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lutremange_Domination.
//==============================================================================

class DHMapData_Lutremange_Domination extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: December 1944 (fictional engagement).
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1st SS Panzer"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="1st SS Panzer approach the area from the Northeast. Blitz the Northeast Village and setup a small defense. Utilize the additional armor you are granted for controlling objectives. Make use of the heavier armor and mortars. The deployment area can be serviced to quickly get to areas you control. The enemy will be constantly moving so ambushing and counter-attacking tactics should prevail."
    AlliesUnitDescription="4th AD and 35th ID approach the area from the South. Quickly take and keep control of the Southwest Village. Defense of the areas you control are just as important as taking the areas. Additional armor is obtained for controlling objectives. Take advantage of the deployment area to quickly get to areas you control. You have an abundance of artillery so make use of it."

    // --- Round ---
    RoundDuration=0 // No time limit.
    // More than the map's 3 objectives, so holding all of them doesn't end the round.
    NumObjectiveWin=4
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.
    // The team behind loses 10 reinforcements a minute while the enemy leads by 1 or 2 objectives, and 30 while
    // the enemy holds all 3.
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0),(InVal=0.3,OutVal=10.0),(InVal=0.7,OutVal=10.0),(InVal=1.0,OutVal=30.0)))
    DangerZoneNeutral=255

    // --- Environment ---
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=1) // Respawn 1:40, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1) // Respawn 4:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=720.0,MaxSpawns=255,MaxActive=1) // Respawn 12:00, unlimited spawns.
    VehiclePools(9)=(Tag=WespeUnlock,VehicleClass=Class'DH_WespeTankWinter',RespawnTime=300.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.

    // Allies vehicles
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1) // Respawn 2:30, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_Snow',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=1) // Respawn 1:40, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_StuartTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_GMCTruckTransport_Snow',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_WillysJeep_SnowRoof',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,RespawnTime=720.0,MaxSpawns=255,MaxActive=1) // Respawn 12:00, unlimited spawns.
    VehiclePools(19)=(Tag=PriestUnlock,VehicleClass=Class'DH_M7Priest_Snow',RespawnTime=300.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_M712Weapon',Attachment=Class'DH_M712AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(12)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(13)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_USCorporalWinter: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporalWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(22)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(30)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USRadioOperatorWinter: Radio Operator
    RoleSettings(40)=(Role=Class'DH_USRadioOperatorWinter',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(41)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(42)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(41)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSergeantWinter: Sergeant
    RoleSettings(50)=(Role=Class'DH_USSergeantWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(52)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(53)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RedSmokeWeapon')
    RoleGivenItems(50)=(Role=Class'DH_USSergeantWinter',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_USSniperWinter: Sniper
    RoleGivenItems(60)=(Role=Class'DH_USSniperWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleSettings(71)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(70)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_BARWeapon')
    RoleItems(71)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(80)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WSSAntiTank_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleSettings(100)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(101)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(100)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(102)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleItems(110)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(120)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)
    RoleItems(120)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSRifleman_Snow: Rifleman
    RoleItems(130)=(Role=Class'DH_WSSRifleman_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_WSSSniper_Snow: Sniper
    RoleItems(140)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(140)=(Role=Class'DH_WSSSniper_Snow',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleSettings(150)=(Role=Class'DH_WSSSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(150)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Equipment.DHBinocularsItemGerman")
}
