//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-FallenHeroes_Clash.
//==============================================================================

class DHMapData_FallenHeroes_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: last days of Stalingrad, at the Univermag.
    Year=1943
    Month=1
    AxisUnitName="6th Armee Fuhrungsabt Alarmeinheiten"
    AlliesUnitName="15 Guards Rifle Division, 64th Army"
    AxisUnitDescription="The few remaining combat-worthy troops around the 6th Army headquarters area. The soldiers are experienced, tired and desperate, as the Soviet ring closes in on them, trying to secure a perimeter around the Univermag store.||Objectives:||With the Soviets attacking from across the square, first secure the Univermag itself, then work through the square and on to the Technical School in the far corner. You have the last running armor as support."
    AlliesUnitDescription="15 Guards is leading the charge from the South for 64 Army, with the mission to annihilate the remaining Germans in the city centre, crushing them against 62nd Army that has held the city for so long.||Objectives:||Work your way across Fallen Fighters Square, clearing all remaining opposition. Starting at the Technical School, assault the park and then clear out the Univermag store. The Germans are trying to dig in here for a last defense - so destroy them first!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0
    BaseMunitionPercentages(1)=70.0
    bIsDangerZoneInitiallyEnabled=false
    DangerZoneBalance=1
    TempFahrenheit=-13
    Season=SEASON_Winter
    SetupPhaseDuration=80
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=25)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,RespawnTime=175.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=190.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_KV1ETank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(3)=(Role=Class'DH_RKKA_SnowAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleSettings(4)=(Role=Class'DH_RKKA_SnowGunner',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_RKKA_SnowSniperEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(7)=(Role=Class'DH_WHAntiTank_SnowTwo',Setting=ROLE_Limit,Value=2)
    RoleSettings(8)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)
    RoleSettings(9)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleSettings(10)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleSettings(11)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(12)=(Role=Class'DH_WHTanker',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Amount=1,Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Grenade,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(7)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(8)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Grenade,Index=0,Item=Class'F1GrenadeWeapon')
    RoleItems(11)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Amount=6,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Amount=6)
    RoleItems(13)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(14)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(16)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(17)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROAmmoPouch')
    RoleItems(18)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Attachment=Class'ROAmmoPouch')
    RoleItems(19)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(20)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')
    RoleItems(21)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(22)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(23)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(24)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon')
    RoleItems(25)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(26)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Ammo')
    RoleItems(27)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(28)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(29)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=Class'BinocularsItem')
    RoleItems(30)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedWeapon')
    RoleItems(31)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=Class'BinocularsItem')
    RoleItems(32)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon')
    RoleItems(33)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon')
    RoleItems(34)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(35)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(36)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(37)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Item="DH_Equipment.DHBinocularsItemGerman")
    RoleGivenItems(1)=(Role=Class'DH_RKKA_SnowGunner',Item="")
    RoleGivenItems(2)=(Role=Class'DH_RKKA_SnowGunner',Item="DH_Equipment.DHBinocularsItemGerman")
    RoleGivenItems(3)=(Role=Class'DH_RKKA_SnowSniperEarly',Item="DH_Equipment.DHBinocularsItemGerman")
    RoleGivenItems(4)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="DH_Weapons.DH_GLWeapon")
    RoleGivenItems(5)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(6)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(7)=(Role=Class'DH_WHSquadLeader_SnowTwo',Item="DH_Equipment.DHBinocularsItemGerman")
}
