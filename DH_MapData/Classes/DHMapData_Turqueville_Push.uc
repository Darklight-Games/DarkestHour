//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Turqueville_Push.
//==============================================================================

class DHMapData_Turqueville_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    // Date (medium confidence): Turqueville: D-Day; no units named.
    Year=1944
    Month=6

    // --- Round ---
    RoundDuration=20
    NumObjectiveWin=4
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15

    // --- Environment ---
    TempFahrenheit=72

    // --- Roles ---
    // DH_FJGunner: Machine-Gunner
    RoleItems(0)=(Role=Class'DH_FJGunner',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USSergeant82nd: Sergeant
    RoleItems(10)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(11)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Grenade,Index=2,Item=Class'DH_USSmokeGrenadeWeapon')
}
