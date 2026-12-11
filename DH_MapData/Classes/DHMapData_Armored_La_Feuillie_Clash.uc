//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_La_Feuillie_Clash.
//==============================================================================

class DHMapData_Armored_La_Feuillie_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7

    // --- Briefing ---
    AxisUnitDescription="Go on the offensive against the Americans to gain a forward staging area !  For an advanced spawn you need to capture and hold Le Vernay, La Gislarderie, Le Pont, La Gruerie and Le Grand Heugueville."
    AlliesUnitDescription="Push the Germans back to create a forward base !!  For an advanced spawn you need to capture and hold La Feuillie, La Gruerie, La Verderie, Le Petit Heugueville and Le Pont."

    // --- Round ---
    RoundDuration=50
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true

    // --- Setup phase ---
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_JagdpantherTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=30,MaxActive=2) // Respawn 2:00.
    VehiclePools(10)=(VehicleClass=Class'DH_HetzerDestroyer_CamoTwo_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 20 seconds, unlimited spawns.

    // Allies vehicles
    VehiclePools(12)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=255) // Respawn 10 seconds, unlimited spawns, unlimited active.
    VehiclePools(15)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=6) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2) // Respawn 15 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_JacksonTank_Early',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=30,MaxActive=2) // Respawn 2:00.
    VehiclePools(23)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank3rd: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon')
    RoleItems(2)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(3)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(4)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RedSmokeWeapon')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTank3rd',Item="DH_Weapons.DH_BazookaWeapon")
    RoleGivenItems(1)=(Role=Class'DH_USAntiTank3rd',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(2)=(Role=Class'DH_USAntiTank3rd',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USCorporal3rd: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal3rd',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporal3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporal3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(10)=(Role=Class'DH_USCorporal3rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_USEngineer3rd: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineer3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(20)=(Role=Class'DH_USEngineer3rd',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(21)=(Role=Class'DH_USEngineer3rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_USPlatoonMG3rd: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_USPlatoonMG3rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(31)=(Role=Class'DH_USPlatoonMG3rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(30)=(Role=Class'DH_USPlatoonMG3rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRadioOperator3rd: Radio Operator
    RoleItems(40)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(42)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(43)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(44)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RedSmokeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_USRadioOperator3rd',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(41)=(Role=Class'DH_USRadioOperator3rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_USrifleman3rd: Rifleman
    RoleItems(50)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon')
    RoleItems(51)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon')
    RoleItems(52)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(53)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSergeant3rd: Sergeant
    RoleItems(60)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')
    RoleItems(61)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon')
    RoleItems(62)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon')
    RoleGivenItems(60)=(Role=Class'DH_USSergeant3rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSniper3rd: Sniper
    RoleSettings(70)=(Role=Class'DH_USSniper3rd',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_USSniper3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldScopedWeapon')
    RoleItems(71)=(Role=Class'DH_USSniper3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedWeapon')
    RoleItems(72)=(Role=Class'DH_USSniper3rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(73)=(Role=Class'DH_USSniper3rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(70)=(Role=Class'DH_USSniper3rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMG3rd: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_USSquadMG3rd',Setting=ROLE_Limit,Value=4)
    RoleItems(80)=(Role=Class'DH_USSquadMG3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_BARWeapon')
    RoleItems(81)=(Role=Class'DH_USSquadMG3rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(82)=(Role=Class'DH_USSquadMG3rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=25)
    RoleItems(90)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon')
    RoleItems(91)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(100)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit,Value=3)
    RoleSettings(101)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(102)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(100)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(101)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(102)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(103)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(100)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(101)=(Role=Class'DH_WHAntiTankC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=5)
    RoleItems(110)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(111)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon')
    RoleItems(112)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(110)=(Role=Class'DH_WHAssaultC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHCombatEngineerC: Combat Engineer
    RoleItems(120)=(Role=Class'DH_WHCombatEngineerC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(121)=(Role=Class'DH_WHCombatEngineerC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(122)=(Role=Class'DH_WHCombatEngineerC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(120)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(121)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=1)
    RoleItems(130)=(Role=Class'DH_WHGunnerC',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(130)=(Role=Class'DH_WHGunnerC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHRadioman: Radio Operator
    RoleItems(140)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(141)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(142)=(Role=Class'DH_WHRadioman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(140)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(141)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHRiflemanC: Rifleman
    RoleItems(150)=(Role=Class'DH_WHRiflemanC',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(151)=(Role=Class'DH_WHRiflemanC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(150)=(Role=Class'DH_WHRiflemanC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHSniper: Sniper
    RoleItems(160)=(Role=Class'DH_WHSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(160)=(Role=Class'DH_WHSniper',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHSquadLeaderC: Sergeant
    RoleItems(170)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(170)=(Role=Class'DH_WHSquadLeaderC',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHTanker: Tank Crewman
    RoleSettings(180)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=25)
    RoleItems(180)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(181)=(Role=Class'DH_WHTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
}
