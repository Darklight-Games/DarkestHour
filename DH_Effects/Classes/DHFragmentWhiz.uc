//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A shell fragment whizzing past, after a delay for it to arrive. Borrows the
// bullet whizzes, pitched down for a slower, tumbling fragment.
//==============================================================================

class DHFragmentWhiz extends ROBulletWhiz;

var float MinPitch;
var float MaxPitch;

// Plays nothing on spawn, so the whiz can wait for the fragment to arrive.
simulated function PostBeginPlay();

// Plays the whiz after the given delay, in seconds.
simulated function PlayAfter(float Delay)
{
    if (Delay > 0.0)
    {
        SetTimer(Delay, false);
    }
    else
    {
        Timer();
    }
}

simulated function Timer()
{
    PlayOwnedSound(WhizSound, SLOT_None, 30.0, false, 500.0, RandRange(MinPitch, MaxPitch), true);
}

defaultproperties
{
    WhizSound=SoundGroup'DH_ProjectileSounds.Bullet_Whiz'
    MinPitch=0.65
    MaxPitch=0.85
    LifeSpan=2.0
}
