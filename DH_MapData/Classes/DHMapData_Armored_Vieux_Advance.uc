//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Vieux_Advance.
//==============================================================================

class DHMapData_Armored_Vieux_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: 43rd Wessex holds Maltot against 10th SS (Operation Jupiter).
    Year=1944
    Month=7
    AxisUnitName="10 SS Panzer Division “Frundsberg”"
    AlliesUnitName="43rd Wessex Division"
    AxisUnitDescription="Hostilities on Hill 112 have ceased. It seems the British have changed position and are moving through Maltot and Vieux  en route to St Andre to meet up with other British forces.||Most of our division has been sent to meet up with the other Panzer division to stop British at St Andre, so we have to destroy the British forces we find here with what we have left.||Your oders are to secure the river crossings, then move in the direction of Caen to clear the British from this area.||We have limited heavy tank support so use them wisely."
    AlliesUnitDescription="After we failed to secure Hill 112, HQ has orded us to move east and meet up with the Canadian Black Watch divisions.||Most of the 10 SS Panzer Division have already left to intercept them, so resistance will not be at full force, but with our losses, they will still be formidable.||They have heavier equipment than we do, so use what firepower you have available to hold the line"
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.45
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=73
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=50,AlliesReinforcements=45)
    VehiclePools(0)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=15)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=15)
    VehiclePools(4)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(9)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(10)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=20)
    VehiclePools(13)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(14)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(16)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(17)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(18)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    RoleSettings(0)=(Role=Class'DH_BritishAntiTank',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_BritishLanceCorporalHampshires',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_BritishRadioOperator',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_BritishSergeant',Setting=ROLE_Limit,Value=3)
    RoleSettings(4)=(Role=Class'DH_BritishSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=22)
    RoleSettings(7)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(8)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)
    RoleSettings(9)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(10)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=22)
    RoleItems(0)=(Role=Class'DH_BritishAntiTank',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(1)=(Role=Class'DH_BritishAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon',Amount=6)
    RoleItems(2)=(Role=Class'DH_BritishAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_MillsBombWeapon',Amount=1)
    RoleItems(3)=(Role=Class'DH_BritishAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon',Amount=1)
    RoleItems(4)=(Role=Class'DH_BritishEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_EnfieldNo4Weapon',Amount=1)
    RoleItems(5)=(Role=Class'DH_BritishEngineer',Slot=SLOT_Grenade,Index=0,Item=Class'DH_MillsBombWeapon',Amount=1)
    RoleItems(6)=(Role=Class'DH_BritishEngineer',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon',Amount=1)
    RoleItems(7)=(Role=Class'DH_BritishEngineer',Slot=SLOT_Grenade,Index=2,Item=Class'DH_SatchelCharge10lb10sWeapon',Amount=1)
    RoleItems(8)=(Role=Class'DH_BritishRadioOperator',Slot=SLOT_Primary,Index=0,Item=Class'DH_EnfieldNo4Ammo')
    RoleItems(9)=(Role=Class'DH_BritishRadioOperator',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon',Amount=6)
    RoleItems(10)=(Role=Class'DH_BritishRadioOperator',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(11)=(Role=Class'DH_BritishRifleman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon',Amount=6)
    RoleItems(12)=(Role=Class'DH_BritishRifleman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_MillsBombWeapon',Amount=1)
    RoleItems(13)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_20rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(14)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(15)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon',Amount=6)
    RoleItems(16)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Grenade,Index=0,Item=Class'DH_MillsBombWeapon',Amount=1)
    RoleItems(17)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon',Amount=1)
    RoleItems(18)=(Role=Class'DH_BritishSergeant',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RedSmokeWeapon',Amount=1)
    RoleItems(19)=(Role=Class'DH_BritishSniper',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon',Amount=6)
    RoleItems(20)=(Role=Class'DH_BritishSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(21)=(Role=Class'DH_BritishSniper',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(22)=(Role=Class'DH_BritishSquadMG',Slot=SLOT_Primary,Index=0,Item=Class'DH_BrenWeapon',Amount=1)
    RoleItems(23)=(Role=Class'DH_BritishSquadMG',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon',Amount=1)
    RoleItems(24)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon',Amount=8)
    RoleItems(25)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(26)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(27)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(28)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(29)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(30)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(31)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(32)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_BritishAntiTank',Item="DH_Weapons.DH_PIATWeapon")
    RoleGivenItems(1)=(Role=Class'DH_BritishAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(2)=(Role=Class'DH_BritishLanceCorporalHampshires',Item="DH_Equipment.DHBinocularsItemAllied")
    RoleGivenItems(3)=(Role=Class'DH_BritishSergeant',Item="DH_Equipment.DHBinocularsItemAllied")
}
