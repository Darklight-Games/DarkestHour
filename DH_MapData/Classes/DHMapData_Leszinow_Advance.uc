//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Leszinow_Advance.
//==============================================================================

class DHMapData_Leszinow_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Confirmed by lead leveler as Poland, 1944; July (Soviet advance into Poland) is assumed.
    Year=1944
    Month=7
    AxisReinforcementInterval=18
    AlliesReinforcementInterval=20
    RoundDuration=0
    bHardTeamRatio=true
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
    SetupPhaseDuration=100
    SpawningEnabledTime=15
    PhaseEndReinforcements=(AxisReinforcements=22,AlliesReinforcements=24)
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=170.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIIINTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreenTelogreikaEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(4)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(5)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
}
