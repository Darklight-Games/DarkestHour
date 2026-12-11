//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Heavy mortars, such as the US 4.2-inch M2 or the German 12 cm Gr.W. 42.
//==============================================================================

class DHArtilleryPackage_HeavyMortar extends DHArtilleryPackage
    abstract;

defaultproperties
{
    RangeErrorMeters=30.0
    DeflectionErrorMeters=10.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_HeavyMortar')
    MenuName="Heavy Mortars"
    RoundCount=48
    DelaySeconds=20
}
