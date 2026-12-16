//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHStyle_SpawnPointButton extends GUIStyles
    abstract;

defaultproperties
{
    FontNames(0)="DHMenuFontDS"
    FontNames(1)="DHMenuFontDS"
    FontNames(2)="DHMenuFontDS"
    FontNames(3)="DHMenuFont"
    FontNames(4)="DHMenuFontDS"
    FontNames(5)="DHMenuFontDS"
    FontNames(6)="DHMenuFontDS"
    FontNames(7)="DHMenuFontDS"
    FontNames(8)="DHMenuFont"
    FontNames(9)="DHMenuFontDS"
    FontNames(10)="DHMenuFontDS"
    FontNames(11)="DHMenuFontDS"
    FontNames(12)="DHMenuFontDS"
    FontNames(13)="DHMenuFont"
    FontNames(14)="DHMenuFontDS"
    FontColors(0)=(B=255,G=255,R=255,A=255)     // Default look
    FontColors(1)=(B=192,G=192,R=192,A=255)     // Mouse over / hover
    FontColors(2)=(B=255,G=255,R=255,A=255)     // Selected
    FontColors(3)=(B=128,G=128,R=128,A=255)     // On mouse click
    FontColors(4)=(B=255,G=255,R=255,A=128)     // Disabled (not used)

    // Scaled needed for icon to look correct
    ImgStyle(0)=ISTY_Scaled
    ImgStyle(1)=ISTY_Scaled
    ImgStyle(2)=ISTY_Scaled
    ImgStyle(3)=ISTY_Scaled
    ImgStyle(4)=ISTY_Scaled

    ImgColors(0)=(R=255,G=255,B=255,A=255)
    ImgColors(1)=(R=255,G=255,B=255,A=255)
    ImgColors(2)=(R=255,G=255,B=255,A=255)
    ImgColors(3)=(R=255,G=255,B=255,A=255)
    ImgColors(4)=(R=128,G=128,B=128,A=128)

    BorderOffsets(0)=0
    BorderOffsets(1)=0
    BorderOffsets(2)=0
    BorderOffsets(3)=0
}
