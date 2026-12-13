//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A Soviet concentration that lands at a time the caller chooses, a few minutes
// ahead, and can't be cancelled once ordered. In exchange it can be fired at
// scales a fresh call can't.
//==============================================================================

class DHArtilleryMission_ScheduledFire extends DHArtilleryMission
    abstract;

defaultproperties
{
    MenuName="Scheduled Fire"
    bHasSheaf=true
    bUsesMarkedLine=true
    bHasScale=true
    bIsScheduled=true
    bHasRaggedSalvoes=true
    AmountChoices(0)=1
    AmountChoices(1)=3
    AmountChoices(2)=5
    ScheduleChoices(0)=120
    ScheduleChoices(1)=180
    ScheduleChoices(2)=240
}
