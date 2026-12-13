//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Arad_Clash.
//==============================================================================

class DHMapData_Armored_Arad_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): RO Hist and Tac Guide: Arad, Romanian-Hungarian border, 19 September 1944.
    Year=1944
    Month=9
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitDescription="This is another experienced German unit, hastily moved to try and help pre-empt the inevitable Allied offensive. With Allied armour spotted to the north, the Germans turn back to engage.||Objectives:||First, ensure that your own objectives of the south village and field are secure from the Allies, then move on to take the north village and fields. The villages themselves are close quarters, but the flanks are fields.  There is also a supply point at the start. You have artillery available - use it and your smoke to best effect ...."
    AlliesUnitDescription="There are two objectives to take and two to hold. You start with control of the north village and fields and need to hold on to these, while taking the south village and fields from the Germans. You have artillery on call and also a supply point at the start. Use your smoke and artillery wisely ...."

    // --- Round ---
    RoundDuration=35
    NumObjectiveWin=4
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15

    // --- Setup phase ---
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=13 // Axis.
    MaxTeamVehicles(1)=12 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne_Bushes',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=1) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.

    // Allies vehicles
    VehiclePools(12)=(VehicleClass=Class'DH_IS2Tank_Late',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_IS2Tank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=3) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_KV1sTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_GreenTelogreikaAntiTankLate: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(2)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(3)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Slot=SLOT_Grenade,Index=1,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Slot=SLOT_Grenade,Index=2,Item=Class'DH_F1GrenadeWeapon')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Item="")

    // DH_RKKA_GreenTelogreikaAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_GreenTelogreikaAssault',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(11)=(Role=Class'DH_RKKA_GreenTelogreikaAssault',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(12)=(Role=Class'DH_RKKA_GreenTelogreikaAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(10)=(Role=Class'DH_RKKA_GreenTelogreikaAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon')

    // DH_RKKA_GreenTelogreikaFireteamLeaderLate: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon')
    RoleItems(21)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(22)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_RKKA_GreenTelogreikaGunnerLate: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_GreenTelogreikaGunnerLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(31)=(Role=Class'DH_RKKA_GreenTelogreikaGunnerLate',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(30)=(Role=Class'DH_RKKA_GreenTelogreikaGunnerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(31)=(Role=Class'DH_RKKA_GreenTelogreikaGunnerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')

    // DH_RKKA_GreenTelogreikaSniperLate: Sniper
    RoleItems(40)=(Role=Class'DH_RKKA_GreenTelogreikaSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon')
    RoleItems(41)=(Role=Class'DH_RKKA_GreenTelogreikaSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_GreenTelogreikaSquadLeader: Squad Leader
    RoleItems(50)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=12)
    RoleSettings(61)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon')
    RoleItems(61)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(71)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(72)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(70)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleGivenItems(70)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(71)=(Role=Class'DH_WSSAntiTank',Item="DH_Equipment.DH_GerBinocularsItem")

    // DH_WSSAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(81)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(82)=(Role=Class'DH_WSSAssault',Setting=ROLE_LimitOver44,Value=1)

    // DH_WSSCombatEngineer: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WSSCombatEngineer',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(91)=(Role=Class'DH_WSSCombatEngineer',Setting=ROLE_LimitOver44,Value=2)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(100)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'NebelGranate39Weapon')
    RoleGivenItems(100)=(Role=Class'DH_WSSFireteamLeader',Item="DH_Equipment.DHBinocularsItem")

    // DH_WSSGunner: Machine-Gunner
    RoleItems(110)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSMortarman: Mortar Operator
    RoleItems(120)=(Role=Class'DH_WSSMortarman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WSSMortarman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSRadioman: Radio Operator
    RoleGivenItems(130)=(Role=Class'DH_WSSRadioman',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(131)=(Role=Class'DH_WSSRadioman',Item="DH_Equipment.DHBinocularsItem")

    // DH_WSSRifleman: Rifleman
    RoleItems(140)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSSniper: Sniper
    RoleSettings(150)=(Role=Class'DH_WSSSniper',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(151)=(Role=Class'DH_WSSSniper',Setting=ROLE_LimitOver44,Value=1)
    RoleGivenItems(150)=(Role=Class'DH_WSSSniper',Item="DH_Equipment.DHBinocularsItem")

    // DH_WSSSquadLeader: Sergeant
    RoleItems(160)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleGivenItems(160)=(Role=Class'DH_WSSSquadLeader',Item="DH_Equipment.DHBinocularsItem")

    // DH_WSSTanker: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=13)
}
