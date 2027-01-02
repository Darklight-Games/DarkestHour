//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth field artillery: 25-pounder gun-howitzers, counted in troops of
// 4 guns, two to a battery. A legacy map gets a battery, a battery and a troop,
// or two batteries.
//==============================================================================

class DHArtilleryPackage_Field_Britain extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    SymbolWeapon=WEAPON_GunHowitzer
    CalibreText="25-pr"
    MinFallAngleDegrees=20.0
    MaxFallAngleDegrees=35.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_88mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    BatteryText="1 Troop"
    BatteriesText="{0} Troops"
    GunCount=4
    RoundCount=72
    MaxBatteryCount=4
    LegacyBatteryCounts(0)=2
    LegacyBatteryCounts(1)=3
    LegacyBatteryCounts(2)=4
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_88mm')
    Munitions(3)=(MunitionClass=Class'DHArtilleryMunition_HEVT',ShellClass=Class'DHArtilleryShell_88mm')
}
