//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Celles_Clash.
//==============================================================================

class DHMapData_Armored_Celles_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Celles: 2nd Panzer vs US 2nd Armored at Christmas 1944.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="2nd Panzer Division"
    AlliesUnitName="2nd Armored Division"
    AxisUnitDescription="Elements of 2nd Panzer Division"
    AlliesUnitDescription="Elements of the 2nd Armored Division"

    // --- Round ---
    RoundDuration=50
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Setup phase ---
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGLateTank_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255,bIgnoreMaxTeamVehicles=true) // Unlimited spawns, unlimited active.

    // Allies vehicles
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.

    // --- Roles ---
    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleItems(0)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon')
    RoleItems(1)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon')
    RoleItems(2)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankWinter',Item="DH_Weapons.DH_BazookaWeapon")
    RoleGivenItems(1)=(Role=Class'DH_USAntiTankWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(2)=(Role=Class'DH_USAntiTankWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon')
    RoleItems(11)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon')
    RoleItems(12)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon')
    RoleItems(13)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(10)=(Role=Class'DH_USEngineerWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(11)=(Role=Class'DH_USEngineerWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_USPlatoonMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(20)=(Role=Class'DH_USPlatoonMGWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRadioOperatorWinter: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(30)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(31)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRiflemanWinter: Rifleman
    RoleItems(40)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(40)=(Role=Class'DH_USRiflemanWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSergeantWinter: Sergeant
    RoleGivenItems(50)=(Role=Class'DH_USSergeantWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSniperWinter: Sniper
    RoleSettings(60)=(Role=Class'DH_USSniperWinter',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_USSniperWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(60)=(Role=Class'DH_USSniperWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleItems(70)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(70)=(Role=Class'DH_USSquadMGWinter',Item="DH_Equipment.DHBinocularsItem")

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=20)
    RoleItems(80)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(81)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(82)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WHAntiTank_Snow: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(92)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(93)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(90)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(91)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(92)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHGunner_Snow: Machine-Gunner
    RoleItems(100)=(Role=Class'DH_WHGunner_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(100)=(Role=Class'DH_WHGunner_Snow',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHRadioman: Radio Operator
    RoleItems(110)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHRadioman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(110)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(111)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHRifleman_Snow: Rifleman
    RoleItems(120)=(Role=Class'DH_WHRifleman_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHRifleman_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(122)=(Role=Class'DH_WHRifleman_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(120)=(Role=Class'DH_WHRifleman_Snow',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHSniper_Snow: Sniper
    RoleItems(130)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(130)=(Role=Class'DH_WHSniper_Snow',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(140)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(140)=(Role=Class'DH_WHSquadLeader_Snow',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
}
