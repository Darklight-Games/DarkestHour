//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Marks an ArtilleryTypes entry that uses the map's Red Orchestra SideData
// artillery settings. It is never spawned: DH_LevelInfo.EvaluateArtillery
// replaces it with the team nation's legacy package
// (DHArtilleryLoadout.LegacyPackageClass), carrying those settings.
//==============================================================================

class DHArtillery_Legacy extends DHArtillery
    abstract;
