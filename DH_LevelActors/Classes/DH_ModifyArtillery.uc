//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

// This actor allows level designers to enable/disable artillery on certain
// events.
//
// TODO: Broadcast announcement messages when artillery changes it's status.

class DH_ModifyArtillery extends DH_ModifyActors;

struct SArtilleryStatusModifier
{
    var() int ArtilleryTypeIndex; // In DH_LevelInfo.ArtilleryTypes, or in its Artillery entries after them. A legacy entry modifies its whole loadout.
    var() StatusModifyType HowToModify;
};

var() array<SArtilleryStatusModifier> ArtilleryStatusModifiers;

function PostBeginPlay()
{
    super.PostBeginPlay();

    if (ArtilleryStatusModifiers.Length <= 0)
    {
        Warn("No actions are specified. Self-destructing!");
        Destroy();
    }
}

event Trigger(Actor Other, Pawn EventInstigator)
{
    local DarkestHourGame DHG;
    local DHGameReplicationInfo GRI;
    local int i, j;
    local bool bHasModified;

    DHG = DarkestHourGame(Level.Game);

    if (DHG != none)
    {
        GRI = DHG.GRI;
    }

    if (GRI == none || DHG.DHLevelInfo == none)
    {
        Warn("Fatal error!");
        return;
    }

    for (i = 0; i < ArtilleryStatusModifiers.Length; ++i)
    {
        bHasModified = false;

        for (j = 0; j < arraycount(GRI.ArtilleryTypeInfos) && j < DHG.DHLevelInfo.ArtilleryEvaluated.Length; ++j)
        {
            if (DHG.DHLevelInfo.ArtilleryEvaluated[j].ModifierIndex != ArtilleryStatusModifiers[i].ArtilleryTypeIndex)
            {
                continue;
            }

            bHasModified = true;

            switch (ArtilleryStatusModifiers[i].HowToModify)
            {
                case SMT_Activate:
                    GRI.ArtilleryTypeInfos[j].bIsAvailable = true;
                    break;

                case SMT_Deactivate:
                    GRI.ArtilleryTypeInfos[j].bIsAvailable = false;
                    break;

                case SMT_Toggle:
                    GRI.ArtilleryTypeInfos[j].bIsAvailable = !GRI.ArtilleryTypeInfos[j].bIsAvailable;
                    break;
            }
        }

        if (!bHasModified)
        {
            Warn(
                "Failed action [" $ i $ "]: no artillery has ArtilleryTypeIndex"
                    @ ArtilleryStatusModifiers[i].ArtilleryTypeIndex $ "."
                );
        }
    }
}

defaultproperties
{
    Texture=Texture'Engine.S_Trigger'
}
