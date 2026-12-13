//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Standard fire on the mark, with a sheaf chosen by the caller.
//==============================================================================

class DHArtilleryMission_Concentration extends DHArtilleryMission
    abstract;

defaultproperties
{
    MenuName="Concentration"
    bHasSheaf=true
    bUsesMarkedLine=true
    bHasScale=true
    AmountChoices(0)=1
    AmountChoices(1)=3
    AmountChoices(2)=5
}
