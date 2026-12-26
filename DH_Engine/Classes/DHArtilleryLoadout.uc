//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A nation's off-map artillery: its doctrine and the support package a map gets
// by default. Other packages are added map by map.
//==============================================================================

class DHArtilleryLoadout extends Object
    abstract;

var class<DHArtilleryDoctrine> DoctrineClass;
// The package a map gets for each of a team's DHArtillery_Legacy entries in ArtilleryTypes.
var class<DHArtilleryPackage> LegacyPackageClass;

defaultproperties
{
    DoctrineClass=Class'DHArtilleryDoctrine'
}
