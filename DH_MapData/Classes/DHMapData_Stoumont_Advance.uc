//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stoumont_Advance.
//==============================================================================

class DHMapData_Stoumont_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kampfgruppe Peiper at Stoumont.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1.SS, Leibstandarte, KG Peiper, assisted by 1 company from FJR 6"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1st SS Panzer Divison Liebstandarte||“We have succeeded in taking La Gleize and Cheneux and now must take Stoumont. There are indications the Americans defending Stoumont are not well prepared.||We will use all possible speed and aggression to overwhelm their defense. Nothing will slow us down.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“Fleeing soldiers report that a large German unit spent the night in the forest between Stoumont and La Gleize.||It is only a matter of time before they launch an attack. We are not prepared for such and attack but must do our best until our armored reinforcements arrive”||Maj. McCowen"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=20
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=30
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.

    // Allies constructions
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=29)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1) // Respawn 3:20, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=1000.0,MaxSpawns=255,MaxActive=1) // Respawn 16:40, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Stug3GDestroyer_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_WirbelwindTank_Snow',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20.
    VehiclePools(8)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(9)=(Tag=tank2,VehicleClass=Class'DH_JacksonTank_Snow',RespawnTime=500.0,MaxSpawns=255,MaxActive=1) // Respawn 8:20, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WillysJeep_Snow',bIsInitiallyActive=true,RespawnTime=480.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 8:00, unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon')

    // DH_FJ45AntiTank: Tank Hunter
    RoleSettings(10)=(Role=Class'DH_FJ45AntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_FJ45AntiTank',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_FJ45Assault: Assault Trooper
    RoleItems(20)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(21)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIWeapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(22)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJ45Rifleman: Rifleman
    RoleSettings(30)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(31)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_FG42Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(32)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1914Weapon')

    // DH_FJ45Sniper: Sniper
    RoleItems(40)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(41)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_FG42ScopedWeapon')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(50)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)

    // DH_USCorporalWinter: Corporal
    RoleItems(60)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleItems(90)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(91)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)
    RolePawns(100)=(Role=Class'DH_WSSGunner_Snow',PawnClass=Class'DH_GermanParkaSnowSSPawnB',Weight=2.0)
    RolePawns(101)=(Role=Class'DH_WSSGunner_Snow',PawnClass=Class'DH_GermanSmockToqueSSPawn',Weight=1.0)
    RolePawns(102)=(Role=Class'DH_WSSGunner_Snow',PawnClass=Class'DH_GermanArdennesFJPawn',Weight=1.0)

    // DH_WSSMarksman_Snow: Marksman
    RoleSettings(110)=(Role=Class'DH_WSSMarksman_Snow',Setting=ROLE_Limit,Value=1)
    RoleItems(110)=(Role=Class'DH_WSSMarksman_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSRifleman_Snow: Rifleman
    RolePawns(120)=(Role=Class'DH_WSSRifleman_Snow',PawnClass=Class'DH_GermanParkaSnowSSPawn',Weight=2.0)
    RolePawns(121)=(Role=Class'DH_WSSRifleman_Snow',PawnClass=Class'DH_GermanArdennesFJPawn',Weight=1.0)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(130)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(130)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
