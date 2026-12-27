//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A US battleship, such as USS Texas, with ten 14-inch guns.
//==============================================================================

class DHArtilleryPackage_Battleship_USA extends DHArtilleryPackage_Battleship
    abstract;

defaultproperties
{
    CalibreText="14-in"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_356mm')
    GunCount=10
    RoundCount=20
}
