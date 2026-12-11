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
    abstract;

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
var array<SMunition> Munitions;

var int GunCount; // The guns in the battery. Each salvo fires one shell per gun.
var int RoundCount; // The shells the battery can fire in a round, at the Normal amount.
var int RoundsPerGun; // The salvoes in a fire mission.
var int Spread; // The largest distance of a shell from the target along each axis, in Unreal units.
var int DelaySeconds; // The time from the request to the first salvo, randomised by 15% either way.
var int CooldownSeconds; // The time from a request until another one can be confirmed...
var int CooldownSecondsPerRound; // ...plus this much for each shell the mission fires.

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

// Returns the shells a fire mission fires, given the shells the battery has left.
static function int GetMissionRoundCount(int RoundsRemaining)
{
    return Clamp(default.GunCount * default.RoundsPerGun, 0, RoundsRemaining);
}

// Returns the cooldown after a fire mission of a number of shells.
static function int GetCooldownSeconds(int MissionRoundCount)
{
    return default.CooldownSeconds + (default.CooldownSecondsPerRound * MissionRoundCount);
}

defaultproperties
{
    MenuName="Artillery"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_105mm')
    GunCount=4
    RoundCount=72
    RoundsPerGun=3
    Spread=1000
    DelaySeconds=30
    CooldownSeconds=60
    CooldownSecondsPerRound=4
}
