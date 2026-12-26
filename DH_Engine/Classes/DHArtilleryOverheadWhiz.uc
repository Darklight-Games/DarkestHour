//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The sound of an off-map artillery shell passing overhead, played for the
// local player only, where its trajectory passes closest to them.
//==============================================================================

class DHArtilleryOverheadWhiz extends DHFragmentWhiz;

var float WhizRadius; // How far away the sound is heard, in Unreal units.

simulated function Timer()
{
    PlaySound(WhizSound, SLOT_None, 4.0, false, WhizRadius, RandRange(MinPitch, MaxPitch));
}

defaultproperties
{
    WhizRadius=18000.0
    MinPitch=0.9
    MaxPitch=1.1
    LifeSpan=15.0
}
