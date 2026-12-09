//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Fury_Clash.
//==============================================================================

class DHMapData_Fury_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: April 1945.
    Year=1945
    Month=4
    AxisUnitName="Kampfgruppe Theel consisting of 38th Waffen SS company and remnants of 106th Panzer Brigade"
    AlliesUnitName="Rear guard units of 89th Infantry Division reinforced by TF Patison and 4th Armored Division"
    AxisUnitDescription="We are closing in on a vital crossroads threatening the flank of an American Infantry Division. Strike hard and push deep into the enemy territory. Our tanks are on their way and will be available shortly. The war is not over yet!"
    AlliesUnitDescription="Quickly! Our scouts have spotted rapidly advancing formation of enemy soldiers closing in on our flank! Take defensive positions and push them back to the place they came from."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=65.0
    BaseMunitionPercentages(1)=65.0
    TempFahrenheit=60
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=26)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_CamoTwo_Bushes',RespawnTime=600.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(Tag=pziv,VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(Tag=pakwagen,VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=priest,VehicleClass=Class'DH_M7Priest',RespawnTime=220.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(9)=(Tag=stuart,VehicleClass=Class'DH_StuartTank',RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(Tag=Jeep,VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(Tag=Kubelwagen,VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(Tag=Jumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',RespawnTime=360.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(14)=(Tag=e8,VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(Tag=StuH,VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(16)=(Tag=stug,VehicleClass=Class'DH_Stug3GDestroyer_Late',RespawnTime=400.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(17)=(Tag=Jagdpanther,VehicleClass=Class'DH_JagdpantherTank',RespawnTime=1200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_Fury',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(19)=(Tag=Jeep,VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(20)=(Tag=pakwagen,VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(21)=(Tag=Kubelwagen,VehicleClass=Class'DH_KubelwagenCarTwo_SS',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(22)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_Weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon')

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(30)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)

    // DH_USSniperAutumn: Sniper
    RoleItems(40)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldScopedWeapon')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSFireteamLeader: Corporal
    RoleSettings(70)=(Role=Class'DH_WSSFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(72)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSSniper: Sniper
    RoleItems(80)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSSquadLeader: Sergeant
    RoleSettings(90)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_WSSTanker: Tank Crewman
    RoleItems(100)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(101)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(102)=(Role=Class'DH_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
}
