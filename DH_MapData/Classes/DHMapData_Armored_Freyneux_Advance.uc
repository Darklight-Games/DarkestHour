//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Freyneux_Advance.
//==============================================================================

class DHMapData_Armored_Freyneux_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (high confidence): 2nd SS Panzer vs 3rd Armored near Manhay/Freyneux.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="2nd SS Panzer Division"
    AlliesUnitName="3rd Armored Division"
    AxisUnitDescription="“We will commence the attack with our platoon of Panthers leading the way. Take as many of the distant objectives as possible while we still have our greatest strength. The Americans will attempt to offset their weakness in tanks by using tank killer teams in the villages .||Our Panzergrenadiers are ordered to clear these villages in front of the Panzers. Enter them with extreme caution---expect a ”Bazooka“ man to be there unless our men have control!"
    AlliesUnitDescription="“Powerful enemy Panzer forces are reported moving into this sector. We have good tank support available but, the infantry and anti-tank gunners must hold the villages and strong points. The big Panzers have an advantage on the big stretches of open ground but, there are plenty of bottlenecks they'll have to pass through where tank killer teams can hit them hard.|| Good communication will be a key. We are trying to defend a lot of ground---we'll do it best if we work as a team.”"

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=13
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=10
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Setup phase ---
    SetupPhaseDuration=180
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=24 // Axis.
    MaxTeamVehicles(1)=24 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=4) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVGLateTank_SnowOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=10) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_JagdpantherTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=8) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_TigerTank_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_HetzerDestroyer_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(15)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_GreyhoundArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanTankB_M4A176W_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=4) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=4) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_StuartTank_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=3) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=4) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(28)=(VehicleClass=Class'DH_M7Priest_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=23)
    RoleItems(20)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon')
    RoleItems(21)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon')

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleSettings(30)=(Role=Class'DH_WSSAntiTank_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(50)=(Role=Class'DH_WSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(51)=(Role=Class'DH_WSSRadioman',Setting=ROLE_CustomHandTexture,Texture=Texture'Weapons1st_tex.Arms.hands_gergloves')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=22)
}
