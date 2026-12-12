//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtilleryLoadout_USA extends DHArtilleryLoadout
    abstract;

defaultproperties
{
    DoctrineClass=Class'DHArtilleryDoctrine_USA'
    Packages(0)=Class'DHArtilleryPackage_HeavyMortar_USA'
    Packages(1)=Class'DHArtilleryPackage_Field_USA'
    Packages(2)=Class'DHArtilleryPackage_Medium_USA'
    LegacyPackageClass=Class'DHArtilleryPackage_Field_USA'
}
