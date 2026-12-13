//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Watrange_Advance.
//==============================================================================

class DHMapData_Watrange_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): Level description: 3rd Army racing to relieve the 101st at Bastogne.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1. SS-PzDiv LSSAH"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="The 1st SS Panzer Divsion approaches the area from the Northeast. Blitz the Northeast Village and setup a small defense. Utilize the additional armor you are granted for controlling objectives. Make use of the heavier armor and mortars. The deployment area can be serviced to quickly get to areas you control. The enemy will be constantly moving so ambushing and counter-attacking tactics should prevail."
    AlliesUnitDescription="The 4th Armored and 35th Infantry Divisions approach the area from the South. Quickly take and keep control of the Southwest Village. Defense of the areas you control are just as important as taking the areas. Additional armor is obtained for controlling objectives. Take advantage of the deployment area to quickly get to areas you control. You have an abundance of artillery so make use of it."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=70.0 // Allies.

    // --- Environment ---
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=36,AlliesReinforcements=34)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,InitialSpawnTimer=100,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_SnowOne',RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.
    VehiclePools(2)=(Tag=Stug,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1) // Respawn 3:00.
    VehiclePools(3)=(Tag=Stug,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1) // Respawn 3:00.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(6)=(Tag=AlliesTank75,VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(7)=(Tag=AlliesTankJumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1) // Respawn 3:00.
    VehiclePools(8)=(Tag=AlliesTank76,VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=5,MaxActive=1) // Respawn 1:30.
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USCorporalWinter: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(12)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleItems(50)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleSettings(70)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=1)

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleItems(80)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(80)=(Role=Class'DH_WSSFireteamLeader_Winter',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(91)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WSSMarksman_Snow: Marksman
    RoleGivenItems(100)=(Role=Class'DH_WSSMarksman_Snow',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WSSRadioman: Radio Operator
    RoleSettings(110)=(Role=Class'DH_WSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(110)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
}
