//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Road_To_Isigny_Advance.
//==============================================================================

class DHMapData_Road_To_Isigny_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 175th Infantry towards Isigny.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Ost-Bataillon 439, 352. Infanterie-Division supported by various Luftwaffe Flaktruppen"
    AlliesUnitName="175th Regiment, 29th Infantry Division supported by the 747th Tank Battalion"
    AxisUnitDescription="If we can block the RN 13 highway we deny the enemy the best lateral communications route north of the Aure river valley.  If you can defeat the enemy forces here then a counter-attack towards Isigny could cut the link between the two American landings."
    AlliesUnitDescription="Grab the Route National 13 and we'll have done our part to form the line of communications from the Utah beachhead through Isigny and east all the way to the British sector."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=76

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=1)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=26)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=pziv,VehicleClass=Class'DH_Stug3GDestroyer',RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(6)=(Tag=Jeep,VehicleClass=Class'DH_WillysJeep',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(7)=(Tag=transport,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds.
    VehiclePools(9)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20.

    // --- Roles ---
    // DH_OstTruppenRifleman: Osttruppe Rifleman
    RoleSettings(0)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USCorporal29th: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal29th',Setting=ROLE_Limit,Value=3)

    // DH_USEngineer29th: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineer29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon')

    // DH_USSergeant29th: Sergeant
    RoleSettings(30)=(Role=Class'DH_USSergeant29th',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_USSergeant29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')

    // DH_USSquadMG29th: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USSquadMG29th',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSquadMG29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleSettings(80)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27Weapon')
    RoleItems(91)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHRifleman: Rifleman
    RoleItems(100)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(121)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
