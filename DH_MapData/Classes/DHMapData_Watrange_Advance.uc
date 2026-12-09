//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Watrange_Advance.
//==============================================================================

class DHMapData_Watrange_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): Level description: 3rd Army racing to relieve the 101st at Bastogne.
    Year=1944
    Month=12
    AxisUnitName="1. SS-PzDiv LSSAH"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="The 1st SS Panzer Divsion approaches the area from the Northeast. Blitz the Northeast Village and setup a small defense. Utilize the additional armor you are granted for controlling objectives. Make use of the heavier armor and mortars. The deployment area can be serviced to quickly get to areas you control. The enemy will be constantly moving so ambushing and counter-attacking tactics should prevail."
    AlliesUnitDescription="The 4th Armored and 35th Infantry Divisions approach the area from the South. Quickly take and keep control of the Southwest Village. Defense of the areas you control are just as important as taking the areas. Additional armor is obtained for controlling objectives. Take advantage of the deployment area to quickly get to areas you control. You have an abundance of artillery so make use of it."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=36,AlliesReinforcements=34)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=AlliesTank75,VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(Tag=AlliesTankJumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(2)=(Tag=AlliesTank76,VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(4)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,InitialSpawnTimer=100,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_SnowOne',RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(Tag=Stug,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(7)=(Tag=Stug,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=1)
    RoleSettings(5)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(5)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(6)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(7)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(10)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleItems(11)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WSSFireteamLeader_Winter',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WSSMarksman_Snow',Item="DH_Equipment.DHBinocularsItemGerman")
}
