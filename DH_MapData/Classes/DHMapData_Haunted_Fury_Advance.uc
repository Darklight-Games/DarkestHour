//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Fury_Advance.
//==============================================================================

class DHMapData_Haunted_Fury_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Theel consisting of 38th Waffen SS company and remnants of 106th Panzer Brigade"
    AlliesUnitName="Rear guard units of 89th Infantry Division reinforced by TF Patison and 4th Armored Division"
    AxisUnitDescription="We are closing in on a vital crossroads threatening the flank of an American Infantry Division. Strike hard and push deep into the enemy territory. Our tanks are on their way and will be available shortly. The war is not over yet!"
    AlliesUnitDescription="Quickly! Our scouts have spotted rapidly advancing formation of enemy soldiers closing in on our flank! Take defensive positions and push them back to the place they came from."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=11
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    Season=SEASON_Spring
    Weather=WEATHER_Rainy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=31,AlliesReinforcements=30)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(2)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Butcher',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=12,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport_Halloween',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_ZombieSlayer',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1) // Respawn 1:10, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.

    // --- Roles ---
    // DH_SovietMadManHalloween: Mad Man
    RoleSettings(0)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=1)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RolePawns(10)=(Role=Class'DH_USAntiTankAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USCorporalAutumn: Corporal
    RolePawns(20)=(Role=Class'DH_USCorporalAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USEngineerAutumn: Combat Engineer
    RolePawns(30)=(Role=Class'DH_USEngineerAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USMortarmanAutumn: Mortar Operator
    RolePawns(40)=(Role=Class'DH_USMortarmanAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RolePawns(50)=(Role=Class'DH_USPlatoonMGAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USRadioOperatorAutumn: Radio Operator
    RolePawns(60)=(Role=Class'DH_USRadioOperatorAutumn',PawnClass=Class'DH_USRadioWinterPawn',Weight=0.0)

    // DH_USRiflemanAutumn: Rifleman
    RolePawns(70)=(Role=Class'DH_USRiflemanAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSergeantAutumn: Sergeant
    RolePawns(80)=(Role=Class'DH_USSergeantAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSniperAutumn: Sniper
    RolePawns(90)=(Role=Class'DH_USSniperAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RolePawns(100)=(Role=Class'DH_USSquadMGAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_ZAntiTank: Tank Hunter
    RoleSettings(110)=(Role=Class'DH_ZAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_ZAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(110)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(111)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_ZAssault: Assault Trooper
    RoleItems(120)=(Role=Class'DH_ZAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_ZBerserker: Berserker
    RoleSettings(130)=(Role=Class'DH_ZBerserker',Setting=ROLE_Limit,Value=3)
    RoleItems(130)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(131)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Bone')

    // DH_ZTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_ZTanker',Setting=ROLE_Limit,Value=2)
}
