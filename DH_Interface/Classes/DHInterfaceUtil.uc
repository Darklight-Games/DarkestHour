//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHInterfaceUtil extends GUI;

final simulated static function int SetROStyle(GUIController MyController, array<GUIComponent> Components)
{
    return Components.Length;
}

final simulated static function int ReformatLists(GUIController MyController, GUIMultiColumnListBox MyListBox)
{
    return -1;
}
