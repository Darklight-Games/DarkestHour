//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A kind of off-map artillery ammunition, such as HE or smoke. Each support
// package pairs the munitions it can fire with the shell its gun fires for
// each one.
//==============================================================================

class DHArtilleryMunition extends Object
    abstract;

var localized string MenuName;
var bool bIsRocket; // Whether it's fired by rocket launchers, which only rocket salvos use.
