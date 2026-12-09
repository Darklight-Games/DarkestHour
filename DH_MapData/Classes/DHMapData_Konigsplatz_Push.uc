//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Konigsplatz_Push.
//==============================================================================

class DHMapData_Konigsplatz_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Königsplatz, Berlin, 30 April 1945.
    Year=1945
    Month=4
    AxisUnitName="Kampfgruppe 'Babick'"
    AlliesUnitName="756 Rifle Regiment of 150 Rifle Division"
    AxisUnitDescription="The last Axis troops, under SS-Obersturmführer Babick. The backbone of this little force was made up of Waffen SS volunteers from 2 of the SS armoured divisions that had retreated into the city. They were supported by a mix of Naval Infantry and clerks, holed up inside the Reichstag itself. ||Objectives:||Hold onto at least one of the Objectives to win. There a total of 5 landmarks to be held across the Königsplatz, including the final approach to the Reichstag. You have one Tiger in support, as well as Panzerfausts available."
    AlliesUnitDescription="A battalion of Komsomol members, under Captain Neustroyev. These men were volunteers, Communist party stalwarts, all vying for the opportunity to be in at the finish as the Hitlerite invaders were finally crushed.||Objectives||Take the sequence of 5 Objectives, starting with the Moltke Monument, then work your way across the Königsplatz to take the approach to the Reichstag itself. You have plentiful artillery to keep the Germans at bay, plus tank support from T-34s and heavy IS-2s. Be careful to protect your tanks from enemy infantry."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=20
    BaseMunitionPercentages(0)=50.0
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=170.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=180.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_Ardennes',RespawnTime=60.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=152.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=12,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_SU76Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(6)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,RespawnTime=55.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_HetzerDestroyer_Berlin',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=5)
    RoleSettings(4)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(6)=(Role=Class'DH_WSSGreatcoatGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_WSSGreatcoatRifleman',Setting=ROLE_Limit,Value=4)
    RoleSettings(8)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon')
    RoleItems(4)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')
    RoleItems(7)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(8)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(10)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')
    RoleItems(11)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(12)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(13)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Item="DH_Weapons.DH_SatchelChargeSmallWeapon")
}
