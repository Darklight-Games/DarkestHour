//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth light artillery: 75 mm pack howitzers, as airborne units used.
//==============================================================================

class DHArtilleryPackage_Light_Britain extends DHArtilleryPackage_Light
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    CalibreText="75"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
}
