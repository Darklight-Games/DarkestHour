//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHNetworkStatusMessage extends GUIPage;

var private bool bIsClosing;

var localized string LeaveMPButtonText;
var localized string LeaveSPButtonText;

var float ButtonWidth;
var float ButtonHeight;
var float ButtonHGap;
var float ButtonVGap;
var float BarHeight;
var float BarVPos;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
    super.InitComponent(MyController, MyOwner);

    PlayerOwner().ClearProgressMessages();
}

function bool InternalOnClick(GUIComponent Sender)
{
    if (Sender == Controls[1])
    {
        Controller.CloseMenu(false);
    }

    return true;
}

// Ensures that closing this message (via the OK button or ESC) returns the
// player to the menus they were on before connecting (e.g., the server
// browser). The page is closed normally (which opens the main menu if nothing
// is beneath it), then the menus saved when the connection began are restored.
function bool InternalOnCanClose(optional bool bCancelled)
{
    local GUIController C;

    if (bIsClosing || Controller == none)
    {
        return true;
    }

    // Closing this page clears its Controller reference, so keep our own.
    C = Controller;

    bIsClosing = true;
    C.CloseMenu(bCancelled);
    bIsClosing = false;

    C.PerformRestore();

    return false;
}

event HandleParameters(string Param1, string Param2)
{
    GUILabel(Controls[2]).Caption = Param1 $ "|" $ Param2;

    PlayerOwner().ClearProgressMessages();
}

defaultproperties
{
    OnCanClose=InternalOnCanClose
    bRequire640x480=false
    OpenSound=Sound'ROMenuSounds.msfxEdit'

    Begin Object Class=GUIButton Name=NetStatBackground
        StyleName="SquareBar"
        WinTop=0.375
        WinHeight=0.25
        bAcceptsInput=false
        bNeverFocus=true
        OnKeyEvent=NetStatBackground.InternalOnKeyEvent
    End Object
    Controls(0)=GUIButton'DH_Interface.NetStatBackground'

    Begin Object Class=GUIButton Name=NetStatOk
        Caption="OK"
        WinTop=0.675
        WinLeft=0.375
        WinWidth=0.25
        WinHeight=0.05
        bBoundToParent=true
        OnClick=DHNetworkStatusMessage.InternalOnClick
        OnKeyEvent=NetStatOk.InternalOnKeyEvent
    End Object
    Controls(1)=GUIButton'DH_Interface.NetStatOk'

    Begin Object Class=GUILabel Name=NetStatLabel
        TextAlign=TXTA_Center
        TextColor=(B=255,G=255,R=255)
        TextFont="DHLargeFont"
        bMultiLine=true
        WinTop=0.125
        WinHeight=0.5
        bBoundToParent=true
    End Object
    Controls(2)=GUILabel'DH_Interface.NetStatLabel'

    WinTop=0.375
    WinHeight=0.25
}
