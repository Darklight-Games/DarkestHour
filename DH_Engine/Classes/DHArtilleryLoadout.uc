//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A nation's off-map artillery: its doctrine and its support packages.
//==============================================================================

class DHArtilleryLoadout extends Object
    abstract;

var class<DHArtilleryDoctrine> DoctrineClass;
// The batteries a map gets for a team's first DHArtillery_Legacy entry in ArtilleryTypes.
var array<class<DHArtilleryPackage> > Packages;
// The battery a map gets for each of a team's later DHArtillery_Legacy entries.
var class<DHArtilleryPackage> LegacyPackageClass;

defaultproperties
{
    DoctrineClass=Class'DHArtilleryDoctrine'
}
