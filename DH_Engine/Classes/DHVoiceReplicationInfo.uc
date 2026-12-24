//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHVoiceReplicationInfo extends TeamVoiceReplicationInfo;

const SQUAD_CHANNELS_MAX = 8;
const LOCAL_BROADCAST_RANGE = 4500.0; // The maximum distance that local voice chat can be heard, in Unreal units (~75 meters).

var VoiceChatRoom AxisCommandChannel;
var VoiceChatRoom AlliesCommandChannel;
var VoiceChatRoom AxisSquadChannels[SQUAD_CHANNELS_MAX];
var VoiceChatRoom AlliesSquadChannels[SQUAD_CHANNELS_MAX];

var localized string LocalChannelText;

var string UnassignedChannelName;
var string LocalChannelName;
var string SquadChannelName;
var string CommandChannelName;

replication
{
    reliable if ((bNetDirty || bNetInitial) && Role == ROLE_Authority)
        AxisSquadChannels, AlliesSquadChannels;
}

// Modified to use a fixed local voice chat range, ignoring any value saved in the server's INI file.
event PostBeginPlay()
{
    LocalBroadcastRange = LOCAL_BROADCAST_RANGE;

    super.PostBeginPlay();
}

// Modified to remove the local voice chat range from the server settings, since it is fixed.
static function FillPlayInfo(PlayInfo PlayInfo)
{
    super(ReplicationInfo).FillPlayInfo(PlayInfo);

    PlayInfo.AddSetting(
        default.ChatGroup, "bEnableVoiceChat", default.VCDisplayText[0], 250, 1, "Check",, "Xv", true, true
        );
    PlayInfo.AddSetting(
        default.ChatGroup, "bAllowLocalBroadcast", default.VCDisplayText[1], 250, 1, "Check",, "Xv", true, true
        );
    PlayInfo.AddSetting(
        default.ChatGroup, "DefaultBroadcastRadius", default.VCDisplayText[3], 100, 1, "Text", "4;10:1000", "Xv", true,
        true
        );
    PlayInfo.AddSetting(
        default.ChatGroup, "VoIPInternetCodecs", default.VCDisplayText[4], 254, 1, "Text",, "Xv", true, true
        );
    PlayInfo.AddSetting(
        default.ChatGroup, "VoIPLANCodecs", default.VCDisplayText[5], 254, 1, "Text",, "Xv", true, true
        );
}

simulated function VoiceChatRoom GetCommandChannel(int TeamIndex)
{
    switch (TeamIndex)
    {
        case AXIS_TEAM_INDEX:
            return AxisCommandChannel;
        case ALLIES_TEAM_INDEX:
            return AlliesCommandChannel;
        default:
            return none;
    }
}

simulated function VoiceChatRoom GetSquadChannel(int TeamIndex, int SquadIndex)
{
    if (SquadIndex < 0 || SquadIndex >= SQUAD_CHANNELS_MAX)
    {
        return none;
    }

    switch (TeamIndex)
    {
        case AXIS_TEAM_INDEX:
            return AxisSquadChannels[SquadIndex];
        case ALLIES_TEAM_INDEX:
            return AlliesSquadChannels[SquadIndex];
    }

    return none;
}

simulated event InitChannels()
{
    local int i;
    local VoiceChatRoom VCR;

    // Axis Command Channel
    VCR = AddVoiceChannel();

    if (VCR != none)
    {
        AxisCommandChannel = VCR;
        VCR.SetTeam(AXIS_TEAM_INDEX);
    }

    // Allied Command Channel
    VCR = AddVoiceChannel();

    if (VCR != none)
    {
        AlliesCommandChannel = VCR;
        VCR.SetTeam(ALLIES_TEAM_INDEX);
    }

    // Axis Unassigned Channel
    VCR = AddVoiceChannel();

    if (VCR != none)
    {
        VCR.SetTeam(AXIS_TEAM_INDEX);
    }

    // Allied Unassigned Channel
    VCR = AddVoiceChannel();

    if (VCR != none)
    {
        VCR.SetTeam(ALLIES_TEAM_INDEX);
    }

    // Squad Channels
    for (i = 0; i < arraycount(AxisSquadChannels); ++i)
    {
        AddSquadChannel(AXIS_TEAM_INDEX, i);
    }

    for (i = 0; i < arraycount(AlliesSquadChannels); ++i)
    {
        AddSquadChannel(ALLIES_TEAM_INDEX, i);
    }
}

simulated function bool ValidRoom(VoiceChatRoom Room)
{
    return bEnableVoiceChat && Room != none && Room.ChannelIndex < 20 && Room.Owner == self;
}

// Modified to make each player's private channel play in 3D from where the player is.
simulated function VoiceChatRoom AddVoiceChannel(optional PlayerReplicationInfo PRI)
{
    local VoiceChatRoom VCR;

    VCR = super.AddVoiceChannel(PRI);

    if (VCR != none && PRI != none)
    {
        VCR.bLocal = true;
    }

    return VCR;
}

simulated function VoiceChatRoom AddSquadChannel(int TeamIndex, int SquadIndex)
{
    local DHVoiceChatRoom VCR;

    if (GetSquadChannel(TeamIndex, SquadIndex) != none)
    {
        return none;
    }

    VCR = DHVoiceChatRoom(AddVoiceChannel());

    switch (TeamIndex)
    {
        case AXIS_TEAM_INDEX:
            AxisSquadChannels[SquadIndex] = VCR;
            break;
        case ALLIES_TEAM_INDEX:
            AlliesSquadChannels[SquadIndex] = VCR;
            break;
    }

    VCR.SetTeam(TeamIndex);
    VCR.SquadIndex = SquadIndex;

    return VCR;
}

function LeaveSquadChannel(PlayerReplicationInfo PRI, int TeamIndex, int SquadIndex)
{
    local VoiceChatRoom VCR;

    VCR = GetSquadChannel(TeamIndex, SquadIndex);
    VCR.RemoveMember(PRI);
}

function LeaveUnassignedChannel(PlayerReplicationInfo PRI, int TeamIndex)
{
    local VoiceChatRoom VCR;

    VCR = GetChannel(UnassignedChannelName, TeamIndex);

    if (VCR != none)
    {
        VCR.RemoveMember(PRI);
    }
}

function JoinSquadChannel(PlayerReplicationInfo PRI, int TeamIndex, int SquadIndex)
{
    local VoiceChatRoom VCR;

    VCR = GetSquadChannel(TeamIndex, SquadIndex);

    if (VCR != none)
    {
        VCR.AddMember(PRI);
    }

    LeaveUnassignedChannel(PRI, TeamIndex);
}

// Modified to remove the annoying log that would be called whenever a player
// changed teams.
function VerifyTeamChatters()
{
    local Controller P;
    local VoiceChatRoom ChatChannel, FixedChannel;
    local int OpposingIndex;
    local PlayerController PC;
    local DHPlayerReplicationInfo PRI;

    for (P = Level.ControllerList; P != none; P = P.NextController)
    {
        PC = PlayerController(P);

        if (PC != none)
        {
            PRI = DHPlayerReplicationInfo(PC.PlayerReplicationInfo);
        }

        if (PRI != none && P.PlayerReplicationInfo != none && P.PlayerReplicationInfo.Team != none)
        {
            if (P.PlayerReplicationInfo.Team.TeamIndex == ALLIES_TEAM_INDEX)
            {
                OpposingIndex = AXIS_TEAM_INDEX;
            }
            else if (P.PlayerReplicationInfo.Team.TeamIndex == AXIS_TEAM_INDEX)
            {
                OpposingIndex = ALLIES_TEAM_INDEX;
            }
            else
            {
                continue;
            }

            ChatChannel = GetChannel(UnassignedChannelName, OpposingIndex);

            // If player is already in a squad, then ignore
            if (PRI.IsInSquad())
            {
                continue;
            }

            if (ChatChannel.IsMember(P.PlayerReplicationInfo))
            {
                FixedChannel = GetChannel(UnassignedChannelName, P.PlayerReplicationInfo.Team.TeamIndex);

                Level.Game.ChangeVoiceChannel(
                    P.PlayerReplicationInfo,
                    FixedChannel.ChannelIndex,
                    ChatChannel.ChannelIndex
                    );

                if (P.PlayerReplicationInfo != none)
                {
                    P.PlayerReplicationinfo.ActiveChannel = FixedChannel.ChannelIndex;
                }

                PC.ActiveRoom = FixedChannel;
                PC.ClientSetActiveRoom(FixedChannel.ChannelIndex);
            }
        }
    }
}

defaultproperties
{
    ChatRoomClass=Class'DHVoiceChatRoom'
    ChatBroadcastClass=Class'DHChatHandler'
    LocalChannelText="Local"
    PublicChannelNames(0)="Command" //Axis
    PublicChannelNames(1)="Command" //Allies
    PublicChannelNames(2)="Unassigned" //Axis
    PublicChannelNames(3)="Unassigned" //Allies
    PublicChannelNames(4)="Squad"
    PublicChannelNames(5)="Squad"
    PublicChannelNames(6)="Squad"
    PublicChannelNames(7)="Squad"
    PublicChannelNames(8)="Squad"
    PublicChannelNames(9)="Squad"
    PublicChannelNames(10)="Squad"
    PublicChannelNames(11)="Squad"
    PublicChannelNames(12)="Squad"
    PublicChannelNames(13)="Squad"
    PublicChannelNames(14)="Squad"
    PublicChannelNames(15)="Squad"
    PublicChannelNames(16)="Squad"
    PublicChannelNames(17)="Squad"
    PublicChannelNames(18)="Squad"
    PublicChannelNames(19)="Squad"

    InstalledCodec[0]=(Codec="CODEC_96WB",CodecName="Better Quality",CodecDescription="(9.6kbps) - Uses more bandwidth, but sound is much clearer.")
    InstalledCodec[1]=(Codec="CODEC_96WB",CodecName="Better Quality",CodecDescription="(9.6kbps) - Uses more bandwidth, but sound is much clearer.")
    VoIPInternetCodecs[0]="CODEC_96WB"
    VoIPInternetCodecs[1]="CODEC_96WB"
    VoIPLANCodecs[0]="CODEC_96WB"
    VoIPLANCodecs[1]="CODEC_96WB"

    UnassignedChannelName="Unassigned"
    LocalChannelName="Local"
    SquadChannelName="Squad"
    CommandChannelName="Command"
}
