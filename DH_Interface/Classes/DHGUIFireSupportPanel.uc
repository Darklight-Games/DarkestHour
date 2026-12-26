//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The team's fire support beside the situation map, for squad leaders, their
// assistants, radio operators and artillery spotters: the support the team can
// call, and the fire missions in progress, with a creeping barrage's lifts as
// a barrage table. It folds up to its header, and hovering over a mission
// highlights its footprint on the map.
//==============================================================================

class DHGUIFireSupportPanel extends GUIPanel
    dependson(DHGameReplicationInfo);

var Color BackgroundColor;
var Color BorderColor;
var Color RuleColor;
var Color TextColor;
var Color SubtextColor;
var Color DimColor;
var Color CooldownColor;
var Color FiringColor;
var Color CardColor;
var Color BadgeColor;
var Color BadgeTextColor;

var localized string TitleText;
var localized string LargeMissionsReadyText;
var localized string LargeMissionsWaitText;
var localized string MissionsInProgressCountText;
var localized string SupportAvailableText;
var localized string SupportColumnText;
var localized string UnitsColumnText;
var localized string RoundsColumnText;
var localized string StatusColumnText;
var localized string MissionsInProgressText;
var localized string NoMissionsText;
var localized string ReadyText;
var localized string CooldownText;
var localized string FiringText;
var localized string ExhaustedText;
var localized string UnavailableText;
var localized string RoundsText;
var localized string ReceivedText;
var localized string OnTheWayText;
var localized string TimeOnTargetText;
var localized string FireForEffectText;
var localized string NowText;
var localized string OpeningText;
var localized string FinalText;

// The header as last drawn, which a click folds or unfolds.
var float HeaderLeft, HeaderTop, HeaderWidth, HeaderHeight;

// Draws a rectangle in a colour.
function DrawBox(Canvas C, float X, float Y, float Width, float Height, Color BoxColor)
{
    C.DrawColor = BoxColor;
    C.SetPos(X, Y);
    C.DrawRect(Texture'Engine.WhiteSquareTexture', Width, Height);
}

// Draws the outline of a rectangle, a pixel wide.
function DrawOutline(Canvas C, float X, float Y, float Width, float Height, Color LineColor)
{
    DrawBox(C, X, Y, Width, 1.0, LineColor);
    DrawBox(C, X, Y + Height - 1.0, Width, 1.0, LineColor);
    DrawBox(C, X, Y, 1.0, Height, LineColor);
    DrawBox(C, X + Width - 1.0, Y, 1.0, Height, LineColor);
}

// Draws a text at a screen location.
function DrawString(Canvas C, float X, float Y, string Text, Color StringColor)
{
    C.DrawColor = StringColor;
    C.SetPos(X, Y);
    C.DrawText(Text);
}

// Returns the name of a number of a package's batteries, such as "2 Batteries".
function string GetBatteriesText(class<DHArtilleryPackage> PackageClass, int BatteryCount)
{
    if (PackageClass == none)
    {
        return "";
    }

    if (BatteryCount > 1)
    {
        return Repl(PackageClass.default.BatteriesText, "{0}", BatteryCount);
    }

    return PackageClass.default.BatteryText;
}

// Returns the name of the squad that called a mission, or "" if it has none.
function string GetSquadName(DHPlayer PC, DHArtillery_FireMission Mission)
{
    if (PC == none || PC.SquadReplicationInfo == none || Mission == none || Mission.RequesterSquadIndex == 255)
    {
        return "";
    }

    return PC.SquadReplicationInfo.GetSquadName(PC.GetTeamNum(), Mission.RequesterSquadIndex);
}

// Gets the status of one of the team's radio entries, and the colour to show it in.
function string GetSupportStatus(DHPlayer PC, DHGameReplicationInfo GRI, int Index, out Color StatusColor)
{
    local DHGameReplicationInfo.ArtilleryTypeInfo Info;
    local string SquadName;

    Info = GRI.ArtilleryTypeInfos[Index];
    StatusColor = TextColor;

    if (!Info.bIsAvailable)
    {
        StatusColor = DimColor;
        return UnavailableText;
    }

    if (Info.ArtilleryActor != none)
    {
        StatusColor = FiringColor;
        SquadName = GetSquadName(PC, DHArtillery_FireMission(Info.ArtilleryActor));

        if (SquadName != "")
        {
            return FiringText @ "·" @ Caps(Left(SquadName, 1));
        }

        return FiringText;
    }

    if (Info.UsedCount >= Info.Limit)
    {
        StatusColor = DimColor;
        return ExhaustedText;
    }

    if (GRI.ElapsedTime < Info.NextConfirmElapsedTime)
    {
        StatusColor = CooldownColor;
        return Repl(
            CooldownText,
            "{0}",
            Class'TimeSpan'.static.ToString(Info.NextConfirmElapsedTime - GRI.ElapsedTime)
            );
    }

    return ReadyText;
}

// Returns how many of the team's fire missions are in progress.
function int GetMissionCount(DHGameReplicationInfo GRI, int TeamIndex)
{
    local DHArtillery_FireMission Mission;
    local int i, Count;

    for (i = 0; i < arraycount(GRI.DHArtillery); ++i)
    {
        Mission = DHArtillery_FireMission(GRI.DHArtillery[i]);

        if (Mission != none && Mission.GetTeamIndex() == TeamIndex && Mission.FiringPackageClass != none)
        {
            ++Count;
        }
    }

    return Count;
}

function bool InternalOnDraw(Canvas C)
{
    local DHPlayer PC;
    local DHGameReplicationInfo GRI;
    local DHArtillery_FireMission Mission;
    local Font TitleFont, BodyFont, BarrageFont;
    local float PanelLeft, PanelTop, PanelWidth, PanelBottom, Scale, Padding, Gap, X, Y, InnerWidth;
    local float XL, YL, TitleYL, BodyYL, BarrageYL, ButtonSize, ButtonLeft, CardTop, CardHeight, LineHeight;
    local string Text, SquadName;
    local Color RowColor;
    local int i, j, TeamIndex, LargeMissionTime;
    local array<string> Names, Guns, Shells, Statuses, Parts, Lines2, Lines3;
    local array<Color> StatusColors;
    local float NameWidth, GunsWidth, ShellsWidth, StatusWidth;
    local bool bIsTable;

    PC = DHPlayer(PlayerOwner());

    if (PC == none || !PC.CanSeeFireSupportPanel())
    {
        return true;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return true;
    }

    TeamIndex = PC.GetTeamNum();
    PanelLeft = ActualLeft();
    PanelTop = ActualTop();
    PanelWidth = ActualWidth();
    PanelBottom = PanelTop + ActualHeight();
    Scale = PanelWidth / 440.0;
    Padding = Round(20.0 * Scale);
    Gap = Round(12.0 * Scale);
    X = PanelLeft + Padding;
    InnerWidth = PanelWidth - (Padding * 2.0);

    TitleFont = Class'DHFonts'.static.GetDHButtonFontByResolution(C.ClipX, C.ClipY);
    BodyFont = Class'DHFonts'.static.GetDHConsoleFontByResolution(C.ClipX, C.ClipY);
    BarrageFont = Class'DHFonts'.static.GetDHMenuFontByResolution(C.ClipX, C.ClipY);
    C.Font = TitleFont;
    C.TextSize("0", XL, TitleYL);
    C.Font = BarrageFont;
    C.TextSize("0", XL, BarrageYL);
    C.Font = BodyFont;
    C.TextSize("0", XL, BodyYL);

    // The header, which is all that shows when folded up.
    HeaderLeft = PanelLeft;
    HeaderTop = PanelTop;
    HeaderWidth = PanelWidth;
    HeaderHeight = Padding + TitleYL + BodyYL + Gap;

    if (PC.bIsFireSupportPanelCollapsed)
    {
        DrawBox(C, PanelLeft, PanelTop, PanelWidth, HeaderHeight, BackgroundColor);
        DrawOutline(C, PanelLeft, PanelTop, PanelWidth, HeaderHeight, BorderColor);
    }
    else
    {
        DrawBox(C, PanelLeft, PanelTop, PanelWidth, PanelBottom - PanelTop, BackgroundColor);
        DrawOutline(C, PanelLeft, PanelTop, PanelWidth, PanelBottom - PanelTop, BorderColor);
    }

    C.Font = TitleFont;
    DrawString(C, X, PanelTop + Padding, TitleText, TextColor);
    C.Font = BodyFont;

    if (PC.bIsFireSupportPanelCollapsed)
    {
        Text = Repl(MissionsInProgressCountText, "{0}", GetMissionCount(GRI, TeamIndex));
    }
    else
    {
        LargeMissionTime = GRI.GetNextLargeMissionElapsedTime(TeamIndex) - GRI.ElapsedTime;
        Text = LargeMissionsReadyText;

        if (LargeMissionTime > 0)
        {
            Text = Repl(LargeMissionsWaitText, "{0}", Class'TimeSpan'.static.ToString(LargeMissionTime));
        }
    }

    DrawString(C, X, PanelTop + Padding + TitleYL, Text, SubtextColor);

    // The fold button, its chevron pointing the way the panel goes.
    ButtonSize = TitleYL + BodyYL - Gap;
    ButtonLeft = X + InnerWidth - ButtonSize;
    DrawBox(C, ButtonLeft, PanelTop + Padding, ButtonSize, ButtonSize, CardColor);
    DrawOutline(C, ButtonLeft, PanelTop + Padding, ButtonSize, ButtonSize, BorderColor);

    if (PC.bIsFireSupportPanelCollapsed)
    {
        Class'HUD'.static.StaticDrawCanvasLine(
            C, ButtonLeft + ButtonSize * 0.3, PanelTop + Padding + ButtonSize * 0.4, ButtonLeft + ButtonSize * 0.5,
            PanelTop + Padding + ButtonSize * 0.6, TextColor
            );
        Class'HUD'.static.StaticDrawCanvasLine(
            C, ButtonLeft + ButtonSize * 0.5, PanelTop + Padding + ButtonSize * 0.6, ButtonLeft + ButtonSize * 0.7,
            PanelTop + Padding + ButtonSize * 0.4, TextColor
            );
    }
    else
    {
        Class'HUD'.static.StaticDrawCanvasLine(
            C, ButtonLeft + ButtonSize * 0.3, PanelTop + Padding + ButtonSize * 0.6, ButtonLeft + ButtonSize * 0.5,
            PanelTop + Padding + ButtonSize * 0.4, TextColor
            );
        Class'HUD'.static.StaticDrawCanvasLine(
            C, ButtonLeft + ButtonSize * 0.5, PanelTop + Padding + ButtonSize * 0.4, ButtonLeft + ButtonSize * 0.7,
            PanelTop + Padding + ButtonSize * 0.6, TextColor
            );
    }

    DrawBox(C, PanelLeft, PanelTop + HeaderHeight - 2.0, PanelWidth, 2.0, RuleColor);

    if (PC.bIsFireSupportPanelCollapsed)
    {
        return true;
    }

    // The support the team can call: a table if its columns fit, or else two lines each.
    Y = PanelTop + HeaderHeight + Gap;
    C.Font = BarrageFont;
    DrawString(C, X, Y, SupportAvailableText, SubtextColor);
    Y += BarrageYL + (Gap * 0.5);
    C.Font = BodyFont;
    GetSupportRows(PC, GRI, TeamIndex, Names, Guns, Shells, Statuses, StatusColors);

    for (i = 0; i < Names.Length; ++i)
    {
        C.TextSize(Names[i], XL, YL);
        NameWidth = FMax(NameWidth, XL);
        C.TextSize(Guns[i], XL, YL);
        GunsWidth = FMax(GunsWidth, XL);
        C.TextSize(Shells[i], XL, YL);
        ShellsWidth = FMax(ShellsWidth, XL);
        C.TextSize(Statuses[i], XL, YL);
        StatusWidth = FMax(StatusWidth, XL);
    }

    // The table's headings count towards its columns' widths.
    C.Font = Class'DHFonts'.static.GetDHSmallFontByResolution(C.ClipX, C.ClipY);
    C.TextSize(SupportColumnText, XL, YL);
    NameWidth = FMax(NameWidth, XL);
    C.TextSize(UnitsColumnText, XL, YL);
    GunsWidth = FMax(GunsWidth, XL);
    C.TextSize(RoundsColumnText, XL, YL);
    ShellsWidth = FMax(ShellsWidth, XL);
    C.TextSize(StatusColumnText, XL, YL);
    StatusWidth = FMax(StatusWidth, XL);
    bIsTable = NameWidth + GunsWidth + ShellsWidth + StatusWidth + (Gap * 3.0) <= InnerWidth;

    if (bIsTable)
    {
        DrawString(C, X, Y, SupportColumnText, DimColor);
        DrawString(C, X + NameWidth + Gap, Y, UnitsColumnText, DimColor);
        C.TextSize(RoundsColumnText, XL, YL);
        DrawString(C, X + NameWidth + GunsWidth + ShellsWidth + (Gap * 2.0) - XL, Y, RoundsColumnText, DimColor);
        DrawString(C, X + InnerWidth - StatusWidth, Y, StatusColumnText, DimColor);
        Y += YL + Round(3.0 * Scale);
        DrawBox(C, X, Y, InnerWidth, 1.0, BorderColor);
        Y += Round(5.0 * Scale);
    }

    C.Font = BodyFont;

    for (i = 0; i < Names.Length && Y + BodyYL <= PanelBottom; ++i)
    {
        RowColor = TextColor;

        if (StatusColors[i] == DimColor)
        {
            RowColor = DimColor;
        }

        DrawString(C, X, Y, Names[i], RowColor);

        if (bIsTable)
        {
            DrawString(C, X + NameWidth + Gap, Y, Guns[i], RowColor);
            C.TextSize(Shells[i], XL, YL);
            DrawString(C, X + NameWidth + GunsWidth + ShellsWidth + (Gap * 2.0) - XL, Y, Shells[i], RowColor);
            DrawString(C, X + InnerWidth - StatusWidth, Y, Statuses[i], StatusColors[i]);
            Y += BodyYL + Round(4.0 * Scale);
            continue;
        }

        C.TextSize(Statuses[i], XL, YL);
        DrawString(C, X + InnerWidth - XL, Y, Statuses[i], StatusColors[i]);
        Y += BodyYL;
        Parts.Length = 0;
        Parts[Parts.Length] = Guns[i];
        Parts[Parts.Length] = Shells[i];
        DrawString(C, X, Y, JoinParts(Parts), SubtextColor);
        Y += BodyYL + Round(6.0 * Scale);
    }

    Y += Gap * 0.5;
    DrawBox(C, X, Y, InnerWidth, 1.0, BorderColor);
    Y += Gap;

    // The team's fire missions in progress.
    C.Font = BarrageFont;
    DrawString(C, X, Y, MissionsInProgressText, SubtextColor);
    Y += BarrageYL + (Gap * 0.5);

    if (GetMissionCount(GRI, TeamIndex) == 0)
    {
        C.Font = BodyFont;
        DrawString(C, X, Y, NoMissionsText, DimColor);
        return true;
    }

    for (i = 0; i < arraycount(GRI.DHArtillery); ++i)
    {
        Mission = DHArtillery_FireMission(GRI.DHArtillery[i]);

        if (Mission == none || Mission.GetTeamIndex() != TeamIndex || Mission.FiringPackageClass == none)
        {
            continue;
        }

        // Each line lists its parts, wrapped onto more lines where the card is too narrow.
        C.Font = BodyFont;
        Parts.Length = 0;
        Parts[Parts.Length] = Mission.FiringPackageClass.default.MenuName;

        if (Mission.MissionClass != none)
        {
            Parts[Parts.Length] = Mission.MissionClass.default.MenuName;
        }

        if (Mission.MunitionClass != none)
        {
            Parts[Parts.Length] = Mission.MunitionClass.default.MenuName;
        }

        WrapParts(C, Parts, InnerWidth - (Gap * 2.0), Lines2);
        Parts.Length = 0;
        Parts[Parts.Length] = GetBatteriesText(Mission.FiringPackageClass, Mission.FiredBatteryCount);
        Parts[Parts.Length] = Repl(RoundsText, "{0}", Mission.RoundCount);
        WrapParts(C, Parts, InnerWidth - (Gap * 2.0), Lines3);
        SquadName = GetSquadName(PC, Mission);
        LineHeight = BodyYL + Round(2.0 * Scale);
        CardTop = Y;
        CardHeight = Gap
            + (LineHeight * (Lines2.Length + Lines3.Length))
            + (BarrageYL * (1 + Mission.GetLiftLineCount()))
            + Gap;

        if (SquadName != "")
        {
            CardHeight += LineHeight;
        }

        if (CardTop + CardHeight > PanelBottom - Padding)
        {
            break;
        }

        DrawBox(C, X, CardTop, InnerWidth, CardHeight, CardColor);

        // Hovering over a mission highlights its footprint on the map.
        if (Controller != none
            && Controller.MouseX >= X
            && Controller.MouseX <= X + InnerWidth
            && Controller.MouseY >= CardTop
            && Controller.MouseY <= CardTop + CardHeight)
        {
            DrawOutline(C, X, CardTop, InnerWidth, CardHeight, TextColor);

            if (DHHud(PC.myHUD) != none)
            {
                DHHud(PC.myHUD).HighlightedMapActor = Mission;
                DHHud(PC.myHUD).HighlightedMapActorTime = PC.Level.TimeSeconds;
            }
        }

        Y = CardTop + Gap;

        if (SquadName != "")
        {
            C.TextSize("W", XL, YL);
            DrawBox(C, X + Gap, Y, XL + 4.0, YL, BadgeColor);
            DrawString(C, X + Gap + 2.0, Y, Caps(Left(SquadName, 1)), BadgeTextColor);
            DrawString(C, X + Gap + XL + 4.0 + Gap * 0.75, Y, SquadName, TextColor);
            Y += LineHeight;
        }

        for (j = 0; j < Lines2.Length; ++j)
        {
            DrawString(C, X + Gap, Y, Lines2[j], SubtextColor);
            Y += LineHeight;
        }

        for (j = 0; j < Lines3.Length; ++j)
        {
            DrawString(C, X + Gap, Y, Lines3[j], SubtextColor);
            Y += LineHeight;
        }

        C.Font = BarrageFont;
        DrawString(C, X + Gap, Y, GetMissionStage(GRI, Mission), TextColor);
        Y += BarrageYL;
        DrawBarrageTable(C, PC, GRI, Mission, X + Gap, Y, BarrageFont, BarrageYL);

        Y = CardTop + CardHeight + Gap;
    }

    return true;
}

// Gets a row for each of the team's radio entries: its name, batteries, shells left of its pool, and
// status with its colour. Call-ins that aren't support packages have no batteries or shells.
function GetSupportRows(
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    int TeamIndex,
    out array<string> Names,
    out array<string> Guns,
    out array<string> Shells,
    out array<string> Statuses,
    out array<Color> StatusColors
    )
{
    local class<DHArtilleryPackage> PackageClass;
    local Color StatusColor;
    local int i, Row;

    for (i = 0; i < arraycount(GRI.ArtilleryTypeInfos); ++i)
    {
        if (!GRI.IsArtilleryTypeValid(i, TeamIndex))
        {
            continue;
        }

        Row = Names.Length;
        PackageClass = GRI.GetArtilleryPackageClass(i);
        Statuses[Row] = GetSupportStatus(PC, GRI, i, StatusColor);
        StatusColors[Row] = StatusColor;
        Guns[Row] = "";
        Shells[Row] = "";

        if (PackageClass != none)
        {
            Names[Row] = PackageClass.default.MenuName;
            Guns[Row] = GetBatteriesText(PackageClass, GRI.GetArtilleryBatteryCount(i));
            Shells[Row] = Max(0, GRI.ArtilleryTypeInfos[i].Limit - GRI.ArtilleryTypeInfos[i].UsedCount) $ "/"
                $ GRI.ArtilleryTypeInfos[i].Limit;
        }
        else if (GRI.GetArtilleryClass(i) != none)
        {
            Names[Row] = GRI.GetArtilleryClass(i).static.GetMenuName();
        }
        else
        {
            Names[Row] = "";
        }
    }
}

// Returns parts joined by middle dots, leaving out empty ones.
function string JoinParts(array<string> Parts)
{
    local string Text;
    local int i;

    for (i = 0; i < Parts.Length; ++i)
    {
        if (Parts[i] == "")
        {
            continue;
        }

        if (Text != "")
        {
            Text = Text @ "·" @ Parts[i];
        }
        else
        {
            Text = Parts[i];
        }
    }

    return Text;
}

// Gets lines of parts joined by middle dots, starting a new line wherever the next part would
// make one wider than the width.
function WrapParts(Canvas C, array<string> Parts, float MaxWidth, out array<string> Lines)
{
    local string Line;
    local float XL, YL;
    local int i;

    Lines.Length = 0;

    for (i = 0; i < Parts.Length; ++i)
    {
        if (Parts[i] == "")
        {
            continue;
        }

        if (Line == "")
        {
            Line = Parts[i];
            continue;
        }

        C.TextSize(Line @ "·" @ Parts[i], XL, YL);

        if (XL > MaxWidth)
        {
            Lines[Lines.Length] = Line;
            Line = Parts[i];
        }
        else
        {
            Line = Line @ "·" @ Parts[i];
        }
    }

    if (Line != "")
    {
        Lines[Lines.Length] = Line;
    }
}

// Draws a creeping barrage's lines as a barrage table, a row each from its opening line: the line
// under fire with its salvoes, hollow once fired, and a countdown to each line still to come.
function DrawBarrageTable(
    Canvas C,
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    DHArtillery_FireMission Mission,
    float X,
    float Y,
    Font BarrageFont,
    float RowHeight
    )
{
    local float XL, YL, NumberWidth, SquareSize, SquareGap, SquareX;
    local string Text;
    local Color RowColor;
    local int i, j, LineCount, ActiveLine, SalvoCount, FiredCount;

    LineCount = Mission.GetLiftLineCount();

    if (LineCount == 0)
    {
        return;
    }

    ActiveLine = Mission.GetActiveLiftLine();
    C.Font = BarrageFont;
    C.TextSize("00", NumberWidth, YL);
    SquareSize = Round(RowHeight * 0.45);
    SquareGap = Round(SquareSize * 0.5);

    for (i = 0; i < LineCount; ++i)
    {
        RowColor = TextColor;
        Text = "";

        if (i < ActiveLine)
        {
            RowColor = DimColor;

            if (i == 0)
            {
                Text = OpeningText;
            }
        }
        else if (i == ActiveLine)
        {
            Text = NowText;
        }
        else if (ActiveLine < 0)
        {
            // Before the barrage starts, its lines have no times yet.
            if (i == 0)
            {
                Text = OpeningText;
            }
            else if (i == LineCount - 1)
            {
                Text = FinalText;
            }
        }
        else
        {
            Text = Class'TimeSpan'.static.ToString(Mission.GetSecondsUntilLiftLine(i, GRI.ElapsedTime));

            if (i == 0)
            {
                Text @= OpeningText;
            }

            if (i == LineCount - 1)
            {
                Text @= FinalText;
            }
        }

        DrawString(C, X, Y, string(i + 1), RowColor);
        DrawString(C, X + NumberWidth, Y, Text, RowColor);

        if (i == ActiveLine)
        {
            C.TextSize(Text, XL, YL);
            SalvoCount = Mission.GetLiftLineSalvoCount(i);
            FiredCount = Clamp(Mission.FootprintFiredSalvoCount - Mission.GetLiftLineFirstSalvo(i), 0, SalvoCount);
            SquareX = X + NumberWidth + XL + SquareGap * 2.0;

            for (j = 0; j < SalvoCount; ++j)
            {
                if (j < FiredCount)
                {
                    DrawOutline(
                        C, SquareX + j * (SquareSize + SquareGap), Y + (RowHeight - SquareSize) * 0.5, SquareSize,
                        SquareSize, TextColor
                        );
                }
                else
                {
                    DrawBox(
                        C, SquareX + j * (SquareSize + SquareGap), Y + (RowHeight - SquareSize) * 0.5, SquareSize,
                        SquareSize, TextColor
                        );
                }
            }
        }

        Y += RowHeight;
    }
}

// Returns the stage a fire mission is at, as its battery reported it: received, then on the way a
// little before its first salvo lands, then fire for effect. Scheduled fire shows its time on
// target instead, as a fire plan set it.
function string GetMissionStage(DHGameReplicationInfo GRI, DHArtillery_FireMission Mission)
{
    if (GRI == none || Mission == none || !Mission.IsAwaitingFirstSalvo())
    {
        return FireForEffectText;
    }

    if (Mission.MissionClass != none && Mission.MissionClass.default.bIsScheduled)
    {
        return Repl(
            TimeOnTargetText,
            "{0}",
            Class'TimeSpan'.static.ToString(Max(0, Mission.FootprintNextSalvoTime - GRI.ElapsedTime))
            );
    }

    if (GRI.ElapsedTime >= Mission.OnTheWayTime)
    {
        return OnTheWayText;
    }

    return ReceivedText;
}

// A click on the header folds the panel up or drops it down, and the choice is kept.
function InternalOnMousePressed(GUIComponent Sender, bool bRepeat)
{
    local DHPlayer PC;

    PC = DHPlayer(PlayerOwner());

    if (bRepeat
        || PC == none
        || Controller == none
        || Controller.MouseX < HeaderLeft
        || Controller.MouseX > HeaderLeft + HeaderWidth
        || Controller.MouseY < HeaderTop
        || Controller.MouseY > HeaderTop + HeaderHeight)
    {
        return;
    }

    PC.bIsFireSupportPanelCollapsed = !PC.bIsFireSupportPanelCollapsed;
    PC.SaveConfig();
}

defaultproperties
{
    bAcceptsInput=true
    OnDraw=InternalOnDraw
    OnMousePressed=InternalOnMousePressed

    BackgroundColor=(R=24,G=24,B=22,A=230)
    BorderColor=(R=75,G=75,B=70,A=255)
    RuleColor=(R=142,G=29,B=29,A=255)
    TextColor=(R=236,G=236,B=230,A=255)
    SubtextColor=(R=189,G=189,B=180,A=255)
    DimColor=(R=133,G=133,B=126,A=255)
    CooldownColor=(R=227,G=192,B=122,A=255)
    FiringColor=(R=158,G=195,B=234,A=255)
    CardColor=(R=48,G=48,B=45,A=230)
    BadgeColor=(R=232,G=194,B=58,A=255)
    BadgeTextColor=(R=26,G=26,B=24,A=255)

    TitleText="FIRE SUPPORT"
    LargeMissionsReadyText="Divisional fire ready"
    LargeMissionsWaitText="Divisional fire in {0}"
    MissionsInProgressCountText="{0} fire missions"
    SupportAvailableText="SUPPORT AVAILABLE"
    SupportColumnText="Support"
    UnitsColumnText="Units"
    RoundsColumnText="Rounds"
    StatusColumnText="Status"
    MissionsInProgressText="FIRE MISSIONS"
    NoMissionsText="None"
    ReadyText="Ready"
    CooldownText="Not ready {0}"
    FiringText="Engaged"
    ExhaustedText="Out of ammunition"
    UnavailableText="Not available"
    RoundsText="{0} rounds"
    ReceivedText="RECEIVED"
    OnTheWayText="ON THE WAY"
    TimeOnTargetText="TIME ON TARGET {0}"
    FireForEffectText="FIRE FOR EFFECT"
    NowText="NOW"
    OpeningText="OPENING"
    FinalText="FINAL"
}
