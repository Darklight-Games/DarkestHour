//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pegasus_Bridge_Advance.
//==============================================================================

class DHMapData_Pegasus_Bridge_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Pegasus Bridge: D-Day.
    Year=1944
    Month=6
    AxisUnitName="736. Grenadierregiment, 716. Infanterie-Division"
    AlliesUnitName=" 'D' Company, 2nd (Airborne) Battalion, Oxfordshire and Buckinghamshire Light Infantry, 6th Airlanding Brigade, 6th Airborne Division"
    AxisUnitDescription="Our objective is to hold the Caen canal bridge at all costs. The invasion is imminenent and this bridge is one of the most critical points in Normandy! If the Allies are allowed to capture it, then they will have a clear path to breakout from the beaches. Furthermore, our forces being held in reserve inland will have no route for a counter attack."
    AlliesUnitDescription="Our objective is to capture the vital road bridge over the Caen canal intact. Taking the bridge will be  crucial to ensuring the breakout of our landing forces at Sword beach and preventing the Germans from sending any reinforcements. Once secured, do everything you can to stop any German counter attacks. Hold until relieved!"
    AxisReinforcementInterval=40
    AlliesReinforcementInterval=5
    RoundDuration=0
    AlliesToAxisRatio=0.53
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    DangerZoneNeutral=255
    DangerZoneBalance=55
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(5)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_SupplyCache'
    RestrictedConstructions(7)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(8)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=90
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=23)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=UnlockLogi,VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=UnlockHalftrack,VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_BritishMortarmanOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_BritishSergeantOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleSettings(4)=(Role=Class'DH_BritishSniperOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_BritishSquadMGOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(7)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(8)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(1)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(3)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(4)=(Role=Class'DH_BritishMortarmanOx_Bucks',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(5)=(Role=Class'DH_BritishMortarmanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(6)=(Role=Class'DH_BritishRiflemanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(7)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkVWeapon')
    RoleItems(8)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(11)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(12)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(13)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(14)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(15)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
    RoleGivenItems(0)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
