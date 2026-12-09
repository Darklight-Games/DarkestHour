//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DH_WHMarksmanC extends DHGEMarksmanRoles;

defaultproperties
{
    RolePawns(0)=(PawnClass=Class'DH_GermanSniperHeerPawn',Weight=1.0)
    RolePawns(1)=(PawnClass=Class'DH_GermanCamoHeerPawn',Weight=2.0)
    SleeveTexture=Texture'Weapons1st_tex.german_sleeves'
    Headgear(0)=Class'DH_HeerHelmetOne'
    Headgear(1)=Class'ROGermanHat'
}
