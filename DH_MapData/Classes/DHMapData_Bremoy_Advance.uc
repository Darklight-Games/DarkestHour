//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bremoy_Advance.
//==============================================================================

class DHMapData_Bremoy_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: August 1st 1944, Operation Bluecoat.
    Year=1944
    Month=8
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="21. Panzer-Division, Panzergrenadier-Regiment 192 supported by schwere Panzer-Abteilung 503"
    AlliesUnitName="Guards Armoured Division & 44th Infantry Brigade,15th (Scottish) Infantry Division"
    AxisUnitDescription="You are point of a retreat column of mobile units attached to Gen. Heinrich Eberbach's Panzergruppe 'West'. Major Rausch, CO of Panzergrenadier-Regiment 192 has ordered you to secure the important road junction of Bremoy, and adjacent Hill 309, from which our retreating columns could be observed and, if possible to deny further enemy's advance.||You have entered Bremoy unopposed. No air attacks on the way, they must be taking a rest after the previous battle. The local population is sullen now that they see you how you are digging in. You have ordered them to evacuate towards your main column. No need for them going on to alert the enemies scouts. So far no sight of any allied troops, but that can change any second."
    AlliesUnitDescription="You have been ordered by the Guards Armoured Division and 15th Scottish Infantry Division to secure the village of Bremoy. Bremoy is an important cross-roads and neighbouring Hill 309 commands a view over wide stretch of the countryside. Capturing Bremoy will cut off the retreat path for mobile German units streaming towards Saint-Pierre Tarentaine and Vire.||Aerial reconnaissance indicates motorised and light German armour passing east on various roads. Nobody knows how far and where they went during the night. It is most likely that you will find Bremoy unoccupied. If that is the case, dig in and hold the cross-roads and Hill 309 at all cost. If the enemy should have entered the village, you must establish a cork there by throwing him out and deny possession of the cross-roads and the hill to him."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.51

    // --- Environment ---
    TempFahrenheit=77

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=0,MaxActive=0)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=2)

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=2,MaxActive=1)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=3,MaxActive=2)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=1,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=90
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds.
    VehiclePools(4)=(Tag=pzivspawn,VehicleClass=Class'DH_PanzerIVHTank_21stPanzerDiv_Normandy',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,OnDepleteActivatePool=tigrspawn) // Respawn 2:00, unlimited spawns.
    VehiclePools(5)=(Tag=stummel,VehicleClass=Class'DH_SdKfz2519DTransport',RespawnTime=90.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true,OnDepleteActivatePool=Pakwagen) // Respawn 1:30.
    VehiclePools(6)=(Tag=Tiger1,VehicleClass=Class'DH_TigerTank_CamoOne',RespawnTime=122.0,MaxSpawns=3,MaxActive=1) // Respawn 2:02.
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:40.
    VehiclePools(8)=(Tag=Pakwagen,VehicleClass=Class'DH_SdKfz251_22Transport',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(10)=(Tag=trkkgmc,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=220.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:40, unlimited spawns.
    VehiclePools(11)=(Tag=M3A1Halftrack,VehicleClass=Class'DH_BrenCarrierTransport',RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_Cromwell95mmTank',bIsInitiallyActive=true,RespawnTime=330.0,MaxSpawns=1,MaxActive=1) // Respawn 5:30.
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(14)=(Tag=Tiger1,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=180.0,MaxSpawns=4,MaxActive=1,OnDepleteActivatePool=Wolverine) // Respawn 3:00.
    VehiclePools(15)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1) // Respawn 3:00.
    VehiclePools(16)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1) // Respawn 1:00.
    VehiclePools(17)=(Tag=Wolverine,VehicleClass=Class'DH_WolverineTank_British',InitialSpawnTimer=180,RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_BritishAntiTank: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_BritishEngineer: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_BritishEngineer',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(11)=(Role=Class'DH_BritishEngineer',Setting=ROLE_LimitOver44,Value=2)

    // DH_BritishLanceCorporal: Lance Corporal
    RoleSettings(20)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(22)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(20)=(Role=Class'DH_BritishLanceCorporal',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_BritishSergeant: Corporal
    RoleSettings(30)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit,Value=3)
    RoleSettings(31)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(32)=(Role=Class'DH_BritishSergeant',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(30)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(32)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=2,Item=Class'DH_StenMkIIWeapon')

    // DH_BritishSquadMG: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(41)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(42)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_LimitOver44,Value=3)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=4)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WHAntiTank',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(60)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(61)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_LimitOver44,Value=1)

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_LimitOver44,Value=2)

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=4)

    // DH_WHRifleman: Rifleman
    RoleItems(120)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_G98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSniperC: Sniper
    RoleItems(130)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(130)=(Role=Class'DH_WHSniperC',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(140)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(140)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')

    // DH_WHTanker: Tank Crewman
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
