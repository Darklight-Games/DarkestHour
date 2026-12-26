//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHRadio extends Actor;

var int TeamIndex;
var float ResponseDelaySeconds;
var float UsageDistanceMaximumMeters;

var float ResponseSoundVolume;
var float ResponseSoundRadius;

// Map icon
var bool bShouldShowOnSituationMap;

var DHArtilleryRequest Request;

// A reference to the pawn that carries this radio (used for scoring).
var DHPawn Carrier;

// Used to signal to the client that the radio cannot be used.
var protected bool bIsBusy;

// The player who has the radio's menu open, so its carrier knows to hold still.
var DHPlayerReplicationInfo UserPRI;

var class<LocalMessage> ArtilleryMessageClass;

enum ERadioUsageError
{
    ERROR_None,
    ERROR_NotOwned,
    ERROR_NotQualified,
    ERROR_NoTarget,
    ERROR_Busy,
    ERROR_TooFarAway,
    ERROR_Calibrating,
    ERROR_Fatal,
};

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        TeamIndex, bIsBusy, bShouldShowOnSituationMap, Carrier, UserPRI;
}

function PostBeginPlay()
{
    local DHGameReplicationInfo GRI;

    super.PostBeginPlay();

    if (Role == ROLE_Authority)
    {
        GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);

        if (GRI != none)
        {
            GRI.AddRadio(self);
        }
    }
}

function Reset()
{
    super.Reset();

    Request = none;
    UserPRI = none;

    if (Carrier != none)
    {
        Destroy();
    }
}

simulated function bool IsBusy()
{
    return bIsBusy;
}

state Busy
{
    function BeginState()
    {
        if (Role == ROLE_Authority)
        {
            bIsBusy = true;
        }
    }
}

simulated function ERadioUsageError GetRadioUsageError(Pawn User)
{
    local DHPawn P;
    local DHPlayerReplicationInfo PRI;
    local DHPlayer PC;
    local DHGameReplicationInfo GRI;
    local VehicleWeaponPawn VWP;

    P = DHPawn(User);
    VWP = VehicleWeaponPawn(User);

    if (P == none && VWP != none)
    {
        P = DHPawn(VWP.Driver);
    }

    if (P == none || P.Health <= 0 || Carrier == P)
    {
        return ERROR_Fatal;
    }

    PRI = DHPlayerReplicationInfo(User.PlayerReplicationInfo);
    PC = DHPlayer(User.Controller);

    if (PRI == none || PC == none)
    {
        return ERROR_Fatal;
    }

    if (TeamIndex != NEUTRAL_TEAM_INDEX && TeamIndex != PC.GetTeamNum())
    {
        return ERROR_NotOwned;
    }

    if (!IsPlayerQualified(PC))
    {
        return ERROR_NotQualified;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    // SavedArtilleryCoords is saved in DHCommandMenu_FireSupport.OnSelect()
    if (PC.SavedArtilleryCoords == vect(0, 0, 0) && PC.GetActiveOffMapSupportNumber() == 0)
    {
        return ERROR_NoTarget;
    }

    if (bIsBusy)
    {
        return ERROR_Busy;
    }

    if (GRI != none && GRI.bIsInSetupPhase)
    {
        return ERROR_Calibrating;
    }

    if (VSize(P.Location - Location) > Class'DHUnits'.static.MetersToUnreal(UsageDistanceMaximumMeters))
    {
        return ERROR_TooFarAway;
    }

    return ERROR_None;
}

simulated function bool IsPlayerQualified(DHPlayer PC)
{
    return PC != none && PC.IsSquadLeader();
}

// Starts a request for off-map support. Without a mission class, the request keeps its default
// mission. The game checks the mission's choices.
function RequestArtillery(
    Pawn Sender,
    int ArtilleryTypeIndex,
    optional class<DHArtilleryMission> MissionClass,
    optional int MunitionIndex,
    optional byte Sheaf,
    optional int RoundsPerGun,
    optional int DurationSeconds,
    optional class<DHArtilleryScale> ScaleClass,
    optional int ScheduleSeconds,
    optional byte BatteryCount
    )
{
    local DHPlayer PC;

    PC = DHPlayer(Sender.Controller);

    if (PC == none || GetRadioUsageError(Sender) != ERROR_None)
    {
        return;
    }

    Request = new Class'DHArtilleryRequest';
    Request.TeamIndex = PC.GetTeamNum();
    Request.Sender = PC;
    Request.ArtilleryTypeIndex = ArtilleryTypeIndex;
    Request.Location = PC.SavedArtilleryCoords;
    Request.ObserverLocation = PC.SavedArtilleryObserverLocation;

    if (PC.GetArtilleryLineDirection(Request.LineDirection, Request.LineLength))
    {
        Request.AdvanceDirection = PC.SavedArtilleryAdvanceDirection;
        Request.Depth = PC.SavedArtilleryDepth;
    }

    if (MissionClass != none)
    {
        Request.MissionClass = MissionClass;
        Request.MunitionIndex = MunitionIndex;

        Request.Sheaf = Class'DHArtilleryMission'.static.GetSheaf(Sheaf);

        Request.RoundsPerGun = RoundsPerGun;
        Request.DurationSeconds = DurationSeconds;

        if (ScaleClass != none)
        {
            Request.ScaleClass = ScaleClass;
        }

        Request.ScheduleSeconds = ScheduleSeconds;
        Request.BatteryCount = BatteryCount;
    }

    GotoState('Requesting');
}

simulated function Destroyed()
{
    super.Destroyed();

    if (Request != none)
    {
        Request.Sender = none;
    }
}

auto state Idle
{
    function BeginState()
    {
        if (Role == ROLE_Authority)
        {
            bIsBusy = false;
        }
    }
}

state Requesting extends Busy
{
    function BeginState()
    {
        local DH_LevelInfo LI;
        local DHGameReplicationInfo GRI;
        local Sound RequestSound;

        super.BeginState();

        LI = Class'DH_LevelInfo'.static.GetInstance(Level);

        if (LI == none)
        {
            return;
        }

        if (Request == none || Request.Sender == none)
        {
            return;
        }

        GRI = DHGameReplicationInfo(Request.Sender.GameReplicationInfo);

        if (GRI == none || !GRI.IsArtilleryTypeValid(Request.ArtilleryTypeIndex, Request.Sender.GetTeamNum()))
        {
            return;
        }

        // "Requesting {name}."
        Request.Sender.ReceiveLocalizedMessage(Class'DHArtilleryMessage', 0,,, Request.GetMessageObject());

        // Play request sound.
        RequestSound = GetRequestSound(Request.TeamIndex, LI);

        if (Request.Sender.Pawn != none)
        {
            Request.Sender.Pawn.PlaySound(RequestSound, SLOT_None, 3.0, false, 100.0, 1.0, true);
        }

        // Wait for the length of the response delay, then move to Responding state.
        SetTimer(ResponseDelaySeconds, false);
    }

    function Timer()
    {
        GotoState('Responding');
    }
}

state Responding extends Busy
{
    function BeginState()
    {
        local SoundGroup ResponseSound;
        local DarkestHourGame.ArtilleryResponse Response;
        local DH_LevelInfo LI;
        local DHGameReplicationInfo GRI;
        local Vector MapLocation;

        super.BeginState();

        LI = Class'DH_LevelInfo'.static.GetInstance(Level);

        if (LI == none)
        {
            return;
        }

        // Make the artillery request.
        Response = DarkestHourGame(Level.Game).RequestArtillery(Request);

        // Determine the response sound from the response type.
        if (Response.Type == RESPONSE_OK)
        {
            GRI = DHGameReplicationInfo(Request.Sender.GameReplicationInfo);
            GRI.GetMapCoords(Request.Location, MapLocation.X, MapLocation.Y);

            // "Artillery strike confirmed."
            Request.Sender.ReceiveLocalizedMessage(Class'DHArtilleryMessage', 1,,, Request.GetMessageObject());
            ResponseSound = GetConfirmSound(Request.TeamIndex, LI);

            // Reward the radio operator carrying this radio.
            if (Carrier != none)
            {
                DarkestHourGame(Level.Game).ScoreRadioUsed(Carrier.Controller);
            }
        }
        else
        {
            // Request was denied, send the user a message indicating the reason.
            switch (Response.Type)
            {
                case RESPONSE_Unavailable:
                    // "{name} unavailable at this time."
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 5,,, Request.GetMessageObject());
                    break;
                case RESPONSE_Exhausted:
                    // "{name}s have been exhausted."
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 4,,, Request.GetMessageObject());
                    break;
                case RESPONSE_BadLocation:
                    // "Invalid target location for {name}."
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 6,,, Request.GetMessageObject());
                    break;
                case RESPONSE_NoTarget:
                    // "No target location."
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 9,,, Request.GetMessageObject());
                    break;
                case RESPONSE_TooSoon:
                    // "{name}s are currently in use, try again soon."
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 3,,, Request.GetMessageObject());
                    break;
                case RESPONSE_NotQualified:
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 7,,, Request.GetMessageObject());
                    break;
                default:
                    // "{name} denied."
                    Request.Sender.ReceiveLocalizedMessage(ArtilleryMessageClass, 2,,, Request.GetMessageObject());
                    break;
            }

            ResponseSound = GetDenySound(Request.TeamIndex, LI);
        }

        // Play the response sound.
        PlaySound(ResponseSound, SLOT_None, ResponseSoundVolume, false, ResponseSoundRadius,, true);

        // Wait for the duration of the response sound, then move to the Idle state.
        SetTimer(FMax(1.0, GetSoundDuration(ResponseSound)), false);

        // Free request object.
        Request = none;
    }

    function Timer()
    {
        GotoState('Idle');
    }
}

simulated function NotifySelected(Pawn User)
{
    local ERadioUsageError Error;

    Error = GetRadioUsageError(User);

    if (Level.NetMode == NM_DedicatedServer)
    {
        return;
    }

    switch (Error)
    {
        case ERROR_None:
            // "Press [%USE%] to request artillery"
            User.ReceiveLocalizedMessage(Class'DHRadioTouchMessage', 0,,, User.Controller);
            break;
        case ERROR_NotQualified:
            // "You are not qualified to use this radio"
            User.ReceiveLocalizedMessage(Class'DHRadioTouchMessage', 1);
            break;
        case ERROR_NoTarget:
            // "No artillery target marked"
            User.ReceiveLocalizedMessage(Class'DHRadioTouchMessage', 2);
            break;
        case ERROR_NotOwned:
            // "You cannot use enemy radios"
            User.ReceiveLocalizedMessage(Class'DHRadioTouchMessage', 3);
            break;
        case ERROR_Busy:
            // "Radio is currently in use"
            User.ReceiveLocalizedMessage(Class'DHRadioTouchMessage', 4);
            break;
        case ERROR_Calibrating:
            // "Radio is calibrating"
            User.ReceiveLocalizedMessage(Class'DHRadioTouchMessage', 5);
            break;
        default:
            break;
    }
}

// TODO: The way that RO and DH have traditionally handled "teams" is terrible
// and results in nonsense like this needing to be coded up.
function class<DHVoicePack> GetVoicePack(int PlayerTeamIndex, DH_LevelInfo LI)
{
    return LI.GetTeamNationClass(PlayerTeamIndex).default.VoicePackClass.static.GetVoicePackClass(
        LI.GetTeamNationClass(int(!bool(PlayerTeamIndex)))
        );
}

function SoundGroup GetRequestSound(int PlayerTeamIndex, DH_LevelInfo LI)
{
    return GetVoicePack(PlayerTeamIndex, LI).default.RadioRequestSound;
}

function SoundGroup GetConfirmSound(int PlayerTeamIndex, DH_LevelInfo LI)
{
    return GetVoicePack(PlayerTeamIndex, LI).default.RadioResponseConfirmSound;
}

function SoundGroup GetDenySound(int PlayerTeamIndex, DH_LevelInfo LI)
{
    return GetVoicePack(PlayerTeamIndex, LI).default.RadioResponseDenySound;
}

defaultproperties
{
    bCanAutoTraceSelect=true
    bAutoTraceNotify=true
    bCollideActors=true
    bCollideWorld=false
    bUseCylinderCollision=true
    bIgnoreEncroachers=true
    bIgnoreVehicles=true
    bHidden=false

    Physics=PHYS_None
    DrawType=DT_None
    DrawScale=1.0
    CollisionRadius=32.0
    CollisionHeight=32.0

    TeamIndex=2 // NEUTRAL_TEAM_INDEX
    bAlwaysRelevant=true
    RemoteRole=ROLE_DumbProxy
    ResponseDelaySeconds=15.0   // TODO: also make italian request sounds shorter
    AmbientSound=Sound'DH_SundrySounds.RadioStatic'

    ResponseSoundRadius=100.0
    ResponseSoundVolume=3.0

    ArtilleryMessageClass=Class'DHArtilleryMessage'

    UsageDistanceMaximumMeters=2.0

    bShouldShowOnSituationMap=true
}
