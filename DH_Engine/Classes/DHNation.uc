//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHNation extends Object
    abstract;

// Name
var localized string NationName;
// usagi:ignore[variable-set-but-never-read]
var string NativeNationName;

var class<DHVoicePack> VoicePackClass;

var class<DHConstructionLoadout> DefaultConstructionLoadoutClass;
var class<DHArtilleryLoadout> DefaultArtilleryLoadoutClass;

// Rally Point
var class<DHSquadRallyPoint> RallyPointClass;

// Flags
var Material DeployMenuFlagTexture;
var HudBase.SpriteWidget MapFlagIconSpriteWidget;

// Squads
var string DefaultSquadNames[8];

var Sound RoundStartSound;

// Supply
var class<DHVehicle> SupplyTruckClass;

var int SquadSize;

defaultproperties
{
    SquadSize=10
}
