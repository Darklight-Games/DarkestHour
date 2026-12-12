//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DH_LevelInfo extends ROLevelInfo
    dependson(DHArtilleryPackage)
    placeable;

enum EAxisNation
{
    NATION_Germany,
    NATION_Italy,
};

enum EAlliedNation
{
    NATION_USA,
    NATION_Britain,
    NATION_Canada,
    NATION_USSR,
    NATION_Poland,
    NATION_Czechoslovakia,
};

enum ESpawnMode
{
    ESM_RedOrchestra,
    ESM_DarkestHour,
};

enum ESeason
{
    SEASON_Spring,
    SEASON_Summer,
    SEASON_Autumn,
    SEASON_Winter,
};

enum EWeather
{
    WEATHER_Clear,
    WEATHER_Rainy,
    WEATHER_Snowy,
};

// Off-map call-ins. A team's first DHArtillery_Legacy entry becomes its nation's artillery
// loadout, at the amount that matches the SideData artillery settings, and each later one adds a
// battery of the loadout's legacy package. Their Limit and ConfirmIntervalSeconds are ignored.
struct ArtilleryType
{
    var() int TeamIndex;
    var() class<DHArtillery> ArtilleryClass; // The artillery class to use.
    var() bool bIsInitiallyActive; // Whether or not this type of artillery is initially available (can be made available and unavailable during a round).
    var() int DelaySeconds; // Not used.
    var() int Limit; // The amount of these types of artillery strikes that are available.
    var() int ConfirmIntervalSeconds; // The amount of seconds it will take until another request can be confirmed.
};

var(Artillery) array<ArtilleryType> ArtilleryTypes;

// A team for the editor's artillery lists, shown as a choice instead of a number.
enum ETeam
{
    TEAM_Axis,
    TEAM_Allies,
};

// The most batteries of a support package that fire together as one radio entry.
const BATTERY_COUNT_MAX = 3;

// A support package added for one team: one radio entry whose batteries fire together. Listing a
// package twice adds a second entry that can fire on a different target.
struct SArtillery
{
    var() ETeam TeamIndex;
    var() class<DHArtilleryPackage> PackageClass;
    var() int BatteryCount; // The batteries that fire together, from 1 to 3. 0 means 1.
    var() DHArtilleryPackage.EArtilleryAmount Amount; // How much ammunition the battery has for the round.
    var() bool bStartsInactive; // Whether DH_ModifyArtillery must activate it before it can be called.
};

// A support package removed from one team. A category base, such as DHArtilleryPackage_Field,
// removes every nation's version.
struct SRestrictedArtillery
{
    var() ETeam TeamIndex;
    var() class<DHArtilleryPackage> PackageClass;
};

var(Artillery) array<SArtillery> Artillery;
var(Artillery) array<SRestrictedArtillery> RestrictedArtillery;

// One entry of the evaluated artillery list.
struct SArtilleryEvaluated
{
    var byte TeamIndex;
    var class<DHArtillery> ArtilleryClass;
    var class<DHArtilleryPackage> PackageClass; // None for call-ins that aren't support packages.
    var int BatteryCount; // For support packages, the batteries that fire together.
    var bool bIsInitiallyActive;
    // The index DH_ModifyArtillery addresses the entry by: its ArtilleryTypes index, or for an
    // Artillery entry, its index after the ArtilleryTypes entries. A legacy loadout's entries
    // share one index.
    var int ModifierIndex;
    var int Limit; // The shells for the round for a support package, for all its batteries, or the call-ins otherwise.
    var int IntervalSeconds; // For call-ins that aren't support packages, the time until another can be confirmed.
    var float DispersionMultiplier; // For support packages, the doctrine's.
    var int DelaySeconds; // For support packages, after the doctrine's multiplier.
};

// Server only. Built from ArtilleryTypes, Artillery and RestrictedArtillery. The GRI's
// ArtilleryTypeInfos map to this list by index.
var array<SArtilleryEvaluated> ArtilleryEvaluated;

// These are used as hints for skinning dynamically placed objects.
var(DH_Atmosphere) ESeason Season;
// We don't use this anywhere yet, but some maps may have it set, so we need to keep it around for backwards compatibility
// and if we ever want to use it for something in the future.
// usagi:ignore[unused-variable]
var(DH_Atmosphere) EWeather Weather;

var(DH_Nation) EAxisNation AxisNation;
var private class<DHNation> AxisNationClass;
var(DH_Nation) EAlliedNation AlliedNation;
var private class<DHNation> AlliedNationClass;
var(DH_Nation) sound AxisWinsMusic; // Optional override for Axis victory music
var(DH_Nation) sound AlliesWinsMusic; // Optional override for Allies victory music

var(DH_Munitions) float BaseMunitionPercentages[2]; // The starting munition percentage for each team

var(DH_GameSettings) float AlliesToAxisRatio; // Player ratio based on team, allows for unbalanced teams
var(DH_GameSettings) bool bHardTeamRatio; // Determines if AlliesToAxisRatio should be hard or soft (affected by # of players)
var(DH_GameSettings) class<DHGameType> GameTypeClass;
var(DH_GameSettings) ESpawnMode SpawnMode;

var(DH_GameSettings) InterpCurve AttritionRateCurve;

var(DH_GameSettings) bool bIsDangerZoneInitiallyEnabled;
var(DH_GameSettings) byte DangerZoneNeutral; // Affects the size of the neutral area
var(DH_GameSettings) int DangerZoneBalance; // Shifts the balance between Axis and Allied zones (range: -127..127)

var(DH_GameSettings) float ObjectiveSpawnDistanceThreshold; // Distance away an objective must be to be considered for an active Obj Spawn
var(DH_GameSettings) int ObjectiveSpawnMinimumDepth; // Override of gametype's minimum depth for calculating the closest valid Obj Spawn

// Colin: AttritionRateCurve defines the rate of reinforcement drain per minute
// when the enemy controls more objectives.
// For example, an in value of 1.0 should return the reinforcement
// drain per minute when one team controls all of the objectives.
// An in value of 0.5 should return the reinforcement drain per minute
// when the enemy holds 50% more of the objectives. (eg. Team A has 2
// objectives, while Team B has 4.)

// Used to stop loading screen image from being removed on save (not otherwise used)
// Must be set to myLevel.GUI.LoadingScreen to work!
// usagi:ignore[unused-variable]
var() Material LoadingScreenRef;

// TODO: remove this, since we never use this thing when debugging.
var const bool bDHDebugMode; // flag for whether debug commands can be run

struct SConstruction
{
    var() byte TeamIndex;
    var() class<DHConstruction> ConstructionClass; // Construction class.
    var() int Limit; // The total limit alotted per round. -1 means no limit.
    var() int MaxActive; // The maximum amount active at a time. -1 means no limit.
};

// Leveler-defined constructions.
var(DH_Constructions) array<class<DHConstruction> > RestrictedConstructions;
// When set, use this construction loadout for the team. Otherwise, use the nation's default loadout.
var(DH_Constructions) array<class<DHConstructionLoadout> > TeamConstructionLoadoutClasses[2];
var(DH_Constructions) protected array<SConstruction> Constructions;

// Evaluated construction loadouts.
// The list is populated by the nation's default loadout classes and any level-specific overrides.
// The construction list in the GRI maps to this list by index.
var array<SConstruction> ConstructionsEvaluated;

singular static function bool DHDebugMode()
{
    return default.bDHDebugMode;
}

simulated function PostBeginPlay()
{
    super.PostBeginPlay();

    EvaluateConstructions();

    if (Role == ROLE_Authority)
    {
        EvaluateArtillery();
    }
}

// This is a backwards compatibility method.
// Ideally, we would go through all of our maps and explicitly
// set a nation class variable in the properties of the level info, but
// this is a huge amount of work and would also break back compatiblity
// with old maps.
simulated function string GetTeamNationClassName(int TeamIndex)
{
    switch (TeamIndex)
    {
        case AXIS_TEAM_INDEX:
            switch (AxisNation)
            {
                case NATION_Germany:
                    return "DH_GerPlayers.DHNation_Germany";
                case NATION_Italy:
                    return "DH_ItalyPlayers.DHNation_Italy";
                default:
                    break;
            }
            break;
        case ALLIES_TEAM_INDEX:
            switch (AlliedNation)
            {
                case NATION_Britain:
                    return "DH_BritishPlayers.DHNation_Britain";
                case NATION_Canada:
                    return "DH_BritishPlayers.DHNation_Canada";
                case NATION_Czechoslovakia:
                    return "DH_SovietPlayers.DHNation_Czechoslovakia";
                case NATION_Poland:
                    return "DH_SovietPlayers.DHNation_Poland";
                case NATION_USA:
                    return "DH_USPlayers.DHNation_USA";
                case NATION_USSR:
                    return "DH_SovietPlayers.DHNation_USSR";
                default:
                    break;
            }
            break;
    }

    return "";
}

simulated function class<DHNation> GetTeamNationClass(int TeamIndex)
{
    // We want to be calling this pretty frequently, and I don't trust DynamicLoadObject to be fast enough.
    // Therefore, we store the result in private variables and just serve those up if they have already
    // been calculated.
    switch (TeamIndex)
    {
        case AXIS_TEAM_INDEX:
            if (AxisNationClass == none)
            {
                AxisNationClass = class<DHNation>(DynamicLoadObject(
                    GetTeamNationClassName(AXIS_TEAM_INDEX),
                    Class'Class'
                    ));
            }
            return AxisNationClass;
        case ALLIES_TEAM_INDEX:
            if (AlliedNationClass == none)
            {
                AlliedNationClass = class<DHNation>(DynamicLoadObject(
                    GetTeamNationClassName(ALLIES_TEAM_INDEX),
                    Class'Class'
                    ));
            }
            return AlliedNationClass;
    }

    return none;
}

simulated function bool IsConstructionUnlimited(int TeamIndex, class<DHConstruction> ConstructionClass)
{
    local int ConstructionIndex;

    ConstructionIndex = GetConstructionIndex(TeamIndex, ConstructionClass);

    if (ConstructionIndex != -1)
    {
        return ConstructionsEvaluated[ConstructionIndex].Limit == -1;
    }

    return false;
}

simulated function int GetConstructionIndex(int TeamIndex, class<DHConstruction> ConstructionClass)
{
    local int i;

    for (i = 0; i < ConstructionsEvaluated.Length; ++i)
    {
        if (ConstructionsEvaluated[i].TeamIndex == TeamIndex
            && ConstructionsEvaluated[i].ConstructionClass == ConstructionClass)
        {
            return i;
        }
    }

    return -1;
}

simulated function bool IsConstructionRestricted(class<DHConstruction> ConstructionClass)
{
    local int i;

    for (i = 0; i < RestrictedConstructions.Length; ++i)
    {
        if (ClassIsChildOf(ConstructionClass, RestrictedConstructions[i]))
        {
            return true;
        }
    }

    return false;
}

// Returns the maximum active limit for a team's construction class.
// If the value is -1, there is no limit to the number of active constructions.
simulated function int GetConstructionMaxActive(int TeamIndex, class<DHConstruction> ConstructionClass)
{
    local int ConstructionIndex;

    ConstructionIndex = GetConstructionIndex(TeamIndex, ConstructionClass);

    if (ConstructionIndex != -1)
    {
        return ConstructionsEvaluated[ConstructionIndex].MaxActive;
    }

    return -1;
}

private simulated function bool HasConstruction(int TeamIndex, class<DHConstruction> ConstructionClass)
{
    local int i;

    for (i = 0; i < ConstructionsEvaluated.Length; ++i)
    {
        if (ConstructionsEvaluated[i].TeamIndex == TeamIndex
            && ConstructionsEvaluated[i].ConstructionClass == ConstructionClass)
        {
            return true;
        }
    }

    return false;
}

// This function evaluates the level's construction classes and populates the ConstructionsEvaluated list.
simulated function EvaluateConstructions()
{
    local int i, j, TeamIndex, ConstructionIndex;
    local class<DHNation> NationClass;
    local Stack_Object LoadoutClassStack;
    local class<DHConstructionLoadout> LoadoutClass;
    local array<class<DHConstructionLoadout> > LoadoutClasses;
    local SConstruction Construction;

    LoadoutClassStack = new Class'Stack_Object';

    // Clear the evaluated constructions.
    ConstructionsEvaluated.Length = 0;

    // Add the nation's default construction classes.
    for (TeamIndex = 0; TeamIndex < 2; ++TeamIndex)
    {
        if (TeamConstructionLoadoutClasses[TeamIndex] != none)
        {
            // Use the level's construction loadout for this team.
            LoadoutClass = TeamConstructionLoadoutClasses[TeamIndex];
        }
        else
        {
            // No level-specific construction loadout, use the nation's default.
            NationClass = GetTeamNationClass(TeamIndex);

            if (NationClass == none)
            {
                Warn("Failed to get nation class for team index " $ TeamIndex);
                continue;
            }

            LoadoutClass = NationClass.default.DefaultConstructionLoadoutClass;
        }

        if (LoadoutClass == none)
        {
            Warn("Failed to get default construction loadout class for nation " $ NationClass);
            continue;
        }

        LoadoutClasses.Length = 0;
        LoadoutClassStack.Clear();
        LoadoutClassStack.Push(LoadoutClass);

        // Recursively push all sub-loadouts onto the stack, making sure not to add duplicates.
        while (!LoadoutClassStack.IsEmpty())
        {
            LoadoutClass = class<DHConstructionLoadout>(LoadoutClassStack.Pop());

            if (!Class'UArray'.static.AddUnique(LoadoutClasses, LoadoutClass))
            {
                // Loadout was already added to the list, so ignore it.
                continue;
            }

            for (i = 0; i < LoadoutClass.default.Loadouts.Length; ++i)
            {
                LoadoutClassStack.Push(LoadoutClass.default.Loadouts[i]);
            }
        }

        for (i = 0; i < LoadoutClasses.Length; ++i)
        {
            for (j = 0; j < LoadoutClasses[i].default.Constructions.Length; ++j)
            {
                if (HasConstruction(TeamIndex, LoadoutClasses[i].default.Constructions[j].ConstructionClass))
                {
                    // Construction already added for this team, skip it.
                    continue;
                }

                Construction.TeamIndex = TeamIndex;
                Construction.ConstructionClass = LoadoutClasses[i].default.Constructions[j].ConstructionClass;
                Construction.Limit = LoadoutClasses[i].default.Constructions[j].Limit;
                Construction.MaxActive = LoadoutClasses[i].default.Constructions[j].MaxActive;

                ConstructionsEvaluated[ConstructionsEvaluated.Length] = Construction;
            }
        }
    }

    // Now add or override any construction classes with the level's list.
    for (i = 0; i < Constructions.Length; ++i)
    {
        Construction = Constructions[i];
        ConstructionIndex = GetConstructionIndex(Construction.TeamIndex, Construction.ConstructionClass);

        if (ConstructionIndex == -1)
        {
            // Add the construction, it doesn't yet exist.
            ConstructionsEvaluated[ConstructionsEvaluated.Length] = Construction;
        }
        else
        {
            // Update the construction, it already exists.
            ConstructionsEvaluated[ConstructionIndex] = Construction;
        }
    }
}

// Returns the team nation's artillery loadout, or none if the nation has none.
simulated function class<DHArtilleryLoadout> GetTeamArtilleryLoadoutClass(int TeamIndex)
{
    local class<DHNation> NationClass;

    NationClass = GetTeamNationClass(TeamIndex);

    if (NationClass == none)
    {
        return none;
    }

    return NationClass.default.DefaultArtilleryLoadoutClass;
}

// Returns the guns in each salvo of a team's Red Orchestra SideData artillery, at the middle of
// the battery size's range.
function float GetLegacyGunCount(int TeamIndex)
{
    switch (GetSideDataByTeam(TeamIndex).ArtilleryBatterySize)
    {
        case BAT_8_to_12:
            return 10.0;
        case BAT_15:
            return 17.0;
        default:
            return 5.0;
    }
}

// Returns the batteries of a package whose guns come closest to a team's Red Orchestra SideData
// battery size, from 1 to 3. Half a battery rounds down.
function int GetLegacyBatteryCount(int TeamIndex, class<DHArtilleryPackage> PackageClass)
{
    if (PackageClass == none || PackageClass.default.GunCount <= 0)
    {
        return 1;
    }

    return Clamp(int((GetLegacyGunCount(TeamIndex) / PackageClass.default.GunCount) + 0.49), 1, BATTERY_COUNT_MAX);
}

// Returns the amount that best matches a team's Red Orchestra SideData artillery settings, from
// the salvoes they would fire in a round: strikes and salvoes, at the middle of each range. The
// battery size isn't counted, as the battery count carries it.
function DHArtilleryPackage.EArtilleryAmount GetLegacyArtilleryAmount(int TeamIndex)
{
    local SideData Side;
    local float SalvoCount, RoundCount;

    Side = GetSideDataByTeam(TeamIndex);

    switch (Side.ArtillerySalvoAmount)
    {
        case SALVO_2_to_3:
            SalvoCount = 2.5;
            break;
        case SALVO_6_to_8:
            SalvoCount = 7.0;
            break;
        default:
            SalvoCount = 5.0;
    }

    RoundCount = Side.ArtilleryStrikeLimit * SalvoCount;

    if (RoundCount < 12.0)
    {
        return AMOUNT_Low;
    }

    if (RoundCount > 36.0)
    {
        return AMOUNT_High;
    }

    return AMOUNT_Normal;
}

// Appends a support package to ArtilleryEvaluated, applying the team doctrine's multipliers, unless
// the package or team is invalid or RestrictedArtillery removes it. Its pool grows with its batteries.
function AddPackageEntry(
    int TeamIndex,
    class<DHArtilleryPackage> PackageClass,
    DHArtilleryPackage.EArtilleryAmount Amount,
    int BatteryCount,
    bool bIsInitiallyActive,
    int ModifierIndex
    )
{
    local SArtilleryEvaluated Entry;
    local class<DHArtilleryLoadout> LoadoutClass;
    local class<DHArtilleryDoctrine> DoctrineClass;

    if (PackageClass == none
        || (TeamIndex != AXIS_TEAM_INDEX && TeamIndex != ALLIES_TEAM_INDEX)
        || IsArtilleryRestricted(TeamIndex, PackageClass))
    {
        return;
    }

    Entry.TeamIndex = TeamIndex;
    Entry.ArtilleryClass = Class'DHArtillery_FireMission';
    Entry.PackageClass = PackageClass;
    Entry.bIsInitiallyActive = bIsInitiallyActive;
    Entry.ModifierIndex = ModifierIndex;
    Entry.BatteryCount = Clamp(BatteryCount, 1, BATTERY_COUNT_MAX);
    Entry.Limit = PackageClass.static.GetRoundCount(Amount) * Entry.BatteryCount;
    Entry.DispersionMultiplier = 1.0;
    Entry.DelaySeconds = PackageClass.default.DelaySeconds;

    LoadoutClass = GetTeamArtilleryLoadoutClass(TeamIndex);

    if (LoadoutClass != none)
    {
        DoctrineClass = LoadoutClass.default.DoctrineClass;
    }

    if (DoctrineClass != none)
    {
        Entry.DispersionMultiplier = DoctrineClass.default.DispersionMultiplier;
        Entry.DelaySeconds = Round(Entry.DelaySeconds * DoctrineClass.default.DelayMultiplier);
    }

    ArtilleryEvaluated[ArtilleryEvaluated.Length] = Entry;
}

// Appends the batteries for a DHArtillery_Legacy entry: the whole nation loadout for the team's
// first one, or a battery of the loadout's legacy package for later ones. A SideData strike limit
// of 0 means the team has no artillery.
function AddLegacyEntries(int TeamIndex, bool bIsInitiallyActive, int ModifierIndex, bool bIsFirstLegacyEntry)
{
    local class<DHArtilleryLoadout> LoadoutClass;
    local DHArtilleryPackage.EArtilleryAmount Amount;
    local int i;

    if (GetSideDataByTeam(TeamIndex).ArtilleryStrikeLimit <= 0)
    {
        return;
    }

    LoadoutClass = GetTeamArtilleryLoadoutClass(TeamIndex);

    if (LoadoutClass == none)
    {
        Warn("No artillery loadout for team" @ TeamIndex $ ", so ArtilleryTypes[" $ ModifierIndex $ "] is ignored.");
        return;
    }

    Amount = GetLegacyArtilleryAmount(TeamIndex);

    if (!bIsFirstLegacyEntry)
    {
        AddPackageEntry(
            TeamIndex, LoadoutClass.default.LegacyPackageClass, Amount,
            GetLegacyBatteryCount(TeamIndex, LoadoutClass.default.LegacyPackageClass), bIsInitiallyActive, ModifierIndex
            );
        return;
    }

    for (i = 0; i < LoadoutClass.default.Packages.Length; ++i)
    {
        AddPackageEntry(
            TeamIndex, LoadoutClass.default.Packages[i], Amount,
            GetLegacyBatteryCount(TeamIndex, LoadoutClass.default.Packages[i]), bIsInitiallyActive, ModifierIndex
            );
    }
}

// Returns whether RestrictedArtillery removes the package from the team.
function bool IsArtilleryRestricted(int TeamIndex, class<DHArtilleryPackage> PackageClass)
{
    local int i;

    if (PackageClass == none)
    {
        return false;
    }

    for (i = 0; i < RestrictedArtillery.Length; ++i)
    {
        if (RestrictedArtillery[i].TeamIndex == TeamIndex
            && ClassIsChildOf(PackageClass, RestrictedArtillery[i].PackageClass))
        {
            return true;
        }
    }

    return false;
}

// Builds ArtilleryEvaluated from the ArtilleryTypes entries, then the Artillery entries.
function EvaluateArtillery()
{
    local int i;
    local ArtilleryType Type;
    local SArtilleryEvaluated Entry, EmptyEntry;
    local byte LegacyEntryCounts[2];

    ArtilleryEvaluated.Length = 0;

    for (i = 0; i < ArtilleryTypes.Length; ++i)
    {
        Type = ArtilleryTypes[i];

        if (Type.ArtilleryClass == none || (Type.TeamIndex != AXIS_TEAM_INDEX && Type.TeamIndex != ALLIES_TEAM_INDEX))
        {
            Warn("ArtilleryTypes[" $ i $ "] has no artillery class or an invalid team, so it is ignored.");
            continue;
        }

        if (ClassIsChildOf(Type.ArtilleryClass, Class'DHArtillery_Legacy'))
        {
            AddLegacyEntries(Type.TeamIndex, Type.bIsInitiallyActive, i, LegacyEntryCounts[Type.TeamIndex] == 0);
            LegacyEntryCounts[Type.TeamIndex] += 1;
            continue;
        }

        Entry = EmptyEntry;
        Entry.TeamIndex = Type.TeamIndex;
        Entry.ArtilleryClass = Type.ArtilleryClass;
        Entry.bIsInitiallyActive = Type.bIsInitiallyActive;
        Entry.ModifierIndex = i;
        Entry.Limit = Type.Limit;
        Entry.IntervalSeconds = Type.ConfirmIntervalSeconds;
        ArtilleryEvaluated[ArtilleryEvaluated.Length] = Entry;
    }

    for (i = 0; i < Artillery.Length; ++i)
    {
        if (Artillery[i].PackageClass == none)
        {
            Warn("Artillery[" $ i $ "] has no package, so it is ignored.");
            continue;
        }

        AddPackageEntry(
            Artillery[i].TeamIndex, Artillery[i].PackageClass, Artillery[i].Amount, Artillery[i].BatteryCount,
            !Artillery[i].bStartsInactive, ArtilleryTypes.Length + i
            );
    }
}

simulated static function DH_LevelInfo GetInstance(LevelInfo Level)
{
    local DarkestHourGame G;
    local DHPlayer PC;
    local DH_LevelInfo LI;

    if (Level.Role == ROLE_Authority)
    {
        G = DarkestHourGame(Level.Game);

        if (G != none)
        {
            LI = G.DHLevelInfo;
        }
    }
    else
    {
        PC = DHPlayer(Level.GetLocalPlayerController());

        if (PC != none)
        {
            LI = PC.ClientLevelInfo;
        }
    }

    if (LI == none)
    {
        foreach Level.AllActors(Class'DH_LevelInfo', LI)
        {
            break;
        }
    }

    return LI;
}

defaultproperties
{
    AlliesToAxisRatio=0.5
    Texture=Texture'DHEngine_Tex.LevelInfo'
    AlliesWinsMusic=Sound'DH_win.DH_AlliesGroup'
    AxisWinsMusic=Sound'DH_win.DH_GermanGroup'
    SpawnMode=ESM_RedOrchestra
    Season=SEASON_Summer
    GameTypeClass=Class'DHGameType_Push'

    ArtilleryTypes(0)=(TeamIndex=0,ArtilleryClass=Class'DHArtillery_Legacy',bIsInitiallyActive=true,Limit=1,ConfirmIntervalSeconds=0)
    ArtilleryTypes(1)=(TeamIndex=1,ArtilleryClass=Class'DHArtillery_Legacy',bIsInitiallyActive=true,Limit=1,ConfirmIntervalSeconds=0)

    BaseMunitionPercentages(0)=60.0
    BaseMunitionPercentages(1)=60.0

    bIsDangerZoneInitiallyEnabled=true
    DangerZoneNeutral=128

    ObjectiveSpawnDistanceThreshold=125.0
    ObjectiveSpawnMinimumDepth=-1
}
