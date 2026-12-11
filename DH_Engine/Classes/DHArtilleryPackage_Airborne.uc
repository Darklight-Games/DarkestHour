//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Airborne artillery, such as the 75 mm M1A1 pack howitzer. No nation has it
// by default, so only maps that list it get it.
//==============================================================================

class DHArtilleryPackage_Airborne extends DHArtilleryPackage
    abstract;

defaultproperties
{
    RangeErrorMeters=15.0
    DeflectionErrorMeters=4.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_75mm')
    MenuName="Airborne Artillery"
    RoundCount=32
}
