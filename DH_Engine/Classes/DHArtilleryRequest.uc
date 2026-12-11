//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtilleryRequest extends Object;

var int TeamIndex;
var int ArtilleryTypeIndex;
var int MunitionIndex; // In the support package's Munitions.
var Vector Location;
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
