//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Celles_Clash.
//==============================================================================

class DHMapData_Armored_Celles_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Celles: 2nd Panzer vs US 2nd Armored at Christmas 1944.
    Year=1944
    Month=12
    AxisUnitName="2nd Panzer Division"
    AlliesUnitName="2nd Armored Division"
    AxisUnitDescription="Elements of 2nd Panzer Division"
    AlliesUnitDescription="Elements of the 2nd Armored Division"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=50
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVGLateTank_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleSettings(2)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_USSniperWinter',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=20)
    RoleSettings(5)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(0)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Amount=8)
    RoleItems(1)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Amount=6)
    RoleItems(2)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon',Amount=6)
    RoleItems(3)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon',Amount=2)
    RoleItems(4)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon')
    RoleItems(5)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Amount=6)
    RoleItems(6)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon')
    RoleItems(7)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon',Amount=6)
    RoleItems(8)=(Role=Class'DH_USPlatoonMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(9)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon',Amount=8,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(10)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon',Amount=6)
    RoleItems(11)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Amount=6,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(12)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon',Amount=6)
    RoleItems(13)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon',Amount=2)
    RoleItems(14)=(Role=Class'DH_USSergeantWinter',Slot=SLOT_Grenade,Index=2,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(15)=(Role=Class'DH_USSniperWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(16)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_BARWeapon',Amount=10,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(17)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon',Amount=1)
    RoleItems(18)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(19)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_GreaseGunWeapon',Amount=6,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(20)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Amount=6,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(22)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Amount=6,Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(23)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Amount=18,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(24)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon',Amount=6)
    RoleItems(25)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(26)=(Role=Class'DH_WHGunner_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(27)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=16,Attachment=Class'ROG43AmmoPouch')
    RoleItems(28)=(Role=Class'DH_WHRadioman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Amount=6)
    RoleItems(29)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleItems(30)=(Role=Class'DH_WHRifleman_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(31)=(Role=Class'DH_WHRifleman_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Amount=6,Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(32)=(Role=Class'DH_WHRifleman_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Amount=6)
    RoleItems(33)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(34)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Amount=6,Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(35)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(36)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(37)=(Role=Class'DH_WHTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankWinter',Item="DH_Weapons.DH_BazookaWeapon")
    RoleGivenItems(1)=(Role=Class'DH_USAntiTankWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(2)=(Role=Class'DH_USAntiTankWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(3)=(Role=Class'DH_USEngineerWinter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(4)=(Role=Class'DH_USEngineerWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(5)=(Role=Class'DH_USPlatoonMGWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(6)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(7)=(Role=Class'DH_USRadioOperatorWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(8)=(Role=Class'DH_USRiflemanWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(9)=(Role=Class'DH_USSergeantWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(10)=(Role=Class'DH_USSniperWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(11)=(Role=Class'DH_USSquadMGWinter',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(12)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(13)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(14)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(15)=(Role=Class'DH_WHGunner_Snow',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(16)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHRadioItem")
    RoleGivenItems(17)=(Role=Class'DH_WHRadioman',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(18)=(Role=Class'DH_WHRifleman_Snow',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(19)=(Role=Class'DH_WHSniper_Snow',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(20)=(Role=Class'DH_WHSquadLeader_Snow',Item="DH_Equipment.DHBinocularsItem")
}
