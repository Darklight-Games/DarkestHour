//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Foucarville_Push.
//==============================================================================

class DHMapData_Foucarville_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    // Date (high confidence): 502nd PIR at Foucarville: D-Day.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="91st Infantry Division"
    AlliesUnitName="502nd Parachutist Regiment"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=3
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Roles ---
    // DH_OstTruppenRifleman: Osttruppe Rifleman
    RoleItems(0)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_USCorporal502101st: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal502101st',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_USCorporal502101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon')

    // DH_WHAssault: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHRifleman: Rifleman
    RoleSettings(30)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=4)

    // DH_WHSniperC: Sniper
    RoleItems(40)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(41)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')
}
