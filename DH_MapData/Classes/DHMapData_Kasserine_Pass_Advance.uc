//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kasserine_Pass_Advance.
//==============================================================================

class DHMapData_Kasserine_Pass_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kasserine Pass (map is set to Summer).
    Year=1943
    Month=2

    // --- Briefing ---
    AxisUnitName="10. Panzerdivision, 21. Panzerdivision"
    AlliesUnitName="2nd Corps"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=5
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=25
    BaseMunitionPercentages(0)=120.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=90
    Weather=WEATHER_Rainy

    // --- Setup phase ---
    SetupPhaseDuration=200
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=5 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_DAKOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzTransport_DAKTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=5.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 5 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIIILTank_Sand',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Sand',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=2) // Respawn 1:40, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Marder3MDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVF1Tank_Sand',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=5.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 5 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WolverineTank_Early',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=4) // Respawn 1:00, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_WillysJeep_DesertRoof',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank3rd: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USCorporal3rd: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporal3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USEngineer3rd: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineer3rd',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USPlatoonMG3rd: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USPlatoonMG3rd',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperator3rd: Radio Operator
    RoleItems(40)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSergeant3rd: Sergeant
    RoleItems(50)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSquadMG3rd: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_USSquadMG3rd',Setting=ROLE_Limit,Value=3)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(70)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(80)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=3)

    // DH_WHFireteamLeader: Corporal
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHRadioman: Radio Operator
    RoleSettings(110)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleItems(110)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHSniper: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=5)
    RoleItems(130)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
