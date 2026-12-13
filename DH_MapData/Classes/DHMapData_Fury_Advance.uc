//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Fury_Advance.
//==============================================================================

class DHMapData_Fury_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: April 1945.
    Year=1945
    Month=4

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Theel consisting of 38th Waffen SS company and remnants of 106th Panzer Brigade"
    AlliesUnitName="Rear guard units of 89th Infantry Division reinforced by TF Patison and 4th Armored Division"
    AxisUnitDescription="We are closing in on a vital crossroads threatening the flank of an American Infantry Division. Strike hard and push deep into the enemy territory. Our tanks are on their way and will be available shortly. The war is not over yet!"
    AlliesUnitDescription="Quickly! Our scouts have spotted rapidly advancing formation of enemy soldiers closing in on our flank! Take defensive positions and push them back to the place they came from."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=11
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=70.0 // Allies.

    // --- Environment ---
    Season=SEASON_Spring
    Weather=WEATHER_Rainy

    // --- Setup phase ---
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=33,AlliesReinforcements=30)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(2)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',RespawnTime=600.0,MaxSpawns=255,MaxActive=1) // Respawn 10:00, unlimited spawns.
    VehiclePools(3)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.
    VehiclePools(4)=(Tag=pziv,VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1) // Respawn 1:10, unlimited spawns.
    VehiclePools(5)=(Tag=pakwagen,VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(6)=(Tag=Kubelwagen,VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1,OnVehicleDestroyedEvent=Fury) // Respawn 5:00.
    VehiclePools(8)=(Tag=StuH,VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1) // Respawn 2:30, unlimited spawns.
    VehiclePools(9)=(Tag=stug,VehicleClass=Class'DH_Stug3GDestroyer_Late',RespawnTime=400.0,MaxSpawns=255,MaxActive=1) // Respawn 6:40, unlimited spawns.
    VehiclePools(10)=(Tag=Jagdpanther,VehicleClass=Class'DH_JagdpantherTank',RespawnTime=1200.0,MaxSpawns=255,MaxActive=1) // Respawn 20:00, unlimited spawns.
    VehiclePools(11)=(Tag=pakwagen,VehicleClass=Class'DH_SdKfz2519DTransport',RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(14)=(Tag=priest,VehicleClass=Class'DH_M7Priest',RespawnTime=220.0,MaxSpawns=255,MaxActive=1) // Respawn 3:40, unlimited spawns.
    VehiclePools(15)=(Tag=stuart,VehicleClass=Class'DH_StuartTank',RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(16)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(17)=(Tag=Jeep,VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(18)=(Tag=e8,VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1) // Respawn 1:10, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10:00, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")
    RolePawns(0)=(Role=Class'DH_USAntiTankAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USCorporalAutumn: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RolePawns(10)=(Role=Class'DH_USCorporalAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USEngineerAutumn: Combat Engineer
    RolePawns(20)=(Role=Class'DH_USEngineerAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USMortarmanAutumn: Mortar Operator
    RolePawns(30)=(Role=Class'DH_USMortarmanAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RolePawns(40)=(Role=Class'DH_USPlatoonMGAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USRadioOperatorAutumn: Radio Operator
    RolePawns(50)=(Role=Class'DH_USRadioOperatorAutumn',PawnClass=Class'DH_USRadioWinterPawn',Weight=0.0)

    // DH_USRiflemanAutumn: Rifleman
    RolePawns(60)=(Role=Class'DH_USRiflemanAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSergeantAutumn: Sergeant
    RolePawns(70)=(Role=Class'DH_USSergeantAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSniperAutumn: Sniper
    RolePawns(80)=(Role=Class'DH_USSniperAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RolePawns(90)=(Role=Class'DH_USSquadMGAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(100)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(100)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RolePawns(100)=(Role=Class'DH_WSSAntiTank',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSAssault: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=4)
    RolePawns(110)=(Role=Class'DH_WSSAssault',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSCombatEngineer: Combat Engineer
    RolePawns(120)=(Role=Class'DH_WSSCombatEngineer',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(130)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(131)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(132)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RolePawns(130)=(Role=Class'DH_WSSFireteamLeader',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSGunner: Machine-Gunner
    RolePawns(140)=(Role=Class'DH_WSSGunner',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSMarksman: Marksman
    RoleItems(150)=(Role=Class'DH_WSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSMortarman: Mortar Operator
    RolePawns(160)=(Role=Class'DH_WSSMortarman',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=1.0)

    // DH_WSSRifleman: Rifleman
    RolePawns(170)=(Role=Class'DH_WSSRifleman',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSSniper: Sniper
    RoleItems(180)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RolePawns(180)=(Role=Class'DH_WSSSniper',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSSquadLeader: Sergeant
    RolePawns(190)=(Role=Class'DH_WSSSquadLeader',PawnClass=Class'DH_GermanSpringSmockSSPawn',Weight=2.5)

    // DH_WSSTanker: Tank Crewman
    RoleItems(200)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
