//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Reichswald_Advance.
//==============================================================================

class DHMapData_Reichswald_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 53rd Welsh Division: Operation Veritable.
    Year=1945
    Month=2
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="84th Division (1062nd Grenadier Regiment)"
    AlliesUnitName="53rd (Welsh) Infantry Division Supported by Armor of the 9th Royal Tank Regiment"
    AxisUnitDescription="84th Division are tasked with holding key junctions in the Reichswald forest to stall the Allied advance to the Rhein River. Strong defensive positions have been prepared with excellent fields of fire, and some limited armor support has been allocated in the form of theSchwere Panzerjager Abteilung 655. Make use of the terrain advantage and delay the British advance as long as possible."
    AlliesUnitDescription="Infantry and armor of the 53rd (Welsh) Infantry Division are tasked with clearing German hardpoints and artillery positions in the Reichswald forest as part of Operation Veritable. The terrain is a mix of deforested defensive positions and dense woods. The Commonwealth forces must utilize their superior armor and artillery support, or flank through the dense forest cover to overwhelm the prepared German positions."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=11
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=18
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=32
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(3)=(Tag=FirstLineTaken,VehicleClass=Class'DH_JagdpantherTank',RespawnTime=180.0,MaxSpawns=4,MaxActive=1) // Respawn 3:00.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=8,MaxActive=1) // Respawn 1:30.
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(7)=(Tag=secondline_tank,VehicleClass=Class'DH_Cromwell95mmTank',RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(8)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=8,MaxActive=2) // Respawn 3:00.
    VehiclePools(9)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(10)=(Tag=FirstLineTaken,VehicleClass=Class'DH_AchillesTank',RespawnTime=90.0,MaxSpawns=4,MaxActive=1) // Respawn 1:30.

    // --- Roles ---
    // DH_BritishAntiTank: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(2)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')
    RoleItems(0)=(Role=Class'DH_BritishAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_BritishEngineer: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_BritishEngineer',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(11)=(Role=Class'DH_BritishEngineer',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')

    // DH_BritishLanceCorporal: Lance Corporal
    RoleSettings(20)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(21)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')

    // DH_BritishMortarman: Mortar Operator
    RoleSettings(30)=(Role=Class'DH_BritishMortarman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(31)=(Role=Class'DH_BritishMortarman',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')
    RoleGivenItems(30)=(Role=Class'DH_BritishMortarman',Item="DH_Weapons.DH_M2MortarWeapon")

    // DH_BritishRadioOperator: Radio Operator
    RoleSettings(40)=(Role=Class'DH_BritishRadioOperator',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(41)=(Role=Class'DH_BritishRadioOperator',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')
    RoleItems(40)=(Role=Class'DH_BritishRadioOperator',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_BritishRifleman: Rifleman
    RoleSettings(50)=(Role=Class'DH_BritishRifleman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(51)=(Role=Class'DH_BritishRifleman',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')

    // DH_BritishSergeant: Corporal
    RoleSettings(60)=(Role=Class'DH_BritishSergeant',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(61)=(Role=Class'DH_BritishSergeant',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')
    RoleSettings(62)=(Role=Class'DH_BritishSergeant',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(60)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon')
    RoleItems(61)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=1,Item=Class'DH_EnfieldNo4Weapon')
    RoleItems(62)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_BritishSniper: Sniper
    RoleSettings(70)=(Role=Class'DH_BritishSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(71)=(Role=Class'DH_BritishSniper',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(72)=(Role=Class'DH_BritishSniper',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')
    RoleItems(70)=(Role=Class'DH_BritishSniper',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_BritishSquadMG: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(81)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(82)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=2)
    RoleSettings(91)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(92)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_CustomHandTexture,Texture=Texture'DHBritishCharactersTex.Winter.hands_BRITgloves')

    // DH_WHAntiTank_Greatcoat_Winter: Tank Hunter
    RoleItems(100)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleGivenItems(100)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHAntiTank_Greatcoat_Winter (instance 1): Tank Hunter
    RoleItems(110)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Instance=1,Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(120)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=4)
    RoleItems(120)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon')

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon')

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleSettings(141)=(Role=Class'DH_WHTanker',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RolePawns(140)=(Role=Class'DH_WHTanker',PawnClass=Class'DH_GermanSPGunCrewPawn',Weight=1.0)
}
