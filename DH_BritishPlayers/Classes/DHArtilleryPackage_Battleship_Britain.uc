//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A British battleship, such as HMS Warspite, with eight 15-inch guns.
//==============================================================================

class DHArtilleryPackage_Battleship_Britain extends DHArtilleryPackage_Battleship
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    CalibreText="15-in"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_381mm')
    GunCount=8
    RoundCount=16
}
