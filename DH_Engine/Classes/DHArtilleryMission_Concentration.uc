//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Standard fire on the mark, with a sheaf chosen by the caller. On a marked line wider than its
// sheaf, its guns sweep across up to three lanes.
//==============================================================================

class DHArtilleryMission_Concentration extends DHArtilleryMission
    abstract;

defaultproperties
{
    MenuName="Concentration"
    bHasSheaf=true
    bUsesMarkedLine=true
    bHasScale=true
    MaxSweepCount=3
    AmountChoices(0)=1
    AmountChoices(1)=3
    AmountChoices(2)=5
}
