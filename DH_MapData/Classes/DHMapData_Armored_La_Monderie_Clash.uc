//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_La_Monderie_Clash.
//==============================================================================

class DHMapData_Armored_La_Monderie_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: September 1944, Patton's Third Army in Lorraine.
    Year=1944
    Month=9
    AxisUnitDescription="Elements of the newly formed Panzer Brigade 113 "
    AlliesUnitDescription="Elements of Combat Command A (CCA) of the 4th Armored Division"
    AlliesReinforcementInterval=20
    RoundDuration=55
    bHardTeamRatio=true
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0),(InVal=0.33,OutVal=40.0),(InVal=0.66,OutVal=80.0),(InVal=1.0,OutVal=200.0)))
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=70
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(3)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(18)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(19)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(21)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(22)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(23)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(24)=(VehicleClass=Class'DH_PanzerIIILTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(25)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(26)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(27)=(VehicleClass=Class'DH_JacksonTank_Early',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(28)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)

    // DH_USAntiTank1st: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank1st',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=10)

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(20)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit,Value=2)

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=6)
    RoleItems(30)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(40)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSPCrew: Assault Gun Crewman
    RoleSettings(50)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=10)
}
