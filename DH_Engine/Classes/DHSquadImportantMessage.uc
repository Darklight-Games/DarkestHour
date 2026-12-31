//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Class for important squad messages that should be shown at the whole screen.
//==============================================================================

class DHSquadImportantMessage extends LocalMessage;

var localized string SLPromotionMessage, ASLPromotionMessage;

static function string GetString(
    optional int S,
    optional PlayerReplicationInfo RelatedPRI_1,
    optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject
    )
{
    switch (S)
    {
        case 1:
            return default.SLPromotionMessage;
        case 2:
            return default.ASLPromotionMessage;
    }

    return "";
}

defaultproperties
{
    SLPromotionMessage="You are the squad leader now."
    ASLPromotionMessage="You are the assistant squad leader now."

    DrawColor=(R=0,G=252,B=126,A=255)
    bFadeMessage=true
    bIsConsoleMessage=false
    bIsUnique=true
    Lifetime=8.0
    PosY=0.15
}
