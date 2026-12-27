//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Italian light artillery: 75/27 field guns and 75/18 howitzers, the bulk of
// the divisional artillery. The guns fire flatter than the howitzers.
//==============================================================================

class DHArtilleryPackage_Light_Italy extends DHArtilleryPackage_Light
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Italian
    SymbolWeapon=WEAPON_Gun
    CalibreText="(75/27)"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
    MinFallAngleDegrees=15.0
    MaxFallAngleDegrees=35.0
}
