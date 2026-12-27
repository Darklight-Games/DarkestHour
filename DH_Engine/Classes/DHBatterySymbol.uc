//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Draws a support package's battery as its nation's period map symbol, with
// lines and boxes rather than textures, so one shape serves every calibre and
// weight. Each style follows a wartime manual:
//
//  US: FM 21-30 (1943). A hollow, banded or solid outline for light, medium
//      and heavy, with a flared base for howitzers.
//  German: German Military Symbols (US, 1944). An arrow for guns, a post with
//      crossbars for howitzers, with the calibre in cm written beside.
//  British: FSPB Pamphlet 6A (1943). An arrow between two posts, with no bar,
//      one or two for light, medium and heavy, and a ring for howitzers.
//  Soviet: TM 30-430 (US, 1946). A post between two short lines, with bars at
//      the foot by weight and a dot for howitzers.
//  Italian: Segni convenzionali (1935). A post with two ticks, a dot for
//      howitzers, and bars at the foot for corps and army batteries.
//
// Shapes are laid out on a grid 28 units square.
//==============================================================================

class DHBatterySymbol extends Object
    abstract;

enum ESymbolStyle
{
    SYMBOL_US,
    SYMBOL_German,
    SYMBOL_British,
    SYMBOL_Soviet,
    SYMBOL_Italian,
};

enum ESymbolWeapon
{
    WEAPON_Gun,
    WEAPON_GunHowitzer,
    WEAPON_Howitzer,
    WEAPON_InfantryGun,
    WEAPON_Mortar,
    WEAPON_Rocket,
};

// For the Italian style, light, medium and heavy are division, corps and army batteries.
enum ESymbolWeight
{
    WEIGHT_Light,
    WEIGHT_Medium,
    WEIGHT_Heavy,
};

const GRID_SIZE = 28.0;
const LINE_WIDTH = 1.7;

// Draws a box, in grid units from the symbol's corner.
static function DrawBox(Canvas C, float Left, float Top, float Scale, float X, float Y, float Width, float Height)
{
    C.SetPos(Left + (X * Scale), Top + (Y * Scale));
    C.DrawRect(Texture'Engine.WhiteSquareTexture', FMax(1.0, Width * Scale), FMax(1.0, Height * Scale));
}

// Draws a line, in grid units from the symbol's corner. Upright and level lines are boxes, so they
// keep their width; slanted ones are drawn a pixel at a time side by side.
static function DrawLine(Canvas C, float Left, float Top, float Scale, float X1, float Y1, float X2, float Y2)
{
    local float Width, Offset;
    local int i, Count;

    Width = LINE_WIDTH;

    if (X1 == X2)
    {
        DrawBox(C, Left, Top, Scale, X1 - (Width * 0.5), FMin(Y1, Y2) - (Width * 0.5), Width, Abs(Y2 - Y1) + Width);
        return;
    }

    if (Y1 == Y2)
    {
        DrawBox(C, Left, Top, Scale, FMin(X1, X2) - (Width * 0.5), Y1 - (Width * 0.5), Abs(X2 - X1) + Width, Width);
        return;
    }

    Count = Max(1, Round(Width * Scale));

    for (i = 0; i < Count; ++i)
    {
        Offset = i - ((Count - 1) * 0.5);

        if (Abs(X2 - X1) > Abs(Y2 - Y1))
        {
            Class'HUD'.static.StaticDrawCanvasLine(
                C, Left + (X1 * Scale), Top + (Y1 * Scale) + Offset, Left + (X2 * Scale), Top + (Y2 * Scale) + Offset,
                C.DrawColor
                );
        }
        else
        {
            Class'HUD'.static.StaticDrawCanvasLine(
                C, Left + (X1 * Scale) + Offset, Top + (Y1 * Scale), Left + (X2 * Scale) + Offset, Top + (Y2 * Scale),
                C.DrawColor
                );
        }
    }
}

// Draws the outline of a box, in grid units.
static function DrawOutline(Canvas C, float Left, float Top, float Scale, float X, float Y, float Width, float Height)
{
    DrawLine(C, Left, Top, Scale, X, Y, X + Width, Y);
    DrawLine(C, Left, Top, Scale, X, Y + Height, X + Width, Y + Height);
    DrawLine(C, Left, Top, Scale, X, Y, X, Y + Height);
    DrawLine(C, Left, Top, Scale, X + Width, Y, X + Width, Y + Height);
}

// Draws a circle, in grid units: filled a pixel row at a time, or as an outline of short lines.
static function DrawCircle(
    Canvas C,
    float Left,
    float Top,
    float Scale,
    float X,
    float Y,
    float Radius,
    bool bIsFilled
    )
{
    local float Row, HalfWidth, Angle, NextAngle;
    local int i;

    if (bIsFilled)
    {
        for (Row = -Radius; Row <= Radius; Row += 1.0 / Scale)
        {
            HalfWidth = Sqrt(FMax(0.0, (Radius * Radius) - (Row * Row)));
            DrawBox(C, Left, Top, Scale, X - HalfWidth, Y + Row, HalfWidth * 2.0, 1.0 / Scale);
        }

        return;
    }

    for (i = 0; i < 16; ++i)
    {
        Angle = i * Pi / 8.0;
        NextAngle = (i + 1) * Pi / 8.0;
        DrawLine(
            C, Left, Top, Scale, X + (Cos(Angle) * Radius), Y + (Sin(Angle) * Radius), X + (Cos(NextAngle) * Radius),
            Y + (Sin(NextAngle) * Radius)
            );
    }
}

// Draws a battery symbol in the canvas's draw colour, in a square of a size with its corner at
// Left and Top.
static function DrawSymbol(
    Canvas C,
    float Left,
    float Top,
    float Size,
    ESymbolStyle Style,
    ESymbolWeapon Weapon,
    ESymbolWeight Weight
    )
{
    local float Scale;

    if (C == none || Size <= 0.0)
    {
        return;
    }

    Scale = Size / GRID_SIZE;

    switch (Style)
    {
        case SYMBOL_German:
            DrawGermanSymbol(C, Left, Top, Scale, Weapon);
            break;
        case SYMBOL_British:
            DrawBritishSymbol(C, Left, Top, Scale, Weapon, Weight);
            break;
        case SYMBOL_Soviet:
            DrawSovietSymbol(C, Left, Top, Scale, Weapon, Weight);
            break;
        case SYMBOL_Italian:
            DrawItalianSymbol(C, Left, Top, Scale, Weapon, Weight);
            break;
        default:
            DrawUSSymbol(C, Left, Top, Scale, Weapon, Weight);
            break;
    }
}

// FM 21-30: a box with a stub on top, filled to its weight, and spread legs for a howitzer. A mortar is
// a post through a box, and a rocket launcher two posts (improvised, as the manual has none).
static function DrawUSSymbol(Canvas C, float Left, float Top, float Scale, ESymbolWeapon Weapon, ESymbolWeight Weight)
{
    switch (Weapon)
    {
        case WEAPON_Mortar:
            DrawOutline(C, Left, Top, Scale, 8.0, 11.0, 12.0, 11.0);
            DrawLine(C, Left, Top, Scale, 14.0, 3.0, 14.0, 22.0);
            return;
        case WEAPON_Rocket:
            DrawOutline(C, Left, Top, Scale, 7.0, 11.0, 14.0, 11.0);
            DrawLine(C, Left, Top, Scale, 11.5, 3.0, 11.5, 22.0);
            DrawLine(C, Left, Top, Scale, 16.5, 3.0, 16.5, 22.0);
            return;
        default:
            break;
    }

    if (Weight == WEIGHT_Medium)
    {
        DrawBox(C, Left, Top, Scale, 8.0, 9.0, 12.0, 6.0);
    }
    else if (Weight == WEIGHT_Heavy)
    {
        DrawBox(C, Left, Top, Scale, 8.0, 9.0, 12.0, 13.0);
    }

    DrawOutline(C, Left, Top, Scale, 8.0, 9.0, 12.0, 13.0);
    DrawBox(C, Left, Top, Scale, 12.0, 4.0, 4.0, 5.0);

    if (Weapon == WEAPON_Howitzer || Weapon == WEAPON_GunHowitzer)
    {
        DrawLine(C, Left, Top, Scale, 8.0, 22.0, 4.0, 27.0);
        DrawLine(C, Left, Top, Scale, 20.0, 22.0, 24.0, 27.0);
    }
}

// The 1943 German symbols: an arrow for a gun, a post with two crossbars for a howitzer, an inverted
// T for an infantry gun, an angled tube on a base for a mortar, and a post on splayed legs for a
// Werfer. The calibre, written beside it, tells light from heavy.
static function DrawGermanSymbol(Canvas C, float Left, float Top, float Scale, ESymbolWeapon Weapon)
{
    switch (Weapon)
    {
        case WEAPON_Gun:
            DrawLine(C, Left, Top, Scale, 14.0, 27.0, 14.0, 6.0);
            DrawLine(C, Left, Top, Scale, 9.5, 10.0, 14.0, 3.0);
            DrawLine(C, Left, Top, Scale, 14.0, 3.0, 18.5, 10.0);
            break;
        case WEAPON_InfantryGun:
            DrawLine(C, Left, Top, Scale, 14.0, 26.0, 14.0, 4.0);
            DrawLine(C, Left, Top, Scale, 7.0, 26.0, 21.0, 26.0);
            break;
        case WEAPON_Mortar:
            DrawLine(C, Left, Top, Scale, 6.0, 26.0, 22.0, 26.0);
            DrawLine(C, Left, Top, Scale, 6.0, 26.0, 21.0, 8.0);
            break;
        case WEAPON_Rocket:
            DrawLine(C, Left, Top, Scale, 14.0, 3.0, 14.0, 17.0);
            DrawLine(C, Left, Top, Scale, 14.0, 17.0, 7.0, 27.0);
            DrawLine(C, Left, Top, Scale, 14.0, 17.0, 21.0, 27.0);
            break;
        default:
            DrawLine(C, Left, Top, Scale, 14.0, 27.0, 14.0, 3.0);
            DrawLine(C, Left, Top, Scale, 9.0, 9.0, 19.0, 9.0);
            DrawLine(C, Left, Top, Scale, 9.0, 13.0, 19.0, 13.0);
            break;
    }
}

// FSPB Pamphlet 6A: an arrow between two posts for a gun or gun-howitzer, with a ring at its foot for a
// howitzer, and an arrow on a ring for a mortar, crossed by a bar for medium and two for heavy. A rocket
// projector, which the pamphlet doesn't cover, is an arrow on fins.
static function DrawBritishSymbol(
    Canvas C,
    float Left,
    float Top,
    float Scale,
    ESymbolWeapon Weapon,
    ESymbolWeight Weight
    )
{
    local float Foot;

    switch (Weapon)
    {
        case WEAPON_Mortar:
            DrawLine(C, Left, Top, Scale, 14.0, 21.0, 14.0, 5.0);
            DrawCircle(C, Left, Top, Scale, 14.0, 24.0, 3.0, false);
            DrawCrossbars(C, Left, Top, Scale, Weight, 10.0, 18.0, 14.0, 12.0, 16.0);
            break;
        case WEAPON_Rocket:
            DrawLine(C, Left, Top, Scale, 14.0, 25.0, 14.0, 5.0);
            DrawLine(C, Left, Top, Scale, 10.0, 26.0, 14.0, 21.0);
            DrawLine(C, Left, Top, Scale, 14.0, 21.0, 18.0, 26.0);
            break;
        default:
            Foot = 25.0;

            if (Weapon == WEAPON_Howitzer)
            {
                Foot = 22.0;
                DrawCircle(C, Left, Top, Scale, 14.0, 24.5, 2.5, false);
            }

            DrawLine(C, Left, Top, Scale, 14.0, Foot, 14.0, 5.0);
            DrawLine(C, Left, Top, Scale, 9.0, 11.0, 9.0, 23.0);
            DrawLine(C, Left, Top, Scale, 19.0, 11.0, 19.0, 23.0);
            DrawCrossbars(C, Left, Top, Scale, Weight, 9.0, 19.0, 16.0, 14.0, 18.0);
            break;
    }

    DrawLine(C, Left, Top, Scale, 10.5, 9.0, 14.0, 4.0);
    DrawLine(C, Left, Top, Scale, 14.0, 4.0, 17.5, 9.0);
}

// Draws one crossbar for medium, at MediumY, or two for heavy, at HeavyY1 and HeavyY2.
static function DrawCrossbars(
    Canvas C,
    float Left,
    float Top,
    float Scale,
    ESymbolWeight Weight,
    float X1,
    float X2,
    float MediumY,
    float HeavyY1,
    float HeavyY2
    )
{
    if (Weight == WEIGHT_Medium)
    {
        DrawLine(C, Left, Top, Scale, X1, MediumY, X2, MediumY);
    }
    else if (Weight == WEIGHT_Heavy)
    {
        DrawLine(C, Left, Top, Scale, X1, HeavyY1, X2, HeavyY1);
        DrawLine(C, Left, Top, Scale, X1, HeavyY2, X2, HeavyY2);
    }
}

// TM 30-430: a post between two short lines, a bar at its foot for a medium gun and two for a heavy
// one, and a dot at its foot for a howitzer, with a bar above it from 152 mm. A mortar is a cup on a
// base, and a rocket launcher rays on a base.
static function DrawSovietSymbol(
    Canvas C,
    float Left,
    float Top,
    float Scale,
    ESymbolWeapon Weapon,
    ESymbolWeight Weight
    )
{
    switch (Weapon)
    {
        case WEAPON_Mortar:
            DrawLine(C, Left, Top, Scale, 8.0, 8.0, 14.0, 21.0);
            DrawLine(C, Left, Top, Scale, 14.0, 21.0, 20.0, 8.0);
            DrawLine(C, Left, Top, Scale, 7.0, 24.0, 21.0, 24.0);
            DrawLine(C, Left, Top, Scale, 7.0, 21.5, 7.0, 26.5);
            DrawLine(C, Left, Top, Scale, 21.0, 21.5, 21.0, 26.5);
            return;
        case WEAPON_Rocket:
            DrawLine(C, Left, Top, Scale, 7.0, 24.0, 21.0, 24.0);
            DrawLine(C, Left, Top, Scale, 14.0, 24.0, 7.0, 8.0);
            DrawLine(C, Left, Top, Scale, 14.0, 24.0, 21.0, 8.0);
            DrawLine(C, Left, Top, Scale, 14.0, 24.0, 14.0, 10.0);
            return;
        default:
            break;
    }

    DrawLine(C, Left, Top, Scale, 10.0, 10.0, 10.0, 19.0);
    DrawLine(C, Left, Top, Scale, 18.0, 10.0, 18.0, 19.0);

    if (Weapon == WEAPON_Howitzer || Weapon == WEAPON_GunHowitzer)
    {
        DrawLine(C, Left, Top, Scale, 14.0, 5.0, 14.0, 22.0);
        DrawCircle(C, Left, Top, Scale, 14.0, 24.0, 2.6, true);

        if (Weight != WEIGHT_Light)
        {
            DrawLine(C, Left, Top, Scale, 11.0, 20.5, 17.0, 20.5);
        }

        return;
    }

    DrawLine(C, Left, Top, Scale, 14.0, 5.0, 14.0, 24.0);

    if (Weight == WEIGHT_Medium)
    {
        DrawLine(C, Left, Top, Scale, 11.0, 24.0, 17.0, 24.0);
    }
    else if (Weight == WEIGHT_Heavy)
    {
        DrawLine(C, Left, Top, Scale, 10.0, 23.0, 18.0, 23.0);
        DrawLine(C, Left, Top, Scale, 10.0, 26.0, 18.0, 26.0);
    }
}

// Segni convenzionali: a post with two short ticks, a dot at its foot for howitzers and a ring with a
// dot for mortars, with a bar at the foot for a corps battery and two for an army battery.
static function DrawItalianSymbol(
    Canvas C,
    float Left,
    float Top,
    float Scale,
    ESymbolWeapon Weapon,
    ESymbolWeight Weight
    )
{
    DrawLine(C, Left, Top, Scale, 10.0, 7.0, 10.0, 13.0);
    DrawLine(C, Left, Top, Scale, 18.0, 7.0, 18.0, 13.0);

    switch (Weapon)
    {
        case WEAPON_Howitzer:
        case WEAPON_GunHowitzer:
            DrawLine(C, Left, Top, Scale, 14.0, 4.0, 14.0, 22.0);
            DrawCircle(C, Left, Top, Scale, 14.0, 21.5, 3.0, true);
            break;
        case WEAPON_Mortar:
            DrawLine(C, Left, Top, Scale, 14.0, 4.0, 14.0, 17.0);
            DrawCircle(C, Left, Top, Scale, 14.0, 21.0, 4.0, false);
            DrawCircle(C, Left, Top, Scale, 14.0, 21.0, 1.5, true);
            break;
        default:
            DrawLine(C, Left, Top, Scale, 14.0, 4.0, 14.0, 24.0);
            break;
    }

    if (Weight == WEIGHT_Medium)
    {
        DrawLine(C, Left, Top, Scale, 8.0, 26.5, 20.0, 26.5);
    }
    else if (Weight == WEIGHT_Heavy)
    {
        DrawLine(C, Left, Top, Scale, 8.0, 25.0, 20.0, 25.0);
        DrawLine(C, Left, Top, Scale, 8.0, 28.0, 20.0, 28.0);
    }
}

// Draws a package's battery symbol in the canvas's draw colour.
static function DrawPackageSymbol(Canvas C, float Left, float Top, float Size, class<DHArtilleryPackage> PackageClass)
{
    if (PackageClass == none)
    {
        return;
    }

    DrawSymbol(
        C, Left, Top, Size, PackageClass.default.SymbolStyle, PackageClass.default.SymbolWeapon,
        PackageClass.default.SymbolWeight
        );
}

// Draws a short upright bar for each battery, side by side and centred, standing on Bottom.
static function DrawBatteryBars(Canvas C, float CenterX, float Bottom, float Size, int BatteryCount)
{
    local float Scale;
    local int i;

    if (C == none || BatteryCount < 1)
    {
        return;
    }

    Scale = Size / GRID_SIZE;

    for (i = 0; i < BatteryCount; ++i)
    {
        C.SetPos(CenterX + ((i - ((BatteryCount - 1) * 0.5)) * 8.0 * Scale) - (1.2 * Scale), Bottom - (7.0 * Scale));
        C.DrawRect(Texture'Engine.WhiteSquareTexture', FMax(1.0, 2.4 * Scale), 7.0 * Scale);
    }
}

// Returns whether a style writes the calibre on the left of the symbol, as the German and British
// manuals do, rather than on its right.
static function bool IsCalibreOnLeft(ESymbolStyle Style)
{
    return Style == SYMBOL_German || Style == SYMBOL_British;
}
