//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet medium artillery: 152 mm ML-20 gun-howitzers. They sat with army-level
// units, so they aren't in the default loadout.
//==============================================================================

class DHArtilleryPackage_Medium_USSR extends DHArtilleryPackage_Medium
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Soviet
    SymbolWeapon=WEAPON_GunHowitzer
    SymbolWeight=WEIGHT_Heavy
    CalibreText="152"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_155mm')
}
