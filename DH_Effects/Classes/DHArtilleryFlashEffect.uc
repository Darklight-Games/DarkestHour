//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtilleryFlashEffect extends Emitter;

defaultproperties
{
    LifeSpan=0.15

    AutoDestroy=true
    bNoDelete=false

    bDynamicLight=true
    bMovable=true

    LightEffect=LE_NonIncidence
    LightType=LT_Steady
    LightBrightness=128.0
    LightRadius=32.0
    LightHue=20
    LightSaturation=28
    AmbientGlow=254
    LightCone=8
}
