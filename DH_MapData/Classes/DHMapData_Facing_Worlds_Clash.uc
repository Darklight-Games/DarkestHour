//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Facing_Worlds_Clash.
//==============================================================================

class DHMapData_Facing_Worlds_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Defence'
    AxisUnitName="Nazis from the Moon"
    AlliesUnitName="League of Nations 355th Special Space Brigade"
    AxisUnitDescription="Axis"
    AlliesUnitDescription=""
    AxisReinforcementInterval=1
    AlliesReinforcementInterval=1
    RoundDuration=0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=-50
    SetupPhaseDuration=0
    SpawningEnabledTime=0
    PhaseEndReinforcements=(AxisReinforcements=14,AlliesReinforcements=14)
    VehiclePools(0)=(VehicleClass=Class'DH_JagdtigerTank',bIsInitiallyActive=true,InitialSpawnTimer=1,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowSolidWhite',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_12thSSAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(2)=(Role=Class'DH_12thSSRadioman',Setting=ROLE_Limit,Value=255)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(5)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleSettings(6)=(Role=Class'DH_USEngineer1st',Setting=ROLE_Limit,Value=1)
    RoleSettings(7)=(Role=Class'DH_USEngineer1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(8)=(Role=Class'DH_USPlatoonMG1st',Setting=ROLE_Limit,Value=2)
    RoleSettings(9)=(Role=Class'DH_USSquadMG1st',Setting=ROLE_Limit,Value=1)
    RoleSettings(10)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleSettings(11)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP41Weapon')
    RoleItems(1)=(Role=Class'DH_12thSSCombatEngineer',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
    RoleItems(2)=(Role=Class'DH_12thSSCombatEngineer',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon')
    RoleItems(3)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_FG42Weapon',Amount=10)
    RoleItems(4)=(Role=Class'DH_12thSSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_VK98Weapon')
    RoleItems(5)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon')
    RoleItems(6)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_PTRDWeapon',Amount=1,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(7)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Primary,Index=1,Item=None,Amount=10)
    RoleItems(8)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_KorovinWeapon')
    RoleItems(9)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Amount=6)
    RoleItems(10)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon',Amount=6)
    RoleItems(11)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Amount=15)
    RoleItems(12)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Amount=15)
    RoleItems(13)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Amount=6,Attachment=Class'SVT40AmmoPouch')
    RoleItems(14)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon',Amount=2)
    RoleItems(15)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Grenade,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon',Amount=1)
    RoleItems(16)=(Role=Class'DH_USAntiTank1st',Slot=SLOT_Primary,Index=2,Item=Class'DH_StenMkIIWeapon')
    RoleItems(17)=(Role=Class'DH_USEngineer1st',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon')
    RoleItems(18)=(Role=Class'DH_USRifleman1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_EnfieldNo4Weapon')
    RoleItems(19)=(Role=Class'DH_USSniper1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_EnfieldNo4ScopedWeapon')
    RoleItems(20)=(Role=Class'DH_USSniper1st',Slot=SLOT_Secondary,Index=1,Item=Class'DH_EnfieldNo2Weapon')
    RoleItems(21)=(Role=Class'DH_USSquadMG1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_BrenWeapon')
    RoleItems(22)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIWeapon')
    RoleItems(23)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Secondary,Index=1,Item=Class'DH_EnfieldNo2Weapon')
    RoleGivenItems(0)=(Role=Class'DH_12thSSAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(1)=(Role=Class'DH_12thSSCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(2)=(Role=Class'DH_12thSSCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(3)=(Role=Class'DH_RKKA_StandardAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(4)=(Role=Class'DH_RKKA_StandardAntiTank',Item="DH_Weapons.DH_RPG43GrenadeWeapon")
    RoleGivenItems(5)=(Role=Class'DH_USAntiTank1st',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(6)=(Role=Class'DH_USAntiTank1st',Item="")
    RoleGivenItems(7)=(Role=Class'DH_USEngineer1st',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(8)=(Role=Class'DH_USEngineer1st',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(9)=(Role=Class'DH_USEngineer1st',Item="DH_Equipment.DHShovelItem_US")
}
