//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DH_SprenggranatpatroneDamType extends DHThrowableExplosiveDamageType
    abstract;

defaultproperties
{
    HUDIcon=Texture'InterfaceArt_tex.artkill' // the mortar explosion icon, as the round is fired from a launcher rather than thrown
    DeathString="%o was torn apart by %k's close defence weapon."
    FemaleSuicide="%o was careless with her own close defence weapon."
    MaleSuicide="%o was careless with his own close defence weapon."
}
