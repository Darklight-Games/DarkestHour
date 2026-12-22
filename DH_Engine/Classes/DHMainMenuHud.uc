//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMainMenuHud extends HUD;

// Draws the progress messages (e.g., "Connecting") in the DH font, which has the
// glyphs for every language, instead of the HUD's ProgressFontName.
simulated event PostRender(Canvas C)
{
    if (C != none)
    {
        ProgressFontFont = Class'DHHud'.static.GetConsoleFont(C);
    }

    super.PostRender(C);
}
