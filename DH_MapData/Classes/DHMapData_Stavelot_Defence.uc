//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stavelot_Defence.
//==============================================================================

class DHMapData_Stavelot_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (high confidence): Description dates December 17.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="Task Force Hansen, 825th TDB"
    AxisUnitDescription="The Stavelot Bridge is the only intact bridge over the Amblève river capable of supporting the weight of our tanks.  We must capture it without hesitation and open the road toward Trois-Ponts."
    AlliesUnitDescription="Your Company arrived yesterday evening on December 17th in the town of Stavelot.  After unsuccessful attempts to blow up the bridge, we are forced to defend the town.  Use the fifty-sevens to slow the enemy down enough to bring in the tank destroyers.  Try to flank the heavier armor or ambush them."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=13
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_PlatoonHQ_USA'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(2)=Class'DH_M116GunConstruction'
    RestrictedConstructions(3)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(4)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(5)=Class'DH_M1MortarConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=32)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1) // Respawn 1:30.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=1) // Respawn 30 seconds.
    VehiclePools(3)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,InitialSpawnTimer=90,RespawnTime=120.0,MaxSpawns=4,MaxActive=1) // Respawn 2:00.
    VehiclePools(5)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJ45Marksman: Marksman
    RoleSettings(10)=(Role=Class'DH_FJ45Marksman',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_FJ45Marksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJ45Rifleman: Rifleman
    RoleSettings(20)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit,Value=2)
    RoleSettings(21)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(22)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_LimitOver44,Value=5)
    RoleItems(20)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(30)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)

    // DH_USEngineerWinter: Combat Engineer
    RoleSettings(40)=(Role=Class'DH_USEngineerWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleGivenItems(40)=(Role=Class'DH_USEngineerWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=1)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleItems(80)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=4)
    RoleItems(90)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleSettings(100)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleItems(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)
    RoleGivenItems(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(130)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
}
