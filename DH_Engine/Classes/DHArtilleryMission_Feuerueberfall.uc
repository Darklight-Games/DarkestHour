//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German surprise fire: one or two very rapid volleys from every gun, called
// with a quick response, before the enemy can take cover. The battery needs
// longer to be ready again afterwards.
//==============================================================================

class DHArtilleryMission_Feuerueberfall extends DHArtilleryMission
    abstract;

// The volleys follow each other as fast as the guns can be reloaded.
static function GetSalvoInterval(
    class<DHArtilleryShell> ShellClass,
    int SalvoIndex,
    out float MinSeconds,
    out float MaxSeconds
    )
{
    MinSeconds = 4.0;
    MaxSeconds = 8.0;
}

defaultproperties
{
    MenuName="Feuerüberfall"
    bHasSheaf=true
    bUsesMarkedLine=true
    AmountChoices(0)=1
    AmountChoices(1)=2
    DelayMultiplier=0.5
    CooldownMultiplier=1.5
    Munitions(0)=Class'DHArtilleryMunition_HE'
    Munitions(1)=Class'DHArtilleryMunition_WP'
}
