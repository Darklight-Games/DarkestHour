//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kryukovo_Push.
//==============================================================================

class DHMapData_Kryukovo_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Description dates early December 1941.
    Year=1941
    Month=12
    AxisUnitName="113th Schützen Regiment of 1st Panzer Division"
    AlliesUnitName="112th Tank Regiment Shock Troops"
    AxisUnitDescription="6th December 1941, just 4 days after the capturing of Kryukovo just 40km from Moscow. The Soviets are continously harassing our advance. Yesterday, they've crushed our bridgehead near Kryukovo and are advancing steadily. Not one step back! Stand and  hold your ground until reinforcements arrive!"
    AlliesUnitDescription="6th December 1941. We are continously harassing German lines with strong counter-attacks. On December 2nd 1941 Germans captured a little town named Kryukovo just 40kms from Moscow. Your mission is to crush their positions, take back Kryukovo and drive them back from our lands!"
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=25
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=34.0
    BaseMunitionPercentages(1)=45.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=17
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIIIJTank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowEngineer',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Setting=ROLE_Limit,Value=4)
    RoleSettings(3)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly_Winter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(5)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')
    RoleItems(6)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(7)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(9)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')
    RoleItems(10)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
