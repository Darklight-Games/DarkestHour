//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Shows a team the estimated location of an enemy gun plotted by its sound
// ranging. The icon stays hidden until the plot's first report is in.
//==============================================================================

class DHMapIconAttachment_CounterBatteryPlot extends DHMapIconAttachment
    notplaceable;

var byte ErrorMeters; // The estimated error of the plot.
var Color IconColor;
var localized string ErrorCaptionFormat;

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        ErrorMeters;
}

// Moves the icon to the plot's latest estimate and shows it to the team.
function SetPlot(Vector EstimatedLocation, float NewErrorMeters)
{
    local DHGameReplicationInfo GRI;
    local float X, Y;

    GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    GRI.GetMapCoords(EstimatedLocation, X, Y);
    Quantized2DPose = Class'UQuantize'.static.QuantizeClamped2DPose(X, Y, 0);
    ErrorMeters = byte(Clamp(Round(NewErrorMeters), 0, 255));
    SetVisibilityIndex(VISIBLE_Team);
}

function EVisibleFor GetVisibility()
{
    return VISIBLE_None;
}

simulated function Color GetIconColor(DHPlayer PC)
{
    return default.IconColor;
}

simulated function string GetCaption(DHPlayer PC)
{
    return Repl(ErrorCaptionFormat, "{0}", ErrorMeters);
}

defaultproperties
{
    IconMaterial=Texture'DH_InterfaceArt2_tex.artillery'
    IconColor=(R=255,G=0,B=0,A=255)
    ErrorCaptionFormat="±{0}m"
    bTrackDangerZone=false
}
