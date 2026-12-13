//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ramelle_Push.
//==============================================================================

class DHMapData_Ramelle_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="2nd SS Panzer Division"
    AlliesUnitName="2nd Ranger Battalion, 101st Airborne Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=17
    NumObjectiveWin=4
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=15

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,RespawnTime=14.0,MaxSpawns=1,MaxActive=1) // Respawn 14 seconds.

    // --- Roles ---
    // DH_USPlatoonMG502101st: Machine-Gunner
    RoleSettings(0)=(Role=Class'DH_USPlatoonMG502101st',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(1)=(Role=Class'DH_USPlatoonMG502101st',Setting=ROLE_LimitOver44,Value=2)

    // DH_USrifleman2ndR: Rifleman
    RoleSettings(10)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit,Value=2)
    RoleSettings(11)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(12)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_LimitOver44,Value=2)

    // DH_USRifleman502101st: Rifleman
    RoleSettings(20)=(Role=Class'DH_USRifleman502101st',Setting=ROLE_Limit,Value=2)
    RoleSettings(21)=(Role=Class'DH_USRifleman502101st',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(22)=(Role=Class'DH_USRifleman502101st',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(20)=(Role=Class'DH_USRifleman502101st',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_USRifleman502101st (instance 1): Rifleman
    RoleItems(30)=(Role=Class'DH_USRifleman502101st',Instance=1,Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_USSergeant2ndR: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit,Value=1)
    RoleSettings(41)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(42)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(40)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(41)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(40)=(Role=Class'DH_USSergeant2ndR',Item="DH_Weapons.DH_BazookaWeapon")

    // DH_USSniper2ndR: Sniper
    RoleSettings(50)=(Role=Class'DH_USSniper2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(51)=(Role=Class'DH_USSniper2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleGivenItems(50)=(Role=Class'DH_USSniper2ndR',Item="DH_Equipment.DH_USBinocularsItem")

    // DH_USSquadMG2ndR: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit,Value=1)
    RoleSettings(61)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(62)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(60)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMG502101st: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USSquadMG502101st',Setting=ROLE_Limit,Value=1)
    RoleSettings(71)=(Role=Class'DH_USSquadMG502101st',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(72)=(Role=Class'DH_USSquadMG502101st',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(70)=(Role=Class'DH_USSquadMG502101st',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(71)=(Role=Class'DH_USSquadMG502101st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WSSAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit33to44,Value=3)
    RoleSettings(81)=(Role=Class'DH_WSSAssault',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(80)=(Role=Class'DH_WSSAssault',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WSSGunner: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(91)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(92)=(Role=Class'DH_WSSGunner',Setting=ROLE_LimitOver44,Value=1)

    // DH_WSSRifleman: Rifleman
    RoleSettings(100)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=6)
    RoleSettings(101)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit33to44,Value=7)
    RoleSettings(102)=(Role=Class'DH_WSSRifleman',Setting=ROLE_LimitOver44,Value=8)
    RoleItems(100)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Grenade,Index=0,Item=Class'StielGranateWeapon')

    // DH_WSSRifleman (instance 1): Rifleman
    RoleItems(110)=(Role=Class'DH_WSSRifleman',Instance=1,Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WSSSquadLeader: Sergeant
    RoleSettings(120)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(121)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(120)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Grenade,Index=0,Item=Class'StielGranateWeapon')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(131)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(132)=(Role=Class'DH_WSSTanker',Setting=ROLE_LimitOver44,Value=2)
}
