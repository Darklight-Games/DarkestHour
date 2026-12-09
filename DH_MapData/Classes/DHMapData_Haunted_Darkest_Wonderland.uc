//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Darkest_Wonderland.
//==============================================================================

class DHMapData_Haunted_Darkest_Wonderland extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AxisUnitName="Subterranean spirits"
    AlliesUnitName="Undefined Aliens"
    AxisUnitDescription="Whose eyes are those eyes?"
    AlliesUnitDescription="...In their annoying UFOs!"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=15
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=48
    Season=SEASON_Spring
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=35,AlliesReinforcements=32)
    MaxTeamVehicles(0)=9
    MaxTeamVehicles(1)=9
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=5)
    VehiclePools(1)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=9)
    VehiclePools(2)=(VehicleClass=Class'DH_WillysJeep_AirborneRoof',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=5)
    VehiclePools(3)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=3)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=4)
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USEngineerAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleSettings(7)=(Role=Class'DH_ZAntiTank',Setting=ROLE_Limit,Value=3)
    RoleSettings(8)=(Role=Class'DH_ZBerserker',Setting=ROLE_Limit,Value=3)
    RoleSettings(9)=(Role=Class'DH_ZTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USRiflemanAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Amount=2,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(6)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon',Amount=2)
    RoleItems(7)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(8)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(9)=(Role=Class'DH_ZAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(10)=(Role=Class'DH_ZAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(11)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(12)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Bone')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")
    RoleGivenItems(1)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(2)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_GLWeapon")
}
