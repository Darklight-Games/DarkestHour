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
    dependson(DHSpawnManager);

// Map vote information.
var DHMapDatabase.EMapSize Size;
var class<DHGameType> GameTypeClass;

// Nations.
var DH_LevelInfo.EAxisNation AxisNation;
var DH_LevelInfo.EAlliedNation AlliedNation;

// Historical date of the battle (0 when unknown).
var int Year;
var int Month;

// Units.
var localized string AxisUnitName;
var localized string AlliesUnitName;
var localized string AxisUnitDescription;
var localized string AlliesUnitDescription;

// Round settings.
var int AxisReinforcementInterval;
var int AlliesReinforcementInterval;
var int RoundDuration; // In minutes.
var float AlliesToAxisRatio;
var bool bHardTeamRatio;
var float BaseMunitionPercentages[2];
var InterpCurve AttritionRateCurve;

// Danger zone.
var bool bIsDangerZoneInitiallyEnabled;
var byte DangerZoneNeutral;
var int DangerZoneBalance;

// Atmosphere.
var int TempFahrenheit;
var DH_LevelInfo.ESeason Season;
var DH_LevelInfo.EWeather Weather;

// Constructions. A loadout class of none uses the nation's default loadout.
var class<DHConstructionLoadout> TeamConstructionLoadoutClasses[2];
var array<DH_LevelInfo.SConstruction> Constructions;
var array<class<DHConstruction> > RestrictedConstructions;

// Setup phase (DHSetupPhaseManager). The manager's tags stay in the map.
var int SetupPhaseDuration; // In seconds.
var int SpawningEnabledTime; // Round time in seconds at which players can spawn.
var int TeamAddSpawningEnabledTime[2]; // Extra seconds before each team can spawn (can be negative).
var bool bScaleUpPhaseEndReinforcements;
var bool bResetRoundTimer;
var DHSetupPhaseManager.TeamReinf PhaseEndReinforcements; // -1 means infinite reinforcements.

// Vehicles (DHSpawnManager). Spawn points refer to pools by their position in this list.
var byte MaxTeamVehicles[2];
var array<DHSpawnManager.VehiclePool> VehiclePools;

// Classes whose Constructions, RestrictedConstructions and VehiclePools are added
// before this class's own. Included classes may include further classes.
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
