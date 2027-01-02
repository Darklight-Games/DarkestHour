//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet rocket artillery: a battery of four BM-13 Katyushas, with sixteen 132 mm
// rockets each.
//==============================================================================

class DHArtilleryPackage_Rocket_USSR extends DHArtilleryPackage_Rocket
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Soviet
    CalibreText="132"
    GunCount=4
    RocketsPerLauncher=16
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_RocketHE',ShellClass=Class'DHArtilleryShell_Rocket132mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_RocketHESpin',ShellClass=Class'DHArtilleryShell_Rocket132mm')
}
