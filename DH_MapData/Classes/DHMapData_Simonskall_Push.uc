//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Simonskall_Push.
//==============================================================================

class DHMapData_Simonskall_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Level description: 4th November 1944.
    Year=1944
    Month=11
    AxisUnitName="Luftwaffenfestungsbatallion XXIV."
    AlliesUnitName="110th Infantry Regiment"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    RoundDuration=40
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=58
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USCorporalAutumn: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleGivenItems(20)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleSettings(60)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMortarman: Mortar Operator
    RoleSettings(70)=(Role=Class'DH_WHMortarman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRifleman_Autumn: Rifleman
    RoleSettings(80)=(Role=Class'DH_WHRifleman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSniper_Autumn: Sniper
    RoleSettings(90)=(Role=Class'DH_WHSniper_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(100)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
}
