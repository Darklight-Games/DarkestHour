//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHConstruction extends Actor
    abstract
    dependson(DHConstructionTypes)
    placeable;

enum EConstructionErrorType
{
    ERROR_None,
    ERROR_Fatal, // Some fatal error occurred, usually a case of unexpected values
    ERROR_NoGround, // No solid ground was able to be found
    ERROR_TooSteep, // The ground slope exceeded the allowable maximum
    ERROR_InWater, // The construction is in water and the construction type disallows this
    ERROR_Restricted, // Construction overlaps a restriction volume
    ERROR_NoRoom, // No room to place this construction
    ERROR_NotOnTerrain, // Construction is not on terrain
    ERROR_TooCloseFriendly, // Too close to an identical friendly construction
    ERROR_TooCloseEnemy, // Too close to an identical enemy construction
    ERROR_InMinefield, // Cannot be in a minefield!
    ERROR_NearSpawnPoint, // Cannot be so close to a spawn point (or location hint)
    ERROR_Indoors, // Cannot be placed indoors
    ERROR_InObjective, // Cannot be placed inside an objective area
    ERROR_MaxActive, // Max active limit reached
    ERROR_NoSupplies, // Not within range of any supply caches
    ERROR_InsufficientSupply, // Not enough supplies to build this construction
    ERROR_BadSurface, // Cannot construct on this surface type
    ERROR_GroundTooHard, // This is used when something needs to snap to the terrain, but the engine's native trace functionality isn't cooperating!
    ERROR_RestrictedType, // Restricted construction type (can't build on this map!)
    ERROR_SquadTooSmall, // Not enough players in the squad!
    ERROR_PlayerBusy, // Player is in an undesirable state (e.g. MG deployed, crawling, prone transitioning or otherwise unable to switch weapons)
    ERROR_TooCloseToObjective, // Too close to an objective
    ERROR_TooCloseToEnemyObjective, // Too close to enemy controlled objective
    ERROR_MissingRequirement, // Not close enough to a required friendly construction
    ERROR_InDangerZone, // Cannot place this construction inside enemy territory.
    ERROR_Exhausted, // Your team cannot place any more of these this round.
    ERROR_SocketOccupied, // The construction socket is already occupied.
    ERROR_NoSquadmatesNearby, // There are no squad members within 50 meters
    ERROR_Custom, // Custom error type (provide an error message in OptionalString)
    ERROR_Other,
};

struct ConstructionError
{
    var EConstructionErrorType Type;
    var string CustomErrorString; // When Type is ERROR_Custom, this will contain the error string to be used.
    var int OptionalInteger;
    var Object OptionalObject;
    var string OptionalString;
};

enum ETeamOwner
{
    TEAM_Axis,
    TEAM_Allies,
    TEAM_Neutral,
};

// Tags for construction classes to signal their intended use to other systems (such as the socket system).
// This is superior to using class hierarchies as it is more flexible and has a low complexity overhead.
var array<DHConstructionTypes.EConstructionTag> ConstructionTags;

// Client state management
var name StateName;

var() ETeamOwner TeamOwner; // This enum is for the levelers' convenience only.
var bool bIsNeutral; // If true, this construction is neutral (can be built by either team)
var private int OldTeamIndex; // Used by the client to fire off an event when the team index changes.
var private int TeamIndex;

// Manager
var DHConstructionManager Manager;
var class<DHConstructionGroup> GroupClass;

// Placement
var float ProxyTraceDepthMeters; // The depth of the trace from the player's eye when determining the provisional proxy position.
var float ProxyTraceHeightMeters; // The height at which the proxy object will no longer snap to the ground.
var bool bShouldAlignToGround;
var bool bCanPlaceInWater;
var bool bCanPlaceIndoors;
var float IndoorsCeilingHeightInMeters;
var bool bCanOnlyPlaceOnTerrain;
var float GroundSlopeMaxInDegrees;
var bool bSnapRotation;
var int RotationSnapAngle;
var Rotator StartRotationMin;
var Rotator StartRotationMax;
var int LocalRotationRate;
var bool bCanPlaceInObjective;
var int SquadMemberCountMinimum; // The number of members you must have in your squad to create this.
var float ArcLengthTraceIntervalInMeters; // The arc-length interval, in meters, used when tracing "outwards" during placement to check for blocking objects.

var float ObjectiveDistanceMinMeters; // The minimum distance, in meters, that this construction must be placed away from all objectives.
var float EnemyObjectiveDistanceMinMeters; // The minimum distance, in meters, that this construction must be placed away from enemy objectives.
var bool bShouldSwitchToLastWeaponOnPlacement;
var bool bCanBePlacedInDangerZone;

struct ProximityRequirement
{
    var class<DHConstruction> ConstructionClass;
    var float DistanceMeters;
};

var array<ProximityRequirement> ProximityRequirements;

// Terrain placement
var bool bSnapToTerrain; // If true, the origin of the placement (prior to the PlacementOffset) will coincide with the nearest terrain vertex during placement.
var bool bPokesTerrain; // If true, terrain is poked when placed on terrain.
var bool bDidPokeTerrain;
var private int PokeTerrainRadius;
var private int PokeTerrainDepth;
var float TerrainScaleMax; // The maximum terrain scale allowable
var bool bLimitTerrainSurfaceTypes; // If true, only allow placement on terrain surfaces types in the SurfaceTypes array
var array<ESurfaceTypes> TerrainSurfaceTypes;

var private Vector PlacementOffset; // 3D offset in the proxy's local-space during placement
var Sound PlacementSound; // Sound to play when construction is first placed down
var float PlacementSoundRadius;
var float PlacementSoundVolume;
var class<Emitter> PlacementEmitterClass; // Emitter to spawn when the construction is first placed down

var float FloatToleranceInMeters; // The distance the construction is allowed to "float" off of the ground at any given point along its circumference
var float DuplicateFriendlyDistanceInMeters; // The distance required between identical constructions of the same type for FRIENDLY constructions.
var float DuplicateEnemyDistanceInMeters; // The distance required between identical constructions of the same type for ENEMY constructions.

var Vector ExplosionDamageTraceOffset; // Optimal location for tracing this actor when dealing explosive damage (relative to origin)

// Construction
var private int SupplyCost; // The amount of supply points this construction costs
var bool bDummyOnConstruction; // If true, this actor will be put into the "dummy" state after being fully constructed.
var int Progress; // The current count of progress
var int ProgressMax; // The amount of construction points required to be built
var bool bShouldRefundSuppliesOnTearDown;

// Stagnation
var bool bCanDieOfStagnation; // If true, this construction will automatically destroy if no progress has been made for the amount of seconds specified in StagnationLifespan
var float StagnationLifespan;

// Tear-down
var bool bCanBeTornDownWhenConstructed; // Whether or not players can tear down the construction after it has been constructed.
var bool bCanBeTornDownByFriendlies; // Whether or not friendly players can tear down the construction (e.g. to stop griefing of important constructions)
var bool bBreakOnTearDown; // If true, the construction breaks when torn down
var float TearDownProgress;
var float TakeDownProgressInterval;

// Broken
var float BrokenLifespan; // How long does the actor stay around after it's been killed?
var StaticMesh BrokenStaticMesh; // Static mesh to use when the construction is broken
var array<Sound> BrokenSounds; // Sounds to play (one chosen at random) when the construction is broken
var float BrokenSoundRadius;
var float BrokenSoundVolume;
var float BrokenSoundPitch;
var class<Emitter> BrokenEmitterClass; // Emitter to spawn when the construction is broken

// Damage
struct DamageTypeScale
{
    var class<DamageType> DamageType;
    var float Scale;
};

var int MinDamagetoHurt; // The minimum amount of damage required to actually harm the construction
var array<DamageTypeScale> DamageTypeScales;
var array<class<DamageType> > HarmfulDamageTypes;
var float FriendlyFireDamageScale; // Set to 0.0 to disable friendly fire damage

// Impact Damage
var bool bCanTakeImpactDamage;
var class<DamageType> ImpactDamageType;
var float ImpactDamageModifier;
var float LastImpactTimeSeconds;

// Tattered
var int TatteredHealthThreshold; // The health below which the construction is considered "tattered". -1 for no tattering
var StaticMesh TatteredStaticMesh;

// Cut
var float CutDuration; // How long it takes to cut this construction (e.g., with wire cutters).
var StaticMesh CutStaticMesh; // Static mesh to display when cut
var Sound CutSound;
var float CutSoundVolume;
var float CutSoundRadius;

// Health
var private int Health;
var int HealthMax;

// Menu
var localized string MenuName;
var Material MenuIcon;
var localized string MenuDescription;

// Level Info
var DH_LevelInfo LevelInfo;

// Staging
struct Stage
{
    var int Progress; // The progress level at which this stage is used.
    var StaticMesh StaticMesh; // This can be overridden in GetStaticMesh
    var Sound Sound;
    var Emitter Emitter;
};

var int StageIndex;
var array<Stage> Stages;

// Mantling
var bool bCanBeMantled;

// Squad rally points
var bool bShouldBlockSquadRallyPoints;

// Delayed damage
var int DelayedDamage;
var class<DamageType> DelayedDamageType;

// When true, this construction will automatically be put this into the
// Constructed state if it was placed via the SDK.
var bool bShouldAutoConstruct;

// Whether or not this construction has been fully constructed before.
// Used to make sure not to send duplicate events.
var bool bHasBeenConstructed;

var localized string ConstructionVerb; // eg. dig, emplace, build etc.

// Scoring
var DHPlayer InstigatorController;
var int CompletionPointValue;

// Artillery
var bool bIsArtillery;

// Construction Sockets
struct SConstructionSocket
{
    var Vector Location;
    var Rotator Rotation;
    var DHConstructionSocketParameters Parameters;
};

var array<SConstructionSocket> Sockets;
var array<DHConstructionSocket> SocketActors;

// Cached values that are calculated only when needed (e.g., when any of the user-editable properties change such as variant or skin)
struct RuntimeData
{
    var string MenuName; // The name to display on the interface.
    var bool bHasVariants; // If true, this construction has variants (e.g., an AT gun with a different mount)
    var bool bHasSkins; // If true, this construction has skins for the selected variant.
};

// Variant & Skin Index
var int VariantIndex;
var int SkinIndex;

// When true, this construction is "active" and counts towards the owning team's active limit.
var private bool bIsActive;

// The team whose construction limits this construction counts against while active.
// This can differ from TeamIndex for neutral constructions.
var private int ActiveTeamIndex;

// Debugging

// If true, this construction can only be placed in single player mode.
// Used to prevent players from placing constructions that are not yet ready for multiplayer.
var bool bSinglePlayerOnly;

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        TeamIndex, StateName;
}

// Modify this to have this construction be a proxy for another construction
// based on the context (e.g., the player's faction)
static function class<DHConstruction> GetConstructionClass(DHActorProxy.Context Context)
{
    return default.Class;
}

// Returns true if this class stands in for a different construction class in this context.
static function bool IsProxyClass(DHActorProxy.Context Context)
{
    return GetConstructionClass(Context) != default.Class;
}

// Event and state query stubs, overridden by subclasses and states.
simulated function OnPlaced();
simulated function OnConstructed();
function OnStageIndexChanged(int OldIndex);
simulated function OnTeamIndexChanged();
function OnProgressChanged(Pawn InstigatedBy);
function OnHealthChanged();
simulated function bool IsBroken();
simulated function bool IsConstructed();
simulated function bool IsTattered();
simulated function bool CanBeBuilt();
simulated function bool CanBeCut();
simulated function bool IsDummy();

// Returns the team that owns this construction.
final simulated function int GetTeamIndex()
{
    return TeamIndex;
}

// Sets the team that owns this construction and replicates the change.
final function SetTeamIndex(int NewTeamIndex)
{
    TeamIndex = NewTeamIndex;
    OnTeamIndexChanged();
    NetUpdateTime = Level.TimeSeconds - 1.0;
}

// Return a reliable location for tracing this actor by explosives, as tracing
// origin can fail unexpectedly (for example, if it's sunk under the terrain)
simulated function Vector GetExplosiveDamageTraceLocation()
{
    return Location + (ExplosionDamageTraceOffset >> Rotation);
}

// Advances the construction progress by one step.
function IncrementProgress(Pawn InstigatedBy)
{
    Progress += 1;
    OnProgressChanged(InstigatedBy);
}

// Registers this construction with the construction manager.
simulated function PostBeginPlay()
{
    super.PostBeginPlay();

    SetCollisionSize(0.0, 0.0);

    Disable('Tick');

    LevelInfo = Class'DH_LevelInfo'.static.GetInstance(Level);
    Manager = Class'DHConstructionManager'.static.GetInstance(Level);

    if (Role == ROLE_Authority)
    {
        SetTeamIndex(int(TeamOwner));
        Health = HealthMax;
    }

    if (Manager != none)
    {
        Manager.Register(self);
    }
    else
    {
        Warn("Unable to find construction manager!");
    }
}

// Spawns any socket actors that are not already spawned.
function SpawnConstructionSockets()
{
    local int i;
    local DHConstructionSocket Socket;

    if (Role != ROLE_Authority)
    {
        return;
    }

    for (i = 0; i < Sockets.Length; ++i)
    {
        if (i < SocketActors.Length && SocketActors[i] != none)
        {
            // Socket actor is already spawned.
            continue;
        }

        Socket = Spawn(Class'DHConstructionSocket', self);

        if (Socket == none)
        {
            Warn("Failed to spawn construction socket" @ i @ "for" @ self);
            continue;
        }

        Socket.Setup(Sockets[i].Parameters);
        Socket.SetBase(self);
        Socket.SetRelativeLocation(Sockets[i].Location);
        Socket.SetRelativeRotation(Sockets[i].Rotation);

        SocketActors[i] = Socket;
    }
}

// Destroys all socket actors.
simulated function DestroyConstructionSockets()
{
    local int i;

    for (i = 0; i < SocketActors.Length; ++i)
    {
        if (SocketActors[i] != none)
        {
            SocketActors[i].Destroy();
        }
    }

    SocketActors.Length = 0;
}

// Returns true if this construction counts towards its team's active limit.
function bool IsActive()
{
    return bIsActive;
}

// Called when this construction is placed by a player to update the active and remaining counts.
function Activate(int InstigatorTeamIndex)
{
    local DHGameReplicationInfo GRI;
    local int ConstructionIndex;

    if (bIsActive)
    {
        return;
    }

    if (!IsPlacedByPlayer())
    {
        Warn("Activate call was attempted on a non-player placed construction!");
        return;
    }

    GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    ConstructionIndex = GRI.GetTeamConstructionIndex(InstigatorTeamIndex, Class);

    if (ConstructionIndex != -1)
    {
        // Decrement the remaining count of this construction type.
        GRI.Constructions[ConstructionIndex].Remaining = Max(
            0,
            int(GRI.Constructions[ConstructionIndex].Remaining) - 1
            );
        GRI.Constructions[ConstructionIndex].Active += 1;
    }

    ActiveTeamIndex = InstigatorTeamIndex;
    bIsActive = true;
}

// Called when this construction is torn down, broken or destroyed.
// `bInstigatorIsFriendly` indicates if this deactivation was caused by friendly action,
// used to determine if the Remaining count should be incremented.
function Deactivate(optional bool bInstigatorIsFriendly)
{
    local DHGameReplicationInfo GRI;
    local int ConstructionIndex;

    if (Role != ROLE_Authority)
    {
        // Only the server can deactivate constructions.
        return;
    }

    if (!bIsActive)
    {
        // We are not active, so we can't deactivate.
        return;
    }

    if (!IsPlacedByPlayer())
    {
        // We don't care about non-player placed constructions.
        return;
    }

    GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    ConstructionIndex = GRI.GetTeamConstructionIndex(ActiveTeamIndex, Class);

    if (ConstructionIndex != -1)
    {
        // Decrement the active count of this construction type.
        GRI.Constructions[ConstructionIndex].Active = Max(0, int(GRI.Constructions[ConstructionIndex].Active) - 1);

        if (bInstigatorIsFriendly)
        {
            // Instigator is friendly, so increment the remaining count (i.e., put it back in the pool).
            GRI.Constructions[ConstructionIndex].Remaining += 1;
        }
    }

    bIsActive = false;
}

// Called when this construction is spawned by a player
function OnSpawnedByPlayer(DHPlayer PC)
{
    if (PC == none)
    {
        return;
    }

    Activate(PC.GetTeamNum());
}

// Terrain poking is wacky. Here's a few things you should know before using
// this system. First off, it's incredibly finicky. For starts, if the Radius
// is too low, it decreases the chance of a PokeTerrain success. Secondly,
// for some reason, non-zero PlacementOffset values play havoc with the ability
// to successfully poke the terrain. Even when it should realistically have no
// effect whatsoever. Additionally, in order to ensure that the Terrain can be
// reliably poked, it's recommended to have the TerrainInfo's Location be at
// world origin, or it increases the likelihood of failure (or in some cases,
// makes it impossible!)
simulated function PokeTerrain(float Radius, float Depth)
{
    local TerrainInfo TI;
    local Vector HitLocation, HitNormal, TraceEnd, TraceStart, MyPlacementOffset;

    MyPlacementOffset = GetPlacementOffset(GetContext());

    // Trace to get the terrain height at this location.
    TraceStart = Location - MyPlacementOffset;
    TraceStart.Z += 1000.0;

    TraceEnd = Location - MyPlacementOffset;
    TraceEnd.Z -= 1000.0;

    foreach TraceActors(Class'TerrainInfo', TI, HitLocation, HitNormal, TraceEnd, TraceStart)
    {
        if (TI != none)
        {
            // HACK: There is a terrible bug on Mac/Linux platforms where having a
            // larger poke radius causes the terrain to be poked excessively.
            // This little trick fixes the problem, even if it doesn't look
            // as nice!
            if (PlatformIsMacOS() || PlatformIsUnix())
            {
                Radius = 1.0;
            }

            TI.PokeTerrain(HitLocation, Radius, Depth);
        }
    }
}

// A dummy state, use this when you want this actor to stay around but be
// completely uninteractive with the world. Useful if you want another actor to
// govern the lifetime of this actor, for example.
simulated state Dummy
{
    simulated function BeginState()
    {
        super.BeginState();

        DestroyConstructionSockets();
    }

    simulated function bool IsDummy()
    {
        return true;
    }

    // Take no damage.
    function TakeDamage(
        int Damage,
        Pawn EventInstigator,
        Vector HitLocation,
        Vector Momentum,
        class<DamageType> DamageType,
        optional int HitIndex
        );

Begin:
    if (Role == ROLE_Authority)
    {
        StateName = GetStateName();
        SetCollision(false, false, false);
        SetDrawType(DT_None);
        NetUpdateTime = Level.TimeSeconds - 1.0;
    }
}

// Un-pokes the terrain, cleans up sockets and releases this construction's active count.
simulated event Destroyed()
{
    if (Manager != none)
    {
        Manager.Unregister(self);
    }

    if (bPokesTerrain && bDidPokeTerrain)
    {
        // NOTE: This attempts to "unpoke" the terrain, if it was poked upon
        // construction. Unfortunately, this seems to have a less than 100%
        // success rate due to some underlying bug in the native PokeTerrain
        // functionality.
        GetTerrainPokeParameters(PokeTerrainRadius, PokeTerrainDepth);

        PokeTerrain(PokeTerrainRadius, -PokeTerrainDepth);
    }

    DestroyConstructionSockets();

    Deactivate(false);

    super.Destroyed();
}

// Returns the supply attachments of the given team that are touching this construction.
function array<DHConstructionSupplyAttachment> GetTouchingSupplyAttachments(int TargetTeamIndex)
{
    local array<DHConstructionSupplyAttachment> Attachments;
    local DHConstructionSupplyAttachment Attachment;

    foreach DynamicActors(Class'DHConstructionSupplyAttachment', Attachment)
    {
        if (Attachment.IsTouchingActor(self) && Attachment.GetTeamIndex() == TargetTeamIndex)
        {
            Attachments[Attachments.Length] = Attachment;
        }
    }

    return Attachments;
}

// Returns the number of supply points that were refunded.
function int RefundSupplies(Pawn Instigator)
{
    local int i;
    local int MySupplyCost;
    local int SuppliesToRefund, SuppliesRefunded;
    local array<DHConstructionSupplyAttachment> Attachments;
    local UComparator AttachmentComparator;

    if (Instigator == none)
    {
        return 0;
    }

    MySupplyCost = GetSupplyCost(GetContext());

    if (IsPlacedByPlayer() && (TeamIndex == NEUTRAL_TEAM_INDEX || TeamIndex == Instigator.GetTeamNum()))
    {
        // Sort the supply attachments by priority.
        Attachments = GetTouchingSupplyAttachments(Instigator.GetTeamNum());
        AttachmentComparator = new Class'UComparator';
        AttachmentComparator.CompareFunction = Class'DHConstructionSupplyAttachment'.static.CompareFunction;
        Class'USort'.static.Sort(Attachments, AttachmentComparator);

        // Refund supplies to the touching supply attachments.
        for (i = 0; i < Attachments.Length && MySupplyCost > 0; ++i)
        {
            SuppliesToRefund = Min(MySupplyCost, Attachments[i].SupplyCountMax - Attachments[i].GetSupplyCount());
            Attachments[i].SetSupplyCount(Attachments[i].GetSupplyCount() + SuppliesToRefund);
            SuppliesRefunded += SuppliesToRefund;
            MySupplyCost -= SuppliesToRefund;
        }
    }

    return SuppliesRefunded;
}

// Removes this construction, refunding supplies and returning it to the pool when torn down by a friendly.
function TearDown(Pawn Instigator)
{
    local int SuppliesRefunded;

    if (bShouldRefundSuppliesOnTearDown)
    {
        SuppliesRefunded = RefundSupplies(Instigator);

        if (Instigator != none && SuppliesRefunded > 0)
        {
            // Send a message to the instigating player about the amount of supplies that were refunded.
            Instigator.ReceiveLocalizedMessage(
                Class'DHSupplyMessage',
                Class'UInteger'.static.FromShorts(7, SuppliesRefunded)
                );
        }
    }

    if (IsPlacedByPlayer())
    {
        if (Instigator != none && Instigator.GetTeamNum() == ActiveTeamIndex)
        {
            // Deactivate with friendly instigator (i.e., put the construction back in the remaining pool).
            Deactivate(true);
        }

        Destroy();
    }
    else
    {
        // This construction was placed in the editor, so go to the
        // dummy state.
        GotoState('Dummy');
    }
}

auto simulated state Constructing
{
    simulated function BeginState()
    {
        // Client
        if (Level.NetMode != NM_DedicatedServer)
        {
            if (PlacementEmitterClass != none)
            {
                Spawn(PlacementEmitterClass);
            }

            if (PlacementSound != none)
            {
                PlaySound(PlacementSound, SLOT_Misc, PlacementSoundVolume,, PlacementSoundRadius,, true);
            }
        }
    }

    simulated function bool CanBeBuilt()
    {
        return true;
    }

    function TakeTearDownDamage(Pawn InstigatedBy)
    {
        Progress -= 1;
        OnProgressChanged(InstigatedBy);
    }

    function OnProgressChanged(Pawn InstigatedBy)
    {
        local int i;
        local int OldStageIndex;

        // Mapper-placed constructions must not expire, otherwise they cannot be restored on reset.
        if (bCanDieOfStagnation && IsPlacedByPlayer())
        {
            Lifespan = StagnationLifespan;
        }

        if (Progress < 0)
        {
            TearDown(InstigatedBy);
        }
        else if (Progress >= ProgressMax)
        {
            GotoState('Constructed');
        }
        else
        {
            for (i = Stages.Length - 1; i >= 0; --i)
            {
                if (Progress >= Stages[i].Progress)
                {
                    if (StageIndex != i)
                    {
                        OldStageIndex = StageIndex;
                        StageIndex = i;
                        OnStageIndexChanged(OldStageIndex);
                        UpdateAppearance();
                        NetUpdateTime = Level.TimeSeconds - 1.0;
                    }

                    break;
                }
            }
        }
    }

Begin:
    if (Role == ROLE_Authority)
    {
        // When placed in the SDK, the Owner will be none. Constructions placed this way,
        // or any construction when debugging, are constructed instantly.
        if ((Owner == none && bShouldAutoConstruct)
            || (DarkestHourGame(Level.Game) != none && DarkestHourGame(Level.Game).bDebugConstructions))
        {
            bShouldAutoConstruct = false;
            Progress = ProgressMax;
        }

        // Reset the draw type to static mesh (this is to undo the Dummy state
        // setting the draw type to none).
        SetDrawType(DT_StaticMesh);

        StateName = GetStateName();

        if (default.Stages.Length == 0)
        {
            // There are no intermediate stages, so put the construction immediately
            // into the fully constructed state.
            Progress = ProgressMax;
        }

        OnProgressChanged(none);
    }
}

// Returns true if this construction was placed by a player rather than in the editor.
simulated function bool IsPlacedByPlayer()
{
    // Dynamically placed actors are owned by the LevelInfo. If it was placed
    // in-editor, it will not have an owner. This is a nice implicit way of
    // knowing if something was created in-editor or not.
    return Owner != none;
}

simulated state Constructed
{
    simulated function BeginState()
    {
        local DarkestHourGame G;

        if (Role == ROLE_Authority)
        {
            // Reset lifespan so that we don't die of stagnation.
            Lifespan = 0;

            if (!bHasBeenConstructed)
            {
                G = DarkestHourGame(Level.Game);

                if (G != none && G.Metrics != none && G.GameReplicationInfo != none)
                {
                    G.Metrics.OnConstructionBuilt(self, G.GameReplicationInfo.ElapsedTime - G.RoundStartTime);
                }

                if (InstigatorController != none)
                {
                    InstigatorController.ReceiveScoreEvent(
                        Class'DHScoreEvent_ConstructionCompleted'.static.Create(Class)
                        );
                }

                bHasBeenConstructed = true;
            }

            if (bDummyOnConstruction)
            {
                GotoState('Dummy');
            }
            else
            {
                StageIndex = default.StageIndex;
                TearDownProgress = 0;
                UpdateAppearance();
                SpawnConstructionSockets();
                StateName = GetStateName();
                NetUpdateTime = Level.TimeSeconds - 1.0;
            }
        }

        // Only poke the terrain once, since it is only un-poked once when destroyed.
        if (bPokesTerrain && !bDidPokeTerrain)
        {
            GetTerrainPokeParameters(PokeTerrainRadius, PokeTerrainDepth);
            PokeTerrain(PokeTerrainRadius, PokeTerrainDepth);

            bDidPokeTerrain = true;
        }

        OnConstructed();
    }

    function KImpact(Actor Other, Vector Pos, Vector ImpactVel, Vector ImpactNorm)
    {
        local float Momentum;
        local int Damage;
        local Pawn P;

        if (Level.TimeSeconds - LastImpactTimeSeconds >= 1.0) // TODO: magic number
        {
            LastImpactTimeSeconds = Level.TimeSeconds;

            if (bCanTakeImpactDamage && Role == ROLE_Authority)
            {
                Momentum = Other.KGetMass() * VSize(ImpactVel);
                Damage = int(Momentum * ImpactDamageModifier);
                P = Pawn(Other);

                if (P != none && GetTeamIndex() != -1 && P.GetTeamNum() == GetTeamIndex())
                {
                    Damage *= FriendlyFireDamageScale;
                }

                if (Damage > 0)
                {
                    DelayedDamage = Damage;
                    DelayedDamageType = ImpactDamageType;
                    GotoState(GetStateName(), 'DelayedDamage');
                }
            }
        }
    }

    simulated function bool IsConstructed()
    {
        return true;
    }

    function TakeTearDownDamage(Pawn InstigatedBy)
    {
        TearDownProgress += TakeDownProgressInterval;

        if (TearDownProgress >= ProgressMax)
        {
            // If the construction has no stages or is cut, then destroy it.
            if (default.Stages.Length == 0 || StaticMesh == CutStaticMesh)
            {
                if (IsPlacedByPlayer())
                {
                    Destroy();
                }
                else
                {
                    // Keep mapper-placed constructions around so they can be restored on reset.
                    GotoState('Dummy');
                }
            }
            else if (bBreakOnTearDown)
            {
                BreakMe();
            }
            else
            {
                Progress = ProgressMax - 1;
                GotoState('Constructing');
            }
        }
    }

    function OnHealthChanged()
    {
        local StaticMesh NewStaticMesh;

        if (TatteredHealthThreshold != -1)
        {
            if (Health <= TatteredHealthThreshold)
            {
                NewStaticMesh = GetTatteredStaticMesh();

                if (NewStaticMesh == none)
                {
                    Warn("No tattered static mesh found!");
                }
                else
                {
                    SetStaticMesh(NewStaticMesh);
                    NetUpdateTime = Level.TimeSeconds - 1.0;
                }
            }
        }
    }

    simulated function bool CanTakeTearDownDamageFromPawn(Pawn P, optional bool bShouldSendErrorMessage)
    {
        return bCanBeTornDownWhenConstructed
            && (bCanBeTornDownByFriendlies || (P != none && P.GetTeamNum() != TeamIndex));
    }

    // This is required because we cannot call TakeDamage within the KImpact
    // function, because down the line it disables karma collision after going into
    // the broken state, causing a crash in native code. Delaying the damage until
    // the next frame works to avoid the crash!
DelayedDamage:
    Sleep(0.1);
    TakeDamage(DelayedDamage, none, vect(0, 0, 0), vect(0, 0, 0), DelayedDamageType);
}

simulated state Cut extends Constructed
{
    simulated function BeginState()
    {
        // Server
        if (Role == ROLE_Authority)
        {
            TearDownProgress = ProgressMax - (ProgressMax * TakeDownProgressInterval);
            SetStaticMesh(CutStaticMesh);
            StateName = GetStateName();
            NetUpdateTime = Level.TimeSeconds - 1.0;
        }

        // Client
        if (Level.NetMode != NM_DedicatedServer)
        {
            if (CutSound != none)
            {
                PlaySound(CutSound, SLOT_Misc, CutSoundVolume,, CutSoundRadius,, true);
            }
        }
    }
}

// Override this for additional functionality when construction breaks.
simulated function OnBroken();

simulated state Broken
{
    simulated function BeginState()
    {
        if (Role == ROLE_Authority)
        {
            UpdateAppearance();
            StateName = GetStateName();
            SetTimer(BrokenLifespan, false);
            NetUpdateTime = Level.TimeSeconds - 1.0;
        }

        if (Level.NetMode != NM_DedicatedServer)
        {
            if (BrokenEmitterClass != none)
            {
                Spawn(BrokenEmitterClass, self,, Location, Rotation);
            }

            if (BrokenSounds.Length > 0)
            {
                PlaySound(
                    BrokenSounds[Rand(BrokenSounds.Length)],, BrokenSoundVolume,, BrokenSoundRadius, BrokenSoundPitch,
                    true
                    );
            }
        }

        if (Role == ROLE_Authority)
        {
            Deactivate(false);
        }

        OnBroken();
    }

    // Do nothing, since we're broken already!
    event TakeDamage(
        int Damage,
        Pawn EventInstigator,
        Vector HitLocation,
        Vector Momentum,
        class<DamageType> DamageType,
        optional int HitIndex
        );

    simulated function bool IsBroken()
    {
        return true;
    }

    simulated function Timer()
    {
        if (Role == ROLE_Authority)
        {
            if (Owner == none)
            {
                GotoState('Dummy');
            }
            else
            {
                Destroy();
            }
        }
    }
}

// Updates the static mesh and collision to match the current state.
function UpdateAppearance()
{
    if (IsConstructed())
    {
        SetStaticMesh(static.GetConstructedStaticMesh(GetContext()));
        SetCollision(true, true, true);
        KSetBlockKarma(true);
    }
    else if (IsBroken())
    {
        SetStaticMesh(GetBrokenStaticMesh());
        SetCollision(false, false, false);
        KSetBlockKarma(false);
    }
    else
    {
        SetStaticMesh(GetStageStaticMesh(StageIndex));
        SetCollision(true, true, true);
        KSetBlockKarma(false);
    }
}

// Returns the static mesh to use when the construction is tattered.
function StaticMesh GetTatteredStaticMesh()
{
    return default.TatteredStaticMesh;
}

// Returns the static mesh to use when the construction is fully constructed.
static function StaticMesh GetConstructedStaticMesh(DHActorProxy.Context Context)
{
    return default.StaticMesh;
}

// Returns the static mesh to use when the construction is broken.
function StaticMesh GetBrokenStaticMesh()
{
    return default.BrokenStaticMesh;
}

// Returns the static mesh for the given construction stage.
function StaticMesh GetStageStaticMesh(int TargetStageIndex)
{
    if (TargetStageIndex < 0 || TargetStageIndex >= default.Stages.Length)
    {
        return default.StaticMesh;
    }
    else
    {
        return default.Stages[TargetStageIndex].StaticMesh;
    }
}

// Returns the name to display in the construction menu.
static function string GetMenuName(DHActorProxy.Context Context)
{
    return default.MenuName;
}

// Returns the icon to display in the construction menu.
static function Material GetMenuIcon(DHActorProxy.Context Context)
{
    return default.MenuIcon;
}

// Returns the number of supplies required to place this construction.
simulated static function int GetSupplyCost(DHActorProxy.Context Context)
{
    return default.SupplyCost;
}

// Outputs the collision size to use for this construction.
static function GetCollisionSize(DHActorProxy.Context Context, out float NewRadius, out float NewHeight)
{
    NewRadius = default.CollisionRadius;
    NewHeight = default.CollisionHeight;
}

// Returns true if this construction should be listed in the player's construction menu.
static function bool ShouldShowOnMenu(DHActorProxy.Context Context)
{
    local DHPlayerReplicationInfo PRI;

    if (Context.PlayerController == none)
    {
        return false;
    }

    PRI = DHPlayerReplicationInfo(Context.PlayerController.PlayerReplicationInfo);

    if (default.bSinglePlayerOnly && (Context.LevelInfo != none && Context.LevelInfo.Level.NetMode != NM_Standalone))
    {
        return false;
    }

    // If this type is restricted by the level, don't show it on the menu.
    if (IsConstructionRestricted(Context))
    {
        return false;
    }

    // Only show constructions the player is allowed to place
    if (PRI != none)
    {
        return IsPlaceableByPlayer(PRI);
    }
    else
    {
        return false;
    }
}

// Returns true if the player is allowed to place this construction.
static function bool IsPlaceableByPlayer(DHPlayerReplicationInfo PRI)
{
    return PRI.IsSLorASL();
}

// Returns true if the level restricts this construction type.
static function bool IsConstructionRestricted(DHActorProxy.Context Context)
{
    if (Context.LevelInfo != none && Context.LevelInfo.IsConstructionRestricted(default.Class))
    {
        return true;
    }

    return false;
}

// This function is used for determining if a player is able to build this type
// of construction. You can override this if you want to have a team or
// role-specific constructions, for example.
static function ConstructionError GetPlayerError(DHActorProxy.Context Context)
{
    local DHPawn P;
    local DHConstructionManager CM;
    local DHPlayerReplicationInfo PRI;
    local DHSquadReplicationInfo SRI;
    local ConstructionError E;
    local DHGameReplicationInfo GRI;
    local int MaxActive;

    if (Context.PlayerController == none || Context.LevelInfo == none)
    {
        E.Type = ERROR_Fatal;
        return E;
    }

    if (IsConstructionRestricted(Context))
    {
        E.Type = ERROR_RestrictedType;
        return E;
    }

    P = DHPawn(Context.PlayerController.Pawn);

    if (P == none)
    {
        E.Type = ERROR_Fatal;
        return E;
    }

    if (!P.CanSwitchWeapon())
    {
        E.Type = ERROR_PlayerBusy;
        return E;
    }

    CM = Class'DHConstructionManager'.static.GetInstance(P.Level);

    if (CM == none)
    {
        E.Type = ERROR_Fatal;
        return E;
    }

    SRI = Context.PlayerController.SquadReplicationInfo;
    PRI = DHPlayerReplicationInfo(P.PlayerReplicationInfo);
    GRI = DHGameReplicationInfo(Context.PlayerController.GameReplicationInfo);

    if (PRI == none || SRI == none || GRI == none || !IsPlaceableByPlayer(PRI))
    {
        E.Type = ERROR_Fatal;
        return E;
    }

    MaxActive = Context.LevelInfo.GetConstructionMaxActive(Context.TeamIndex, default.Class);

    if (MaxActive >= 0 && GRI.GetTeamConstructionActive(Context.TeamIndex, default.Class) >= MaxActive)
    {
        E.Type = ERROR_MaxActive;
        E.OptionalInteger = MaxActive;
        return E;
    }

    if (P.Level.NetMode != NM_Standalone
        && !PRI.bAdmin
        && SRI.GetMemberCount(Context.TeamIndex, PRI.SquadIndex) < default.SquadMemberCountMinimum)
    {
        E.Type = ERROR_SquadTooSmall;
        E.OptionalInteger = default.SquadMemberCountMinimum;
        return E;
    }

    if (!P.CanPlaceConstruction())
    {
        E.Type = ERROR_NoSquadmatesNearby;
        return E;
    }

    if (static.GetSupplyCost(Context) > 0 && P.TouchingSupplyCount < static.GetSupplyCost(Context))
    {
        E.Type = ERROR_InsufficientSupply;
        return E;
    }

    if (!GRI.HasTeamConstructionRemaining(Context.TeamIndex, default.Class))
    {
        E.Type = ERROR_Exhausted;
        return E;
    }

    return E;
}

// Destroys player-placed constructions and rebuilds editor-placed ones.
simulated function Reset()
{
    if (Role == ROLE_Authority)
    {
        if (ShouldDestroyOnReset())
        {
            Destroy();
        }
        else
        {
            Health = HealthMax;
            bShouldAutoConstruct = true;
            GotoState('Constructing');
        }
    }
}

// Override to set a new proxy appearance if you require something more
// complex than a simple static mesh.
static function UpdateProxy(DHActorProxy CP)
{
    local int i;
    local array<Material> StaticMeshSkins;

    CP.SetDrawType(DT_StaticMesh);
    CP.SetStaticMesh(GetProxyStaticMesh(CP.GetContext()));

    StaticMeshSkins = (new Class'UStaticMesh').FindStaticMeshSkins(CP.StaticMesh);

    for (i = 0; i < StaticMeshSkins.Length; ++i)
    {
        CP.Skins[i] = CP.CreateProxyMaterial(StaticMeshSkins[i]);
    }
}

// Override to output if the construction class has variants or skins.
static function RuntimeData CreateProxyRuntimeData(DHConstructionProxy CP)
{
    local RuntimeData RuntimeData;

    RuntimeData.MenuName = GetMenuName(CP.GetContext());

    return RuntimeData;
}

// Override to return the default skin index for the selected variant.
static function int GetDefaultSkinIndexForVariant(DHActorProxy.Context Context, int VariantIndex);

// Returns the static mesh to use for the placement proxy.
static function StaticMesh GetProxyStaticMesh(DHActorProxy.Context Context)
{
    return static.GetConstructedStaticMesh(Context);
}

// Returns the local-space offset to apply during placement.
static function Vector GetPlacementOffset(DHActorProxy.Context Context)
{
    return default.PlacementOffset;
}

//==============================================================================
// DAMAGE
//==============================================================================

// Returns true if the given damage type can harm this construction.
function bool ShouldTakeDamageFromDamageType(class<DamageType> DamageType)
{
    local int i;

    if (bCanTakeImpactDamage && DamageType == ImpactDamageType)
    {
        return true;
    }

    for (i = 0; i < HarmfulDamageTypes.Length; ++i)
    {
        if (DamageType == HarmfulDamageTypes[i] || ClassIsChildOf(DamageType, HarmfulDamageTypes[i]))
        {
            return true;
        }
    }

    return false;
}

// Returns true if the given pawn is allowed to tear down this construction.
simulated function bool CanTakeTearDownDamageFromPawn(Pawn P, optional bool bShouldSendErrorMessage)
{
    return true;
}

// Overridden by constructions that can be cut or torn down.
function CutConstruction(Pawn InstigatedBy);
function TakeTearDownDamage(Pawn InstigatedBy);

// Applies tear-down damage from shovels and regular damage from harmful damage types.
function TakeDamage(
    int Damage,
    Pawn InstigatedBy,
    Vector Hitlocation,
    Vector Momentum,
    class<DamageType> DamageType,
    optional int HitIndex
    )
{
    local class<DamageType> TearDownDamageType;

    TearDownDamageType = class<DamageType>(DynamicLoadObject("DH_Equipment.DHShovelBashDamageType", Class'class'));

    if (DamageType != none
        && DamageType.static.ClassIsChildOf(DamageType, TearDownDamageType)
        && CanTakeTearDownDamageFromPawn(InstigatedBy, true))
    {
        TakeTearDownDamage(InstigatedBy);
        return;
    }

    if (bCanBeDamaged && ShouldTakeDamageFromDamageType(DamageType))
    {
        Damage = GetScaledDamage(DamageType, Damage);

        if (InstigatedBy != none && InstigatedBy.GetTeamNum() == TeamIndex)
        {
            Damage *= FriendlyFireDamageScale;
        }

        if (Damage >= MinDamagetoHurt)
        {
            Health -= Damage;

            OnHealthChanged();

            if (Health <= 0)
            {
                BreakMe();
            }
        }
    }
}

// Returns the damage scaled by the first matching entry in DamageTypeScales.
function int GetScaledDamage(class<DamageType> DamageType, int Damage)
{
    local int i;

    for (i = 0; i < DamageTypeScales.Length; ++i)
    {
        if (DamageType == DamageTypeScales[i].DamageType || ClassIsChildOf(DamageType, DamageTypeScales[i].DamageType))
        {
            return Damage * DamageTypeScales[i].Scale;
        }
    }

    return Damage;
}

// Syncs the client's state and team with replicated values.
simulated function PostNetReceive()
{
    super.PostNetReceive();

    if (StateName != GetStateName())
    {
        GotoState(StateName);
    }

    if (TeamIndex != OldTeamIndex)
    {
        OnTeamIndexChanged();

        OldTeamIndex = TeamIndex;
    }
}

// Puts the construction into the broken state.
function BreakMe()
{
    if (!IsBroken())
    {
        GotoState('Broken');
    }
}

// Returns true if this construction should be destroyed when the round is reset.
simulated function bool ShouldDestroyOnReset()
{
    return IsPlacedByPlayer();
}

// Outputs the radius and depth to use when poking the terrain.
simulated function GetTerrainPokeParameters(out int Radius, out int Depth)
{
    Radius = default.PokeTerrainRadius;
    Depth = default.PokeTerrainDepth;
}

// Returns a context describing this construction.
simulated function DHActorProxy.Context GetContext()
{
    local DHActorProxy.Context Context;

    Context.TeamIndex = GetTeamIndex();
    Context.LevelInfo = LevelInfo;
    Context.GroundActor = Owner;
    Context.VariantIndex = VariantIndex;
    Context.SkinIndex = SkinIndex;

    return Context;
}

// Returns a context describing the given player.
static function DHActorProxy.Context ContextFromPlayerController(DHPlayer PC)
{
    local DHActorProxy.Context Context;

    if (PC != none)
    {
        Context.TeamIndex = PC.GetTeamNum();
        Context.LevelInfo = Class'DH_LevelInfo'.static.GetInstance(PC.Level);
        Context.PlayerController = PC;
    }

    return Context;
}

// This is used to return a custom error that is class specific for specialized
// placement logic. By default this simply returns no error.
static function DHConstruction.ConstructionError GetCustomProxyError(DHConstructionProxy P)
{
    local DHConstruction.ConstructionError E;

    return E;
}

// Returns true if this construction is an artillery piece.
static function bool IsArtillery()
{
    return default.bIsArtillery;
}

// Returns true if this construction class has the given tag.
static function bool HasConstructionTag(DHConstructionTypes.EConstructionTag Tag)
{
    local int i;

    for (i = 0; i < default.ConstructionTags.Length; ++i)
    {
        if (Tag == default.ConstructionTags[i])
        {
            return true;
        }
    }

    return false;
}

defaultproperties
{
    TeamOwner=TEAM_Neutral
    OldTeamIndex=2  // NEUTRAL_TEAM_INDEX
    TeamIndex=2     // NEUTRAL_TEAM_INDEX
    RemoteRole=ROLE_DumbProxy
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'DH_Construction_stc.hedgehog_01'
    HealthMax=100
    Health=1
    ProxyTraceDepthMeters=5.0
    ProxyTraceHeightMeters=2.0
    GroundSlopeMaxInDegrees=25.0

    bStatic=false
    bNoDelete=false
    bCanBeDamaged=true
    bUseCylinderCollision=false
    bCollideActors=true
    bCollideWorld=false
    bBlockActors=true
    bBlockKarma=true
    bCanPlaceInObjective=true

    // Karma params
    Begin Object Class=KarmaParamsRBFull Name=KParams0
        KInertiaTensor(0)=1.000000
        KInertiaTensor(3)=3.000000
        KInertiaTensor(5)=3.000000
        KCOMOffset=(X=0,Y=0,Z=0)
        KLinearDamping=1.0
        KAngularDamping=1.0
        KStartEnabled=true
        bKNonSphericalInertia=true
        bHighDetailOnly=false
        bClientOnly=false
        bKDoubleTickRate=false
        bDestroyOnWorldPenetrate=false
        bDoSafetime=true
        KFriction=0.500000
        KImpactThreshold=100.000000
        KMaxAngularSpeed=1.0
        KMass=0.0
    End Object
    KParams=KParams0

    CollisionHeight=30.0
    CollisionRadius=60.0

    bNetNotify=true
    NetUpdateFrequency=10.0
    bAlwaysRelevant=true
    bOnlyDirtyReplication=true

    bBlockZeroExtentTraces=true
    bBlockNonZeroExtentTraces=true
    bBlockProjectiles=true
    bProjTarget=true
    bPathColliding=true
    bWorldGeometry=true
    ExplosionDamageTraceOffset=(Z=10.0)

    // Placement
    FloatToleranceInMeters=0.5
    PlacementSound=Sound'Inf_Player.Gibimpact'
    PlacementEmitterClass=Class'DHConstructionEffect'
    PlacementSoundRadius=60.0
    PlacementSoundVolume=4.0
    IndoorsCeilingHeightInMeters=25.0
    PokeTerrainRadius=32
    PokeTerrainDepth=32
    TerrainScaleMax=256.0
    bShouldAlignToGround=true
    ArcLengthTraceIntervalInMeters=1.0
    bShouldSwitchToLastWeaponOnPlacement=true

    // Stagnation
    bCanDieOfStagnation=true
    StagnationLifespan=300

    LocalRotationRate=32768

    // Death
    BrokenLifespan=15.0
    bCanBeTornDownWhenConstructed=true

    // Progress
    StageIndex=-1
    ProgressMax=4

    // Damage
    TatteredHealthThreshold=-1
    MinDamagetoHurt=100
    HarmfulDamageTypes(0)=Class'DHArtilleryDamageType'              // Artillery
    HarmfulDamageTypes(1)=Class'ROTankShellExplosionDamage'         // HE Splash
    HarmfulDamageTypes(2)=Class'DHShellHEImpactDamageType'          // HE Impact
    HarmfulDamageTypes(3)=Class'DHShellAPImpactDamageType'          // AP Impact
    HarmfulDamageTypes(4)=Class'DHRocketImpactDamage'               // AT Rocket Impact
    HarmfulDamageTypes(5)=Class'DHThrowableExplosiveDamageType'     // Satchel/Grenades
    HarmfulDamageTypes(6)=Class'DHMortarDamageType'                 // Mortar

    // Impact
    ImpactDamageType=Class'Crushed'
    ImpactDamageModifier=0.1

    SquadMemberCountMinimum=2
    bCanBeMantled=true
    bCanBeTornDownByFriendlies=true
    FriendlyFireDamageScale=1.0
    bShouldAutoConstruct=true

    ConstructionVerb="build"

    bShouldRefundSuppliesOnTearDown=true
    TakeDownProgressInterval=0.5

    // Broken
    BrokenSoundRadius=100.0
    BrokenSoundPitch=1.0
    BrokenSoundVolume=5.0

    CompletionPointValue=10

}
