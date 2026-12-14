//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Vehicle Hit Points position & radius debug interaction.
//==============================================================================

class DHVHPDebugInteraction extends DHInteraction;

var float MoveSpeed;
var float RadiusChange;

var config Color TextColour;

var localized string OffsetStr, RadiusStr, SpeedStr, DebugModeName, IndexStr;
var localized array<string> ControlsStrings;

private function DHPlayer GetPlayerController()
{
    return DHPlayer(ViewportOwner.Actor);
}

simulated function PostRender(Canvas C)
{
    local DHPlayer PC;
    local int i;

    super.PostRender(C);

    PC = GetPlayerController();

    if (PC == none || !PC.VHPDebug.bDebugVHP || PC.VHPDebug.DebugVehicle == none)
    {
        return;
    }

    C.Font = Class'DHHUD'.static.GetSmallerMenuFont(C);

    C.SetPos(0, 0);

    C.SetDrawColor(TextColour.B, TextColour.G, TextColour.R);

    C.DrawText(DebugModeName);
    C.DrawText(OffsetStr @ string(PC.GetVHPPos()));
    C.DrawText(RadiusStr @ string(PC.GetVHPRadius()));
    C.DrawText(SpeedStr @ MoveSpeed);
    C.DrawText(IndexStr @ PC.VHPDebug.HPIndex);

    for (i = 0; i < ControlsStrings.Length; i++)
    {
        C.DrawText(ControlsStrings[i]);
    }
}

function bool KeyEvent(EInputKey Key, EInputAction Action, float Delta)
{
    local DHPlayer PC;

    PC = GetPlayerController();

    if (PC == none || !PC.VHPDebug.bDebugVHP || Action != IST_Press || PC.VHPDebug.DebugVehicle == none)
    {
        return false;
    }

    switch (Key)
    {
        case IK_E:
            MoveSpeed += 0.1;
            return true;

        case IK_Q:
            MoveSpeed -= 0.1;
            MoveSpeed = FClamp(MoveSpeed, 0.1, 20.0);
            return true;

        case IK_Up:
            PC.MoveHitPoint(MoveSpeed, 0.0, 0.0);
            return true;

        case IK_Down:
            PC.MoveHitPoint(-MoveSpeed, 0.0, 0.0);
            return true;

        case IK_Left:
            PC.MoveHitPoint(0.0, -MoveSpeed, 0.0);
            return true;

        case IK_Right:
            PC.MoveHitPoint(0.0, MoveSpeed, 0.0);
            return true;

        case IK_PageUp:
            PC.MoveHitPoint(0.0, 0.0, MoveSpeed);
            return true;

        case IK_PageDown:
            PC.MoveHitPoint(0.0, 0.0, -MoveSpeed);
            return true;

        case IK_Minus:
            PC.SetHitPointRadius(-RadiusChange);
            return true;

        case IK_Equals:
            PC.SetHitPointRadius(RadiusChange);
            return true;

        case IK_Escape:
            PC.VHPDebug.bDebugVHP = false;
            MoveSpeed = default.MoveSpeed;
            return true;

        case IK_Space:
            PC.NextVHPIndex();
            return true;

        default:
            return false;
    }
}

defaultproperties
{
    ControlsStrings(0)="Arrows/ PgUp/ PgDown - move hp"
    ControlsStrings(1)="-/+ - change radius"
    ControlsStrings(2)="Q/E - change speed"
    ControlsStrings(3)="Esc - exit debug mode"

    OffsetStr="Offset"
    RadiusStr="Radius"
    SpeedStr="Move speed"
    DebugModeName="Darkest Hour Vehicle Hit point debug mode"
    IndexStr="Current Index:"

    MoveSpeed=1.0
    RadiusChange=0.2

    bVisible=true
    TextColour=(B=255,G=255,R=255)
}
