//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ramelle_Push.
//==============================================================================

class DHMapData_Ramelle_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=6
    AxisUnitName="2nd SS Panzer Division"
    AlliesUnitName="2nd Ranger Battalion, 101st Airborne Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=15
    RoundDuration=17
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,RespawnTime=14.0,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USPlatoonMG502101st',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(1)=(Role=Class'DH_USPlatoonMG502101st',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(2)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(4)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(5)=(Role=Class'DH_USRifleman502101st',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_USRifleman502101st',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(7)=(Role=Class'DH_USRifleman502101st',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(8)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit,Value=1)
    RoleSettings(9)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(10)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(11)=(Role=Class'DH_USSniper2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(12)=(Role=Class'DH_USSniper2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(13)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit,Value=1)
    RoleSettings(14)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(15)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(16)=(Role=Class'DH_USSquadMG502101st',Setting=ROLE_Limit,Value=1)
    RoleSettings(17)=(Role=Class'DH_USSquadMG502101st',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(18)=(Role=Class'DH_USSquadMG502101st',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(19)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(20)=(Role=Class'DH_WSSAssault',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(21)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(22)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(23)=(Role=Class'DH_WSSGunner',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(24)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=6)
    RoleSettings(25)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit33to44,Value=7)
    RoleSettings(26)=(Role=Class'DH_WSSRifleman',Setting=ROLE_LimitOver44,Value=8)
    RoleSettings(27)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(28)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(29)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(30)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(31)=(Role=Class'DH_WSSTanker',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(0)=(Role=Class'DH_USrifleman2ndR',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(1)=(Role=Class'DH_USRifleman502101st',Slot=SLOT_Grenade,Index=0,Item=None,Amount=1)
    RoleItems(2)=(Role=Class'DH_USRifleman502101st',Instance=1,Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon',Amount=6,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon',Amount=1)
    RoleItems(6)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(7)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(8)=(Role=Class'DH_USSquadMG502101st',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(9)=(Role=Class'DH_USSquadMG502101st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(10)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WSSAssault',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(12)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Grenade,Index=0,Item=Class'StielGranateWeapon',Amount=1)
    RoleItems(13)=(Role=Class'DH_WSSRifleman',Instance=1,Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(14)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Grenade,Index=0,Item=Class'StielGranateWeapon',Amount=1)
    RoleGivenItems(0)=(Role=Class'DH_USSergeant2ndR',Item="DH_Weapons.DH_BazookaWeapon")
    RoleGivenItems(1)=(Role=Class'DH_USSniper2ndR',Item="DH_Equipment.DH_USBinocularsItem")
}
