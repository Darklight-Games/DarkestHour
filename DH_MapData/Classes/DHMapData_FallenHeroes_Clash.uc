//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-FallenHeroes_Clash.
//==============================================================================

class DHMapData_FallenHeroes_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: last days of Stalingrad, at the Univermag.
    Year=1943
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="6th Armee Fuhrungsabt Alarmeinheiten"
    AlliesUnitName="15 Guards Rifle Division, 64th Army"
    AxisUnitDescription="The few remaining combat-worthy troops around the 6th Army headquarters area. The soldiers are experienced, tired and desperate, as the Soviet ring closes in on them, trying to secure a perimeter around the Univermag store.||Objectives:||With the Soviets attacking from across the square, first secure the Univermag itself, then work through the square and on to the Technical School in the far corner. You have the last running armor as support."
    AlliesUnitDescription="15 Guards is leading the charge from the South for 64 Army, with the mission to annihilate the remaining Germans in the city centre, crushing them against 62nd Army that has held the city for so long.||Objectives:||Work your way across Fallen Fighters Square, clearing all remaining opposition. Starting at the Technical School, assault the park and then clear out the Univermag store. The Germans are trying to dig in here for a last defense - so destroy them first!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0 // Axis.
    BaseMunitionPercentages(1)=70.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false
    DangerZoneBalance=1

    // --- Environment ---
    TempFahrenheit=-13
    Season=SEASON_Winter

    // --- Setup phase ---
    SetupPhaseDuration=80
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,RespawnTime=175.0,MaxSpawns=2,MaxActive=1) // Respawn 2:55.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=3,MaxActive=1) // Respawn 2:20.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=190.0,MaxSpawns=4,MaxActive=1) // Respawn 3:10.
    VehiclePools(3)=(VehicleClass=Class'DH_KV1ETank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_RKKA_GreatcoatFireteamLeaderEarly_Winter: Fireteam Leader
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowAntiTankEarly: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(11)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(13)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(14)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Grenade,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleGivenItems(10)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_RKKA_SnowAssaultEarly: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_RKKA_SnowAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleItems(20)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowGunner',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(30)=(Role=Class'DH_RKKA_SnowGunner',Item="")
    RoleGivenItems(31)=(Role=Class'DH_RKKA_SnowGunner',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_RKKA_SnowSniperEarly: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowSniperEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(41)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Grenade,Index=0,Item=Class'F1GrenadeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_RKKA_SnowSniperEarly',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')
    RoleItems(52)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleItems(60)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHAntiTank_SnowTwo: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank_SnowTwo',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(71)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(72)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROAmmoPouch')
    RoleItems(73)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Attachment=Class'ROAmmoPouch')
    RoleItems(74)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(75)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer_SnowTwo: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(90)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(91)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(102)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon')
    RoleItems(103)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(104)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Ammo')

    // DH_WHGunner_SnowTwo: Machine-Gunner
    RoleItems(110)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(111)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(112)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=Class'BinocularsItem')

    // DH_WHSniper_SnowTwo: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedWeapon')
    RoleItems(121)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=Class'BinocularsItem')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(130)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(130)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon')
    RoleItems(131)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon')
    RoleGivenItems(130)=(Role=Class'DH_WHSquadLeader_SnowTwo',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(141)=(Role=Class'DH_WHTanker',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(142)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(143)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=1,Item=None)
}
