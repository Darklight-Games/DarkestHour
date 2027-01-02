//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// High explosive rockets spun by angled vents, such as the Soviet M-13UK, adopted
// in April 1944. Spinning tripled the density of a salvo's fall of shot over the
// fin-stabilised M-13, so each error is a little over half as large.
//==============================================================================

class DHArtilleryMunition_RocketHESpin extends DHArtilleryMunition_RocketHE
    abstract;

defaultproperties
{
    MenuName="HE (Spin)"
    DispersionScale=0.58
    FirstYear=1944
    FirstMonth=4
}
