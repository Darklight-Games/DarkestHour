//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cambes-En-Plaine_Advance.
//==============================================================================

class DHMapData_Cambes_En_Plaine_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Royal Ulster Rifles at Cambes.
    Year=1944
    Month=6
    AxisUnitName="25th SS-Panzergrenadier Regiment of 12th SS, Panzers of 21st Panzer Division"
    AlliesUnitName="2nd Royal Ulster Rifles, 1st East Riding Yeomanry's 'C' Squadron"
    AxisUnitDescription="This morning, orders arrived from SS Major General Fritz Witt, commander of the 12th SS Panzer Division, to brace for an armored thrust on our positions around Cambes and Galmanche by British Forces as part of a larger drive on Caen."
    AlliesUnitDescription="You have a strong force under your command since losses on the invasion beaches were light and were quickly replaced, consisting of infantry from the 2nd Battalion, Royal Ulster Rifles, supported by a number of Shermans from the 1st East Riding Yeomanry. Our most important task is to withstand and repel the expected enemy armored counterattack by the 12th SS Panzer Division, stationed around Caen, and push on forward as quickly as possible to secure the beachhead."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=75
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=25)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=FireflyReinforcements,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=140.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(Tag=Shermans,VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=300.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(6)=(Tag=PanzerIVReinforcements,VehicleClass=Class'DH_PanzerIVHTank_21stPanzerDiv_Normandy',RespawnTime=140.0,MaxSpawns=4,MaxActive=2,OnActivatedEvent=21st)
    VehiclePools(7)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_12thSSGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_BritishEngineer',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(4)=(Role=Class'DH_BritishEngineer',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(5)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(6)=(Role=Class'DH_BritishLanceCorporal',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(7)=(Role=Class'DH_BritishRadioOperator',Setting=ROLE_Limit,Value=2)
    RoleSettings(8)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(9)=(Role=Class'DH_BritishSergeant',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(10)=(Role=Class'DH_BritishSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(11)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(12)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(13)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(14)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(2)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(4)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(5)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(6)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon',Amount=6)
    RoleItems(7)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon',Amount=6)
    RoleItems(8)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=4)
    RoleItems(9)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(10)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(11)=(Role=Class'DH_12thSSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Amount=6)
    RoleItems(12)=(Role=Class'DH_12thSSGunner',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon',Amount=6)
    RoleItems(13)=(Role=Class'DH_12thSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(14)=(Role=Class'DH_12thSSRifleman',Slot=SLOT_Secondary,Index=0,Item=None,Amount=6)
    RoleItems(15)=(Role=Class'DH_12thSSRifleman',Slot=SLOT_Secondary,Index=1,Item=None,Amount=6)
    RoleItems(16)=(Role=Class'DH_12thSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(17)=(Role=Class'DH_12thSSSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(18)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(19)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Amount=6)
    RoleItems(20)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon',Amount=6)
    RoleItems(21)=(Role=Class'DH_BritishLanceCorporal',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(22)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_30rndWeapon')
    RoleItems(23)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_50rndWeapon')
    RoleItems(24)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(25)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_12thSSSquadLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
