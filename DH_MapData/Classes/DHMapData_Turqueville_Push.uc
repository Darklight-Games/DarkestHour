//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Turqueville_Push.
//==============================================================================

class DHMapData_Turqueville_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    // Date (medium confidence): Turqueville: D-Day; no units named.
    Year=1944
    Month=6
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=20
    TempFahrenheit=72
    RoleItems(0)=(Role=Class'DH_FJAssault',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleItems(1)=(Role=Class'DH_FJGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_USRifleman502101st',Slot=SLOT_Grenade,Index=1,Item=None,Amount=1)
    RoleItems(3)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(4)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Grenade,Index=2,Item=Class'DH_USSmokeGrenadeWeapon',Amount=1)
}
