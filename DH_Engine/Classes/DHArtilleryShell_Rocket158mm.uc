//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The 15 cm Nebelwerfer 41's rocket, which is 158 mm across, with its moaning
// launch as its firing sound. A launcher ripple-fired its six rockets in about
// ten seconds.
//==============================================================================

class DHArtilleryShell_Rocket158mm extends DHArtilleryShell_Rocket;

defaultproperties
{
    DistantSound=Sound'DH_ArtillerySounds.Rockets.nebelwerfer41_fire_ripple'
    DistantSoundSeconds=4.5
    IntenseRoundsPerMinute=40.0
}
