//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth medium artillery: 5.5-inch guns. Mediums sat at corps level, so
// they aren't in the default loadout.
//==============================================================================

class DHArtilleryPackage_Medium_Britain extends DHArtilleryPackage_Medium
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    SymbolWeapon=WEAPON_Gun
    CalibreText="5.5-in"
    MinFallAngleDegrees=20.0
    MaxFallAngleDegrees=35.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_140mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_140mm')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HEVT',ShellClass=Class'DHArtilleryShell_140mm')
}
