//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtilleryRequest extends Object
    dependson(DHArtilleryMission);

var int TeamIndex;
var int ArtilleryTypeIndex;
var int MunitionIndex; // In the support package's Munitions.
var class<DHArtilleryMission> MissionClass;
var DHArtilleryMission.ESheaf Sheaf;
var int RoundsPerGun;
var int DurationSeconds;
var Vector Location;
var Vector ObserverLocation; // Where the caller marked the target from, to orient lines across their line of sight.
var DHPlayer Sender; // TODO: objects holding refs to actors = bad news, use ROID?

// Returns the requested artillery class, or none if it can't be found.
simulated function class<DHArtillery> GetArtilleryClass()
{
    local DHGameReplicationInfo GRI;

    if (Sender == none)
    {
        return none;
    }

    GRI = DHGameReplicationInfo(Sender.GameReplicationInfo);

    if (GRI == none)
    {
        return none;
    }

    return GRI.GetArtilleryClass(ArtilleryTypeIndex);
}

defaultproperties
{
    MissionClass=Class'DHArtilleryMission_Concentration'
    Sheaf=SHEAF_Parallel
    RoundsPerGun=3
    DurationSeconds=120
}
