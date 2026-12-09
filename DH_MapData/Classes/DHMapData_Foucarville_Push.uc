//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Foucarville_Push.
//==============================================================================

class DHMapData_Foucarville_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    // Date (high confidence): 502nd PIR at Foucarville: D-Day.
    Year=1944
    Month=6
    AxisUnitName="91st Infantry Division"
    AlliesUnitName="502nd Parachutist Regiment"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=15
    RoleSettings(0)=(Role=Class'DH_USCorporal502101st',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_USCorporal502101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon')
    RoleItems(2)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon',Amount=1)
    RoleItems(3)=(Role=Class'DH_WHSniperC',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon',Amount=1)
}
