//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Yaryshivka_Domination.
//==============================================================================

class DHMapData_Armored_Yaryshivka_Domination extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Spring 1943, dying days of the Donets campaign (fictional clash).
    Year=1943
    Month=3
    AxisUnitName="Großdeutschland Panzergrenadier Division"
    AlliesUnitName="69th Soviet Army"
    AxisUnitDescription="Your objective is to continue the offensive in the direction of Belgorod and continue to push the Soviet 40th and 69th armies in front of you. We have been engaged with these armies since the start of March. The offensive will not last much longer as our troops are exhausted and the weather is turning for the worst, so make the best of the time and resources you have."
    AlliesUnitDescription="We have been engaged with the Germans since the the start of March and are falling back on Belgorod. Target their heavy Tiger tanks first, as if we can dent them here and the rains arrive as expected, their offensive will grind to a halt."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=60
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    Season=SEASON_Spring
    MaxTeamVehicles(0)=15
    MaxTeamVehicles(1)=15
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5)
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(8)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(10)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTank',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_RKKA_GreenTelogreikaGunner',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_RKKA_GreenTelogreikaRadioOperatorEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_RKKA_GreenTelogreikaSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=15)
    RoleSettings(7)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(8)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(9)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(10)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(11)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleSettings(12)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(13)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=15)
    RoleItems(0)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreenTelogreikaRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(5)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(6)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(7)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_GLWeapon',Amount=2)
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(11)=(Role=Class'DH_WHMarksman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ViSWeapon')
    RoleItems(12)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank',Item="")
}
