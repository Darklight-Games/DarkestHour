//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Oosterbeek_Advance.
//==============================================================================

class DHMapData_Oosterbeek_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): 1st Airborne at Oosterbeek.
    Year=1944
    Month=9
    AxisUnitName="SS mixed Infantry Battalion (Kampfgruppe Harder & Kampfgruppe Allworden)"
    AlliesUnitName="1st Airborne Divsion"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=14
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    SetupPhaseDuration=90
    SpawningEnabledTime=15
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=25)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(Tag=churchill8,VehicleClass=Class'DH_ChurchillMkVIITank',RespawnTime=240.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Cromwell95mmTank',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank',RespawnTime=210.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=Jagdpanther,VehicleClass=Class'DH_JagdpantherTank_CamoTwo',RespawnTime=240.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_BritishEngineerOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_WSSAssault',Instance=1,Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_WSSCombatEngineer',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=2)
    RoleSettings(8)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_BritishRiflemanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(4)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(5)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(6)=(Role=Class'DH_WSSAssault',Instance=1,Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(7)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(8)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(9)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')
    RoleItems(10)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(11)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')
    RoleItems(12)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_M712Weapon')
    RoleItems(13)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon')
    RoleItems(14)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(15)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(16)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(17)=(Role=Class'DH_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_C96Weapon')
    RoleGivenItems(0)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(2)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(3)=(Role=Class'DH_WSSAntiTank',Item="")
    RoleGivenItems(4)=(Role=Class'DH_WSSSquadLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
