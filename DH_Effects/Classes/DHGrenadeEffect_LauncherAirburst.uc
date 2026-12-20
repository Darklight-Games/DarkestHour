//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

// Airburst for rounds fired from a vehicle's launcher, which burst right next to the vehicle, so fragments need to hit vehicles.
class DHGrenadeEffect_LauncherAirburst extends DHGrenadeEffect_Airburst;

defaultproperties
{
    bShouldCheckVehicles=true
}
