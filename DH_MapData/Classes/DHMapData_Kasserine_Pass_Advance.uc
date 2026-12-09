//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kasserine_Pass_Advance.
//==============================================================================

class DHMapData_Kasserine_Pass_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kasserine Pass (map is set to Summer).
    Year=1943
    Month=2
    AxisUnitName="10. Panzerdivision, 21. Panzerdivision"
    AlliesUnitName="2nd Corps"
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=25
    RoundDuration=0
    BaseMunitionPercentages(0)=120.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=90
    Weather=WEATHER_Rainy
    SetupPhaseDuration=200
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=27)
    MaxTeamVehicles(0)=5
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=5.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_WolverineTank_Early',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(7)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport_DAKOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzTransport_DAKTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=5.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_PanzerIIILTank_Sand',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(13)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Sand',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_Marder3MDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_WillysJeep_DesertRoof',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_PanzerIVF1Tank_Sand',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    RoleSettings(0)=(Role=Class'DH_USAntiTank3rd',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USPlatoonMG3rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_USSquadMG3rd',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleSettings(4)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleSettings(7)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=5)
    RoleItems(0)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTank3rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USCorporal3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USEngineer3rd',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USRadioOperator3rd',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(6)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(7)=(Role=Class'DH_USSergeant3rd',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(8)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(11)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(12)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(13)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
