//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German artillery: adds the Feuerüberfall, a sudden, rapid concentration.
//==============================================================================

class DHArtilleryDoctrine_Germany extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    Missions(3)=Class'DHArtilleryMission_Feuerueberfall'
}
