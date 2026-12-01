//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
class DHCinematicPlayer extends CinematicPlayer;

// Cancels a pending connection (e.g., pressing ESC on the connecting screen)
// and returns the player to the main menu, restoring any menus (e.g., the
// server browser) that were open when the connection began.
exec function ShowMenu()
{
    local GUIController GC;

    if (Player != none)
    {
        GC = GUIController(Player.GUIController);
    }

    if (GC != none)
    {
        GC.OpenMenu(GC.GetMainMenuClass());
        GC.PerformRestore();
    }

    // On the entry level, cancel any pending connection without reloading the
    // level. Reloading respawns this controller (restarting the menu music)
    // and closes any non-persistent menus that were just restored.
    if (Level.IsPendingConnection() || Level.IsEntry())
    {
        ConsoleCommand("CANCEL");
    }
    else
    {
        ConsoleCommand("DISCONNECT");
    }
}

auto state PlayerWaiting
{
    function bool IsSpectating();
    function ProcessMove(float DeltaTime, Vector NewAccel, eDoubleClickDir DoubleClickMove, Rotator DeltaRot);
    function PlayerMove(float DeltaTime);
    exec function Fire(optional float F);
    function bool CanRestartPlayer();

    function BeginState()
    {
        bFixedCamera = true;

        CameraDist = default.CameraDist;

        if (PlayerReplicationInfo != none)
        {
            PlayerReplicationInfo.SetWaitingPlayer(true);
        }

        bCollideWorld = true;
    }
}
