//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHVoiceChatRoom extends UnrealChatRoom;

var int SquadIndex;

// Called after LeaveChannel, or when player exits the server
// NOTE: overridden to eliminate "has left channel" chat messages, & also to allow more than 32 VoiceIDs
function RemoveMember(PlayerReplicationInfo PRI)
{
    if (PRI != none && PRI.VoiceID != 255 && IsMember(PRI, true))
    {
        SetMask(GetMask() & ~(1 << PRI.VoiceID));
    }
}

// I think I may have fixed the >64 players voice chat bug!!! (allow more than 32 VoiceIDs)
function AddMember(PlayerReplicationInfo PRI)
{
    local array<PlayerReplicationInfo> Members;
    local int i;

    if (PRI == none || PRI.VoiceID == 255 || IsMember(PRI))
    {
        return;
    }

    if (Level.NetMode != NM_Client)
    {
        // Notify all members of this channel that the player has joined the channel
        Members = GetMembers();

        for (i = 0; i < Members.Length; ++i)
        {
            if (Members[i] != none && PlayerController(Members[i].Owner) != none)
            {
                PlayerController(Members[i].Owner).ChatRoomMessage(11, ChannelIndex, PRI);
            }
        }
    }

    SetMask(GetMask() | (1 << PRI.VoiceID));

    super(VoiceChatRoom).AddMember(PRI);
}

simulated function bool IsSquadChannel()
{
    return SquadIndex >= 0;
}

simulated function bool IsAxisCommandChannel()
{
    return ChannelIndex == 0;
}

simulated function bool IsAlliesCommandChannel()
{
    return ChannelIndex == 1;
}

simulated function bool IsUnassignedChannel()
{
    return ChannelIndex == 2 || ChannelIndex == 3;
}

simulated event bool IsMember(PlayerReplicationInfo PRI, optional bool bNoCascade)
{
    local DHPlayerReplicationInfo MyPRI;

    MyPRI = DHPlayerReplicationInfo(PRI);

    if (MyPRI == none || MyPRI.Team == none)
    {
        return false;
    }

    // Private channels are the players' local channels, which both teams can hear.
    if (IsPrivateChannel())
    {
        return IsInLocalRange(MyPRI);
    }

    if (MyPRI.Team.TeamIndex != GetTeam())
    {
        return false;
    }

    if (IsSquadChannel() && MyPRI.SquadIndex == SquadIndex)
    {
        return true;
    }

    if (((IsAlliesCommandChannel() && MyPRI.Team.TeamIndex == ALLIES_TEAM_INDEX)
            || (IsAxisCommandChannel() && MyPRI.Team.TeamIndex == AXIS_TEAM_INDEX))
        && MyPRI.CanAccessCommandChannel())
    {
        return true;
    }

    // If this is an unassigned channel and we are NOT in a squad, then return true
    return IsUnassignedChannel() && !MyPRI.IsInSquad();
}

// Returns true if the player's pawn is close enough to hear the owner of this private channel.
simulated function bool IsInLocalRange(PlayerReplicationInfo PRI)
{
    local PlayerController OwnerPC, PC;

    if (PRI == none || PlayerReplicationInfo(Owner) == none || VoiceChatManager == none)
    {
        return false;
    }

    OwnerPC = PlayerController(Owner.Owner);
    PC = PlayerController(PRI.Owner);

    if (OwnerPC == none || OwnerPC.Pawn == none || PC == none || PC.Pawn == none)
    {
        return false;
    }

    return VSizeSquared(OwnerPC.Pawn.Location - PC.Pawn.Location) < Square(VoiceChatManager.LocalBroadcastRange);
}

simulated function array<PlayerReplicationInfo> GetMembers()
{
    local array<PlayerReplicationInfo> PRIArray;
    local int i;

    if (GRI != none)
    {
        for (i = 0; i < GRI.PRIArray.Length; ++i)
        {
            if (IsMember(GRI.PRIArray[i])
                || (IsPrivateChannel() && GRI.PRIArray[i].Team != none && GRI.PRIArray[i].Team.TeamIndex == GetTeam()))
            {
                PRIArray[PRIArray.Length] = GRI.PRIArray[i];
            }
        }
    }

    return PRIArray;
}

defaultproperties
{
    SquadIndex=-1
}
