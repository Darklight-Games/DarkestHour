//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A support package is one kind of off-map artillery a team can call, such as
// a nation's field howitzers. Abstract category bases (e.g.
// DHArtilleryPackage_Field) hold one nation-specific class each
// (e.g. DHArtilleryPackage_Field_USA).
//==============================================================================

class DHArtilleryPackage extends Object
    abstract;

// How one battery of this package fires. Each fire mission picks its gun and
// salvo counts at random from the ranges.
struct SBatterySettings
{
    var int Limit; // The number of fire missions per round.
    var int GunCountMin; // The number of shells in each salvo.
    var int GunCountMax;
    var int SalvoCountMin; // The number of salvoes in each fire mission.
    var int SalvoCountMax;
    var int Spread; // The largest distance of a shell from the target along each axis, in Unreal units.
    var int DelaySeconds; // The time from the request to the first salvo, randomised by 15% either way.
    var int IntervalSeconds; // The time from a request until another one can be confirmed.
};

var array<class<DHArtilleryMunition> > Munitions;
var SBatterySettings BatterySettings;

defaultproperties
{
    Munitions(0)=Class'DHArtilleryMunition_HE'
    BatterySettings=(Limit=2,GunCountMin=4,GunCountMax=6,SalvoCountMin=2,SalvoCountMax=3,Spread=1000,DelaySeconds=30,IntervalSeconds=300)
}
