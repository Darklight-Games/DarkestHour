//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kriegstadt_Push_USA.
//==============================================================================

class DHMapData_Kriegstadt_Push_USA extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (confirmed confidence): Confirmed by lead leveler: Berlin, around the Moltke Bridge.
    Year=1945
    Month=4
    AxisUnitName="11.SS Division & XVIII Panzergrenadier Div."
    AlliesUnitName="29th Infantry Division, supported by the 4th AD"
    AxisUnitDescription="Defend Kriegstadt"
    AlliesUnitDescription="Assault Kriegstadt"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=15
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=35.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=57
    SetupPhaseDuration=75
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=UnlockPz4,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=90.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(Tag=UnlockStug,VehicleClass=Class'DH_Stug3GDestroyer_Late',MaxSpawns=1,MaxActive=1)
    VehiclePools(4)=(Tag=UnlockPanther,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(5)=(Tag=UnlockHT,VehicleClass=Class'DH_M3A1HalftrackTransport',MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_FJ45CombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(2)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_USSniperAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(8)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(9)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(10)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(11)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=6)
    RoleSettings(12)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_12thSSMortarman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(2)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(4)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(5)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(6)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(7)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(8)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(9)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(10)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_VSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(12)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(16)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(17)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_FJ45CombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(1)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")
    RoleGivenItems(2)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(3)=(Role=Class'DH_USEngineerAutumn',Item="DH_Equipment.DHShovelItem_US")
    RoleGivenItems(4)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
