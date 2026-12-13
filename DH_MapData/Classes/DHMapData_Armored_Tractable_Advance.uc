//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Tractable_Advance.
//==============================================================================

class DHMapData_Armored_Tractable_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (high confidence): Operation Tractable.
    Year=1944
    Month=8
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="89. Infanterie-Division and 116. Panzer-Division"
    AlliesUnitName="4th Canadian Armored Division"
    AxisUnitDescription="We must keep the gap open, so our comrades can escape the kessel and keep fighting - hold this area at all costs! Expect lots of opposing armor, but know that our own panzer forces are with you and outclass the enemy. You may fall back when absolutely necessary from outlying areas, trading a little space for precious time. But make the enemy bleed for every metre of ground, and under no circumstance may you give up Saint-Lambert-sur-Dives!"
    AlliesUnitDescription="Take the Saint-Lambert-sur-Dives area - and do it fast! We can't give the enemy time to breathe. Drive on and maintain the momentum at all costs. The longer this takes, the more Germans can escape encirclement in the Falaise pocket. This is a once only opportunity to cut the war short by trapping and destroying most of the enemy forces. We have plenty of armor, as well as good artillery support. The German units are certainly not beaten and we also expect them to have strong armored forces, but you must sweep them aside and seize your objective."

    // --- Round ---
    RoundDuration=75
    NumObjectiveWin=10
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=78

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=4) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=6) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1) // Respawn 2:00.
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_HetzerDestroyer_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,OnActivatedEvent=On,OnDeactivatedEvent=On) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,InitialSpawnTimer=600,MaxSpawns=3,MaxActive=1)

    // Allies vehicles
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=3) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=255) // Respawn 10 seconds, unlimited spawns, unlimited active.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=3) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=2) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_T_5GTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.

    // --- Roles ---
    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=Class'DH_StenMkIIIWeapon')

    // DH_CanadianEngineerRoyalNewBrunswicks: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_CanadianEngineerRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianRadioOperatorRoyalNewBrunswicks: Radio Operator
    RoleSettings(20)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleItems(30)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_50rndWeapon')

    // DH_CanadianSniperRoyalNewBrunswicks: Sniper
    RoleSettings(40)=(Role=Class'DH_CanadianSniperRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianSquadMGRoyalNewBrunswicks: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianTanker1stHussars: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=25)
    RoleItems(60)=(Role=Class'DH_CanadianTanker1stHussars',Slot=SLOT_Secondary,Index=1,Item=Class'DH_BHPWeapon')

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHAntiTank (instance 1): Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTank',Instance=1,Setting=ROLE_Limit,Value=2)
    RoleGivenItems(80)=(Role=Class'DH_WHAntiTank',Instance=1,Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(102)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')

    // DH_WHSniper: Sniper
    RoleItems(110)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleItems(120)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=22)
    RoleItems(130)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
