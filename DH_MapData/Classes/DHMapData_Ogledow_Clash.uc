//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ogledow_Clash.
//==============================================================================

class DHMapData_Ogledow_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Ogledow, Poland, 12 August 1944.
    Year=1944
    Month=8
    AxisUnitName="18th Panzer Division"
    AlliesUnitName="RKKA 7th Mechanised Corps"
    AxisUnitDescription="Elements of the 18th Panzer Division, 47th Panzer Corps, 2nd Panzer Group"
    AlliesUnitDescription="Mixed units of the RKKA 1st Motorized Rifle Division, 7th Mechanised Corps, 20th Army."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    DangerZoneNeutral=192
    TempFahrenheit=50
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=27)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=7,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_IS2Tank',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=11,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=130.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_Soviet',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,RespawnTime=22.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_WillysJeep_Soviet',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=6)
    RoleSettings(2)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardSniperLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHCombatEngineerC',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(2)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(5)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Amount=6)
    RoleItems(6)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=None,Amount=6)
    RoleItems(7)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(8)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(12)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(13)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon')
    RoleItems(14)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')
    RoleItems(15)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(16)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(17)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')
    RoleItems(18)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Item="")
    RoleGivenItems(1)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerSchreckWeapon")
    RoleGivenItems(2)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(3)=(Role=Class'DH_WHCombatEngineerC',Item="DH_weapons.dh_glweapon")
    RoleGivenItems(4)=(Role=Class'DH_WHFireteamLeaderC',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(5)=(Role=Class'DH_WHSquadLeaderC',Item="")
}
