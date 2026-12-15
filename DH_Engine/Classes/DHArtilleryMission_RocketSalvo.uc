//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// One full salvo from a rocket battery: every launcher fires all its rockets in
// a few seconds, saturating an area around the mark. A rocket package's pool
// counts salvos, not rockets.
//==============================================================================

class DHArtilleryMission_RocketSalvo extends DHArtilleryMission
    abstract;

var localized string SalvoText;

// Every launcher fires every rocket it holds.
static function int GetRoundCount(
    class<DHArtilleryPackage> PackageClass,
    int MunitionIndex,
    int RoundsPerGun,
    int DurationSeconds,
    int BatteryCount
    )
{
    if (PackageClass == none || MunitionIndex < 0 || MunitionIndex >= PackageClass.default.Munitions.Length)
    {
        return 0;
    }

    return PackageClass.default.GunCount * Max(1, PackageClass.default.RocketsPerLauncher) * Max(1, BatteryCount);
}

// A salvo costs one from the pool for each battery, however many rockets it fires.
static function int GetPoolCost(int ShellCount, int BatteryCount)
{
    if (ShellCount <= 0)
    {
        return 0;
    }

    return Max(1, BatteryCount);
}

static function string GetAmountText(int Amount)
{
    return default.SalvoText;
}

// The launchers ripple-fire their rockets.
static function GetSalvoInterval(class<DHArtilleryShell> ShellClass, out float MinSeconds, out float MaxSeconds)
{
    MinSeconds = 0.2;
    MaxSeconds = 0.5;
}

// Every launcher aims at the mark; the rockets' wide dispersion covers the area.
static function Vector GetAimOffset(
    int GunIndex,
    int GunCount,
    int SalvoIndex,
    float GunSpacing,
    Vector LineDirection,
    Vector AdvanceDirection,
    class<DHArtilleryShell> ShellClass
    );

defaultproperties
{
    MenuName="Rocket Salvo"
    bFiresRockets=true
    AmountChoices(0)=1
    ShellIntervalMultiplier=0.2
    SalvoText="1 salvo"
}
