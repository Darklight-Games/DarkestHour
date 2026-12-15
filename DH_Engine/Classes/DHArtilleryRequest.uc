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
var class<DHArtilleryScale> ScaleClass;
var int BatteryCount; // At the Battery scale, how many of the package's batteries fire. 0 means all.
var DHArtilleryMission.ESheaf Sheaf;
var int RoundsPerGun;
var int DurationSeconds;
var int ScheduleSeconds; // For scheduled missions, how long from the request until the fire lands.
var Vector Location;
var Vector LineDirection; // The line the caller marked for linear targets, or zero if they marked none.
var float LineLength; // The marked line's level length, in Unreal units.
var Vector AdvanceDirection; // The way across the marked line the caller chose for a barrage to advance.
var float Depth; // How deep the caller marked the target, across their line, in Unreal units.
var Vector ObserverLocation; // Where the caller marked the target from, to orient lines across their line of sight.
var DHPlayer Sender; // TODO: objects holding refs to actors = bad news, use ROID?

// Returns what messages about the request name: its support package, or its artillery class for
// other call-ins.
simulated function Object GetMessageObject()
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

    if (GRI.GetArtilleryPackageClass(ArtilleryTypeIndex) != none)
    {
        return GRI.GetArtilleryPackageClass(ArtilleryTypeIndex);
    }

    return GRI.GetArtilleryClass(ArtilleryTypeIndex);
}

defaultproperties
{
    MissionClass=Class'DHArtilleryMission_Concentration'
    ScaleClass=Class'DHArtilleryScale_Battery'
    Sheaf=SHEAF_Parallel
    RoundsPerGun=3
    DurationSeconds=120
}
