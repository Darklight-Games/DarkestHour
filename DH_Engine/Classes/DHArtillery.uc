//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtillery extends Actor
    abstract
    dependson(DHGameReplicationInfo)
    notplaceable;

var DHGameReplicationInfo.EArtilleryType ArtilleryType;

var protected localized string MenuName;
var Material MenuIcon;

var protected int TeamIndex;
var PlayerController Requester;

var bool bCanBeCancelled;
var int UsedCount; // How much of its entry's limit the request used. Set by the game when it's spawned.
var int RequiredSquadMemberCount;

var class<DHMapMarker> ActiveArtilleryMarkerClass;

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        TeamIndex, Requester, bCanBeCancelled;
}

function PostBeginPlay()
{
    local DHGameReplicationInfo GRI;

    if (Role == ROLE_Authority)
    {
        // Set the team index based on the team of the authoring player.
        Requester = PlayerController(Owner);

        if (Requester != none)
        {
            SetTeamIndex(Requester.GetTeamNum());
        }

        GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);

        if (GRI != none)
        {
            GRI.AddArtillery(self);
        }
    }
}

// Returns whether or not this artillery has actually started.
// An artilley strike that hasn't been started yet can be cancelled without
// decrementing the total number of strikes available.
function bool HasStarted()
{
    return true;
}

// Called on the server when the requester cancels it, just before it's destroyed.
function OnCancelled();

// Returns how much of its entry's limit to give back if it's cancelled.
function int GetRefundCount()
{
    if (HasStarted())
    {
        return 0;
    }

    return UsedCount;
}

function Reset()
{
    Destroy();
}

static function string GetMenuName()
{
    return default.MenuName;
}

// Check if the specified player has an appropriate role to request this artillery
static function bool HasQualificationToRequest(DHPlayer PC)
{
    return PC != none && PC.IsArtillerySpotter();
}

// Check the player has enough members in his squad to request this artillery
static function bool HasEnoughSquadMembersToRequest(DHPlayer PC)
{
    local DHPlayerReplicationInfo PRI;

    PRI = DHPlayerReplicationInfo(PC.PlayerReplicationInfo);

    return PRI != none && PRI.HasSquadMembers(default.RequiredSquadMemberCount);
}

function OnTeamIndexChanged();

simulated function int GetTeamIndex()
{
    return TeamIndex;
}

function SetTeamIndex(int NewTeamIndex)
{
    if (TeamIndex != NewTeamIndex)
    {
        TeamIndex = NewTeamIndex;

        OnTeamIndexChanged();
    }
}

simulated function bool IsParadrop();

defaultproperties
{
    DrawType=DT_None
    RemoteRole=ROLE_SimulatedProxy
    MenuName="Long-Range Artillery"
    bAlwaysRelevant=true

    MenuIcon=Texture'DH_InterfaceArt2_tex.Artillery'

    bCanBeCancelled=true
    RequiredSquadMemberCount=3
}
