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
    local DHSquadReplicationInfo SRI;
    local string SquadName;
    local int ExtraValue;

    Class'UInteger'.static.ToShorts(S, S, ExtraValue);

    switch (S)
    {
        case 1:
            SRI = DHSquadReplicationInfo(OptionalObject);

            if (SRI != none && RelatedPRI_1 != none && RelatedPRI_1.Team != none)
            {
                SquadName = SRI.GetSquadName(RelatedPRI_1.Team.TeamIndex, ExtraValue);
                return Repl(default.SLPromotionMessage, "[%SQUADNAME%]", SquadName);
            }
            return "";
        case 2:
            SRI = DHSquadReplicationInfo(OptionalObject);

            if (SRI != none && RelatedPRI_1 != none && RelatedPRI_1.Team != none)
            {
                SquadName = SRI.GetSquadName(RelatedPRI_1.Team.TeamIndex, ExtraValue);
                return Repl(default.ASLPromotionMessage, "[%SQUADNAME%]", SquadName);
            }
            return "";
    }

    return "";
}

defaultproperties
{
    SLPromotionMessage="You have been promoted to the squad leader of [%SQUADNAME%] squad."
    ASLPromotionMessage="You have been promoted to the assistant squad leader of [%SQUADNAME%] squad."

    DrawColor=(R=0,G=252,B=126,A=255)
    bFadeMessage=true
    bIsConsoleMessage=false
    bIsUnique=true
    Lifetime=8.0
    PosY=0.15
}
