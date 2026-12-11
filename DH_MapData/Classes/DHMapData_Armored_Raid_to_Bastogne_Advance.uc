//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Raid_to_Bastogne_Advance.
//==============================================================================

class DHMapData_Armored_Raid_to_Bastogne_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 4th Armored relief of Bastogne.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="Panzer-Lehr-Division & 26.Volksgrenadier-Division"
    AlliesUnitName="4th Armored Division, CCR (37th Tank Battalion & 53d Armored Infantry Battalion)"
    AxisUnitDescription="Halt enemy forces trying to break through to relieve their trapped paratroopers in the town of Bastogne.||Set up blocking positions in front of and inside the villages of Clochimont and Assenois. If we are pushed further back then launch counter attacks from the nearby chateaux - and at all costs hold the high ground where the road crosses a ridge. The enemy must not break through here!||They have mechanised forces with infantry and artillery support. But our panzers and tactics are superior and we hold strong defensive positions. We will prevail!"
    AlliesUnitDescription="Break though to relieve the besieged US forces holding out in the town of Bastogne!||You must fight your way through the enemy held villages of Clochimont and Assenois, then clear them from a nearby chateaux and secure the high ground where the road crosses a ridge.||The enemy have strong panzer forces with supporting infantry, but we outnumber them and have powerful artillery support. However, time is another enemy - you must not get held up here!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=12
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.
    DangerZoneNeutral=255

    // --- Environment ---
    TempFahrenheit=32
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=6) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=45,AlliesReinforcements=48)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=1) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=1) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVHTank_SnowOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=4) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowPaintedCamo',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=1) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_HetzerDestroyer_SnowOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=1) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=1) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_GreyhoundArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=8) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_ShermanTankA_M4A176W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_StuartTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(28)=(VehicleClass=Class'DH_M7Priest_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(29)=(VehicleClass=Class'DH_WillysJeep_SnowRoof',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(30)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(31)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_GreaseGunWeapon')
    RoleItems(1)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon')
    RoleItems(2)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon')
    RoleItems(3)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(4)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M1GrenadeWeapon')

    // DH_USCorporalWinter: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerWinter: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineerWinter',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_USEngineerWinter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(20)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(20)=(Role=Class'DH_USEngineerWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_USPlatoonMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(31)=(Role=Class'DH_USPlatoonMGWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USRadioOperatorWinter: Radio Operator
    RoleSettings(40)=(Role=Class'DH_USRadioOperatorWinter',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(41)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(41)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRiflemanWinter: Rifleman
    RoleItems(50)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon')
    RoleItems(51)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(52)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSergeantWinter: Sergeant
    RoleSettings(60)=(Role=Class'DH_USSergeantWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon')
    RoleGivenItems(60)=(Role=Class'DH_USSergeantWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSniperWinter: Sniper
    RoleItems(70)=(Role=Class'DH_USSniperWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(71)=(Role=Class'DH_USSniperWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(70)=(Role=Class'DH_USSniperWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(81)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=20)

    // DH_WHAntiTank_Snow: Tank Hunter
    RoleSettings(100)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WHAssault_Snow: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_Limit,Value=4)
    RoleItems(110)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHCombatEngineer_Snow: Combat Engineer
    RoleSettings(120)=(Role=Class'DH_WHCombatEngineer_Snow',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(120)=(Role=Class'DH_WHCombatEngineer_Snow',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_Snow: Corporal
    RoleSettings(130)=(Role=Class'DH_WHFireteamLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(130)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(130)=(Role=Class'DH_WHFireteamLeader_Snow',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHGunner_Snow: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_WHGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WHRadioman: Radio Operator
    RoleSettings(150)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(150)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(151)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHSquadLeader_Snow: Sergeant
    RoleSettings(160)=(Role=Class'DH_WHSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(160)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=18)
    RoleItems(170)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_C96Weapon')
    RoleItems(171)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
