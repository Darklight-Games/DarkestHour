//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// TODO: Should maybe just have an "ignore placement rules" flag?
//==============================================================================

class DHMountedWeaponProxy extends DHConstructionProxy;

// Modified to skip all of the normal construction checks since this object is already in-hand.
function DHActorProxy.ActorProxyError GetContextError(Context Context);

function ActorProxyError GetPawnError()
{
    local DHPawn P;
    local DHMountedWeapon MW;
    local ActorProxyError E;

    P = DHPawn(Instigator);

    if (P == none)
    {
        return E;
    }

    MW = DHMountedWeapon(P.Weapon);

    if (MW == none)
    {
        return E;
    }

    if (!MW.IsInState('Idle'))
    {
        E.Type = ERROR_PlayerBusy;
        return E;
    }

    if (P.bLeanLeft || P.bLeanRight) // Do not allow player to deploy mmg/mortar while he is leaning
    {
        E.Type = ERROR_Leaning;
        return E;
    }

    // Do not allow player to deploy the stationary weapon if he isn't crouched and weapon is encumbering.
    if (!P.bIsCrouched && MW.bIsEncumbering)
    {
        E.Type = ERROR_PlayerIsntCrouched;
        return E;
    }

    return E;
}

protected simulated function bool CanPlaceInDangerZone()
{
    // There's no reason to restrict mounted weapons from being placed in the danger zone.
    return true;
}
