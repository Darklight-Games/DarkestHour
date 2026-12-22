//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHScoreEvent_RadioUsed extends DHScoreEvent;

static function DHScoreEvent_RadioUsed Create()
{
    return new Class'DHScoreEvent_RadioUsed';
}

defaultproperties
{
    HumanReadableName="Radio Used"
    CategoryClass=Class'DHScoreCategory_Support'
    Value=100
}
