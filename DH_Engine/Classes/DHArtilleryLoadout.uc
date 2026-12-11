//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A nation's off-map artillery: its doctrine and its support packages.
//==============================================================================

class DHArtilleryLoadout extends Object
    abstract;

var class<DHArtilleryDoctrine> DoctrineClass;
// Replaces DHArtillery_Legacy entries in a map's ArtilleryTypes, using the
// map's SideData artillery settings.
var class<DHArtilleryPackage> LegacyPackageClass;

defaultproperties
{
    DoctrineClass=Class'DHArtilleryDoctrine'
}
