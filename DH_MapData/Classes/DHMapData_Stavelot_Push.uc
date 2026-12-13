//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stavelot_Push.
//==============================================================================

class DHMapData_Stavelot_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Description dates December 17.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="Taskforce Hansen 825th BTD"
    AxisUnitDescription="The Stavelot Bridge is the only intact bridge over the Amblève river capable of supporting the weight of our tanks.  We must capture it without hesitation and open the road toward Trois-Ponts."
    AlliesUnitDescription="Your Company arrived yesterday evening on December 17th in the town of Stavelot.  After unsuccessful attempts to blow up the bridge, we are forced to defend the town.  Use the fifty-sevens to slow the enemy down enough to bring in the tank destroyers.  Try to flank the heavier armor or ambush them."

    // --- Round ---
    RoundDuration=5
    NumObjectiveWin=14
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(3)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanTankA_M4A176W_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(7)=(VehicleClass=Class'DH_StuartTank_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=255) // Respawn 30 seconds, unlimited active.
    VehiclePools(8)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)

    // DH_FJ45Marksman: Marksman
    RoleSettings(10)=(Role=Class'DH_FJ45Marksman',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_FJ45Marksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJ45Rifleman: Rifleman
    RoleSettings(20)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit,Value=2)
    RoleSettings(21)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(22)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_LimitOver44,Value=5)
    RoleItems(20)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(30)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleGivenItems(30)=(Role=Class'DH_USEngineerWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
}
