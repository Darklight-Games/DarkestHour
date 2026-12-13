//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kryukovo_Push.
//==============================================================================

class DHMapData_Kryukovo_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Description dates early December 1941.
    Year=1941
    Month=12
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="113th Schützen Regiment of 1st Panzer Division"
    AlliesUnitName="112th Tank Regiment Shock Troops"
    AxisUnitDescription="6th December 1941, just 4 days after the capturing of Kryukovo just 40km from Moscow. The Soviets are continously harassing our advance. Yesterday, they've crushed our bridgehead near Kryukovo and are advancing steadily. Not one step back! Stand and  hold your ground until reinforcements arrive!"
    AlliesUnitDescription="6th December 1941. We are continously harassing German lines with strong counter-attacks. On December 2nd 1941 Germans captured a little town named Kryukovo just 40kms from Moscow. Your mission is to crush their positions, take back Kryukovo and drive them back from our lands!"

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=5
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=34.0 // Axis.
    BaseMunitionPercentages(1)=45.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=17
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Setup phase ---
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIIIJTank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1) // Respawn 1:30.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1) // Respawn 1:30.
    VehiclePools(3)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(4)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=1,MaxActive=1) // Respawn 1:00.

    // --- Roles ---
    // DH_RKKA_GreatcoatAntiTankEarly_Winter: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly_Winter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_RKKA_GreatcoatSquadLeaderEarly_Winter: Squad Leader
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowEngineer: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_RKKA_SnowEngineer',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_RKKA_SnowEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(31)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')

    // DH_RKKA_TanTelogreikaAssaultEarly_Winter: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Setting=ROLE_Limit,Value=4)

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader_Greatcoat_Winter: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_WHGunner_Greatcoat_Winter: Machine-Gunner
    RoleItems(70)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(80)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHTanker: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
