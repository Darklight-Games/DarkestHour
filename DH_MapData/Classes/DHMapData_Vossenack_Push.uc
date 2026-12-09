//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Vossenack_Push.
//==============================================================================

class DHMapData_Vossenack_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): 109th Infantry at Vossenack.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="II./PzGrenRgt 60; II./PzGrenRgt 156 "
    AlliesUnitName="109 Inf.Rgt.; 146th Engineer Combat Battalion; 707th Tank Battallion"

    // --- Round ---
    RoundDuration=5
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    TempFahrenheit=35

    // --- Vehicles ---
    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_Camo',bIsInitiallyActive=true,RespawnTime=144.0,MaxSpawns=8,MaxActive=1) // Respawn 2:24.

    // --- Roles ---
    // DH_USCorporalAutumn: Corporal
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleGivenItems(10)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_USPlatoonMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSniperAutumn: Sniper
    RoleItems(30)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleItems(40)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleItems(60)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHCombatEngineer_Autumn: Combat Engineer
    RoleItems(70)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(72)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleItems(80)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHMarksman_Autumn: Marksman
    RoleSettings(90)=(Role=Class'DH_WHMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
}
