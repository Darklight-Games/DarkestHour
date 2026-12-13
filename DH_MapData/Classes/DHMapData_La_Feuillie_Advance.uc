//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Feuillie_Advance.
//==============================================================================

class DHMapData_La_Feuillie_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7

    // --- Briefing ---
    AxisUnitName="2. SS Panzer-Division Das Reich"
    AlliesUnitName="4th Armored Division, Combat Command B"
    AxisUnitDescription="Axis forces attempt to defend their sectors around the commune of La Feuillie during the Allied breakout as part of Operation Cobra."
    AlliesUnitDescription="4th Armored Division pushes into German held lines at La Feuillie as part of the larger Operation Cobra breakout."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=8
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=70

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=4,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=5,MaxActive=2)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=8) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=39,AlliesReinforcements=36)

    // --- Vehicles ---
    MaxTeamVehicles(0)=4 // Axis.
    MaxTeamVehicles(1)=5 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=WespeUnlock,VehicleClass=Class'DH_WespeTankCamoOne',RespawnTime=90.0,MaxSpawns=6,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 20 seconds, unlimited spawns.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=3) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_ShermanTankA_M4A176W_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=160.0,MaxSpawns=255,MaxActive=1) // Respawn 2:40, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankSummer: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankSummer',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankSummer',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTankSummer',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(2)=(Role=Class'DH_USAntiTankSummer',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RedSmokeWeapon')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankSummer',Item="DH_Weapons.DH_BazookaWeapon")
    RoleGivenItems(1)=(Role=Class'DH_USAntiTankSummer',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(2)=(Role=Class'DH_USAntiTankSummer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USCorporalSummer: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalSummer',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalSummer',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USPlatoonMGSummer: Machine-Gunner
    RoleItems(20)=(Role=Class'DH_USPlatoonMGSummer',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(20)=(Role=Class'DH_USPlatoonMGSummer',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRadioOperatorSummer: Radio Operator
    RoleSettings(30)=(Role=Class'DH_USRadioOperatorSummer',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_USRadioOperatorSummer',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USRadioOperatorSummer',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(32)=(Role=Class'DH_USRadioOperatorSummer',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(33)=(Role=Class'DH_USRadioOperatorSummer',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RedSmokeWeapon')

    // DH_USSergeantSummer: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeantSummer',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(40)=(Role=Class'DH_USSergeantSummer',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSniperSummer: Sniper
    RoleItems(50)=(Role=Class'DH_USSniperSummer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldScopedWeapon')
    RoleItems(51)=(Role=Class'DH_USSniperSummer',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(50)=(Role=Class'DH_USSniperSummer',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMGSummer: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_USSquadMGSummer',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_USSquadMGSummer',Slot=SLOT_Primary,Index=0,Item=Class'DH_BARWeapon')
    RoleItems(61)=(Role=Class'DH_USSquadMGSummer',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=5)
    RoleItems(70)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon')
    RoleItems(71)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit,Value=2)
    RoleSettings(81)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(82)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(80)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(82)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHCombatEngineerC: Combat Engineer
    RoleItems(90)=(Role=Class'DH_WHCombatEngineerC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHCombatEngineerC',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(90)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(110)=(Role=Class'DH_WHGunnerC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHMarksman: Marksman
    RoleItems(120)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleItems(130)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(130)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(131)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHRiflemanC: Rifleman
    RoleItems(140)=(Role=Class'DH_WHRiflemanC',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')

    // DH_WHSniper: Sniper
    RoleItems(150)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WHSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(150)=(Role=Class'DH_WHSniper',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(160)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(160)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(160)=(Role=Class'DH_WHSquadLeaderC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHTanker: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(170)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(171)=(Role=Class'DH_WHTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
}
