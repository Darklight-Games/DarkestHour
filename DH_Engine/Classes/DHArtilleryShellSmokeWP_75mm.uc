//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 75 mm white phosphorus shell, such as the pack howitzer's.
//==============================================================================

class DHArtilleryShellSmokeWP_75mm extends DHArtilleryShellSmokeWP;

defaultproperties
{
    ScreenSpacingMeters=23.0
    GasRadius=800.0
    SmokeEmitterClass=Class'DHSmokeEffect_ShellWP'
    EffectScale=0.7 // Only sizes the flash, as the smoke shells don't scale their emitters by it.
}
