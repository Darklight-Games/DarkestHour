//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A support package is one battery of off-map artillery a team can call, such
// as a nation's field howitzers. Abstract category bases (e.g.
// DHArtilleryPackage_Field) hold one nation-specific class each
// (e.g. DHArtilleryPackage_Field_USA). A map that lists a package twice gets
// two batteries.
//==============================================================================

class DHArtilleryPackage extends Object
    abstract
    dependson(DHBatterySymbol);

// How much ammunition a battery has for the round. Normal comes first so that it is the
// default for map entries that don't set one.
enum EArtilleryAmount
{
    AMOUNT_Normal,
    AMOUNT_Low,
    AMOUNT_High,
};

// A munition the battery can fire, and the shell its gun fires for it.
struct SMunition
{
    var class<DHArtilleryMunition> MunitionClass;
    var class<DHArtilleryShell> ShellClass;
};

var localized string MenuName;
var localized string BatteryText; // The name of one of the package's batteries.
var localized string BatteriesText; // The name of several of them.
// The battery's map symbol in its nation's style, and the calibre written beside it.
var DHBatterySymbol.ESymbolStyle SymbolStyle;
var DHBatterySymbol.ESymbolWeapon SymbolWeapon;
var DHBatterySymbol.ESymbolWeight SymbolWeight;
var localized string CalibreText;
var localized string PoolText; // What the pool has left, {0}, of what it started with, {1}.
var array<SMunition> Munitions;
// Missions only this package fires, whatever the nation's doctrine, such as a rocket salvo.
var array<class<DHArtilleryMission> > Missions;
var int RocketsPerLauncher; // For rocket packages, the rockets each launcher fires in a salvo.
var bool bUsesDoctrine; // Whether it fires the doctrine's missions and larger scales, as well as its own missions.
var bool bHasSheaf; // Whether the caller chooses a sheaf. Otherwise every gun aims at the mark.
// Whether other batteries can join it at the doctrine's larger scales, as divisional and corps
// field and medium regiments did.
var bool bCanFireLargerScales;

var int GunCount; // The guns in the battery. Each salvo fires one shell per gun.
var int RoundCount; // The shells the battery can fire in a round, at the Normal amount.
var int MaxBatteryCount; // The most batteries a map can give one entry.
// The batteries an entry gets on a legacy map for each Red Orchestra SideData battery size.
var int LegacyBatteryCounts[3];
// The guns' probable errors, in metres: half of all shells land within this distance of the aim
// point along the line of fire (range) and across it (deflection), as in a firing table.
var float RangeErrorMeters;
var float DeflectionErrorMeters;
// The time from the request until the guns fire their first salvo, randomised by 15% either way. Their
// shells then take their time of flight to land. It is about a twelfth of the time WW2 guns took to
// answer a call, without the flight (US battalions 3-4 minutes, British regiments about 1).
var int DelaySeconds;
var int CooldownSeconds; // The time from a request until another one can be confirmed...
var int CooldownSecondsPerRound; // ...plus this much for each shell the mission fires.
// The range of angles of fall, in degrees, that the guns' shells come down at. Each mission picks one,
// standing for the charge and range it fires at. Howitzers fired the lightest charge that reached,
// which gave the steepest fall (TM 6-215, 1941).
var float MinFallAngleDegrees;
var float MaxFallAngleDegrees;
// The range band, in metres from the mark, that the guns stand at off the map, and how long their
// shells fly at each end of it, firing the lightest charge that reaches, to time the firing sound by.
// Worked out from firing tables (NavWeaps, the 105 mm M2A1's) and, for guns without one, a trajectory
// model fitted to each gun's muzzle velocity, shell weight and maximum range.
var float MinGunRangeMeters;
var float MaxGunRangeMeters;
var float MinRangeFlightSeconds;
var float MaxRangeFlightSeconds;
// Whether a flatter fall means a shorter range, so a mission's angle of fall picks its batteries'
// range within the band, as it does for guns firing one charge, such as a ship's. Mortars fall at
// about the same angle at any range, as they change their charge instead.
var bool bRangeFollowsFallAngle;

// Returns how long the guns' shells fly to a range, in seconds, between the band's ends.
static function float GetFlightSeconds(float RangeMeters)
{
    local float Alpha;

    Alpha = 0.0;

    if (default.MaxGunRangeMeters > default.MinGunRangeMeters)
    {
        Alpha = FClamp(
            (RangeMeters - default.MinGunRangeMeters) / (default.MaxGunRangeMeters - default.MinGunRangeMeters),
            0.0,
            1.0
            );
    }

    return Lerp(Alpha, default.MinRangeFlightSeconds, default.MaxRangeFlightSeconds);
}

// Returns the text for what the package's pool has left of what it started with.
static function string GetPoolText(int PoolLeft, int PoolLimit)
{
    return Repl(Repl(default.PoolText, "{0}", PoolLeft), "{1}", PoolLimit);
}

// Returns whether the package fires a mission of its own.
static function bool HasMission(class<DHArtilleryMission> MissionClass)
{
    local int i;

    for (i = 0; i < default.Missions.Length; ++i)
    {
        if (MissionClass != none && MissionClass == default.Missions[i])
        {
            return true;
        }
    }

    return false;
}

// Returns the battery's shells for the round at an amount.
static function int GetRoundCount(EArtilleryAmount Amount)
{
    switch (Amount)
    {
        case AMOUNT_Low:
            return Round(default.RoundCount * 0.5);
        case AMOUNT_High:
            return Round(default.RoundCount * 1.5);
        default:
            return default.RoundCount;
    }
}

// Returns the cooldown after a fire mission of a number of shells.
static function int GetCooldownSeconds(int MissionRoundCount)
{
    return default.CooldownSeconds + (default.CooldownSecondsPerRound * MissionRoundCount);
}

defaultproperties
{
    SymbolStyle=SYMBOL_US
    SymbolWeapon=WEAPON_Howitzer
    SymbolWeight=WEIGHT_Light
    MenuName="Artillery"
    BatteryText="1 Battery"
    BatteriesText="{0} Batteries"
    PoolText="{0}/{1}"
    MaxBatteryCount=3
    bUsesDoctrine=true
    bHasSheaf=true
    LegacyBatteryCounts(0)=1
    LegacyBatteryCounts(1)=2
    LegacyBatteryCounts(2)=3
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_105mm')
    GunCount=4
    RoundCount=72
    MinFallAngleDegrees=25.0
    MaxFallAngleDegrees=45.0
    MinGunRangeMeters=4000.0
    MaxGunRangeMeters=9000.0
    MinRangeFlightSeconds=20.0
    MaxRangeFlightSeconds=32.0
    bRangeFollowsFallAngle=true
    RangeErrorMeters=18.0
    DeflectionErrorMeters=5.0
    DelaySeconds=15
    CooldownSeconds=60
    CooldownSecondsPerRound=4
}
