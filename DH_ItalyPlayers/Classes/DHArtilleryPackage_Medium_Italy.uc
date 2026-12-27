//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Italian medium artillery: 149/19 howitzers. They sat at corps level, so they
// aren't in the default loadout.
//==============================================================================

class DHArtilleryPackage_Medium_Italy extends DHArtilleryPackage_Medium
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Italian
    CalibreText="(149/19)"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_150mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_150mm')
}
