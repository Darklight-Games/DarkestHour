//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

// A silent bullet hit effect for explosion fragments, as playing a hit sound for every fragment would be too noisy.
class DHFragmentHitEffect extends DHBulletHitEffect;

defaultproperties
{
    bShouldPlayHitSound=false
}
