//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHSquadRallyPoint extends DHSpawnPointBase
    abstract
    notplaceable;

var DHSquadReplicationInfo SRI; // Convenience variable to access the SquadReplicationInfo.
var int SquadIndex; // The squad index of the squad that owns this rally point.
var int RallyPointIndex; // The index into SRI.RallyPoints.
var int SpawnsRemaining; // The number of spawns remaining on the rally point.

// Creation
var float CreatedTimeSeconds; // The time (relative to Level.TimeSeconds) that this rally point was created.
var Sound CreationSound; // Sound that is played when the squad rally point is first placed.

// Establishment
var int EstablishmentRadiusInMeters; // The distance, in meters, that squadmates and enemies must be within to influence the establishment counter.
var float EstablishmentStartTimeSeconds; // The value of Level.TimeSeconds when this rally point began establishment.
var float EstablishmentCounter; // Running counter to keep track of establishment status.
var float EstablishmentCounterThreshold; // The value that EstablishmentCounter must reach for the rally point to be "established".

// Overrun
var int OverrunRadiusInMeters; // The distance, in meters, that enemies must be within to immediately overrun a rally point.
var float OverrunMinimumTimeSeconds; // The number of seconds a rally point must be "alive" for in order to be overrun by enemies (to stop squad rally points being used as "enemy radar").

// Abandonment
var bool bCanSendAbandonmentWarningMessage; // Whether or not we should send the abandonment message the next time the squad rally point has no teammates nearby while establishing.

// Accrual timer (used for adding available spawns at regular intervals)
var int SpawnAccrualTimer; // The number of seconds accrued towards the next additional spawn.
var int SpawnAccrualThreshold; // The number of seconds that must be accrued to add an additional spawn.

// Health
var int Health; // The amount of damage the rally point can take before it is destroyed.

// Appearance
var StaticMesh StaticMeshActive; // The static mesh to use once the rally point is established.

// Instigator
var DHPlayer InstigatorController; // The player who placed the rally point.

// Metrics
var DHMetricsRallyPoint MetricsObject;

// Objective
var ROObjective Objective;
var bool bIsInActiveObjective;
var bool bIsExposed;
var int InActiveObjectivePenaltySeconds;
var int IsExposedPenaltySeconds;

// Attachments
var class<DHResupplyAttachment> ResupplyAttachmentClass;
var DHResupplyAttachment ResupplyAttachment;
var DHResupplyStrategy.EResupplyType ResupplyType;
var float ResupplyAttachmentCollisionRadius;
var float ResupplyAttachmentCollisionHeight;
var float ResupplyTime;

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        SquadIndex, RallyPointIndex, SpawnsRemaining, bIsInActiveObjective, bIsExposed;
}

// Destroys the rally point when the round is reset.
function Reset()
{
    // TODO: set destroyed reason?
    Destroy();
}

// Sets up the rally point and finds the objective, if any, that it was placed in.
function PostBeginPlay()
{
    local int i;

    super.PostBeginPlay();

    if (Role == ROLE_Authority)
    {
        if (MapIconAttachment != none)
        {
            MapIconAttachment.IsInDangerZone = IsExposed;
        }

        SRI = DarkestHourGame(Level.Game).SquadReplicationInfo;

        CreatedTimeSeconds = Level.TimeSeconds;

        if (SRI == none)
        {
            Destroy();
            return;
        }

        PlaySound(CreationSound, SLOT_None, 4.0,, 60.0,, true);

        if (GRI != none)
        {
            for (i = 0; i < arraycount(GRI.DHObjectives); ++i)
            {
                if (GRI.DHObjectives[i] != none && GRI.DHObjectives[i].WithinArea(self))
                {
                    // We'll make a bold assumption that it's not really possible
                    // to be in multiple objectives at once and just stop at one.
                    Objective = GRI.DHObjectives[i];

                    break;
                }
            }
        }
    }
}

// Broadcasts a squad message to the squad that owns this rally point.
function BroadcastSquadMessage(int MessageIndex)
{
    if (SRI != none)
    {
        SRI.BroadcastSquadLocalizedMessage(GetTeamIndex(), SquadIndex, SRI.SquadMessageClass, MessageIndex);
    }
}

auto state Constructing
{
    // Updates the establishment counter based on the nearby squadmates and
    // enemies, and establishes or destroys the rally point accordingly.
    function Timer()
    {
        local int SquadmateCount;
        local int EnemyCount;
        local bool bIsBeingAbandoned;

        global.Timer();

        if (bDeleteMe)
        {
            // The rally point may have already been destroyed in the global
            // timer, either by being overrun by nearby enemies or by
            // encroachment.
            return;
        }

        GetPlayerCountsWithinRadius(default.EstablishmentRadiusInMeters, SquadIndex, SquadmateCount, EnemyCount);

        EstablishmentCounter -= EnemyCount;
        EstablishmentCounter += SquadmateCount;

        if (bCanSendAbandonmentWarningMessage && SquadmateCount == 0)
        {
            // "A newly created squad rally point is being abandoned!"
            BroadcastSquadMessage(58);

            bCanSendAbandonmentWarningMessage = false;
        }
        else if (SquadmateCount > 0)
        {
            bCanSendAbandonmentWarningMessage = true;
        }

        if (SquadmateCount == 0 && EnemyCount == 0)
        {
            // No one is around to establish the rally point, start depleting the counter.
            bIsBeingAbandoned = true;
            EstablishmentCounter -= 1;
        }

        EstablishmentCounter = FMax(EstablishmentCounter, 0.0);

        if (EstablishmentCounter >= EstablishmentCounterThreshold)
        {
            // Rally point exceeded the establishment counter threshold. This
            // rally point is now established!
            GotoState('Active');
        }
        else if (EstablishmentCounter <= 0)
        {
            // Delay destruction of the rally point so it can't be used as enemy radar.
            // TODO: EstablishmentStartTimeSeconds is only set once the state
            // code below has run, so if this timer runs first, this check
            // passes immediately. If the rally point is overrun immediately,
            // consider reducing the squad's rally point cooldown timer.
            if (Level.TimeSeconds - EstablishmentStartTimeSeconds > default.OverrunMinimumTimeSeconds)
            {
                // "A squad rally point failed to be established."
                BroadcastSquadMessage(55);

                if (MetricsObject != none)
                {
                    if (bIsBeingAbandoned)
                    {
                        MetricsObject.DestroyedReason = REASON_Abandoned;
                    }
                    else
                    {
                        MetricsObject.DestroyedReason = REASON_Encroached;
                    }
                }

                Destroy();
            }
        }
    }

Begin:
    EstablishmentStartTimeSeconds = Level.TimeSeconds;
}

// Destroys the rally point if enemies are very close to it, and updates
// whether it is in an active objective.
function Timer()
{
    local int OverrunningEnemiesCount;

    super.Timer();

    if (bDeleteMe)
    {
        // Rally point is already slated to be deleted.
        return;
    }

    GetPlayerCountsWithinRadius(OverrunRadiusInMeters,,, OverrunningEnemiesCount);

    // Destroy the rally point immediately if there are enemies within a
    // very short distance.
    if (OverrunningEnemiesCount >= 1)
    {
        // "A squad rally point has been overrun by enemies."
        BroadcastSquadMessage(54);

        if (MetricsObject != none)
        {
            MetricsObject.DestroyedReason = REASON_Overrun;
        }

        Destroy();
    }

    // Update the "in active objective" status.
    bIsInActiveObjective = Objective != none && Objective.IsActive();
}

state Active
{
    // Activates the rally point and spawns its resupply attachment.
    event BeginState()
    {
        SetIsActive(true);

        AwardScoreOnEstablishment();

        if (StaticMeshActive != none)
        {
            SetStaticMesh(StaticMeshActive);
        }

        if (MetricsObject != none)
        {
            MetricsObject.bIsEstablished = true;
        }

        OnUpdated();

        ResupplyAttachment = Spawn(ResupplyAttachmentClass, self);

        if (ResupplyAttachment != none)
        {
            ResupplyAttachment.SetResupplyType(ResupplyType);
            ResupplyAttachment.SetTeamIndex(GetTeamIndex());
            ResupplyAttachment.SetSquadIndex(SquadIndex);
            ResupplyAttachment.SetCollisionSize(ResupplyAttachmentCollisionRadius, ResupplyAttachmentCollisionHeight);
            ResupplyAttachment.SetBase(self);
            ResupplyAttachment.UpdateTime = ResupplyTime;

            if (ResupplyAttachment.ResupplyStrategy != none)
            {
                ResupplyAttachment.ResupplyStrategy.bGivesExtraAmmo = false;
            }
        }
        else
        {
            Warn("Failed to spawn resupply attachment!");
        }
    }
}

// Called by the base class just before it destroys the rally point due to
// encroachment.
function OnOverrunByEncroachment()
{
    // "A squad rally point has been overrun by enemies."
    BroadcastSquadMessage(54);

    if (MetricsObject != none)
    {
        MetricsObject.DestroyedReason = REASON_Encroached;
    }
}

// Notifies the SRI when the rally point becomes active.
function SetIsActive(bool bIsActive)
{
    super.SetIsActive(bIsActive);

    if (SRI != none && bIsActive)
    {
        SRI.OnSquadRallyPointActivated(self);
    }
}

// Updates the exposed status and notifies the SRI if the rally point has
// newly become exposed.
function OnUpdated()
{
    local bool bWasExposed;

    bWasExposed = bIsExposed;

    UpdateExposedStatus();

    if (SRI != none && bIsExposed && !bWasExposed)
    {
        SRI.OnSquadRallyPointUpdated(self);
    }
}

// Updates whether the rally point is in the enemy's danger zone.
function UpdateExposedStatus()
{
    bIsExposed = GRI != none && GRI.IsInDangerZone(Location.X, Location.Y, GetTeamIndex());

    if (MapIconAttachment != none)
    {
        MapIconAttachment.Updated();
    }
}

// Returns true if the rally point is in the enemy's danger zone.
simulated function bool IsExposed()
{
    return bIsExposed;
}

// Modified so that only members of the owning squad can spawn here.
simulated function bool CanSpawnWithParameters(
    DHGameReplicationInfo GRI,
    int PlayerTeamIndex,
    int PlayerRoleIndex,
    int PlayerSquadIndex,
    int PlayerVehiclePoolIndex,
    optional bool bSkipTimeCheck
    )
{
    if (!super.CanSpawnWithParameters(
        GRI, PlayerTeamIndex, PlayerRoleIndex, PlayerSquadIndex, PlayerVehiclePoolIndex, bSkipTimeCheck
        ))
    {
        return false;
    }

    return SquadIndex == PlayerSquadIndex;
}

// Modified so that the rally point is only visible to members of the owning squad.
simulated function bool IsVisibleTo(
    int PlayerTeamIndex,
    int PlayerRoleIndex,
    int PlayerSquadIndex,
    int PlayerVehiclePoolIndex
    )
{
    return super.IsVisibleTo(PlayerTeamIndex, PlayerRoleIndex, PlayerSquadIndex, PlayerVehiclePoolIndex)
        && SquadIndex == PlayerSquadIndex;
}

// Consumes a spawn, rewards the player who placed the rally point, and
// destroys the rally point once it has no spawns remaining.
function OnPawnSpawned(Pawn P)
{
    super.OnPawnSpawned(P);

    SpawnsRemaining -= 1;

    if (P != none
        && InstigatorController != none
        && InstigatorController != P.Controller
        && InstigatorController.GetTeamNum() == GetTeamIndex()
        && InstigatorController.GetSquadIndex() == SquadIndex)
    {
        InstigatorController.ReceiveScoreEvent(Class'DHScoreEvent_SquadRallyPointSpawn'.static.Create());
    }

    if (MetricsObject != none)
    {
        ++MetricsObject.SpawnCount;
    }

    if (SpawnsRemaining <= 0)
    {
        // "A squad rally point has been exhausted."
        BroadcastSquadMessage(46);

        if (MetricsObject != none)
        {
            MetricsObject.DestroyedReason = REASON_Exhausted;
        }

        Destroy();
    }
}

// Destroys the rally point if an enemy kills a player who just spawned here.
function OnSpawnKill(Pawn VictimPawn, Controller KillerController)
{
    if (KillerController != none && KillerController.GetTeamNum() != GetTeamIndex())
    {
        // "A squad rally point has been overrun by enemies."
        BroadcastSquadMessage(54);

        if (MetricsObject != none)
        {
            MetricsObject.DestroyedReason = REASON_SpawnKill;
        }

        Destroy();
    }
}

// Halves the establishment threshold if the rally point is in friendly territory.
function OnTeamIndexChanged()
{
    local bool bIsInFriendlyTerritory;

    if (GRI != none && IsInState('Constructing'))
    {
        bIsInFriendlyTerritory = GRI.IsInDangerZone(Location.X, Location.Y, int(!bool(GetTeamIndex())));

        if (bIsInFriendlyTerritory)
        {
            EstablishmentCounterThreshold = default.EstablishmentCounterThreshold * 0.5;
        }
    }
}

// Returns the number of spawns remaining, shown on the map icon.
simulated function string GetMapText()
{
    return string(SpawnsRemaining);
}

// Modified to add penalties for encroachment, being in an active objective,
// and being exposed.
simulated function int GetSpawnTimePenalty()
{
    local int SpawnTimePenalty;

    SpawnTimePenalty = BaseSpawnTimePenalty;

    if (bIsEncroachedUpon)
    {
        SpawnTimePenalty += EncroachmentSpawnTimePenalty;
    }

    if (bIsInActiveObjective)
    {
        SpawnTimePenalty += InActiveObjectivePenaltySeconds;
    }

    if (bIsExposed)
    {
        SpawnTimePenalty += IsExposedPenaltySeconds;
    }

    return SpawnTimePenalty;
}

// Applies damage from anything other than the owning team, destroying the
// rally point once its health is depleted.
function TakeDamage(
    int Damage,
    Pawn EventInstigator,
    Vector HitLocation,
    Vector Momentum,
    class<DamageType> DamageType,
    optional int HitIndex
    )
{
    if (EventInstigator != none && EventInstigator.GetTeamNum() == GetTeamIndex())
    {
        // You cannot damage your own rally points.
        return;
    }

    Health -= Damage;

    if (Health <= 0)
    {
        // "A squad rally point has been destroyed."
        BroadcastSquadMessage(68);

        if (MetricsObject != none)
        {
            MetricsObject.DestroyedReason = REASON_Damaged;
        }

        Destroy();
    }
}

// Give nearby squadmates points for helping establish the rally point.
function AwardScoreOnEstablishment()
{
    local Pawn P;
    local DHPlayer PC;
    local DHPlayerReplicationInfo PRI;
    local int EstablisherCount;

    EstablisherCount = 1;

    foreach RadiusActors(Class'Pawn', P, Class'DHUnits'.static.MetersToUnreal(EstablishmentRadiusInMeters))
    {
        if (P != none
            && !P.bDeleteMe
            && P.Health > 0
            && P.PlayerReplicationInfo != none
            && P.GetTeamNum() == GetTeamIndex())
        {
            PC = DHPlayer(P.Controller);

            if (PC != none)
            {
                PRI = DHPlayerReplicationInfo(PC.PlayerReplicationInfo);

                // Don't award the squad leader; they get their own award.
                if (PRI != none && !PRI.IsSquadLeader() && PC.GetSquadIndex() == SquadIndex)
                {
                    PC.ReceiveScoreEvent(Class'DHScoreEvent_SquadRallyPointEstablishedAssist'.static.Create());

                    ++EstablisherCount;
                }
            }
        }
    }

    if (MetricsObject != none)
    {
        MetricsObject.EstablisherCount = EstablisherCount;
    }
}

// Records the destruction time, cleans up the resupply attachment and
// notifies the SRI.
function Destroyed()
{
    super.Destroyed();

    if (MetricsObject != none)
    {
        MetricsObject.DestroyedAt = Class'DateTime'.static.Now(self);
    }

    if (ResupplyAttachment != none)
    {
        ResupplyAttachment.Destroy();
    }

    if (SRI != none)
    {
        SRI.OnSquadRallyPointDestroyed(self);
    }
}

// The squad leader can spawn immediately on the last spawn, provided they are
// not the only member of the squad.
simulated function bool CanPlayerSpawnImmediately(DHPlayer PC)
{
    return PC != none
        && PC.IsSquadLeader()
        && SpawnsRemaining == 1
        && PC.SquadReplicationInfo != none
        && PC.SquadReplicationInfo.GetMemberCount(PC.GetTeamNum(), PC.GetSquadIndex()) > 1;
}

// Rally points are more desirable than other spawn points.
simulated function int GetDesirability()
{
    return 4;
}

defaultproperties
{
    SpawnPointStyle="DHRallyPointButtonStyle"

    StaticMesh=StaticMesh'DH_Construction_stc.USA_backpack'
    DrawType=DT_StaticMesh
    TeamIndex=-1
    SquadIndex=-1
    RallyPointIndex=-1
    CreationSound=Sound'Inf_Player.Gibimpact'
    MapIconAttachmentClass=Class'DHMapIconAttachment_SpawnPoint_SquadRallyPoint'

    bCanBeEncroachedUpon=true
    EncroachmentRadiusInMeters=50
    EncroachmentPenaltyMax=30
    EncroachmentPenaltyBlockThreshold=15
    EncroachmentPenaltyOverrunThreshold=30
    EncroachmentSpawnTimePenalty=15
    EncroachmentEnemyCountMin=3
    EncroachmentPenaltyForgivenessPerSecond=5
    bCanEncroachmentOverrun=true

    InActiveObjectivePenaltySeconds=15
    IsExposedPenaltySeconds=15

    OverrunRadiusInMeters=15
    EstablishmentRadiusInMeters=25
    EstablishmentCounterThreshold=10
    OverrunMinimumTimeSeconds=15
    SpawnAccrualThreshold=30
    bHidden=false
    bCanSendAbandonmentWarningMessage=true
    bCombatSpawn=true
    SpawnRadius=60.0
    SpawnLocationOffset=(Z=52)
    SpawnProtectionTime=1.0
    SpawnKillProtectionTime=8.0
    bShouldTraceCheckSpawnLocations=true
    Health=150
    bShouldDelegateTimer=true
    bCanBeDamaged=true
    bBlockZeroExtentTraces=true
    bBlockNonZeroExtentTraces=false
    bBlockProjectiles=true
    bCollideActors=true
    bCollideWorld=false
    bBlockActors=true
    bBlockKarma=false

    // Attachments
    ResupplyAttachmentClass=Class'DHResupplyAttachment'
    ResupplyType=RT_Mortars
    ResupplyAttachmentCollisionRadius=300
    ResupplyAttachmentCollisionHeight=100
    ResupplyTime=30
}
