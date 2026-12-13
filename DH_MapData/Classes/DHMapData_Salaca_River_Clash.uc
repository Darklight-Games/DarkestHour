//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Salaca_River_Clash.
//==============================================================================

class DHMapData_Salaca_River_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    // Date (medium confidence): Level description: Courland, July 1944 to May 1945; the Salaca was fought over in September 1944 (Riga offensive).
    Year=1944
    Month=9
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="58th Infantry Division of the 18th Army"
    AlliesUnitName="33rd Rifle Division of the 16th Rifle Corps"
    AxisUnitDescription="Experianced from the invasions of Poland and France. This infantry division is now faced with the task of clearing the flanks of the Army North panzers. A small pocket of defence in eastern Latvia is their next target on the road to Leningrad. ||Objectives:|| There are a total of five objectives. The central bridge objective is a priority for this mission. Once that is taken the last two objectives are unlocked. Satchel pickups can be found scattered around the map and should be used to disable the numerous Soviet anti-tank guns. Light artillery is also available and should be put to effective use on the Russian heavy tanks."
    AlliesUnitDescription="With the Soviet units being destroyed to the north of them, the 33rd Rifle Division has escaped disaster thus far. They now must delay the axis war machine by holding their own fortified positions against German infantry and tanks. ||Objectives:|| Take and hold all five objectives for victory. The bridge objective must be captured in order to unlock the last two objectives. Tank support and light artillery is available. Anti-tank guns can be found covering the road and should be manned at all times."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Setup phase ---
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=23,AlliesReinforcements=23)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=900.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 15:00.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 5:33, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Marder3MDestroyer',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=5,MaxActive=1) // Respawn 3:42.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=5,MaxActive=1) // Respawn 5:33.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=666.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 11:06.
    VehiclePools(5)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoTwo',RespawnTime=600.0,MaxSpawns=2,MaxActive=1) // Respawn 10:00.
    VehiclePools(6)=(VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=3,MaxActive=1) // Respawn 3:42.
    VehiclePools(7)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=555.0,MaxSpawns=3,MaxActive=1) // Respawn 9:15.
    VehiclePools(8)=(VehicleClass=Class'DH_HetzerDestroyer',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=4,MaxActive=1) // Respawn 10:00.
    VehiclePools(9)=(Tag=AxisExtraVeh,VehicleClass=Class'DH_T3485Tank_German',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(Tag=AxisExtraVeh,VehicleClass=Class'DH_T3476Tank_GermanB',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(Tag=AxisExtraVeh,VehicleClass=Class'DH_GermanCarrierTransport',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // Allies vehicles
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 5:33, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=1200.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 20:00.
    VehiclePools(14)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=555.0,MaxSpawns=10,MaxActive=2) // Respawn 9:15.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1) // Respawn 5:33.
    VehiclePools(16)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=3,MaxActive=1) // Respawn 5:33.
    VehiclePools(17)=(Tag=IS2,VehicleClass=Class'DH_IS2Tank',RespawnTime=333.0,MaxSpawns=4,MaxActive=1) // Respawn 5:33.
    VehiclePools(18)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,RespawnTime=900.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 15:00.
    VehiclePools(19)=(VehicleClass=Class'DH_SU76Destroyer_CamoA',bIsInitiallyActive=true,RespawnTime=122.0,MaxSpawns=4,MaxActive=1) // Respawn 2:02.
    VehiclePools(20)=(Tag=AlliesExtraVeh,VehicleClass=Class'DH_Sdkfz251Transport_Soviet',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(21)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=3,MaxActive=1) // Respawn 3:42.
    VehiclePools(22)=(Tag=AlliesExtraVeh,VehicleClass=Class'DH_T_4GEarlyTank',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // --- Roles ---
    // DH_RKKA_AmoebaSniperLate: Sniper
    RoleItems(0)=(Role=Class'DH_RKKA_AmoebaSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_AmoebaSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_AmoebaSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_RKKA_AmoebaSniperLate (instance 1): Sniper
    RoleItems(10)=(Role=Class'DH_RKKA_AmoebaSniperLate',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_AmoebaSniperLate',Instance=1,Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_GreatcoatGunnerLate: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=2)
    RolePawns(20)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',PawnClass=Class'DH_SovietGreatcoatGreyLatePawn',Weight=1.0)

    // DH_RKKA_GreenTelogreikaAssaultLate: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Setting=ROLE_Limit,Value=5)
    RolePawns(30)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',PawnClass=Class'DH_SovietTanTeloLatePawn',Weight=1.0)

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleItems(40)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TanTelogreikaAntiTankLate: Anti-Tank Soldier
    RoleSettings(50)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankLate',Setting=ROLE_Limit,Value=5)
    RoleItems(50)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon')
    RoleItems(51)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M38Weapon')
    RoleItems(52)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(53)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankLate',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon')

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHAntiTankC (instance 1): Tank Hunter
    RoleItems(70)=(Role=Class'DH_WHAntiTankC',Instance=1,Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(90)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(92)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksmanC: Marksman
    RoleSettings(110)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)

    // DH_WHRifleman_Greatcoat: Rifleman
    RoleItems(120)=(Role=Class'DH_WHRifleman_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')

    // DH_WHSquadLeaderC: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')

    // DH_WSSTanker: Tank Crewman
    RoleItems(140)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_M712Weapon')
    RoleItems(141)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
