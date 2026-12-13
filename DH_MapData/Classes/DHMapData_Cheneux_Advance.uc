//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cheneux_Advance.
//==============================================================================

class DHMapData_Cheneux_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates December 20.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="SS-Panzergrenadier-Regiment 2, 1. SS-Panzerdivision LSSAH and Luftwaffe leichte Flak-Sturm-Abteilung 84"
    AlliesUnitName="1st Battalion, 504th PIR, 82nd Airborne Division"
    AxisUnitDescription="December 20-21, 1944. While the bulk of KG Peiper is fighting in Stoumont, our regiment has been tasked with holding our only Bridgehead across the Amblève river. Maintaining control of Cheneux and its bridge is vital if we're to resume our advance once supply lines are restored, and no doubt the Americans will attempt to take it from us. We've received a Flak Battalion and some mixed armor as support."
    AlliesUnitDescription="December 20-21, 1944. The Germans currently hold a vital crossing over the Amblève river at the town of Cheneux. Our objective is to seize the town and eliminate this dangerous bridgehead. The bulk of German forces are currently fighting for Stoumont, but reconnaissance shows the town is still heavily defended by SS-Panzergrenadiers and Luftwaffe Flak troops. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=8
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=18
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=40
    TeamAddSpawningEnabledTime(0)=50 // Axis.
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=26)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=Puma,VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(2)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',RespawnTime=600.0,MaxSpawns=255,MaxActive=1) // Respawn 10:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,InitialSpawnTimer=240,RespawnTime=240.0,MaxSpawns=12,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 4:00.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(5)=(Tag=Wirble,VehicleClass=Class'DH_WirbelwindTank_Snow',MaxSpawns=1,MaxActive=1)
    VehiclePools(6)=(Tag=KT,VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(8)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1) // Respawn 4:00, unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USCorporalWinter: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporalWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(30)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(32)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleGivenItems(30)=(Role=Class'DH_USEngineerWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(31)=(Role=Class'DH_USEngineerWinter',Item="DH_Equipment.DHWireCuttersItem")

    // DH_USMortarmanWinter: Mortar Operator
    RoleItems(40)=(Role=Class'DH_USMortarmanWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperatorWinter: Radio Operator
    RoleItems(60)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSergeantWinter: Sergeant
    RoleSettings(70)=(Role=Class'DH_USSergeantWinter',Setting=ROLE_Limit,Value=3)

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(81)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=1)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleItems(100)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleSettings(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(112)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGreatcoatMarksman: Marksman
    RoleSettings(120)=(Role=Class'DH_WSSGreatcoatMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_WSSGreatcoatMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleItems(130)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(140)=(Role=Class'DH_WSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleSettings(150)=(Role=Class'DH_WSSSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(150)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(152)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
}
