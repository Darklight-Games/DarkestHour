//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rakowice_Push.
//==============================================================================

class DHMapData_Rakowice_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): RO Hist and Tac Guide: Rakowice Airfield, Kraków, 25 January 1945.
    Year=1945
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Kampfgruppe 78.Sturm Division"
    AlliesUnitName="241 Rifle Division of 38 Army"
    AxisUnitDescription="This is the remains of a heavily reinforced infantry division, that had found fame across the Eastern Front for the many times it had successfully assaulted heavy Soviet positions. Badly battered now, the Kampfgruppe that remains has to defend hard.||Objectives:||Hold on to as many of the Objectives as possible. The Soviets can be held at the outset, at the Forward Perimeter, for a significant time. But if that Objective falls, the rest must be held, especially the Control Tower."
    AlliesUnitDescription="This division had achieved fame in the liberation of Vinnitsa the previous year. This is a combat-hardened rifle unit, originally formed from one of the pre-war Soviet tank divisions.||Objectives:||The first Objective is to clear the German Forward Perimeter bunkers, to open the way onto the airfield proper. With that taken, there are two subsidiary Objectives to take: the Flak Gun Position and a second Bunker. These both need to be secured so that the final Objective at the Control Tower can be taken."

    // --- Round ---
    RoundDuration=15
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.57

    // --- Environment ---
    TempFahrenheit=20
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer_SnowOne',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=5,MaxActive=1) // Respawn 5:33.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=1) // Respawn 1:00.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=111.0,MaxSpawns=3,MaxActive=1) // Respawn 1:51.

    // Allies vehicles
    VehiclePools(3)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=6,MaxActive=1) // Respawn 5:33.
    VehiclePools(4)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=3,MaxActive=1) // Respawn 3:42.
    VehiclePools(5)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1) // Respawn 5:33.
    VehiclePools(6)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1) // Respawn 5:33.

    // --- Roles ---
    // DH_RKKA_SnowAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTank',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')

    // DH_RKKA_SnowAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon')

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSH41_StickWeapon')
    RoleItems(22)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleItems(40)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')

    // DH_WHAssault_Snow: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(80)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(82)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP41Weapon')

    // DH_WHTanker: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
}
