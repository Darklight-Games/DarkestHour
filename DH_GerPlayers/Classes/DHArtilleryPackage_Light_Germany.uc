//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German light artillery: 7.5 cm leIG 18 infantry guns, an infantry
// regiment's own support. Their low velocity gives them a steep fall.
//==============================================================================

class DHArtilleryPackage_Light_Germany extends DHArtilleryPackage_Light
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_German
    SymbolWeapon=WEAPON_InfantryGun
    CalibreText="7,5"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
    MinFallAngleDegrees=30.0
    MaxFallAngleDegrees=55.0
}
