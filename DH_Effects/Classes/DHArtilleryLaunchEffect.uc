//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The launch of a distant off-map gun or rocket, seen on the horizon. It is
// spawned in the viewer's sky zone, so it shows past the map's fog, and made
// at its true size, then scaled down to look as large as it would from the
// guns' real distance. It isn't fogged, as fog fills a glow's whole sprite with
// the fog's colour, drawing it as a square.
//==============================================================================

class DHArtilleryLaunchEffect extends Emitter
    abstract;

// Scales the effect for how far it is from the viewer, and sets the way it flies, if it moves.
simulated function SetView(Vector FlightDirection, float ViewScale)
{
    local int i;

    for (i = 0; i < Emitters.Length; ++i)
    {
        if (Emitters[i] == none)
        {
            continue;
        }

        ScaleRangeVector(Emitters[i].StartSizeRange, ViewScale);
        ScaleRangeVector(Emitters[i].StartLocationRange, ViewScale);
        ScaleRangeVector(Emitters[i].StartVelocityRange, ViewScale);
        Emitters[i].SphereRadiusRange.Min *= ViewScale;
        Emitters[i].SphereRadiusRange.Max *= ViewScale;
        Emitters[i].Acceleration *= ViewScale;
    }
}

// Scales both ends of each axis of a range vector.
static function ScaleRangeVector(out RangeVector R, float Scale)
{
    R.X.Min *= Scale;
    R.X.Max *= Scale;
    R.Y.Min *= Scale;
    R.Y.Max *= Scale;
    R.Z.Min *= Scale;
    R.Z.Max *= Scale;
}

defaultproperties
{
    AutoDestroy=true
    DisableFogging=true
    bNoDelete=false
    bMovable=true
    bCollideWorld=false
    bCollideActors=false
    RemoteRole=ROLE_None
    LifeSpan=2.0
}
