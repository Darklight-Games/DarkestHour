//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet light artillery: 76 mm ZiS-3 divisional guns. Their high velocity
// gives them a flat trajectory.
//==============================================================================

class DHArtilleryPackage_Light_USSR extends DHArtilleryPackage_Light
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Soviet
    SymbolWeapon=WEAPON_Gun
    CalibreText="76"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
    MinFallAngleDegrees=10.0
    MaxFallAngleDegrees=25.0
}
