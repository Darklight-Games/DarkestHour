//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Fury_Advance.
//==============================================================================

class DHMapData_Fury_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: April 1945.
    Year=1945
    Month=4
    AxisUnitName="Kampfgruppe Theel consisting of 38th Waffen SS company and remnants of 106th Panzer Brigade"
    AlliesUnitName="Rear guard units of 89th Infantry Division reinforced by TF Patison and 4th Armored Division"
    AxisUnitDescription="We are closing in on a vital crossroads threatening the flank of an American Infantry Division. Strike hard and push deep into the enemy territory. Our tanks are on their way and will be available shortly. The war is not over yet!"
    AlliesUnitDescription="Quickly! Our scouts have spotted rapidly advancing formation of enemy soldiers closing in on our flank! Take defensive positions and push them back to the place they came from."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=70.0
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=33,AlliesReinforcements=30)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',RespawnTime=600.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(Tag=pziv,VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(Tag=pakwagen,VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=priest,VehicleClass=Class'DH_M7Priest',RespawnTime=220.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(Tag=stuart,VehicleClass=Class'DH_StuartTank',RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(Tag=Jeep,VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(Tag=Kubelwagen,VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1,OnVehicleDestroyedEvent=Fury)
    VehiclePools(14)=(Tag=e8,VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(Tag=StuH,VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(16)=(Tag=stug,VehicleClass=Class'DH_Stug3GDestroyer_Late',RespawnTime=400.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(17)=(Tag=Jagdpanther,VehicleClass=Class'DH_JagdpantherTank',RespawnTime=1200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(18)=(VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(19)=(Tag=pakwagen,VehicleClass=Class'DH_SdKfz2519DTransport',RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(30)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(30)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSAssault: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=4)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(50)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(51)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(52)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSMarksman: Marksman
    RoleItems(60)=(Role=Class'DH_WSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSSniper: Sniper
    RoleItems(70)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSTanker: Tank Crewman
    RoleItems(80)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
