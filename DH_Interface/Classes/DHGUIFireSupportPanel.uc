//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The team's fire support beside the situation map, for squad leaders, their
// assistants, radio operators and artillery spotters: the support the team can
// call, the fire missions in progress, with a creeping barrage's lifts as a
// barrage table, and for those who can call fire, the order they will send
// next from a radio. It folds up to its header, and hovering over a mission
// highlights its footprint on the map.
//==============================================================================

class DHGUIFireSupportPanel extends GUIPanel
    dependson(DHGameReplicationInfo)
    dependson(DHArtilleryMission);

// The parts of a prepared order, each a row with a list of its choices.
enum EOrderField
{
    FIELD_Package,
    FIELD_Mission,
    FIELD_Scale,
    FIELD_Munition,
    FIELD_Sheaf,
    FIELD_Amount,
    FIELD_Schedule,
};

// A prepared order's row as last drawn, which a click opens.
struct SOrderRow
{
    var EOrderField Field;
    var float Left, Top, Width, Height;
};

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
var Color ListColor;
var Color SelectedColor;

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
var localized string PreparedOrderText;
var localized string FieldNames[7];
var localized string ChooseSupportText;
var localized string OrderRoundsText;
var localized string SendFromRadioText;
var localized string ClearText;

// The header as last drawn, which a click folds or unfolds.
var float HeaderLeft, HeaderTop, HeaderWidth, HeaderHeight;

// The prepared order as last drawn: its rows, the open row's list of choices and the Clear button.
var array<SOrderRow> OrderRows;
var int OpenRow; // The index in OrderRows of the row whose list is open, or -1.
var float ListLeft, ListTop, ListWidth, ListRowHeight;
var int ListRowCount;
var float ClearLeft, ClearTop, ClearWidth, ClearHeight;

// The support table as last drawn, which the mouse wheel scrolls, and its track, whose arrows scroll it
// a row and whose bar a page.
var int SupportScrollRow; // The first entry in view.
var int SupportPageRows; // The entries in view.
var bool bCanScrollSupport;
var float SupportLeft, SupportTop, SupportWidth, SupportHeight;
var float TrackLeft, TrackTop, TrackWidth, TrackHeight, ThumbTop, ThumbHeight;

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
    local Font TitleFont, BodyFont, BarrageFont;
    local float PanelLeft, PanelTop, PanelWidth, PanelBottom, Scale, Padding, Gap, X, Y, InnerWidth;
    local float XL, YL, TitleYL, BodyYL, BarrageYL, ButtonSize, ButtonLeft;
    local string Text;
    local Color RowColor;
    local int i, TeamIndex, LargeMissionTime;
    local array<class<DHArtilleryPackage> > Packages;
    local Font SmallFont;
    local float SymbolSize, SymbolWidth, CalibreWidth, NameX, RowHeight, TextY, SupportBottom, EntryHeight;
    local float SmallYL, TrackSize, TableRight, TableHeadingHeight;
    local int VisibleCount;
    local array<string> Names, Guns, Shells, Statuses, Parts;
    local array<Color> StatusColors;
    local float NameWidth, GunsWidth, ShellsWidth, StatusWidth, OrderTop, MissionsBottom;
    local bool bIsTable, bHasOrder;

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
    OrderRows.Length = 0;
    ListRowCount = 0;
    ClearWidth = 0.0;
    SupportWidth = 0.0;
    TrackWidth = 0.0;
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
    SmallFont = Class'DHFonts'.static.GetDHSmallFontByResolution(C.ClipX, C.ClipY);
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
        OpenRow = -1;
        return true;
    }

    // The prepared order sits at the foot of the panel, for players who can call fire, and the fire
    // missions fill the room above it.
    bHasOrder = PC.IsArtillerySpotter();
    MissionsBottom = PanelBottom - Padding;
    OrderTop = MissionsBottom;

    if (bHasOrder)
    {
        OrderTop = MissionsBottom - GetPreparedOrderHeight(PC, Scale, Gap, BodyYL, BarrageYL);
        MissionsBottom = OrderTop - Gap;
    }
    else
    {
        OpenRow = -1;
    }

    // The support the team can call: a table if its columns fit, or else two lines each.
    Y = PanelTop + HeaderHeight + Gap;
    C.Font = BarrageFont;
    DrawString(C, X, Y, SupportAvailableText, SubtextColor);
    Y += BarrageYL + (Gap * 0.5);
    C.Font = BodyFont;
    GetSupportRows(PC, GRI, TeamIndex, Names, Guns, Shells, Statuses, StatusColors, Packages);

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

    // The table's headings count towards its columns' widths, and its battery symbols take a column
    // before the names, with their calibres in the small font.
    C.Font = SmallFont;
    C.TextSize(SupportColumnText, XL, YL);
    NameWidth = FMax(NameWidth, XL);
    C.TextSize(UnitsColumnText, XL, YL);
    GunsWidth = FMax(GunsWidth, XL);
    C.TextSize(RoundsColumnText, XL, YL);
    ShellsWidth = FMax(ShellsWidth, XL);
    C.TextSize(StatusColumnText, XL, YL);
    StatusWidth = FMax(StatusWidth, XL);
    SymbolSize = Round(BodyYL * 1.25);
    GetSymbolColumnWidths(C, Packages, SymbolSize, Gap, SymbolWidth, CalibreWidth);
    NameX = X + SymbolWidth;
    RowHeight = FMax(BodyYL, SymbolSize);
    C.TextSize("0", XL, SmallYL);

    // The table gives way to the fire missions below it, down to two entries, and scrolls a row at a
    // time when its entries don't fit, with a track in the padding at its right, so scrolling doesn't
    // narrow the table and lose its headings.
    TrackSize = Round(14.0 * Scale);
    bIsTable = SymbolWidth + NameWidth + GunsWidth + ShellsWidth + StatusWidth + (Gap * 3.0) <= InnerWidth;
    TableHeadingHeight = SmallYL + Round(3.0 * Scale) + Round(5.0 * Scale);
    EntryHeight = GetSupportEntryHeight(bIsTable, RowHeight, BodyYL, Scale);
    SupportBottom = FMax(
        MissionsBottom
            - (Gap * 1.5)
            - GetFireMissionsHeight(C, PC, GRI, InnerWidth, Scale, Gap, BodyFont, BodyYL, BarrageYL),
        Y + TableHeadingHeight + (EntryHeight * Min(2, Names.Length))
        );
    bCanScrollSupport = Y + TableHeadingHeight + (Names.Length * EntryHeight) > SupportBottom;

    TableRight = X + InnerWidth;

    // The table's headings name its columns. Entries on two lines have their units and rounds under
    // their names, and those are what the headings name.
    C.Font = SmallFont;

    if (bIsTable)
    {
        DrawString(C, NameX, Y, SupportColumnText, DimColor);
        DrawString(C, NameX + NameWidth + Gap, Y, UnitsColumnText, DimColor);
        C.TextSize(RoundsColumnText, XL, YL);
        DrawString(C, NameX + NameWidth + GunsWidth + ShellsWidth + (Gap * 2.0) - XL, Y, RoundsColumnText, DimColor);
        DrawString(C, TableRight - StatusWidth, Y, StatusColumnText, DimColor);
    }
    else
    {
        C.TextSize(StatusColumnText, XL, YL);
        DrawString(C, TableRight - XL, Y, StatusColumnText, DimColor);
        Parts.Length = 0;
        Parts[Parts.Length] = UnitsColumnText;
        Parts[Parts.Length] = RoundsColumnText;
        DrawString(C, NameX, Y, JoinParts(Parts), DimColor);
    }

    Y += SmallYL + Round(3.0 * Scale);
    DrawBox(C, X, Y, InnerWidth, 1.0, BorderColor);
    Y += Round(5.0 * Scale);

    SupportLeft = X;
    SupportTop = Y;
    SupportWidth = InnerWidth + Padding;
    VisibleCount = Names.Length;

    if (bCanScrollSupport)
    {
        VisibleCount = Max(1, int((SupportBottom - Y) / EntryHeight));
        SupportScrollRow = Clamp(SupportScrollRow, 0, Max(0, Names.Length - VisibleCount));
    }
    else
    {
        SupportScrollRow = 0;
    }

    for (i = SupportScrollRow; i < Names.Length && i < SupportScrollRow + VisibleCount; ++i)
    {
        RowColor = TextColor;

        if (StatusColors[i] == DimColor)
        {
            RowColor = DimColor;
        }

        // The text sits in the middle of the row, beside its symbol.
        TextY = Y + ((RowHeight - BodyYL) * 0.5);
        DrawSymbolCell(C, X, Y, SymbolSize, RowHeight, CalibreWidth, Gap, Packages[i], RowColor, SmallFont);
        C.Font = BodyFont;
        DrawString(C, NameX, TextY, Names[i], RowColor);

        if (bIsTable)
        {
            DrawString(C, NameX + NameWidth + Gap, TextY, Guns[i], RowColor);
            C.TextSize(Shells[i], XL, YL);
            DrawString(C, NameX + NameWidth + GunsWidth + ShellsWidth + (Gap * 2.0) - XL, TextY, Shells[i], RowColor);
            DrawString(C, TableRight - StatusWidth, TextY, Statuses[i], StatusColors[i]);
            Y += EntryHeight;
            continue;
        }

        C.TextSize(Statuses[i], XL, YL);
        DrawString(C, TableRight - XL, TextY, Statuses[i], StatusColors[i]);
        Y += RowHeight;
        Parts.Length = 0;
        Parts[Parts.Length] = Guns[i];
        Parts[Parts.Length] = Shells[i];
        DrawString(C, NameX, Y, JoinParts(Parts), SubtextColor);
        Y += BodyYL + Round(6.0 * Scale);
    }

    SupportHeight = Y - SupportTop;

    if (bCanScrollSupport)
    {
        DrawSupportTrack(
            C, X + InnerWidth + Round((Padding - TrackSize) * 0.5), SupportTop, TrackSize, SupportHeight, Names.Length,
            VisibleCount
            );
    }
    Y += Gap * 0.5;
    DrawBox(C, X, Y, InnerWidth, 1.0, BorderColor);
    Y += Gap;

    DrawFireMissions(
        C, PC, GRI, X, Y, InnerWidth, MissionsBottom, Scale, Gap, BodyFont, BarrageFont, BodyYL, BarrageYL
        );

    if (bHasOrder)
    {
        DrawPreparedOrder(C, PC, GRI, X, OrderTop, InnerWidth, Scale, Gap, BodyFont, BarrageFont, BodyYL, BarrageYL);
        DrawOrderList(C, PC, GRI, PanelBottom, BodyFont, BodyYL, Scale);
    }

    return true;
}

// Gets the lines of a fire mission's card, each listing its parts and wrapped where the card is too
// narrow, and the name of the squad that called it. Returns the card's height. The canvas must have the
// body font.
function float GetMissionCard(
    Canvas C,
    DHPlayer PC,
    DHArtillery_FireMission Mission,
    float InnerWidth,
    float Scale,
    float Gap,
    float BodyYL,
    float BarrageYL,
    out array<string> Lines2,
    out array<string> Lines3,
    out string SquadName
    )
{
    local array<string> Parts;
    local float LineHeight, CardHeight;

    Lines2.Length = 0;
    Lines3.Length = 0;
    SquadName = "";

    if (C == none || Mission == none || Mission.FiringPackageClass == none)
    {
        return 0.0;
    }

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
    CardHeight = Gap
        + (LineHeight * (Lines2.Length + Lines3.Length))
        + (BarrageYL * (1 + Mission.GetLiftLineCount()))
        + Gap;

    if (SquadName != "")
    {
        CardHeight += LineHeight;
    }

    return CardHeight;
}

// Returns the height the team's fire missions need: their heading, and their cards or the line saying
// there are none.
function float GetFireMissionsHeight(
    Canvas C,
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    float InnerWidth,
    float Scale,
    float Gap,
    Font BodyFont,
    float BodyYL,
    float BarrageYL
    )
{
    local DHArtillery_FireMission Mission;
    local array<string> Lines2, Lines3;
    local string SquadName;
    local float Height;
    local int i;

    if (C == none || PC == none || GRI == none)
    {
        return 0.0;
    }

    Height = BarrageYL + (Gap * 0.5);

    if (GetMissionCount(GRI, PC.GetTeamNum()) == 0)
    {
        return Height + BodyYL;
    }

    C.Font = BodyFont;

    for (i = 0; i < arraycount(GRI.DHArtillery); ++i)
    {
        Mission = DHArtillery_FireMission(GRI.DHArtillery[i]);

        if (Mission != none && Mission.GetTeamIndex() == PC.GetTeamNum() && Mission.FiringPackageClass != none)
        {
            Height += GetMissionCard(
                C, PC, Mission, InnerWidth, Scale, Gap, BodyYL, BarrageYL, Lines2, Lines3, SquadName
                )
                + Gap;
        }
    }

    return Height;
}

// Draws the team's fire missions in progress as cards, as many as fit above the bottom.
function DrawFireMissions(
    Canvas C,
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    float X,
    float Y,
    float InnerWidth,
    float Bottom,
    float Scale,
    float Gap,
    Font BodyFont,
    Font BarrageFont,
    float BodyYL,
    float BarrageYL
    )
{
    local DHArtillery_FireMission Mission;
    local float XL, YL, CardTop, CardHeight, LineHeight;
    local string SquadName;
    local int i, j, TeamIndex;
    local array<string> Lines2, Lines3;

    TeamIndex = PC.GetTeamNum();

    // The team's fire missions in progress.
    C.Font = BarrageFont;
    DrawString(C, X, Y, MissionsInProgressText, SubtextColor);
    Y += BarrageYL + (Gap * 0.5);

    if (GetMissionCount(GRI, TeamIndex) == 0)
    {
        C.Font = BodyFont;
        DrawString(C, X, Y, NoMissionsText, DimColor);
        return;
    }

    for (i = 0; i < arraycount(GRI.DHArtillery); ++i)
    {
        Mission = DHArtillery_FireMission(GRI.DHArtillery[i]);

        if (Mission == none || Mission.GetTeamIndex() != TeamIndex || Mission.FiringPackageClass == none)
        {
            continue;
        }

        C.Font = BodyFont;
        CardHeight = GetMissionCard(
            C, PC, Mission, InnerWidth, Scale, Gap, BodyYL, BarrageYL, Lines2, Lines3, SquadName
            );
        LineHeight = BodyYL + Round(2.0 * Scale);
        CardTop = Y;

        if (CardTop + CardHeight > Bottom)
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
}

// Gets the width of the battery symbol column, symbol and calibre together, and of its widest calibre.
// A column with no packages has no width.
function GetSymbolColumnWidths(
    Canvas C,
    array<class<DHArtilleryPackage> > Packages,
    float SymbolSize,
    float Gap,
    out float ColumnWidth,
    out float CalibreWidth
    )
{
    local float XL, YL;
    local int i;
    local bool bHasPackage;

    ColumnWidth = 0.0;
    CalibreWidth = 0.0;

    for (i = 0; i < Packages.Length; ++i)
    {
        if (Packages[i] == none)
        {
            continue;
        }

        bHasPackage = true;

        if (Packages[i].default.CalibreText != "")
        {
            C.TextSize(Packages[i].default.CalibreText, XL, YL);
            CalibreWidth = FMax(CalibreWidth, XL);
        }
    }

    if (!bHasPackage)
    {
        return;
    }

    ColumnWidth = SymbolSize + (Gap * 0.75);

    if (CalibreWidth > 0.0)
    {
        ColumnWidth += CalibreWidth + (Gap * 0.25);
    }
}

// Draws a package's battery symbol and calibre in its column, the calibre on the side its nation's
// manual writes it.
function DrawSymbolCell(
    Canvas C,
    float Left,
    float Top,
    float SymbolSize,
    float RowHeight,
    float CalibreWidth,
    float Gap,
    class<DHArtilleryPackage> PackageClass,
    Color SymbolColor,
    Font SmallFont
    )
{
    local float XL, YL, SymbolLeft;

    if (PackageClass == none)
    {
        return;
    }

    C.Font = SmallFont;
    C.TextSize(PackageClass.default.CalibreText, XL, YL);
    SymbolLeft = Left;

    if (Class'DHBatterySymbol'.static.IsCalibreOnLeft(PackageClass.default.SymbolStyle))
    {
        if (CalibreWidth > 0.0)
        {
            SymbolLeft = Left + CalibreWidth + (Gap * 0.25);
        }

        DrawString(
            C, SymbolLeft - (Gap * 0.25) - XL, Top + RowHeight - YL, PackageClass.default.CalibreText, SubtextColor
            );
    }
    else
    {
        DrawString(
            C, Left + SymbolSize + (Gap * 0.25), Top + ((RowHeight - YL) * 0.5), PackageClass.default.CalibreText,
            SubtextColor
            );
    }

    C.DrawColor = SymbolColor;
    Class'DHBatterySymbol'.static.DrawPackageSymbol(
        C, SymbolLeft, Top + ((RowHeight - SymbolSize) * 0.5), SymbolSize, PackageClass
        );
}

// Gets a row for each of the team's radio entries: its name, batteries, shells left of its pool,
// status with its colour, and support package. Call-ins that aren't support packages have no batteries,
// shells or package.
function GetSupportRows(
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    int TeamIndex,
    out array<string> Names,
    out array<string> Guns,
    out array<string> Shells,
    out array<string> Statuses,
    out array<Color> StatusColors,
    out array<class<DHArtilleryPackage> > Packages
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
        Packages[Row] = PackageClass;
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

// Returns whether the mouse is inside a rectangle.
function bool IsMouseIn(float Left, float Top, float Width, float Height)
{
    return Controller != none
        && Controller.MouseX >= Left
        && Controller.MouseX <= Left + Width
        && Controller.MouseY >= Top
        && Controller.MouseY <= Top + Height;
}

// Gets the parts of the player's prepared order that have a row: only the package until there is an
// order, then each part the order takes.
function GetOrderFields(DHPlayer PC, out array<EOrderField> Fields)
{
    local DHArtilleryOrder Order;
    local array<class<DHArtilleryScale> > Scales;
    local array<int> Counts;

    Fields.Length = 0;

    if (PC == none)
    {
        return;
    }

    Fields[Fields.Length] = FIELD_Package;
    Order = PC.GetPreparedOrder();

    if (Order == none || Order.MissionClass == none)
    {
        return;
    }

    Fields[Fields.Length] = FIELD_Mission;
    Order.GetScaleChoices(PC, Scales, Counts);

    if (Scales.Length > 0)
    {
        Fields[Fields.Length] = FIELD_Scale;
    }

    Fields[Fields.Length] = FIELD_Munition;

    if (Order.HasSheaf())
    {
        Fields[Fields.Length] = FIELD_Sheaf;
    }

    Fields[Fields.Length] = FIELD_Amount;

    if (Order.MissionClass.default.bIsScheduled && Order.MissionClass.default.ScheduleChoices.Length > 0)
    {
        Fields[Fields.Length] = FIELD_Schedule;
    }
}

// Returns the colour of a choice for a part of the player's prepared order: dimmed for a package that
// is unavailable or has no rounds left, as in the support table.
function Color GetChoiceColor(DHPlayer PC, DHGameReplicationInfo GRI, EOrderField Field, int Value)
{
    local Color StatusColor;

    if (Field != FIELD_Package || GRI == none || Value < 0 || Value >= arraycount(GRI.ArtilleryTypeInfos))
    {
        return TextColor;
    }

    GetSupportStatus(PC, GRI, Value, StatusColor);

    if (StatusColor == DimColor)
    {
        return DimColor;
    }

    return TextColor;
}

// Adds a choice to the lists GetFieldChoices fills.
function AddChoice(
    out array<string> Texts,
    out array<int> Values,
    out array<Object> Objects,
    string Text,
    int Value,
    Object ChoiceObject
    )
{
    Values[Texts.Length] = Value;
    Objects[Texts.Length] = ChoiceObject;
    Texts[Texts.Length] = Text;
}

// Gets the choices for a part of the player's prepared order: the text of each, and the value and
// class it sets. Returns the index of the order's current choice, or -1 if it has none.
function int GetFieldChoices(
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    EOrderField Field,
    out array<string> Texts,
    out array<int> Values,
    out array<Object> Objects
    )
{
    local DHArtilleryOrder Order;
    local class<DHArtilleryPackage> PackageClass;
    local array<class<DHArtilleryMission> > Missions;
    local array<class<DHArtilleryScale> > Scales;
    local array<int> Choices;
    local string Text;
    local int i, Selected;

    Texts.Length = 0;
    Values.Length = 0;
    Objects.Length = 0;
    Selected = -1;

    if (PC == none || GRI == none)
    {
        return -1;
    }

    Order = PC.GetPreparedOrder();

    if (Order == none && Field != FIELD_Package)
    {
        return -1;
    }

    switch (Field)
    {
        case FIELD_Package:
            for (i = 0; i < arraycount(GRI.ArtilleryTypeInfos); ++i)
            {
                PackageClass = GRI.GetArtilleryPackageClass(i);

                if (PackageClass == none || !GRI.IsArtilleryTypeValid(i, PC.GetTeamNum()))
                {
                    continue;
                }

                if (Order != none && Order.ArtilleryTypeIndex == i && Order.PackageClass == PackageClass)
                {
                    Selected = Texts.Length;
                }

                AddChoice(Texts, Values, Objects, PackageClass.default.MenuName, i, PackageClass);
            }
            break;
        case FIELD_Mission:
            Order.GetMissionChoices(PC.Level, Missions);

            for (i = 0; i < Missions.Length; ++i)
            {
                if (Missions[i] == Order.MissionClass)
                {
                    Selected = Texts.Length;
                }

                AddChoice(Texts, Values, Objects, Missions[i].default.MenuName, 0, Missions[i]);
            }
            break;
        case FIELD_Scale:
            Order.GetScaleChoices(PC, Scales, Choices);

            for (i = 0; i < Scales.Length; ++i)
            {
                if (Scales[i] == Order.ScaleClass && Choices[i] == Order.BatteryCount)
                {
                    Selected = Texts.Length;
                }

                Text = Scales[i].static.GetMenuName(
                    Order.PackageClass,
                    Scales[i].static.GetBatteryCount(Order.PackageBatteryCount, Choices[i])
                    );
                AddChoice(Texts, Values, Objects, Text, Choices[i], Scales[i]);
            }
            break;
        case FIELD_Munition:
            Order.GetMunitionChoices(Choices);

            for (i = 0; i < Choices.Length; ++i)
            {
                if (Choices[i] == Order.MunitionIndex)
                {
                    Selected = Texts.Length;
                }

                Text = "";

                if (Order.PackageClass.default.Munitions[Choices[i]].MunitionClass != none)
                {
                    Text = Order.PackageClass.default.Munitions[Choices[i]].MunitionClass.default.MenuName;
                }

                AddChoice(Texts, Values, Objects, Text, Choices[i], none);
            }
            break;
        case FIELD_Sheaf:
            for (i = 0; i < arraycount(Order.SheafNames); ++i)
            {
                if (int(Order.Sheaf) == i)
                {
                    Selected = Texts.Length;
                }

                AddChoice(Texts, Values, Objects, Order.default.SheafNames[i], i, none);
            }
            break;
        case FIELD_Amount:
            Order.GetAmountChoices(Choices);

            for (i = 0; i < Choices.Length; ++i)
            {
                if (Choices[i] == Order.GetAmount())
                {
                    Selected = Texts.Length;
                }

                AddChoice(Texts, Values, Objects, Order.GetAmountText(Choices[i]), Choices[i], none);
            }
            break;
        case FIELD_Schedule:
            if (Order.MissionClass == none)
            {
                break;
            }

            for (i = 0; i < Order.MissionClass.default.ScheduleChoices.Length; ++i)
            {
                if (Order.MissionClass.default.ScheduleChoices[i] == Order.ScheduleSeconds)
                {
                    Selected = Texts.Length;
                }

                AddChoice(
                    Texts, Values, Objects, Order.GetScheduleText(Order.MissionClass.default.ScheduleChoices[i]),
                    Order.MissionClass.default.ScheduleChoices[i], none
                    );
            }
            break;
        default:
            break;
    }

    return Selected;
}

// Sets a part of the player's prepared order to one of its choices. Choosing a package starts an order
// if there is none, and the later parts are then made choices the order can still take.
function ApplyFieldChoice(DHPlayer PC, DHGameReplicationInfo GRI, EOrderField Field, int ChoiceIndex)
{
    local array<string> Texts;
    local array<int> Values;
    local array<Object> Objects;
    local DHArtilleryOrder Order;

    if (PC == none || GRI == none)
    {
        return;
    }

    GetFieldChoices(PC, GRI, Field, Texts, Values, Objects);

    if (ChoiceIndex < 0 || ChoiceIndex >= Texts.Length)
    {
        return;
    }

    if (PC.GetPreparedOrder() != none)
    {
        Order = PC.GetPreparedOrder().Copy();
    }
    else
    {
        Order = new Class'DHArtilleryOrder';
    }

    switch (Field)
    {
        case FIELD_Package:
            Order.ArtilleryTypeIndex = Values[ChoiceIndex];
            Order.PackageClass = class<DHArtilleryPackage>(Objects[ChoiceIndex]);
            Order.PackageBatteryCount = GRI.GetArtilleryBatteryCount(Order.ArtilleryTypeIndex);
            break;
        case FIELD_Mission:
            Order.MissionClass = class<DHArtilleryMission>(Objects[ChoiceIndex]);
            break;
        case FIELD_Scale:
            Order.ScaleClass = class<DHArtilleryScale>(Objects[ChoiceIndex]);
            Order.BatteryCount = Values[ChoiceIndex];
            break;
        case FIELD_Munition:
            Order.MunitionIndex = Values[ChoiceIndex];
            break;
        case FIELD_Sheaf:
            Order.Sheaf = ESheaf(Values[ChoiceIndex]);
            break;
        case FIELD_Amount:
            Order.SetAmount(Values[ChoiceIndex]);
            break;
        case FIELD_Schedule:
            Order.ScheduleSeconds = Values[ChoiceIndex];
            break;
        default:
            break;
    }

    // The team picks the doctrine the order's choices come from.
    Order.TeamIndex = PC.GetTeamNum();
    Order.FillChoices(PC);
    PC.SetPreparedOrder(Order);
}

// Returns the shells left in the pool of the prepared order's package.
function int GetOrderRoundsLeft(DHGameReplicationInfo GRI, DHArtilleryOrder Order)
{
    if (GRI == none
        || Order == none
        || Order.ArtilleryTypeIndex < 0
        || Order.ArtilleryTypeIndex >= arraycount(GRI.ArtilleryTypeInfos))
    {
        return 0;
    }

    return Max(
        0,
        GRI.ArtilleryTypeInfos[Order.ArtilleryTypeIndex].Limit
            - GRI.ArtilleryTypeInfos[Order.ArtilleryTypeIndex].UsedCount
        );
}

// Returns the height of a prepared order's row.
function float GetOrderRowHeight(float Scale, float BodyYL)
{
    return BodyYL + Round(5.0 * Scale) * 2.0;
}

// Returns the height of the prepared order, from the rule above it to its foot.
function float GetPreparedOrderHeight(DHPlayer PC, float Scale, float Gap, float BodyYL, float BarrageYL)
{
    local array<EOrderField> Fields;
    local float Height;

    if (PC == none)
    {
        return 0.0;
    }

    GetOrderFields(PC, Fields);
    Height = Gap + BarrageYL + (Gap * 0.5) + (Fields.Length * (GetOrderRowHeight(Scale, BodyYL) + Round(4.0 * Scale)));

    if (PC.GetPreparedOrder() != none)
    {
        Height += (Gap * 0.5) + (BodyYL * 2.0);
    }

    return Height;
}

// Draws a row's button: its choice, and a chevron if it has a list to open.
function DrawDropdown(
    Canvas C,
    float Left,
    float Top,
    float Width,
    float Height,
    float Pad,
    string Text,
    Color ValueColor,
    bool bHasList,
    bool bIsOpen,
    bool bIsHovered
    )
{
    local Color LineColor;
    local float Size, ChevronX, ChevronY;

    DrawBox(C, Left, Top, Width, Height, CardColor);
    LineColor = BorderColor;

    if (bIsOpen || (bIsHovered && bHasList))
    {
        LineColor = TextColor;
    }

    DrawOutline(C, Left, Top, Width, Height, LineColor);
    DrawString(C, Left + (Pad * 2.0), Top + Pad, Text, ValueColor);

    if (!bHasList)
    {
        return;
    }

    // The chevron points down, or up while the list is open.
    Size = Round(Height * 0.15);
    ChevronX = Left + Width - (Pad * 2.0) - Size;
    ChevronY = Top + (Height * 0.5);

    if (bIsOpen)
    {
        Size = -Size;
    }

    Class'HUD'.static.StaticDrawCanvasLine(
        C, ChevronX - Abs(Size), ChevronY - (Size * 0.5), ChevronX, ChevronY + (Size * 0.5), TextColor
        );
    Class'HUD'.static.StaticDrawCanvasLine(
        C, ChevronX, ChevronY + (Size * 0.5), ChevronX + Abs(Size), ChevronY - (Size * 0.5), TextColor
        );
}

// Draws the player's prepared order: a row for each of its parts, its cost, and a button that clears
// it. Each row's list of choices is drawn over the panel by DrawOrderList.
function DrawPreparedOrder(
    Canvas C,
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    float X,
    float Y,
    float InnerWidth,
    float Scale,
    float Gap,
    Font BodyFont,
    Font BarrageFont,
    float BodyYL,
    float BarrageYL
    )
{
    local array<EOrderField> Fields;
    local array<string> Texts;
    local array<int> Values;
    local array<Object> Objects;
    local DHArtilleryOrder Order;
    local SOrderRow Row;
    local float XL, YL, LabelWidth, Pad;
    local int i, Selected, RoundsLeft;
    local string Text;
    local Color LineColor, ValueColor;

    if (PC == none)
    {
        return;
    }

    DrawBox(C, X, Y, InnerWidth, 1.0, BorderColor);
    Y += Gap;
    C.Font = BarrageFont;
    DrawString(C, X, Y, PreparedOrderText, SubtextColor);
    Y += BarrageYL + (Gap * 0.5);
    C.Font = BodyFont;
    GetOrderFields(PC, Fields);
    Order = PC.GetPreparedOrder();

    for (i = 0; i < arraycount(FieldNames); ++i)
    {
        C.TextSize(FieldNames[i], XL, YL);
        LabelWidth = FMax(LabelWidth, XL);
    }

    Pad = Round(5.0 * Scale);
    Row.Left = X + LabelWidth + Gap;
    Row.Width = InnerWidth - LabelWidth - Gap;
    Row.Height = GetOrderRowHeight(Scale, BodyYL);

    for (i = 0; i < Fields.Length; ++i)
    {
        Selected = GetFieldChoices(PC, GRI, Fields[i], Texts, Values, Objects);
        Text = ChooseSupportText;
        ValueColor = TextColor;

        if (Selected >= 0)
        {
            Text = Texts[Selected];
            ValueColor = GetChoiceColor(PC, GRI, Fields[i], Values[Selected]);
        }

        Row.Field = Fields[i];
        Row.Top = Y;
        OrderRows[OrderRows.Length] = Row;
        DrawString(C, X, Y + Pad, FieldNames[Fields[i]], DimColor);
        DrawDropdown(
            C, Row.Left, Row.Top, Row.Width, Row.Height, Pad, Text, ValueColor, Texts.Length > 1 || Selected < 0,
            OpenRow == i, IsMouseIn(Row.Left, Row.Top, Row.Width, Row.Height)
            );
        Y += Row.Height + Round(4.0 * Scale);
    }

    if (Order == none)
    {
        return;
    }

    // What the order costs from the package's pool, and the button that clears it.
    Y += Gap * 0.5;
    RoundsLeft = GetOrderRoundsLeft(GRI, Order);
    Text = Repl(OrderRoundsText, "{0}", Order.GetShellCount(Order.GetAmount(), RoundsLeft));
    DrawString(C, X, Y, Repl(Text, "{1}", RoundsLeft), SubtextColor);
    DrawString(C, X, Y + BodyYL, SendFromRadioText, SubtextColor);
    C.TextSize(ClearText, XL, YL);
    ClearWidth = XL + (Gap * 2.0);
    ClearHeight = BodyYL * 2.0;
    ClearLeft = X + InnerWidth - ClearWidth;
    ClearTop = Y;
    LineColor = BorderColor;

    if (IsMouseIn(ClearLeft, ClearTop, ClearWidth, ClearHeight))
    {
        LineColor = TextColor;
    }

    DrawOutline(C, ClearLeft, ClearTop, ClearWidth, ClearHeight, LineColor);
    DrawString(C, ClearLeft + Gap, ClearTop + ((ClearHeight - YL) * 0.5), ClearText, TextColor);
}

// Draws the open row's list of choices over the panel, below the row, or above it if there's no room
// below. The order's current choice is marked at its left.
function DrawOrderList(
    Canvas C,
    DHPlayer PC,
    DHGameReplicationInfo GRI,
    float PanelBottom,
    Font BodyFont,
    float BodyYL,
    float Scale
    )
{
    local array<string> Texts;
    local array<int> Values;
    local array<Object> Objects;
    local float Pad, RowTop;
    local int i, Selected;

    if (OpenRow < 0 || OpenRow >= OrderRows.Length)
    {
        OpenRow = -1;
        return;
    }

    Selected = GetFieldChoices(PC, GRI, OrderRows[OpenRow].Field, Texts, Values, Objects);

    if (Texts.Length == 0)
    {
        OpenRow = -1;
        return;
    }

    C.Font = BodyFont;
    Pad = Round(5.0 * Scale);
    ListRowHeight = BodyYL + (Pad * 2.0);
    ListRowCount = Texts.Length;
    ListLeft = OrderRows[OpenRow].Left;
    ListWidth = OrderRows[OpenRow].Width;
    ListTop = OrderRows[OpenRow].Top + OrderRows[OpenRow].Height;

    if (ListTop + (ListRowHeight * ListRowCount) > PanelBottom)
    {
        ListTop = OrderRows[OpenRow].Top - (ListRowHeight * ListRowCount);
    }

    DrawBox(C, ListLeft, ListTop, ListWidth, ListRowHeight * ListRowCount, ListColor);

    for (i = 0; i < Texts.Length; ++i)
    {
        RowTop = ListTop + (ListRowHeight * i);

        if (IsMouseIn(ListLeft, RowTop, ListWidth, ListRowHeight))
        {
            DrawBox(C, ListLeft, RowTop, ListWidth, ListRowHeight, SelectedColor);
        }

        if (i == Selected)
        {
            DrawBox(C, ListLeft, RowTop, Round(3.0 * Scale), ListRowHeight, TextColor);
        }

        DrawString(
            C, ListLeft + (Pad * 2.0), RowTop + Pad, Texts[i],
            GetChoiceColor(PC, GRI, OrderRows[OpenRow].Field, Values[i])
            );
    }

    DrawOutline(C, ListLeft, ListTop, ListWidth, ListRowHeight * ListRowCount, TextColor);
}

// Draws a chevron centred on a point, pointing up or down.
function DrawChevron(Canvas C, float CenterX, float CenterY, float Size, bool bIsUp, Color ChevronColor)
{
    if (bIsUp)
    {
        Size = -Size;
    }

    Class'HUD'.static.StaticDrawCanvasLine(
        C, CenterX - Abs(Size), CenterY - (Size * 0.5), CenterX, CenterY + (Size * 0.5), ChevronColor
        );
    Class'HUD'.static.StaticDrawCanvasLine(
        C, CenterX, CenterY + (Size * 0.5), CenterX + Abs(Size), CenterY - (Size * 0.5), ChevronColor
        );
}

// Draws the support table's track: an arrow at each end, dimmed when the table can't go further that
// way, and between them a bar with a thumb for the share of entries in view. The thumb brightens while
// the mouse is over the table, as the wheel then scrolls it.
function DrawSupportTrack(
    Canvas C,
    float Left,
    float Top,
    float Width,
    float Height,
    int EntryCount,
    int VisibleCount
    )
{
    local Color ArrowColor, ThumbColor;
    local float BarTop, BarHeight, BarWidth;

    if (EntryCount <= 0)
    {
        return;
    }

    TrackLeft = Left;
    TrackTop = Top;
    TrackWidth = Width;
    TrackHeight = Height;
    SupportPageRows = Max(1, VisibleCount);

    ArrowColor = DimColor;

    if (SupportScrollRow > 0)
    {
        ArrowColor = TextColor;
    }

    DrawChevron(C, Left + (Width * 0.5), Top + (Width * 0.5), Round(Width * 0.3), true, ArrowColor);
    ArrowColor = DimColor;

    if (SupportScrollRow + VisibleCount < EntryCount)
    {
        ArrowColor = TextColor;
    }

    DrawChevron(C, Left + (Width * 0.5), Top + Height - (Width * 0.5), Round(Width * 0.3), false, ArrowColor);
    BarTop = Top + Width;
    BarHeight = Height - (Width * 2.0);

    if (BarHeight <= 0.0)
    {
        return;
    }

    BarWidth = FMax(2.0, Round(Width * 0.3));
    DrawBox(C, Left + ((Width - BarWidth) * 0.5), BarTop, BarWidth, BarHeight, SelectedColor);
    ThumbTop = BarTop + (BarHeight * SupportScrollRow / EntryCount);
    ThumbHeight = FMax(4.0, BarHeight * VisibleCount / EntryCount);
    ThumbColor = SubtextColor;

    if (IsMouseIn(SupportLeft, SupportTop, SupportWidth, SupportHeight))
    {
        ThumbColor = TextColor;
    }

    DrawBox(C, Left + ((Width - BarWidth) * 0.5), ThumbTop, BarWidth, ThumbHeight, ThumbColor);
}

// Returns the height of one support entry: a row in the table, or two lines when it doesn't fit.
function float GetSupportEntryHeight(bool bIsTable, float RowHeight, float BodyYL, float Scale)
{
    if (bIsTable)
    {
        return RowHeight + Round(4.0 * Scale);
    }

    return RowHeight + BodyYL + Round(6.0 * Scale);
}

// Scrolls the support table by a number of rows, up if negative, if it is under the mouse and has
// entries out of view. Returns whether it did, so the map doesn't zoom as well.
function bool ScrollSupportAtMouse(int Rows)
{
    if (!bCanScrollSupport || SupportWidth <= 0.0 || !IsMouseIn(SupportLeft, SupportTop, SupportWidth, SupportHeight))
    {
        return false;
    }

    // The draw keeps the first row in view within the entries.
    SupportScrollRow = Max(0, SupportScrollRow + Rows);

    return true;
}

// The mouse wheel scrolls the support table while the panel has the keyboard.
function bool InternalOnKeyEvent(out byte Key, out byte State, float Delta)
{
    if (EInputAction(State) != IST_Release)
    {
        return false;
    }

    if (EInputKey(Key) == IK_MouseWheelUp)
    {
        return ScrollSupportAtMouse(-1);
    }

    if (EInputKey(Key) == IK_MouseWheelDown)
    {
        return ScrollSupportAtMouse(1);
    }

    return false;
}

// Returns the index in OrderRows of the prepared order's row under the mouse, or -1.
function int GetOrderRowAt()
{
    local int i;

    for (i = 0; i < OrderRows.Length; ++i)
    {
        if (IsMouseIn(OrderRows[i].Left, OrderRows[i].Top, OrderRows[i].Width, OrderRows[i].Height))
        {
            return i;
        }
    }

    return -1;
}

// A click on the header folds the panel up or drops it down, and the choice is kept. In the prepared
// order, a click on a row opens its list of choices, a click on a choice takes it, and a click
// anywhere else closes the list.
function InternalOnMousePressed(GUIComponent Sender, bool bRepeat)
{
    local DHPlayer PC;
    local int Row;

    PC = DHPlayer(PlayerOwner());

    if (bRepeat || PC == none || Controller == none)
    {
        return;
    }

    if (OpenRow >= 0)
    {
        Row = OpenRow;
        OpenRow = -1;

        if (Row < OrderRows.Length
            && ListRowHeight > 0.0
            && IsMouseIn(ListLeft, ListTop, ListWidth, ListRowHeight * ListRowCount))
        {
            ApplyFieldChoice(
                PC,
                DHGameReplicationInfo(PC.GameReplicationInfo),
                OrderRows[Row].Field,
                int((Controller.MouseY - ListTop) / ListRowHeight)
                );
            return;
        }

        // A click on the open row only closes it.
        if (GetOrderRowAt() == Row)
        {
            return;
        }
    }

    if (IsMouseIn(HeaderLeft, HeaderTop, HeaderWidth, HeaderHeight))
    {
        PC.bIsFireSupportPanelCollapsed = !PC.bIsFireSupportPanelCollapsed;
        PC.SaveConfig();
        return;
    }

    if (ClearWidth > 0.0 && IsMouseIn(ClearLeft, ClearTop, ClearWidth, ClearHeight))
    {
        PC.SetPreparedOrder(none);
        return;
    }

    // The track's arrows scroll the support table a row, and its bar a page towards the click.
    if (TrackWidth > 0.0 && IsMouseIn(TrackLeft, TrackTop, TrackWidth, TrackHeight))
    {
        if (Controller.MouseY < TrackTop + TrackWidth)
        {
            SupportScrollRow = Max(0, SupportScrollRow - 1);
        }
        else if (Controller.MouseY > TrackTop + TrackHeight - TrackWidth)
        {
            ++SupportScrollRow;
        }
        else if (Controller.MouseY < ThumbTop)
        {
            SupportScrollRow = Max(0, SupportScrollRow - SupportPageRows);
        }
        else if (Controller.MouseY > ThumbTop + ThumbHeight)
        {
            SupportScrollRow += SupportPageRows;
        }

        return;
    }

    OpenRow = GetOrderRowAt();
}

defaultproperties
{
    bAcceptsInput=true
    OnDraw=InternalOnDraw
    OnMousePressed=InternalOnMousePressed
    OnKeyEvent=InternalOnKeyEvent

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
    ListColor=(R=31,G=31,B=29,A=250)
    SelectedColor=(R=62,G=62,B=57,A=255)
    OpenRow=-1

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
    PreparedOrderText="PREPARED ORDER"
    FieldNames(0)="Package"
    FieldNames(1)="Mission"
    FieldNames(2)="Scale"
    FieldNames(3)="Munition"
    FieldNames(4)="Sheaf"
    FieldNames(5)="Amount"
    FieldNames(6)="Schedule"
    ChooseSupportText="Choose support"
    OrderRoundsText="{0} of {1} rounds"
    SendFromRadioText="Send it from any radio"
    ClearText="Clear"
}
