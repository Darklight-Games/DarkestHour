//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cambes-En-Plaine_Advance.
//==============================================================================

class DHMapData_Cambes_En_Plaine_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Royal Ulster Rifles at Cambes.
    Year=1944
    Month=6
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="25th SS-Panzergrenadier Regiment of 12th SS, Panzers of 21st Panzer Division"
    AlliesUnitName="2nd Royal Ulster Rifles, 1st East Riding Yeomanry's 'C' Squadron"
    AxisUnitDescription="This morning, orders arrived from SS Major General Fritz Witt, commander of the 12th SS Panzer Division, to brace for an armored thrust on our positions around Cambes and Galmanche by British Forces as part of a larger drive on Caen."
    AlliesUnitDescription="You have a strong force under your command since losses on the invasion beaches were light and were quickly replaced, consisting of infantry from the 2nd Battalion, Royal Ulster Rifles, supported by a number of Shermans from the 1st East Riding Yeomanry. Our most important task is to withstand and repel the expected enemy armored counterattack by the 12th SS Panzer Division, stationed around Caen, and push on forward as quickly as possible to secure the beachhead."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=16
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=75

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=300.0,MaxSpawns=1,MaxActive=1) // Respawn 5:00.
    VehiclePools(3)=(Tag=PanzerIVReinforcements,VehicleClass=Class'DH_PanzerIVHTank_21stPanzerDiv_Normandy',RespawnTime=140.0,MaxSpawns=4,MaxActive=2,OnActivatedEvent=21st) // Respawn 2:20.
    VehiclePools(4)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=3,MaxActive=1) // Respawn 3:20.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(7)=(Tag=FireflyReinforcements,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=140.0,MaxSpawns=3,MaxActive=1) // Respawn 2:20.
    VehiclePools(8)=(Tag=Shermans,VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_12thSSAntiTank: Tank Hunter
    RoleItems(0)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(2)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=None)

    // DH_12thSSAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(12)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(13)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')

    // DH_12thSSFireteamLeader: Corporal
    RoleItems(20)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(21)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_12thSSGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_12thSSGunner',Setting=ROLE_Limit,Value=3)

    // DH_12thSSMarksman: Marksman
    RoleItems(40)=(Role=Class'DH_12thSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_12thSSSniper: Sniper
    RoleItems(50)=(Role=Class'DH_12thSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(51)=(Role=Class'DH_12thSSSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_12thSSSquadLeader: Sergeant
    RoleItems(60)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(61)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(60)=(Role=Class'DH_12thSSSquadLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_BritishAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_BritishEngineer: Combat Engineer
    RoleSettings(80)=(Role=Class'DH_BritishEngineer',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(81)=(Role=Class'DH_BritishEngineer',Setting=ROLE_LimitOver44,Value=2)

    // DH_BritishLanceCorporal: Lance Corporal
    RoleSettings(90)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(91)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(90)=(Role=Class'DH_BritishLanceCorporal',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_BritishRadioOperator: Radio Operator
    RoleSettings(100)=(Role=Class'DH_BritishRadioOperator',Setting=ROLE_Limit,Value=2)

    // DH_BritishSergeant: Corporal
    RoleSettings(110)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(111)=(Role=Class'DH_BritishSergeant',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(110)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_30rndWeapon')
    RoleItems(111)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_50rndWeapon')

    // DH_BritishSniper: Sniper
    RoleSettings(120)=(Role=Class'DH_BritishSniper',Setting=ROLE_Limit,Value=2)

    // DH_BritishSquadMG: Light Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(131)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(132)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_LimitOver44,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=4)

    // DH_WHTanker: Tank Crewman
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
