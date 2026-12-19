//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

/*
An info class, not a weapon actor, holding common information about a vehicle-mounted smoke launcher system
Avoids repeating the same information potentially for many vehicles, clogging up the cannon class
A bit of a component approach to an extra vehicle weapon, although only to weapon system info provide info, not acting as a functional weapon component
Includes a variety of self-descriptive static functions, giving user-friendly access to smoke launcher information that's derived from an array
*/

class DHVehicleSmokeLauncher extends Object;

// A type of ammo the launcher can fire, e.g. smoke or HE.
struct AmmoType
{
    var class<Projectile> ProjectileClass; // the projectile class
    // TODO: probably move InitialAmmo to cannon's def props, as no. of rounds carried is likely to vary from vehicle to vehicle
    var byte InitialAmmo; // the initial & maximum no. of rounds carried
    var Material HUDAmmoIcon; // ammo icon for the HUD display
    var Material HUDAmmoReloadTexture; // ammo reload icon for the HUD display (the red overlay to show reloading progress)
};

var array<AmmoType> AmmoTypes; // the selectable ammo types (the first is selected by default)
var byte ProjectilesPerFire; // no. of projectiles launched each time fire button is pressed (external launchers are often paired)
var array<Rotator> FireRotation; // the firing rotation to launch the projectile(s), relative to vehicle - may be multiple for external launchers
var float Spread; // random spread of launched projectiles
var Sound FireSound; // firing sound
var bool bCanBeReloaded; // whether smoke launcher can be reloaded after firing (not for external launch tubes)
var array<DHVehicleWeapon.ReloadStage> ReloadStages; // stages for multi-part reload, including sounds, durations & HUD reload icon proportions
var byte NumRotationSettings; // how many rotation settings there are for a smoke launcher that can be rotated to aim it
var array<float> RangeSettingSpeedModifier; // initial launch speed for projectiles fired from a smoke launcher has a range adjustment mechanism
var bool bShowHUDInfo; // whether to show ammo & any other information on the commander's HUD

// Returns the number of selectable ammo types.
static function int GetNumAmmoTypes()
{
    return default.AmmoTypes.Length;
}

// Returns the projectile class of the given ammo type.
static function class<Projectile> GetProjectileClass(int AmmoIndex)
{
    if (AmmoIndex >= 0 && AmmoIndex < default.AmmoTypes.Length)
    {
        return default.AmmoTypes[AmmoIndex].ProjectileClass;
    }

    return none;
}

// Returns the initial & maximum no. of rounds carried of the given ammo type.
static function byte GetInitialAmmo(int AmmoIndex)
{
    if (AmmoIndex >= 0 && AmmoIndex < default.AmmoTypes.Length)
    {
        return default.AmmoTypes[AmmoIndex].InitialAmmo;
    }

    return 0;
}

// Returns the HUD ammo icon of the given ammo type.
static function Material GetHUDAmmoIcon(int AmmoIndex)
{
    if (AmmoIndex >= 0 && AmmoIndex < default.AmmoTypes.Length)
    {
        return default.AmmoTypes[AmmoIndex].HUDAmmoIcon;
    }

    return none;
}

// Returns the HUD reload overlay of the given ammo type.
static function Material GetHUDAmmoReloadTexture(int AmmoIndex)
{
    if (AmmoIndex >= 0 && AmmoIndex < default.AmmoTypes.Length)
    {
        return default.AmmoTypes[AmmoIndex].HUDAmmoReloadTexture;
    }

    return none;
}

static function int GetNumberOfLauncherTubes()
{
    return default.FireRotation.Length;
}

static function Rotator GetFireRotation(optional byte LauncherIndex)
{
    if (LauncherIndex < default.FireRotation.Length)
    {
        return default.FireRotation[LauncherIndex];
    }

    return rot(0, 0, 0);
}

static function Sound GetReloadStageSound(byte StageIndex)
{
    if (StageIndex < default.ReloadStages.Length)
    {
        return default.ReloadStages[StageIndex].Sound;
    }

    return none;
}

static function float GetReloadStageDuration(byte StageIndex)
{
    if (StageIndex < default.ReloadStages.Length)
    {
        return default.ReloadStages[StageIndex].Duration;
    }

    return 0.0;
}

static function float GetReloadHUDProportion(byte StageIndex)
{
    if (StageIndex < default.ReloadStages.Length)
    {
        return default.ReloadStages[StageIndex].HUDProportion;
    }

    return 0.0;
}

static function bool CanRotate()
{
    return default.NumRotationSettings > 0;
}

static function bool CanAdjustRange()
{
    return default.RangeSettingSpeedModifier.Length > 0;
}

static function int GetMaxRangeSetting()
{
    return default.RangeSettingSpeedModifier.Length - 1;
}

// Gets reduction factor for projectile's initial launch speed for given range setting, for smoke launchers that have a range adjustment mechanism
static function float GetLaunchSpeedModifier(byte RangeSetting)
{
    if (RangeSetting < default.RangeSettingSpeedModifier.Length)
    {
        return default.RangeSettingSpeedModifier[RangeSetting];
    }

    return 0.0;
}

static function StaticPrecache(LevelInfo L)
{
    local int i;

    if (L == none)
    {
        return;
    }

    for (i = 0; i < default.AmmoTypes.Length; ++i)
    {
        if (default.AmmoTypes[i].HUDAmmoIcon != none)
        {
            L.AddPrecacheMaterial(default.AmmoTypes[i].HUDAmmoIcon);
        }

        if (default.AmmoTypes[i].HUDAmmoReloadTexture != none)
        {
            L.AddPrecacheMaterial(default.AmmoTypes[i].HUDAmmoReloadTexture);
        }
    }
}

// New debug function to set/adjust the firing offset (called from a debug exec in the cannon pawn class)
static function SetFireOffset(DHVehicleCannon Cannon, string NewX, string NewY, string NewZ)
{
    local Vector FireLocation;
    local Rotator VehicleRotation;

    if (Cannon != none)
    {
        Cannon.Log(
            Cannon.Tag @ "SmokeLauncherFireOffset =" @ float(NewX) @ float(NewY) @ float(NewZ) @ "(was"
                @ Cannon.SmokeLauncherFireOffset[0] $ ")"
            );
        Cannon.SmokeLauncherFireOffset[0].X = float(NewX);
        Cannon.SmokeLauncherFireOffset[0].Y = float(NewY);
        Cannon.SmokeLauncherFireOffset[0].Z = float(NewZ);

        if (Cannon.bHasTurret)
        {
            VehicleRotation = Cannon.GetBoneRotation(Cannon.YawBone);
        }
        else
        {
            VehicleRotation = Cannon.Rotation;
        }

        FireLocation = Cannon.Location + (Cannon.SmokeLauncherFireOffset[0] >> VehicleRotation);
        Cannon.ClearStayingDebugLines();
        Cannon.DrawStayingDebugLine(
            FireLocation,
            FireLocation + (100.0 * Vector(Cannon.SmokeLauncherClass.static.GetFireRotation(0)) >> VehicleRotation),
            255, 0, 0
            );
        Cannon.DrawStayingDebugLine(
            FireLocation - (20.0 * Vector(VehicleRotation)), FireLocation + (20.0 * Vector(VehicleRotation)), 0, 255, 0
            );
    }
}

defaultproperties
{
    ProjectilesPerFire=1
    Spread=0.03
    bShowHUDInfo=true
    bCanBeReloaded=true
    ReloadStages(0)=(Sound=Sound'Inf_Weapons_Foley.mg34_reload01_000',Duration=1.24) // TODO: get some suitable stage reload sounds to replace these placeholders
    ReloadStages(1)=(Sound=Sound'Inf_Weapons_Foley.mg34_reload02_039',Duration=2.03,HUDProportion=0.7)
    ReloadStages(2)=(Sound=Sound'Inf_Weapons_Foley.mg34_reload03_104',Duration=2.07,HUDProportion=0.4)
}
