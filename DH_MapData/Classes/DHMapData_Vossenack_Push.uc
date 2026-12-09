//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Vossenack_Push.
//==============================================================================

class DHMapData_Vossenack_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): 109th Infantry at Vossenack.
    Year=1944
    Month=11
    AxisUnitName="II./PzGrenRgt 60; II./PzGrenRgt 156 "
    AlliesUnitName="109 Inf.Rgt.; 146th Engineer Combat Battalion; 707th Tank Battallion"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=5
    TempFahrenheit=35
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_Camo',bIsInitiallyActive=true,RespawnTime=144.0,MaxSpawns=8,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_WHMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(4)=(Role=Class'DH_USPlatoonMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(5)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(6)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(7)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(8)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(10)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Amount=6,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(12)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(14)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(15)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
