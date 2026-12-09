//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_La_Champagne_Advance.
//==============================================================================

class DHMapData_Armored_La_Champagne_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Level description: Operation Spring.
    Year=1944
    Month=7
    AxisUnitName="1. SS Leibstandarte AH"
    AlliesUnitName="North Nova Scotia Highlanders, 2nd Canadian Armoured Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription="Orders:          Primary Objective:        The Primary objective is to attack and secure the village Tilly-La-Campagne.     The village has been bombarded by numerous Strategic bombers and a 4h Artillery barrage by tree AGRA (Army Groups Royal Artillery).       It is not likely that the enemy has survived the heavy Artillery Barrage. We suspect no or little opposition at Tilly-La-Campangne.         Secondary Objective:    After securing Tilly-La-Campagne move quickly SE to cut off the Highway N158 Cean-Falaise.                                                                   Commander North Nova Scotia Highlanders            Lieutenant-Colonel C. Petch                                                Scenario designers note: If you manage to take and hold all of Tilly at the end this historical scenario...you could consider it a partial success for the Allied side."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.58
    bHardTeamRatio=true
    TempFahrenheit=50
    SetupPhaseDuration=240
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=32,AlliesReinforcements=40)
    VehiclePools(0)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(3)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(7)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12)
    VehiclePools(11)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(17)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_JagdpantherTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(19)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(20)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(21)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(22)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(23)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(24)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)

    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleSettings(10)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianRadioOperatorRoyalNewBrunswicks: Radio Operator
    RoleSettings(20)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleSettings(30)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianTankerRoyalCanadianHussars: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_CanadianTankerRoyalCanadianHussars',Setting=ROLE_Limit,Value=25)
    RoleItems(40)=(Role=Class'DH_CanadianTankerRoyalCanadianHussars',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(41)=(Role=Class'DH_CanadianTankerRoyalCanadianHussars',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(42)=(Role=Class'DH_CanadianTankerRoyalCanadianHussars',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSFireteamLeader: Corporal
    RoleSettings(60)=(Role=Class'DH_WSSFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(62)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_WSSMortarman: Mortar Operator
    RoleItems(70)=(Role=Class'DH_WSSMortarman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSRadioman: Radio Operator
    RoleSettings(80)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WSSSniper: Sniper
    RoleItems(90)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSSquadLeader: Sergeant
    RoleSettings(100)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(110)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(111)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(112)=(Role=Class'DH_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
}
