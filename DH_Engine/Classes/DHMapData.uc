//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Per-map settings that are kept out of the map file. Each official map has a
// subclass in DH_MapData, found through DHMapDataRegistry. When a map has one,
// its values replace the map's own values for every setting declared here.
//
// Single values are shared through inheritance from group base classes.
// Array entries are shared by listing classes in Includes, because a subclass
// that writes an array element replaces the parent's element at that index.
//==============================================================================

class DHMapData extends Object
    abstract
    dependson(DHMapDatabase)
    dependson(DH_LevelInfo)
    dependson(DHSetupPhaseManager)
    dependson(DHSpawnManager)
    dependson(DHRoleInfo);

// Each setting's DH_MapData line is written as `Name=Value`, or `Name(Index)=Value` for a list or a
// team setting. For team settings, index 0 is the Axis and 1 the Allies. A setting with no line keeps
// the default from this class's defaultproperties.

// Map vote information.
var DHMapDatabase.EMapSize Size; // Player count the map suits, shown in the map vote.
var class<DHGameType> GameTypeClass; // Game mode, such as DHGameType_Advance.

// Nations.
var DH_LevelInfo.EAxisNation AxisNation;
var DH_LevelInfo.EAlliedNation AlliedNation;

// Historical date of the battle (0 when unknown or fictional). Month is 1 to 12.
var int Year;
var int Month;

// Briefing. "|" starts a new line. A string can't contain a straight double quote, so use curly ones.
var localized string AxisUnitName;
var localized string AlliesUnitName;
var localized string AxisUnitDescription;
var localized string AlliesUnitDescription;

// Round.
var int RoundDuration; // In minutes. 0 means no time limit.
var int NumObjectiveWin; // Objectives a team must hold to win. 0 means all. More than the map has means none.
var int AxisReinforcementInterval; // Seconds between the team's respawn waves.
var int AlliesReinforcementInterval;
var float AlliesToAxisRatio; // Share of the players that go to the Allies, from 0.0 to 1.0. 0.5 makes even teams.
var bool bHardTeamRatio; // If false, the ratio moves toward even teams when the server is not full.
var float BaseMunitionPercentages[2]; // Starting munitions percentage for each team.
// Extra attrition for the team that holds fewer objective groups. InVal is the share of groups the
// enemy holds more of (0 to 1), OutVal the attrition rate added.
var InterpCurve AttritionRateCurve;

// Danger zone.
var bool bIsDangerZoneInitiallyEnabled;
var byte DangerZoneNeutral; // Size of the neutral area between the teams' zones.
var int DangerZoneBalance; // Shifts the border between the Axis and Allied zones, from -127 to 127.

// Environment.
var int TempFahrenheit; // Air temperature, in degrees Fahrenheit.
var DH_LevelInfo.ESeason Season; // Must match how the map looks, such as Winter for a snowy map.
var DH_LevelInfo.EWeather Weather;

// Constructions.
var class<DHConstructionLoadout> TeamConstructionLoadoutClasses[2]; // None uses the nation's default loadout.
// Per team: Limit is the total that can be built in a round and MaxActive the number standing at
// once. -1 means no limit for either.
var array<DH_LevelInfo.SConstruction> Constructions;
var array<class<DHConstruction> > RestrictedConstructions; // Constructions neither team can build.

// Setup phase (DHSetupPhaseManager). The manager's tags stay in the map.
var int SetupPhaseDuration; // In seconds.
var int SpawningEnabledTime; // Round time in seconds at which players can spawn.
var int TeamAddSpawningEnabledTime[2]; // Extra seconds before each team can spawn (can be negative).
var bool bScaleUpPhaseEndReinforcements; // Scales PhaseEndReinforcements up for servers with more players.
var bool bResetRoundTimer; // Restarts the round timer when the setup phase ends.
var DHSetupPhaseManager.TeamReinf PhaseEndReinforcements; // Each team's reinforcements when the setup phase ends. -1 means infinite reinforcements.

// Vehicles (DHSpawnManager).
var byte MaxTeamVehicles[2]; // Vehicles each team can have at once, not counting pools with bIgnoreMaxTeamVehicles.
// The team of a pool is its vehicle's team. Map actors refer to pools by Tag, never by position, so
// pools can be reordered. RespawnTime and InitialSpawnTimer are in seconds. MaxSpawns of 255 means
// no limit, and so does MaxActive of 255. The On...Event fields name events to trigger in the map.
var array<DHSpawnManager.VehiclePool> VehiclePools;

// Roles. Each entry changes one setting of the placed role actors of one role class;
// anything without an entry keeps the role class's default. Instance picks out a role
// class placed more than once: 0 is the actor with the lowest number in its name.
enum ERoleSetting
{
    ROLE_Limit, // Value
    ROLE_Limit33to44, // Value
    ROLE_LimitOver44, // Value
    ROLE_HandType, // HandType
    ROLE_CustomHandTexture, // Texture
    ROLE_PrimaryWeaponType, // WeaponType
    ROLE_StartsLocked, // Value (0 or 1)
};

struct SRoleSetting
{
    var class<DHRoleInfo> Role;
    var byte Instance;
    var ERoleSetting Setting;
    var int Value;
    var DHRoleInfo.EHandType HandType;
    var RORoleInfo.EWeaponType WeaponType;
    var Material Texture;
};

enum ERoleItemSlot
{
    SLOT_Primary,
    SLOT_Secondary,
    SLOT_Grenade,
};

// Replaces one weapon slot (Index 0 to 2) of a role. Item=None empties the slot.
struct SRoleItem
{
    var class<DHRoleInfo> Role;
    var byte Instance;
    var ERoleItemSlot Slot;
    var byte Index;
    var class<Inventory> Item;
    var int Amount;
    var class<ROAmmoPouch> Attachment;
};

// If a role has any of these entries, they are its whole given items list, in order.
// A single entry with an empty Item gives the role no items.
struct SRoleGivenItem
{
    var class<DHRoleInfo> Role;
    var byte Instance;
    var string Item;
};

// If a role has any of these entries, they are its whole pawn class list: a player taking the
// role gets one of them, picked at random by weight.
struct SRolePawn
{
    var class<DHRoleInfo> Role;
    var byte Instance;
    var class<Pawn> PawnClass;
    var float Weight;
};

var array<SRoleSetting> RoleSettings;
var array<SRoleItem> RoleItems;
var array<SRoleGivenItem> RoleGivenItems;
var array<SRolePawn> RolePawns;

// Classes whose Constructions, RestrictedConstructions, VehiclePools and role entries are
// added before this class's own. Included classes may include further classes.
var array<class<DHMapData> > Includes;

// Returns this class and every class it includes, directly or indirectly.
// Included classes come before the classes that include them.
static function GetIncludedClasses(out array<class<DHMapData> > Classes)
{
    local array<class<DHMapData> > Visited;

    Classes.Length = 0;
    AddIncludedClasses(Classes, Visited);
}

// Adds the classes this class includes, then this class. Visited stops include cycles.
static function AddIncludedClasses(out array<class<DHMapData> > Classes, out array<class<DHMapData> > Visited)
{
    local int i;

    if (!Class'UArray'.static.AddUnique(Visited, default.Class))
    {
        return;
    }

    for (i = 0; i < default.Includes.Length; ++i)
    {
        if (default.Includes[i] != none)
        {
            default.Includes[i].static.AddIncludedClasses(Classes, Visited);
        }
    }

    Classes[Classes.Length] = default.Class;
}

// Returns the construction entries of this class and the classes it includes.
static function GetConstructions(out array<DH_LevelInfo.SConstruction> OutConstructions)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutConstructions.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.Constructions.Length; ++j)
        {
            OutConstructions[OutConstructions.Length] = Classes[i].default.Constructions[j];
        }
    }
}

// Returns the restricted constructions of this class and the classes it includes.
static function GetRestrictedConstructions(out array<class<DHConstruction> > OutRestrictedConstructions)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutRestrictedConstructions.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.RestrictedConstructions.Length; ++j)
        {
            Class'UArray'.static.AddUnique(OutRestrictedConstructions, Classes[i].default.RestrictedConstructions[j]);
        }
    }
}

// Returns the vehicle pools of this class and the classes it includes.
static function GetVehiclePools(out array<DHSpawnManager.VehiclePool> OutVehiclePools)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutVehiclePools.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.VehiclePools.Length; ++j)
        {
            OutVehiclePools[OutVehiclePools.Length] = Classes[i].default.VehiclePools[j];
        }
    }
}

// Returns the role setting entries of this class and the classes it includes.
static function GetRoleSettings(out array<SRoleSetting> OutRoleSettings)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutRoleSettings.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.RoleSettings.Length; ++j)
        {
            OutRoleSettings[OutRoleSettings.Length] = Classes[i].default.RoleSettings[j];
        }
    }
}

// Returns the role item entries of this class and the classes it includes.
static function GetRoleItems(out array<SRoleItem> OutRoleItems)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutRoleItems.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.RoleItems.Length; ++j)
        {
            OutRoleItems[OutRoleItems.Length] = Classes[i].default.RoleItems[j];
        }
    }
}

// Returns the role given item entries of this class and the classes it includes.
static function GetRoleGivenItems(out array<SRoleGivenItem> OutRoleGivenItems)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutRoleGivenItems.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.RoleGivenItems.Length; ++j)
        {
            OutRoleGivenItems[OutRoleGivenItems.Length] = Classes[i].default.RoleGivenItems[j];
        }
    }
}

// Returns the role pawn entries of this class and the classes it includes.
static function GetRolePawns(out array<SRolePawn> OutRolePawns)
{
    local array<class<DHMapData> > Classes;
    local int i, j;

    GetIncludedClasses(Classes);
    OutRolePawns.Length = 0;

    for (i = 0; i < Classes.Length; ++i)
    {
        for (j = 0; j < Classes[i].default.RolePawns.Length; ++j)
        {
            OutRolePawns[OutRolePawns.Length] = Classes[i].default.RolePawns[j];
        }
    }
}

// Applies this class's role entries to a placed role actor. Instance is which of the placed
// actors of its class it is; see DHRoleInfo.GetInstanceIndex.
static function ApplyRoleEntries(DHRoleInfo RI, int Instance)
{
    local array<SRoleSetting> Settings;
    local array<SRoleItem> Items;
    local array<SRoleGivenItem> GivenItems;
    local array<SRolePawn> Pawns;
    local RORoleInfo.ItemData Data;
    local DHRoleInfo.RolePawn Pawn;
    local bool bHasGivenItems, bHasPawns;
    local int i;

    if (RI == none)
    {
        return;
    }

    GetRoleSettings(Settings);

    for (i = 0; i < Settings.Length; ++i)
    {
        if (Settings[i].Role != RI.Class || Settings[i].Instance != Instance)
        {
            continue;
        }

        switch (Settings[i].Setting)
        {
            case ROLE_Limit:
                RI.Limit = Settings[i].Value;
                break;
            case ROLE_Limit33to44:
                RI.Limit33to44 = Settings[i].Value;
                break;
            case ROLE_LimitOver44:
                RI.LimitOver44 = Settings[i].Value;
                break;
            case ROLE_HandType:
                RI.HandType = Settings[i].HandType;
                break;
            case ROLE_CustomHandTexture:
                RI.CustomHandTexture = Settings[i].Texture;
                break;
            case ROLE_PrimaryWeaponType:
                RI.PrimaryWeaponType = Settings[i].WeaponType;
                break;
            case ROLE_StartsLocked:
                RI.bStartsLocked = Settings[i].Value != 0;
                break;
        }
    }

    GetRoleItems(Items);

    for (i = 0; i < Items.Length; ++i)
    {
        if (Items[i].Role != RI.Class
            || Items[i].Instance != Instance
            || Items[i].Index >= arraycount(RI.PrimaryWeapons))
        {
            continue;
        }

        Data.Item = Items[i].Item;
        Data.Amount = Items[i].Amount;
        Data.AssociatedAttachment = Items[i].Attachment;

        switch (Items[i].Slot)
        {
            case SLOT_Primary:
                RI.PrimaryWeapons[Items[i].Index] = Data;
                break;
            case SLOT_Secondary:
                RI.SecondaryWeapons[Items[i].Index] = Data;
                break;
            case SLOT_Grenade:
                RI.Grenades[Items[i].Index] = Data;
                break;
        }
    }

    GetRoleGivenItems(GivenItems);

    for (i = 0; i < GivenItems.Length; ++i)
    {
        if (GivenItems[i].Role != RI.Class || GivenItems[i].Instance != Instance)
        {
            continue;
        }

        // The first entry replaces the role's list.
        if (!bHasGivenItems)
        {
            RI.GivenItems.Length = 0;
            bHasGivenItems = true;
        }

        if (GivenItems[i].Item != "")
        {
            RI.GivenItems[RI.GivenItems.Length] = GivenItems[i].Item;
        }
    }

    GetRolePawns(Pawns);

    for (i = 0; i < Pawns.Length; ++i)
    {
        if (Pawns[i].Role != RI.Class || Pawns[i].Instance != Instance || Pawns[i].PawnClass == none)
        {
            continue;
        }

        // The first entry replaces the role's list.
        if (!bHasPawns)
        {
            RI.RolePawns.Length = 0;
            bHasPawns = true;
        }

        Pawn.PawnClass = Pawns[i].PawnClass;
        Pawn.Weight = Pawns[i].Weight;
        RI.RolePawns[RI.RolePawns.Length] = Pawn;
    }
}

defaultproperties
{
    // These match the DH_LevelInfo defaults.
    Size=SIZE_Any
    GameTypeClass=Class'DHGameType_Push'
    AxisNation=NATION_Germany
    AlliedNation=NATION_USA
    AxisUnitName="Axis"
    AlliesUnitName="Allies"
    AxisUnitDescription="Set the Axis unit description for this map here."
    AlliesUnitDescription="Set the Allies unit description for this map here."
    AxisReinforcementInterval=30
    AlliesReinforcementInterval=30
    RoundDuration=10
    AlliesToAxisRatio=0.5
    BaseMunitionPercentages(0)=60.0
    BaseMunitionPercentages(1)=60.0
    bIsDangerZoneInitiallyEnabled=true
    DangerZoneNeutral=128
    TempFahrenheit=65
    Season=SEASON_Summer
    Weather=WEATHER_Clear

    // These match the DHSetupPhaseManager and DHSpawnManager defaults.
    SetupPhaseDuration=60
    SpawningEnabledTime=30
    bScaleUpPhaseEndReinforcements=true
    PhaseEndReinforcements=(AxisReinforcements=18,AlliesReinforcements=18)
    MaxTeamVehicles(0)=32
    MaxTeamVehicles(1)=32
}
