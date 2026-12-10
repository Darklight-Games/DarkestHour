//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtillerySpottingScope extends Object
    abstract
    dependson(DHUnits);

const GROUND_TRACE_HEIGHT = 10000; // [UU] How far above and below the map's center to trace for the ground if there is no terrain.

// Range table
struct SRangeTableRecord
{
    var float Pitch; // in degrees or milliradians
    var int Range; // in meters
};

var array<SRangeTableRecord> RangeTable;

var int PitchDecimalsTable;
var int PitchDecimalsDial;

struct STargetInfo
{
    var int Timeout; // time to expiry [s]
    var int MarkerIndex; // index in the array of fire requests sorted by squad index
    var int MarkersTotal; // how many on-map fire support requests are there
    var int Distance; // distance between the player and the target
    var int HeightDifference; // [m] height of the target above the weapon, rounded to the contour interval
    var bool bIsHeightKnown;
    var int YawCorrection; // how many ticks on the dial is the target deflected from current aiming direction
    var string SquadName; // name of the squad that requests fire support
    var DHGameReplicationInfo.MapMarker Marker; // Fire_Support or Ruler
};

var UUnits.EAngleUnit PitchAngleUnit, YawAngleUnit;
var DHUnits.EDistanceUnit DistanceUnit;

enum EShapePrimitive
{
    ShortTick,
    MediumLengthTick,
    LongTick,
};

struct SSegmentTick
{
    var EShapePrimitive Shape;
    var bool bShouldDrawLabel;
};

var array<SSegmentTick> PitchSegmentSchema;
var array<SSegmentTick> YawSegmentSchema;
var int NumberOfYawSegments;
var int NumberOfPitchSegments;

var localized string RangeString;
var localized string ElevationString;
var localized string LeftString, RightString;
var localized string CorrectionString;
var localized string DistanceString;
var localized string HeightString;
var localized string HeightCorrectionHeaderString;

// The ground height of the player's measurement marker, which is placed on the map and so has no height of its own.
// It is cached because finding it can be expensive.
var bool bHasMeasurementHeight;
var bool bIsMeasurementHeightKnown;
var Vector MeasurementLocation;
var float MeasurementHeight;

// [m] The height interval that target heights are rounded to, like the contour interval of a map. The range table's
// height correction column also gives the pitch change for each interval of height.
var int ContourInterval;
var Texture SpottingScopeOverlay; // Periscope overlay texture

var float YawScaleStep; // The step of the yaw dial in the angle units.
var float PitchScaleStep; // The step of the pitch dial in the angle units.
var int PitchIndicatorLength; // [px], should be a multiple of number of visible pitch ticks
var int YawIndicatorLength; // [px], should be a multiple of number of visible yaw ticks
var int StrikeThroughThickness; // [px]

var int WidgetsPanelTopLeftX;
var int WidgetsPanelHintOffsetY; // [px], how far above the first target widget the hint is drawn
var int WidgetsPanelEntryHeight;

var float SmallSizeTickLength;
var float MiddleSizeTickLength;
var float LargeSizeTickLength;
var float LabelOffset;
var float IndicatorMiddleTickOffset;
var int TargetTickLength;

var bool bIsTableInitialized;
var DHDataTable RenderTable;

// Range table column headers. A "|" starts a new line, and {0} is replaced with the unit or step.
var localized string RangeHeaderString;
var localized string PitchHeaderString;

// Unit names for the range table's column headers.
var localized string MetersUnitName;
var localized string YardsUnitName;
var localized string DegreesUnitName;
var localized string MilsUnitName;

var Color Green;
var Color White;
var Color Orange;
var Color Red;
var Color HeightColor; // Used for both the target's height and the range table's height correction column.

var Texture GradientOverlayX; // used for dimming the dials
var Texture GradientOverlayY; // used for dimming the dials

// Those two fields determine what part of the dial's span will be used
// to display the dial's scale. The span is equal to (0.5-SPAN/2, 0.5+SPAN/2) [rads].
// E.g. YawDialSpan=1 will project the yaw dial on a half-circle.
var float YawDialSpan; // [rad]
var float PitchDialSpan; // [rad]

var array<float> YawTicksShading; // used by target ticks on yaw dials

var array<float> YawTicksCurvature;
var array<float> PitchTicksCurvature;

var localized string SelectedTargetText;
var localized string MeasurementToolText;

enum ETargetWidgetLineType
{
    TWLT_Header,
    TWLT_MarkerType,
    TWLT_ExpiryTime,
    TWLT_Distance,
    TWLT_Correction,
    TWLT_Height,
};

struct STargetWidgetLayout
{
    var int LineHeight; // [px]
    var int HeaderOffsetX; // [px]
    var int IconOffsetX; // [px]
    var int IconOffsetY; // [px]
    var ETargetWidgetLineType LineConfig[6]; // add more lines?
};

var STargetWidgetLayout TargetWidgetLayout;

// An elevation that the player has marked on the pitch dial, so they can return to it.
var bool bHasPitchNotch;
var float PitchNotch; // In the dial's angle unit.
var Color PitchNotchColor;
var localized string SetPitchNotchHint;
var localized string ClearPitchNotchHint;
var string SetPitchNotchButtonText;
var string ClearPitchNotchButtonText;

var localized string TargetToggleHint;
var localized string SelectTargetHint;
var localized string NoTargetsHint;
var string ToggleButtonText;

function CreateRenderTable(Canvas C)
{
    local int i;

    if (RenderTable != none)
    {
        return;
    }

    RenderTable = new Class'DHDataTable';

    RenderTable.Font = Class'DHHud'.static.GetTinyFont(C);
    RenderTable.Columns.Insert(0, 3);

    RenderTable.Columns[0].Header = Repl(RangeHeaderString, "{0}", GetDistanceUnitName(DistanceUnit));
    RenderTable.Columns[0].TextColor = Class'UColor'.default.White;
    RenderTable.Columns[0].Width = 80;
    RenderTable.Columns[0].HeaderJustification = 2;
    RenderTable.Columns[0].RowJustification = 2;
    RenderTable.Columns[1].Header = Repl(PitchHeaderString, "{0}", GetAngleUnitName(PitchAngleUnit));
    RenderTable.Columns[1].TextColor = Class'UColor'.default.White;
    RenderTable.Columns[1].Width = 80;
    RenderTable.Columns[1].HeaderJustification = 0;
    RenderTable.Columns[1].RowJustification = 0;
    RenderTable.Columns[2].Header = Repl(
        HeightCorrectionHeaderString,
        "{0}",
        ContourInterval $ Class'DHUnits'.static.GetDistanceUnitSymbol(DU_Meters)
        );
    RenderTable.Columns[2].TextColor = Class'UColor'.default.White;
    RenderTable.Columns[2].Width = 80;
    RenderTable.Columns[2].HeaderJustification = 0;
    RenderTable.Columns[2].RowJustification = 0;

    // Widen any column whose header would otherwise be cut off.
    for (i = 0; i < RenderTable.Columns.Length; ++i)
    {
        RenderTable.Columns[i].Width = Max(
            RenderTable.Columns[i].Width,
            RenderTable.GetHeaderWidth(C, i) + (RenderTable.PaddingHorizontal * 2)
            );
    }

    RenderTable.Rows.Insert(0, RangeTable.Length);

    for (i = 0; i < RangeTable.Length; ++i)
    {
        RenderTable.Rows[i].Columns.Insert(0, 3);
        RenderTable.Rows[i].Columns[0].Value = string(RangeTable[i].Range);
        RenderTable.Rows[i].Columns[0].TextColor = Class'UColor'.default.Green;
        RenderTable.Rows[i].Columns[1].Value = Class'UFloat'.static.Format(RangeTable[i].Pitch, PitchDecimalsTable);
        RenderTable.Rows[i].Columns[1].TextColor = Class'UColor'.default.White;
        RenderTable.Rows[i].Columns[2].Value = GetHeightCorrectionString(RangeTable[i]);
        RenderTable.Rows[i].Columns[2].TextColor = HeightColor;
    }
}

// Gets the pitch change needed for a target one contour interval higher than the weapon, or "-" if there is none.
// It is estimated from the record by assuming a trajectory without drag.
function string GetHeightCorrectionString(SRangeTableRecord Record)
{
    local float Theta, X, A, Discriminant, TanTheta, Correction;

    Theta = Class'UUnits'.static.ConvertAngleUnit(Record.Pitch, PitchAngleUnit, AU_Radians);
    X = float(Record.Range);

    if (Theta <= 0.0 || Theta >= Pi * 0.5 || X <= 0.0)
    {
        return "-";
    }

    // A trajectory through (X, Height) satisfies A * Tan^2 - X * Tan + (A + Height) = 0, where A = X^2 / (2 * V^2 / g),
    // and V^2 / g = X / Sin(2 * Theta) for a record on level ground.
    A = X * Sin(2.0 * Theta) * 0.5;
    Discriminant = Square(X) - (4.0 * A * (A + float(ContourInterval)));

    if (A <= 0.0 || Discriminant < 0.0)
    {
        return "-"; // The higher target is out of reach.
    }

    // Use the high angle solution for high angle fire, and the low angle one otherwise.
    if (Theta > Pi * 0.25)
    {
        TanTheta = (X + Sqrt(Discriminant)) / (2.0 * A);
    }
    else
    {
        TanTheta = (X - Sqrt(Discriminant)) / (2.0 * A);
    }

    Correction = Class'UUnits'.static.ConvertAngleUnit(Atan(TanTheta, 1.0) - Theta, AU_Radians, PitchAngleUnit);

    return GetSignedString(Correction, 1);
}

// Gets the value with an explicit sign, rounded to the given number of decimal places.
static function string GetSignedString(float Value, int Decimals)
{
    local string Sign, Fraction;
    local int Scale, Scaled, Whole;

    if (Value < 0.0)
    {
        Sign = "-";
    }
    else
    {
        Sign = "+";
    }

    Scale = 10 ** Max(Decimals, 0);
    Scaled = Round(Abs(Value) * Scale);

    if (Scale == 1)
    {
        return Sign $ Scaled;
    }

    // UnrealScript only has a float modulo, so the remainder is calculated with integers instead.
    Whole = Scaled / Scale;
    Fraction = string(Scaled - (Whole * Scale));

    // Pad the fractional part with leading zeros (e.g., 0.05 rather than 0.5).

    while (Len(Fraction) < Decimals)
    {
        Fraction = "0" $ Fraction;
    }

    return Sign $ Whole $ "." $ Fraction;
}

// Gets the name of a distance unit for the range table's headers, or its symbol if it has no name here.
function string GetDistanceUnitName(DHUnits.EDistanceUnit Unit)
{
    switch (Unit)
    {
        case DU_Meters:
            return MetersUnitName;
        case DU_Yards:
            return YardsUnitName;
        default:
            return Class'DHUnits'.static.GetDistanceUnitSymbol(Unit);
    }
}

// Gets the name of an angle unit for the range table's headers, or its symbol if it has no name here.
function string GetAngleUnitName(UUnits.EAngleUnit Unit)
{
    switch (Unit)
    {
        case AU_Degrees:
            return DegreesUnitName;
        case AU_Milliradians:
            return MilsUnitName;
        default:
            return Class'UUnits'.static.GetAngleUnitString(Unit);
    }
}

function CalculateShadingAndCurvature()
{
    local int i;
    local int VisibleYawSegmentsNumber, VisiblePitchSegmentsNumber;

    VisibleYawSegmentsNumber = NumberOfYawSegments * YawSegmentSchema.Length;
    VisiblePitchSegmentsNumber = NumberOfPitchSegments * PitchSegmentSchema.Length;

    // Calculate curvature & shading coefficients for ticks on artillery scope's dial
    for (i = 0; i < VisibleYawSegmentsNumber; ++i)
    {
        YawTicksCurvature[i] = Class'UInterp'.static.DialRounding(float(i) / VisibleYawSegmentsNumber, YawDialSpan);
        YawTicksShading[i] = 1 - 2 * Abs(YawTicksCurvature[i] - 0.5);
    }

    for (i = 0; i < VisiblePitchSegmentsNumber; ++i)
    {
        PitchTicksCurvature[i] = Class'UInterp'.static.DialRounding(
            float(i) / VisiblePitchSegmentsNumber,
            PitchDialSpan
            );
    }
}

function DrawSpottingScopeOverlay(Canvas C)
{
    local float TextureSize, TileStartPosU, TileStartPosV, TilePixelWidth, TilePixelHeight;

    if (SpottingScopeOverlay != none)
    {
        TextureSize = float(SpottingScopeOverlay.MaterialUSize());
        TilePixelWidth = TextureSize / 0.4 * 0.955;
        TilePixelHeight = TilePixelWidth * float(C.SizeY) / float(C.SizeX);
        TileStartPosU = (TextureSize - TilePixelWidth) * 0.5;
        TileStartPosV = (TextureSize - TilePixelHeight) * 0.5;
        C.SetPos(0.0, 0.0);

        C.DrawColor = Class'UColor'.default.White;
        C.DrawTile(
            SpottingScopeOverlay, C.SizeX, C.SizeY, TileStartPosU, TileStartPosV, TilePixelWidth, TilePixelHeight
            );
    }
}

function UpdateTable(Canvas C, float ActiveLowerBoundPitch, float ActiveUpperBoundPitch)
{
    if (!bIsTableInitialized)
    {
        CreateRenderTable(C);
        CalculateShadingAndCurvature();

        bIsTableInitialized = true;
    }
}

function array<STargetInfo> PrepareTargetInfo(DHPlayer PC, VehicleWeapon VW)
{
    local Vector Delta;
    local float Deflection;
    local int Distance, MarkerTimeout, MarkerIndex, MarkersTotal, i, j;
    local array<STargetInfo> Targets;
    local STargetInfo TargetInfo;
    local string SquadName;
    local DHGameReplicationInfo.MapMarker MapMarker;
    local DHGameReplicationInfo GRI;
    local array<DHGameReplicationInfo.MapMarker> TargetMapMarkers, GlobalArtilleryRequests, PersonalMapMarkers;
    local Rotator WeaponRotation;
    local Vector WeaponLocation;
    local float WeaponHeight, TargetHeight;

    if (PC == none || PC.SquadReplicationInfo == none || VW == none)
    {
        return Targets;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return Targets;
    }

    WeaponLocation = VW.Location;
    WeaponHeight = WeaponLocation.Z;
    WeaponLocation.Z = 0.0;

    WeaponRotation = VW.Rotation;
    WeaponRotation.Roll = 0;
    WeaponRotation.Pitch = 0;

    // Get all global fire support markers excluding player's own
    GRI.GetGlobalArtilleryMapMarkers(PC, GlobalArtilleryRequests);

    // Get personal markers
    PersonalMapMarkers = PC.GetPersonalMarkers();

    // From all global markers leave only the one selected by the player
    for (i = 0; i < GlobalArtilleryRequests.Length; ++i)
    {
        if (GlobalArtilleryRequests[i].SquadIndex == PC.ArtillerySupportSquadIndex)
        {
            TargetMapMarkers[TargetMapMarkers.Length] = GlobalArtilleryRequests[i];
        }
    }

    // Add measurement markers
    for (i = 0; i < PersonalMapMarkers.Length; ++i)
    {
        if (PersonalMapMarkers[i].MapMarkerClass.default.Type == MT_Measurement)
        {
            TargetMapMarkers[TargetMapMarkers.Length] = PersonalMapMarkers[i];
        }
    }

    // Prepare target information for each marker
    for (i = 0; i < TargetMapMarkers.Length; ++i)
    {
        MapMarker = TargetMapMarkers[i];

        Delta = MapMarker.WorldLocation - WeaponLocation;
        Delta.Z = 0;
        // calculate deflection between target's shift (Delta) and weapon's direction (VehicleRotation)
        Deflection = Class'UVector'.static.SignedAngle(
            Vector(Rotator(Normal(Delta))),
            Vector(WeaponRotation),
            vect(0, 0, 1)
            );
        Deflection = Class'UUnits'.static.ConvertAngleUnit(Deflection, AU_Radians, AU_Milliradians);

        SquadName = PC.SquadReplicationInfo.GetSquadName(PC.GetTeamNum(), MapMarker.SquadIndex);
        Distance = int(Class'DHUnits'.static.UnrealToMeters(VSize(Delta)));

        if (MapMarker.ExpiryTime != -1)
        {
            MarkerTimeout = MapMarker.ExpiryTime - GRI.ElapsedTime;
        }
        else
        {
            MarkerTimeout = -1;
        }

        switch (TargetMapMarkers[i].MapMarkerClass.default.Type)
        {
            case MT_OnMapArtilleryRequest:
                // calculate which index does this marker's squad have throughout global on-map artillery requests
                MarkerIndex = 0;

                for (j = 0; j < GlobalArtilleryRequests.Length; ++j)
                {
                    if (GlobalArtilleryRequests[j].SquadIndex < TargetMapMarkers[i].SquadIndex)
                    {
                        ++MarkerIndex;
                    }
                }
                ++MarkerIndex;
                MarkersTotal = GlobalArtilleryRequests.Length;
                break;
            case MT_Measurement:
                // leave neutral values for measurement markers
                MarkerIndex = -1;
                MarkersTotal = -1;
                break;
            default:
                Warn("Unknown artillery marker type in DHPlayer.PrepareTargetInfo()");
        }

        TargetInfo.Distance = Distance;
        TargetInfo.bIsHeightKnown = GetTargetHeight(GRI, MapMarker, TargetHeight);

        if (TargetInfo.bIsHeightKnown)
        {
            PC.QueueHint(70, false); // Height correction, once a target with a known height is shown.
        }

        TargetInfo.HeightDifference = GetRoundedHeight(TargetHeight - WeaponHeight);
        TargetInfo.MarkerIndex = MarkerIndex;
        TargetInfo.MarkersTotal = MarkersTotal;
        TargetInfo.SquadName = SquadName;
        TargetInfo.YawCorrection = Deflection / YawScaleStep; // normalize deflection to yaw scale
        TargetInfo.Marker = MapMarker;
        TargetInfo.Timeout = MarkerTimeout;
        Targets[Targets.Length] = TargetInfo;
    }

    return Targets;
}

// Gets the height [UU] of the ground at a target. Fire support requests are placed by looking at the target, so they
// already have its height. Measurement markers are placed on the map, so their height is found from the terrain, or
// by tracing for the ground if there is no terrain. Returns false if the height cannot be found.
function bool GetTargetHeight(DHGameReplicationInfo GRI, DHGameReplicationInfo.MapMarker Marker, out float Height)
{
    local Vector SurfaceLocation;

    if (Marker.MapMarkerClass == none || Marker.MapMarkerClass.default.Type != MT_Measurement)
    {
        Height = Marker.WorldLocation.Z;

        return true;
    }

    if (bHasMeasurementHeight && MeasurementLocation == Marker.WorldLocation)
    {
        Height = MeasurementHeight;

        return bIsMeasurementHeightKnown;
    }

    if (GRI == none)
    {
        return false;
    }

    bHasMeasurementHeight = true;
    MeasurementLocation = Marker.WorldLocation;
    bIsMeasurementHeightKnown = GRI.GetTerrainHeight(Marker.WorldLocation, MeasurementHeight);

    if (!bIsMeasurementHeightKnown)
    {
        SurfaceLocation = GRI.GetSurfaceLocation(Marker.WorldLocation, GROUND_TRACE_HEIGHT);
        bIsMeasurementHeightKnown = SurfaceLocation != vect(0, 0, 0);
        MeasurementHeight = SurfaceLocation.Z;
    }

    Height = MeasurementHeight;

    return bIsMeasurementHeightKnown;
}

// Rounds a height difference [UU] to the nearest contour interval [m], as a gunner reading a map would.
function int GetRoundedHeight(float HeightDifference)
{
    local int Interval;

    Interval = Max(ContourInterval, 1);

    return Round(Class'DHUnits'.static.UnrealToMeters(HeightDifference) / Interval) * Interval;
}

function Draw(DHPlayer PC, Canvas C, DHVehicleWeaponPawn VWP)
{
    local array<STargetInfo> Targets;

    if (PC == none || C == none || VWP == none || VWP.VehWep == none)
    {
        return;
    }

    Targets = PrepareTargetInfo(PC, VWP.VehWep);

    // Draw the spotting scope overlay
    DrawSpottingScopeOverlay(C);

    if (PC.myHud != none && !PC.myHUD.bHideHUD)
    {
        DrawRangeTable(C, VWP);
        DrawPitch(C, VWP);
        DrawYaw(PC, C, VWP, Targets);
        DrawTargets(PC, C, VWP, Targets);
    }
}

function DrawRangeTable(Canvas C, DHVehicleWeaponPawn VWP)
{
    local float ActiveLowerBoundPitch, ActiveUpperBoundPitch;
    local float X, Y;

    if (C == none || VWP == none || VWP.VehicleBase == none)
    {
        return;
    }

    ActiveLowerBoundPitch = Class'UUnits'.static.ConvertAngleUnit(
        VWP.VehicleBase.Rotation.Pitch + VWP.GetGunPitchMin(),
        AU_Unreal,
        PitchAngleUnit
        );
    ActiveUpperBoundPitch = Class'UUnits'.static.ConvertAngleUnit(
        VWP.VehicleBase.Rotation.Pitch + VWP.GetGunPitchMax(),
        AU_Unreal,
        PitchAngleUnit
        );

    UpdateTable(C, ActiveLowerBoundPitch, ActiveUpperBoundPitch);

    Y = (C.ClipY - RenderTable.GetHeight(C)) * 0.5;
    X = (C.ClipX * 0.85) - (RenderTable.GetWidth() * 0.5);

    RenderTable.DrawTable(C, X, Y);
}

// A helper function to draw a single widget on the left panel in spotting scope view
function DrawTargetWidget(
    DHPlayer PC,
    Canvas C,
    float X,
    float Y,
    STargetInfo TargetInfo,
    float CurrentYaw,
    int MinimumGunYaw,
    int MaximumGunYaw
    )
{
    local string Labels[2];
    local int Deflection;
    local Color IconColor, LabelColors[2];
    local float XL, YL;
    local int LabelIndex, LineIndex, MaxLines, LineOffsetX, i;
    local int TeamIndex;

    CurrentYaw = int(Class'UMath'.static.Floor(CurrentYaw, YawScaleStep));

    C.SetDrawColor(White.R, White.G, White.B, White.A);
    C.Font = Class'DHFonts'.static.GetDHConsoleFontDSByResolution(C.SizeX, C.SizeY);

    MaxLines = arraycount(TargetWidgetLayout.LineConfig);

    while (i < MaxLines)
    {
        LabelColors[0] = White;
        Labels[0] = "";
        Labels[1] = "";
        LabelColors[0] = White;
        LabelColors[1] = White;
        LineOffsetX = 0;

        // Calculate what to draw
        switch (TargetWidgetLayout.LineConfig[i])
        {
            case TWLT_Header:
                switch (TargetInfo.Marker.MapMarkerClass.default.Type)
                {
                    case MT_OnMapArtilleryRequest:
                        Labels[0] = SelectedTargetText;

                        if (TargetInfo.MarkersTotal > 1)
                        {
                            Labels[1] = " [" $ TargetInfo.MarkerIndex $ " / " $ TargetInfo.MarkersTotal $ "]";
                            LabelColors[1] = Class'UColor'.default.LightGray;
                        }
                        break;
                    case MT_Measurement:
                        Labels[0] = MeasurementToolText;
                        break;
                    default:
                        break;
                }
                LineOffsetX = TargetWidgetLayout.HeaderOffsetX;
                break;
            case TWLT_MarkerType:
                switch (TargetInfo.Marker.MapMarkerClass.default.Type)
                {
                    case MT_OnMapArtilleryRequest:
                        // TODO: in future we will bring back arty spotter role, so we will need to
                        // remove the 1:1 mapping between these marks and squads.
                        Labels[0] = TargetInfo.SquadName $ ": ";
                        Labels[1] = TargetInfo.Marker.MapMarkerClass.default.MarkerName;

                        TeamIndex = PC.GetTeamNum();

                        if (TargetInfo.Marker.SquadIndex == PC.GetSquadIndex())
                        {
                            LabelColors[0] = Class'DHColor'.default.SquadColor;
                        }
                        else if (TeamIndex >= 0 && TeamIndex < arraycount(Class'DHColor'.default.TeamColors))
                        {
                            LabelColors[0] = Class'DHColor'.default.TeamColors[PC.GetTeamNum()];
                        }

                        LabelColors[1] = White;
                        break;
                    case MT_Measurement:
                        Labels[0] = Class'DHMapMarker_Ruler'.default.MarkerName;
                        break;
                    default:
                        break;
                }
                break;
            case TWLT_ExpiryTime:
                if (TargetInfo.Timeout != -1)
                {
                    Labels[0] = Class'TimeSpan'.static.ToString(TargetInfo.Timeout);

                    if (TargetInfo.Timeout > 10)
                    {
                        LabelColors[0] = White;
                    }
                    else if (TargetInfo.Timeout > 0)
                    {
                        LabelColors[0] = Orange;
                    }
                    else
                    {
                        LabelColors[0] = Red;
                    }
                }
                LineOffsetX = TargetWidgetLayout.IconOffsetX;
                break;
            case TWLT_Correction:
                Deflection = TargetInfo.YawCorrection * YawScaleStep + CurrentYaw;
                Labels[0] = default.CorrectionString $ ": ";

                if (TargetInfo.Marker.MapMarkerClass.static.IsMarkerActive(PC, TargetInfo.Marker))
                {
                    if (Deflection > 0)
                    {
                        Labels[1] = Deflection $ Class'UUnits'.static.GetAngleUnitString(YawAngleUnit)
                            @ default.LeftString;

                        if (CurrentYaw - Deflection < MinimumGunYaw)
                        {
                            // the target is outside of the upper traverse limit
                            LabelColors[1] = Red;
                        }
                        else
                        {
                            // the target is within the traverse range
                            LabelColors[1] = Orange;
                        }
                    }
                    else if (Deflection == 0)
                    {
                        Labels[1] = "0" $ Class'UUnits'.static.GetAngleUnitString(YawAngleUnit);
                        LabelColors[1] = Green;
                    }
                    else
                    {
                        Labels[1] = -Deflection $ Class'UUnits'.static.GetAngleUnitString(YawAngleUnit)
                            @ default.RightString;

                        if (CurrentYaw - Deflection > MaximumGunYaw)
                        {
                            // the target is outside of the lower traverse limit
                            LabelColors[1] = Red;
                        }
                        else
                        {
                            // the target is within the traverse range
                            LabelColors[1] = Orange;
                        }
                    }
                }
                else
                {
                    Labels[1] = TargetInfo.Marker.MapMarkerClass.default.CalculatingString;
                    LabelColors[1] = Orange;
                }

                break;
            case TWLT_Distance:
                C.SetDrawColor(White.R, White.G, White.B, White.A);
                Labels[0] = default.DistanceString $ ": ";

                if (TargetInfo.Marker.MapMarkerClass.static.IsMarkerActive(PC, TargetInfo.Marker))
                {
                    Labels[1] = TargetInfo.Marker.MapMarkerClass.static.GetDistanceString(PC, TargetInfo.Marker);
                    LabelColors[1] = Green;
                }
                else
                {
                    Labels[1] = TargetInfo.Marker.MapMarkerClass.default.CalculatingString;
                    LabelColors[1] = Orange;
                }
                break;
            case TWLT_Height:
                Labels[0] = default.HeightString $ ": ";

                if (!TargetInfo.Marker.MapMarkerClass.static.IsMarkerActive(PC, TargetInfo.Marker))
                {
                    Labels[1] = TargetInfo.Marker.MapMarkerClass.default.CalculatingString;
                    LabelColors[1] = Orange;
                }
                else if (!TargetInfo.bIsHeightKnown)
                {
                    Labels[1] = "?";
                    LabelColors[1] = HeightColor;
                }
                else
                {
                    if (TargetInfo.HeightDifference > 0)
                    {
                        Labels[1] = "+";
                    }

                    Labels[1] = Labels[1] $ TargetInfo.HeightDifference
                        $ Class'DHUnits'.static.GetDistanceUnitSymbol(DU_Meters);
                    LabelColors[1] = HeightColor;
                }
                break;
        }

        if (Labels[0] != "")
        {
            // Draw whatever there is to be drawn or skip the line
            XL = 0.0;

            for (LabelIndex = 0; LabelIndex < arraycount(Labels); ++LabelIndex)
            {
                if (Labels[LabelIndex] != "")
                {
                    C.CurX = X - LineOffsetX;
                    C.CurY = Y + LineIndex * TargetWidgetLayout.LineHeight;
                    C.SetDrawColor(
                        LabelColors[LabelIndex].R,
                        LabelColors[LabelIndex].G,
                        LabelColors[LabelIndex].B,
                        LabelColors[LabelIndex].A
                        );
                    C.DrawText(Labels[LabelIndex]);
                    C.TextSize(Labels[LabelIndex], XL, YL);
                    LineOffsetX = LineOffsetX - XL;
                }
            }

            ++LineIndex;
        }

        ++i;
    }

    // Draw the widget icon on the left of the text but below the header
    C.CurX = X - TargetWidgetLayout.IconOffsetX;
    C.CurY = Y + TargetWidgetLayout.IconOffsetY;
    IconColor = TargetInfo.Marker.MapMarkerClass.static.GetIconColor(PC, TargetInfo.Marker);
    C.SetDrawColor(IconColor.R, IconColor.G, IconColor.B, IconColor.A);
    C.DrawTile(
        TargetInfo.Marker.MapMarkerClass.default.IconMaterial, 32.0, 32.0,
        TargetInfo.Marker.MapMarkerClass.default.IconCoords.X1, TargetInfo.Marker.MapMarkerClass.default.IconCoords.Y1,
        TargetInfo.Marker.MapMarkerClass.default.IconCoords.X2, TargetInfo.Marker.MapMarkerClass.default.IconCoords.Y2
        );
}

function DrawTargets(DHPlayer PC, Canvas C, DHVehicleWeaponPawn VWP, array<STargetInfo> Targets)
{
    local int i;
    local DHGameReplicationInfo GRI;
    local float GunYawMaxTruncated, GunYawMinTruncated;
    local array<DHGameReplicationInfo.MapMarker> ArtilleryMarkers;
    local bool bSelectedMarkerAvailable;
    local string Label, Segments[2];
    local Color LabelColor, SegmentColors[2];
    local float CurrentYaw, GunYawMin, GunYawMax;
    local float PanelTopY, StackHeight, X, XL, YL;
    local bool bShouldShowControl;

    if (PC == none || C == none || VWP == none)
    {
        return;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    CurrentYaw = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunYaw(), AU_Unreal, YawAngleUnit);
    GunYawMin = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunYawMin(), AU_Unreal, YawAngleUnit);
    GunYawMax = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunYawMax(), AU_Unreal, YawAngleUnit);

    GunYawMaxTruncated = Class'UMath'.static.Floor(GunYawMax, YawScaleStep);
    GunYawMinTruncated = Class'UMath'.static.Floor(GunYawMin, YawScaleStep);

    // Vertically center the whole stack, including the hint above the first target widget.
    StackHeight = WidgetsPanelHintOffsetY;

    if (Targets.Length > 0)
    {
        StackHeight += (Targets.Length - 1) * WidgetsPanelEntryHeight
            + arraycount(TargetWidgetLayout.LineConfig) * TargetWidgetLayout.LineHeight;
    }

    PanelTopY = (C.ClipY - StackHeight) * 0.5 + WidgetsPanelHintOffsetY;

    for (i = 0; i < Targets.Length; ++i)
    {
        DrawTargetWidget(
            PC, C, WidgetsPanelTopLeftX, PanelTopY + WidgetsPanelEntryHeight * i, Targets[i], CurrentYaw,
            GunYawMinTruncated, GunYawMaxTruncated
            );
    }

    GRI.GetGlobalArtilleryMapMarkers(PC, ArtilleryMarkers);

    bSelectedMarkerAvailable = false;

    if (PC.ArtillerySupportSquadIndex != 255)
    {
        // The player selected some marker - let's check if that marker has not expired yet.
        // Unfortunately we have to iterate over the whole array
        // because the selection of the target is driven by squad's number
        // and not by the index of the marker in the actual array of targets.
        for (i = 0; i < ArtilleryMarkers.Length; ++i)
        {
            if (ArtilleryMarkers[i].SquadIndex == PC.ArtillerySupportSquadIndex
                && ArtilleryMarkers[i].ExpiryTime > GRI.ElapsedTime)
            {
                bSelectedMarkerAvailable = true;
                break;
            }
        }
    }

    LabelColor = Class'UColor'.default.White;

    if (ArtilleryMarkers.Length > 0 && (!bSelectedMarkerAvailable || PC.ArtillerySupportSquadIndex == 255))
    {
        // The player hasn't chosen anything from the available requests
        Label = SelectTargetHint;
        bShouldShowControl = true;
        // Flash the label to get the player's attention
        LabelColor = Class'UColor'.static.Interp((Sin(PC.Level.TimeSeconds * PI * 2) + 1) / 2, Green, White);
    }
    else if (bSelectedMarkerAvailable)
    {
        if (ArtilleryMarkers.Length > 1)
        {
            // The player has selected an available marker but there are more to toggle between
            Label = TargetToggleHint;
            bShouldShowControl = true;
        }
        else
        {
            // The player has selected the only available marker - do not show any hints
            Label = "";
        }
    }
    else
    {
        Label = NoTargetsHint;
    }

    // Draw the control before the label in the same color as the controls prompts. Color codes are not used because
    // the engine treats a color byte of 10 as a line break, which garbles the text when the label's color is
    // interpolated.
    if (bShouldShowControl)
    {
        Segments[0] = Class'ROTeamGame'.static.ParseLoadingHintNoColor(ToggleButtonText, PC) $ " ";
        SegmentColors[0] = Class'DHControlsMessage'.default.KeyColor;
    }

    Segments[1] = Label;
    SegmentColors[1] = LabelColor;

    X = WidgetsPanelTopLeftX - TargetWidgetLayout.HeaderOffsetX;

    for (i = 0; i < arraycount(Segments); ++i)
    {
        if (Segments[i] == "")
        {
            continue;
        }

        C.CurX = X;
        C.CurY = PanelTopY - WidgetsPanelHintOffsetY;
        C.SetDrawColor(SegmentColors[i].R, SegmentColors[i].G, SegmentColors[i].B, SegmentColors[i].A);
        C.DrawText(Segments[i]);
        C.TextSize(Segments[i], XL, YL);
        X += XL;
    }
}

function DrawYaw(DHPlayer PC, Canvas C, DHVehicleWeaponPawn VWP, array<STargetInfo> Targets)
{
    local float TextWidthFloat, TextHeightFloat;
    local int TextWidth, TextHeight, IndicatorTopLeftCornerX, IndicatorTopLeftCornerY, YawUpperBound, YawLowerBound;
    local int i, Yaw, Quotient, Index, YawSegmentSchemaIndex, VisibleYawSegmentsNumber;
    local int TargetTickCountLeft, TargetTickCountRight;
    local int StrikeThroughStart, StrikeThroughEnd, TickPosition;
    local int StrikeThroughEndIndex, StrikeThroughStartIndex;
    local int GunYawMaxTruncated, GunYawMinTruncated;
    local int CurrentYaw, GunYawMin, GunYawMax;
    local array<int> TargetTickBuckets;
    local float CurvatureCoefficient, ShadingCoefficient;
    local string Label;
    local Color Color;
    local DHGameReplicationInfo.MapMarker Marker;

    if (PC == none || C == none || VWP == none)
    {
        return;
    }

    CurrentYaw = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunYaw(), AU_Unreal, YawAngleUnit);
    CurrentYaw = int(Class'UMath'.static.Floor(CurrentYaw, YawScaleStep));
    GunYawMin = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunYawMin(), AU_Unreal, YawAngleUnit);
    GunYawMax = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunYawMax(), AU_Unreal, YawAngleUnit);

    IndicatorTopLeftCornerX = C.SizeX * 0.5 - 0.5 * YawIndicatorLength;
    IndicatorTopLeftCornerY = C.SizeY * 0.95;

    VisibleYawSegmentsNumber = NumberOfYawSegments * YawSegmentSchema.Length;
    YawLowerBound = CurrentYaw - YawScaleStep * VisibleYawSegmentsNumber * 0.5;
    YawUpperBound = CurrentYaw + YawScaleStep * VisibleYawSegmentsNumber * 0.5;

    GunYawMaxTruncated = Class'UMath'.static.Floor(GunYawMax, YawScaleStep);
    GunYawMinTruncated = Class'UMath'.static.Floor(GunYawMin, YawScaleStep);

    C.Font = Class'DHHud'.static.GetTinyFont(C);
    C.SetDrawColor(255, 255, 255, 255);

    // Start drawing scale ticks
    C.CurY = IndicatorTopLeftCornerY - 5.0;

    for (Yaw = YawLowerBound; Yaw < YawUpperBound; Yaw += YawScaleStep)
    {
        // Calculate index of the tick in the indicator reference frame
        Index = (Yaw - YawLowerBound) / YawScaleStep;

        // Transform the "linear" coordinates to the coordinates on the curved dial
        CurvatureCoefficient = YawTicksCurvature[Index];

        // Calculate index of the current readout value on the mortar yaw span
        Quotient = int(Class'UMath'.static.FlooredDivision(Yaw, YawScaleStep));

        Label = string(int(Class'UMath'.static.Floor(Yaw, YawScaleStep)));

        // Get the label's length
        C.StrLen(Label, TextWidthFloat, TextHeightFloat);
        TextWidth = TextWidthFloat;
        TextHeight = TextHeightFloat;

        YawSegmentSchemaIndex = Abs(Quotient) % YawSegmentSchema.Length;

        // The new tick position on the "curved" surface of the dial
        TickPosition = IndicatorTopLeftCornerX + CurvatureCoefficient * YawIndicatorLength;

        C.CurY = IndicatorTopLeftCornerY - 5.0;
        C.CurX = TickPosition;

        switch (YawSegmentSchema[YawSegmentSchemaIndex].Shape)
        {
            case ShortTick:
                C.DrawVertical(TickPosition, -SmallSizeTickLength);
                break;
            case MediumLengthTick:
                C.DrawVertical(TickPosition, -MiddleSizeTickLength);
                break;
            case LongTick:
                C.DrawVertical(TickPosition, -LargeSizeTickLength);
                break;
        }

        if (YawSegmentSchema[YawSegmentSchemaIndex].bShouldDrawLabel)
        {
            switch (YawSegmentSchema[YawSegmentSchemaIndex].Shape)
            {
                case ShortTick:
                    C.CurY = C.CurY - SmallSizeTickLength - TextHeight - LabelOffset;
                    break;
                case MediumLengthTick:
                    C.CurY = C.CurY - MiddleSizeTickLength - TextHeight - LabelOffset;
                    break;
                case LongTick:
                    C.CurY = C.CurY - LargeSizeTickLength - TextHeight - LabelOffset;
                    break;
            }

            C.CurX = TickPosition - TextWidth * 0.5 + 2;
            C.DrawText(Label);
        }
    }

    // Draw a strike-through for values outside of the traverse range
    if (YawLowerBound < GunYawMinTruncated)
    {
        StrikeThroughStartIndex = 0;
        StrikeThroughEndIndex = (GunYawMinTruncated - YawLowerBound) / YawScaleStep;
        StrikeThroughEnd = YawIndicatorLength * YawTicksCurvature[StrikeThroughEndIndex];

        // Draw the strike-through
        C.SetPos(IndicatorTopLeftCornerX, IndicatorTopLeftCornerY - SmallSizeTickLength);
        C.DrawRect(Texture'WhiteSquareTexture', StrikeThroughEnd, StrikeThroughThickness);

        // Add the missing tick on the end of the strike-through line
        C.SetPos(IndicatorTopLeftCornerX + StrikeThroughEnd, IndicatorTopLeftCornerY - SmallSizeTickLength);
        C.DrawVertical(IndicatorTopLeftCornerX + StrikeThroughEnd, StrikeThroughThickness);
    }

    if (YawUpperBound > GunYawMaxTruncated)
    {
        StrikeThroughStartIndex = (GunYawMaxTruncated - YawLowerBound) / YawScaleStep;
        StrikeThroughStart = YawIndicatorLength * YawTicksCurvature[StrikeThroughStartIndex];
        StrikeThroughEnd = YawIndicatorLength;

        // Draw the strike-through
        C.SetPos(IndicatorTopLeftCornerX + StrikeThroughStart, IndicatorTopLeftCornerY - SmallSizeTickLength);
        C.DrawRect(Texture'WhiteSquareTexture', StrikeThroughEnd - StrikeThroughStart, StrikeThroughThickness);

        // Add the missing tick on the end of the strike-through line
        C.SetPos(IndicatorTopLeftCornerX + StrikeThroughStart, IndicatorTopLeftCornerY - SmallSizeTickLength);
        C.DrawVertical(IndicatorTopLeftCornerX + StrikeThroughStart, StrikeThroughThickness);
    }

    // Draw the gradient overlay in a slightly bigger box to also cover the readout labels that could stick out
    C.SetPos(
        IndicatorTopLeftCornerX - (0.5 * LargeSizeTickLength) - 4,
        IndicatorTopLeftCornerY - 1.5 * LargeSizeTickLength - (TextHeightFloat / 2)
        );
    C.DrawTile(
        GradientOverlayX, YawIndicatorLength + LargeSizeTickLength + 8, 3 * LargeSizeTickLength + (TextHeightFloat / 2),
        0, 0, 256, 32
        );

    // Prepare buckets for ticks so ticks don't get drawn on top of each other
    TargetTickBuckets.Insert(0, VisibleYawSegmentsNumber);

    // Draw target widgets & target ticks
    for (i = 0; i < Targets.Length; ++i)
    {
        Marker = Targets[i].Marker;

        if (!Marker.MapMarkerClass.static.IsMarkerActive(PC, Marker))
        {
            // skip targets that are in the 'calculating' state
            continue;
        }

        // Which tick on the dial does this target correspond to
        Index = (VisibleYawSegmentsNumber * 0.5) - Targets[i].YawCorrection - int(CurrentYaw / YawScaleStep);

        Color = Targets[i].Marker.MapMarkerClass.static.GetIconColor(PC, Targets[i].Marker);

        // Draw a tick on the yaw dial only if the target is within bounds of the yaw indicator
        if (Index < VisibleYawSegmentsNumber && Index >= 0)
        {
            // Get the curvature value (the relative position with respect to IndicatorTopLeftCornerX & YawIndicatorLength)
            CurvatureCoefficient = YawTicksCurvature[Index];

            ShadingCoefficient = YawTicksShading[Index];
            ShadingCoefficient = FClamp(ShadingCoefficient, 0.25, 0.75);
            C.SetDrawColor(
                ShadingCoefficient * Color.R,
                ShadingCoefficient * Color.G,
                ShadingCoefficient * Color.B,
                255
                );

            // The new tick position on the "curved" surface of the dial
            TickPosition = IndicatorTopLeftCornerX + CurvatureCoefficient * YawIndicatorLength;

            C.CurY = IndicatorTopLeftCornerY + 5.0 + 5 * TargetTickBuckets[Index];
            C.CurX = IndicatorTopLeftCornerX;
            TargetTickBuckets[Index] = TargetTickBuckets[Index] + 1;

            // Draw a target tick on the yaw indicator
            C.DrawVertical(TickPosition, TargetTickLength);
        }
        else
        {
            C.SetDrawColor(0.75 * Color.R, 0.75 * Color.G, 0.75 * Color.B, 255);

            // Draw stacking horizontal target markers that are off of the dial
            if (Index < 0)
            {
                // Left side
                C.SetPos(IndicatorTopLeftCornerX - 1.5 * TargetTickLength, IndicatorTopLeftCornerY);
                C.DrawHorizontal(IndicatorTopLeftCornerY + TargetTickCountLeft * 4, TargetTickLength);

                ++TargetTickCountLeft;
            }
            else
            {
                // Right side
                C.SetPos(
                    IndicatorTopLeftCornerX + YawIndicatorLength + 0.5 * TargetTickLength,
                    IndicatorTopLeftCornerY
                    );
                C.DrawHorizontal(IndicatorTopLeftCornerY + TargetTickCountRight * 4, TargetTickLength);

                ++TargetTickCountRight;
            }
        }
    }

    C.SetDrawColor(255, 255, 255, 255);

    // Draw a long horizontal bar that imitates edge of the indicator
    C.SetDrawColor(255, 255, 255, 255);
    C.CurX = IndicatorTopLeftCornerX;
    C.CurY = IndicatorTopLeftCornerY;
    C.DrawHorizontal(IndicatorTopLeftCornerY, YawIndicatorLength);

    // Draw current value indicator (middle tick)
    C.CurY = IndicatorTopLeftCornerY + IndicatorMiddleTickOffset;
    CurvatureCoefficient = YawTicksCurvature[0.5 * VisibleYawSegmentsNumber];
    C.DrawVertical(IndicatorTopLeftCornerX + CurvatureCoefficient * YawIndicatorLength, SmallSizeTickLength);
}

function float GetPitchLowerBound(float CurrentPitch)
{
    return CurrentPitch - PitchScaleStep * NumberOfPitchSegments * PitchSegmentSchema.Length * 0.5;
}

function float GetPitchUpperBound(float CurrentPitch)
{
    return CurrentPitch + PitchScaleStep * NumberOfPitchSegments * PitchSegmentSchema.Length * 0.5;
}

// Gets the weapon's pitch as shown on the pitch dial, before it is rounded down to the dial's step.
function float GetDialPitch(DHVehicleWeaponPawn VWP)
{
    if (VWP == none || VWP.VehicleBase == none)
    {
        return 0.0;
    }

    return Class'UUnits'.static.ConvertAngleUnit(
        VWP.GetGunPitch() + Normalize(VWP.VehicleBase.Rotation).Pitch,
        AU_Unreal,
        PitchAngleUnit
        );
}

// Marks the weapon's current elevation on the pitch dial, replacing any previous mark.
function SetPitchNotch(DHVehicleWeaponPawn VWP)
{
    if (VWP == none)
    {
        return;
    }

    bHasPitchNotch = true;
    PitchNotch = GetDialPitch(VWP);
}

function ClearPitchNotch()
{
    bHasPitchNotch = false;
}

function DrawPitch(Canvas C, DHVehicleWeaponPawn VWP)
{
    local float CurrentPitch, GunPitchOffset;
    local float TextWidthFloat, TextHeightFloat;
    local int TextWidth, TextHeight;
    local float Pitch, GunPitchMin, GunPitchMax;
    local float PitchUpperBound, PitchLowerBound;
    local int IndicatorTopLeftCornerX, IndicatorTopLeftCornerY;
    local int Quotient, Index, VisiblePitchSegmentsNumber, PitchSegmentSchemaIndex;
    local int StrikeThroughStart, StrikeThroughEnd;
    local int StrikeThroughEndIndex, StrikeThroughStartIndex, TickPosition;
    local float CurvatureConstant, NotchIndex, ClearTextWidth, ClearTextHeight, HintX, HintY;
    local PlayerController PC;
    local string ClearLabel;
    local string Label;

    if (C == none || VWP == none || VWP.VehicleBase == none)
    {
        return;
    }

    GunPitchOffset = Class'UUnits'.static.ConvertAngleUnit(
        Normalize(VWP.VehicleBase.Rotation).Pitch,
        AU_Unreal,
        PitchAngleUnit
        );
    CurrentPitch = Class'UMath'.static.Floor(GetDialPitch(VWP), PitchScaleStep);

    GunPitchMin = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunPitchMin(), AU_Unreal, PitchAngleUnit)
        + GunPitchOffset;
    GunPitchMin = Class'UMath'.static.Floor(GunPitchMin, PitchScaleStep);
    GunPitchMax = Class'UUnits'.static.ConvertAngleUnit(VWP.GetGunPitchMax(), AU_Unreal, PitchAngleUnit)
        + GunPitchOffset;
    GunPitchMax = Class'UMath'.static.Floor(GunPitchMax, PitchScaleStep);

    IndicatorTopLeftCornerX = C.SizeX * 0.25;
    IndicatorTopLeftCornerY = C.SizeY * 0.5 - 0.5 * PitchIndicatorLength;

    VisiblePitchSegmentsNumber = NumberOfPitchSegments * PitchSegmentSchema.Length;

    // TODO: something needs to be fixed in here to handle lower bounds not being astronomical.
    PitchLowerBound = GetPitchLowerBound(CurrentPitch);
    PitchUpperBound = GetPitchUpperBound(CurrentPitch);

    C.Font = Class'DHHud'.static.GetTinyFont(C);
    C.SetDrawColor(255, 255, 255, 255);
    C.SetPos(IndicatorTopLeftCornerX, IndicatorTopLeftCornerY);

    // Start drawing scale ticks
    for (Pitch = PitchLowerBound; Pitch < PitchUpperBound; Pitch += PitchScaleStep)
    {
        // Calculate index of the tick in the indicator reference frame
        Index = VisiblePitchSegmentsNumber - (Pitch - PitchLowerBound) / PitchScaleStep - 1;

        if (Index < 0 || Index >= PitchTicksCurvature.Length)
        {
            continue;
        }

        // Get the cached values
        CurvatureConstant = PitchTicksCurvature[Index];

        // Calculate index of the current readout value on the mortar pitch span
        Quotient = Class'UMath'.static.FlooredDivision(Pitch, PitchScaleStep);

        Label = Class'UFloat'.static.Format(Pitch, PitchDecimalsDial);

        // Get the label's length
        C.StrLen(Label, TextWidthFloat, TextHeightFloat);
        TextWidth = TextWidthFloat;
        TextHeight = TextHeightFloat;

        C.CurX = IndicatorTopLeftCornerX - 5.0;
        TickPosition = IndicatorTopLeftCornerY + CurvatureConstant * PitchIndicatorLength;

        PitchSegmentSchemaIndex = Abs(Quotient) % PitchSegmentSchema.Length;

        switch (PitchSegmentSchema[PitchSegmentSchemaIndex].Shape)
        {
            case ShortTick:
                C.DrawHorizontal(TickPosition, -SmallSizeTickLength);
                break;
            case MediumLengthTick:
                C.DrawHorizontal(TickPosition, -MiddleSizeTickLength);
                break;
            case LongTick:
                C.DrawHorizontal(TickPosition, -LargeSizeTickLength);
                break;
        }

        if (PitchSegmentSchema[PitchSegmentSchemaIndex].bShouldDrawLabel)
        {
            switch (PitchSegmentSchema[PitchSegmentSchemaIndex].Shape)
            {
                case ShortTick:
                    C.CurX = C.CurX - SmallSizeTickLength - TextWidth - LabelOffset;
                    break;
                case MediumLengthTick:
                    C.CurX = C.CurX - MiddleSizeTickLength - TextWidth - LabelOffset;
                    break;
                case LongTick:
                    C.CurX = C.CurX - LargeSizeTickLength - TextWidth - LabelOffset;
                    break;
            }

            C.CurY = TickPosition - TextHeight * 0.5;
            C.DrawText(Label);
        }
    }

    // Draw a strike-through for values outside of the traverse range
    if (PitchLowerBound < GunPitchMin)
    {
        StrikeThroughStartIndex = VisiblePitchSegmentsNumber - ((GunPitchMin - PitchLowerBound) / PitchScaleStep) - 1;

        if (StrikeThroughStartIndex >= 0 && StrikeThroughStartIndex < PitchTicksCurvature.Length)
        {
            StrikeThroughStart = PitchTicksCurvature[StrikeThroughStartIndex] * PitchIndicatorLength;
            StrikeThroughEnd = PitchIndicatorLength;

            // Draw the strike-through
            C.SetPos(IndicatorTopLeftCornerX - SmallSizeTickLength, IndicatorTopLeftCornerY + StrikeThroughStart);
            C.DrawRect(Texture'WhiteSquareTexture', StrikeThroughThickness, StrikeThroughEnd - StrikeThroughStart);

            // Add the missing tick on the end of the strike-through line
            C.SetPos(IndicatorTopLeftCornerX - SmallSizeTickLength, IndicatorTopLeftCornerY + StrikeThroughEnd);
            C.DrawHorizontal(IndicatorTopLeftCornerY + StrikeThroughStart, StrikeThroughThickness);
        }
    }

    // Draw a strike-through if this segment is above the upper limit.
    if (PitchUpperBound > GunPitchMax)
    {
        StrikeThroughEndIndex = (PitchUpperBound - GunPitchMax) / PitchScaleStep - 1;

        if (StrikeThroughEndIndex >= 0 && StrikeThroughStartIndex < PitchTicksCurvature.Length)
        {
            StrikeThroughStartIndex = 0;
            StrikeThroughStart = 0;
            StrikeThroughEnd = PitchTicksCurvature[StrikeThroughEndIndex] * PitchIndicatorLength;

            // Draw the strike-through
            C.SetPos(IndicatorTopLeftCornerX - SmallSizeTickLength, IndicatorTopLeftCornerY + StrikeThroughStart);
            C.DrawRect(Texture'WhiteSquareTexture', StrikeThroughThickness, StrikeThroughEnd - StrikeThroughStart);

            // Add the missing tick on the end of the strike-through line
            C.SetPos(IndicatorTopLeftCornerX - SmallSizeTickLength, IndicatorTopLeftCornerY + StrikeThroughEnd);
            C.DrawHorizontal(IndicatorTopLeftCornerY + StrikeThroughEnd, StrikeThroughThickness);
        }
    }

    // Draw the gradient overlay in a slightly bigger box to also cover the readout labels that could stick out
    C.SetPos(IndicatorTopLeftCornerX - 3 * LargeSizeTickLength, IndicatorTopLeftCornerY - 1.5 * LargeSizeTickLength);
    C.DrawTile(
        GradientOverlayY, 3 * LargeSizeTickLength, PitchIndicatorLength + 3 * LargeSizeTickLength, 0, 0, 32, 256
        );

    // Draw a long horizontal bar that imitates edge of the indicator
    C.CurY = IndicatorTopLeftCornerY;
    C.DrawVertical(IndicatorTopLeftCornerX, PitchIndicatorLength);

    // Draw current value indicator (middle tick)
    C.CurX = IndicatorTopLeftCornerX + IndicatorMiddleTickOffset;
    CurvatureConstant = PitchTicksCurvature[0.5 * VisiblePitchSegmentsNumber - 1];
    TickPosition = IndicatorTopLeftCornerY + CurvatureConstant * PitchIndicatorLength;
    C.DrawHorizontal(TickPosition, SmallSizeTickLength);

    // Draw the elevation notch, pinned to the end of the dial if it is out of view.
    if (bHasPitchNotch && VisiblePitchSegmentsNumber > 0)
    {
        NotchIndex = VisiblePitchSegmentsNumber - ((PitchNotch - PitchLowerBound) / PitchScaleStep) - 1;
        NotchIndex = FClamp(NotchIndex, 0.0, VisiblePitchSegmentsNumber - 1);
        TickPosition = IndicatorTopLeftCornerY
            + Class'UInterp'.static.DialRounding(NotchIndex / VisiblePitchSegmentsNumber, PitchDialSpan)
                * PitchIndicatorLength;

        C.DrawColor = PitchNotchColor;
        C.CurX = IndicatorTopLeftCornerX + 2;
        C.DrawHorizontal(TickPosition, MiddleSizeTickLength);
        C.CurX = IndicatorTopLeftCornerX + 2;
        C.DrawHorizontal(TickPosition + 1, MiddleSizeTickLength);
    }

    // Draw the control hints for setting and clearing the notch below the dial, stacked and left aligned. The block is
    // centered using both hints, so that it doesn't shift when the clear hint appears.
    PC = PlayerController(VWP.Controller);
    Label = Class'ROTeamGame'.static.ParseLoadingHintNoColor(SetPitchNotchButtonText, PC) @ SetPitchNotchHint;
    ClearLabel = Class'ROTeamGame'.static.ParseLoadingHintNoColor(ClearPitchNotchButtonText, PC) @ ClearPitchNotchHint;

    C.StrLen(Label, TextWidthFloat, TextHeightFloat);
    C.StrLen(ClearLabel, ClearTextWidth, ClearTextHeight);
    HintX = IndicatorTopLeftCornerX - FMax(TextWidthFloat, ClearTextWidth) * 0.5;
    HintY = IndicatorTopLeftCornerY + PitchIndicatorLength + 2 * LargeSizeTickLength;

    C.DrawColor = White;
    C.SetPos(HintX, HintY);
    C.DrawText(Label);

    if (bHasPitchNotch)
    {
        C.SetPos(HintX, HintY + TextHeightFloat);
        C.DrawText(ClearLabel);
    }
}

defaultproperties
{
    SpottingScopeOverlay=Texture'DH_VehicleOptics_tex.German_sight_background'
    YawScaleStep=1.0
    PitchScaleStep=1.0

    PitchIndicatorLength=300
    YawIndicatorLength=300
    StrikeThroughThickness=10

    PitchAngleUnit=AU_Milliradians
    YawAngleUnit=AU_Milliradians
    DistanceUnit=DU_Meters

    WidgetsPanelTopLeftX=60
    WidgetsPanelHintOffsetY=30
    WidgetsPanelEntryHeight=100

    RangeHeaderString="Range,|{0}"
    PitchHeaderString="Pitch,|{0}"
    MetersUnitName="meters"
    YardsUnitName="yards"
    DegreesUnitName="degrees"
    MilsUnitName="mils"
    LeftString="Left"
    RightString="Right"
    CorrectionString="Correction"
    DistanceString="Distance"
    HeightString="Height"
    HeightCorrectionHeaderString="Pitch,|per {0}"
    ContourInterval=10

    LargeSizeTickLength=30.0
    MiddleSizeTickLength=15.0
    SmallSizeTickLength=10.0
    LabelOffset=10.0
    IndicatorMiddleTickOffset=20.0
    NumberOfYawSegments=6
    NumberOfPitchSegments=6
    TargetTickLength=3

    Green=(R=0,G=128,B=0,A=255)
    White=(R=255,G=255,B=255,A=255)
    Orange=(R=255,G=165,B=0,A=255)
    Red=(R=255,G=0,B=0,A=255)
    HeightColor=(R=150,G=150,B=150,A=255)

    TargetWidgetLayout=(LineHeight=15,HeaderOffsetX=50,IconOffsetX=41,IconOffsetY=20,LineConfig[0]=TWLT_Header,LineConfig[1]=TWLT_MarkerType,LineConfig[2]=TWLT_Correction,LineConfig[3]=TWLT_Distance,LineConfig[4]=TWLT_Height,LineConfig[5]=TWLT_ExpiryTime)
    PitchNotchColor=(R=180,G=90,B=255,A=255)
    SetPitchNotchHint="Mark Elevation"
    ClearPitchNotchHint="Clear Mark"
    SetPitchNotchButtonText="[%LEANRIGHT%]"
    ClearPitchNotchButtonText="[%LEANLEFT%]"

    TargetToggleHint="Change Target"
    SelectTargetHint="Select Target"
    ToggleButtonText="[%TOGGLESELECTEDARTILLERYTARGET%]"
    NoTargetsHint="No targets available"

    YawDialSpan=0.8   // 0.6rad ~= 60 degrees
    PitchDialSpan=0.5

    GradientOverlayX=Texture'DH_InterfaceArt2_tex.dials_gradient_x'
    GradientOverlayY=Texture'DH_InterfaceArt2_tex.dials_gradient_y'

    SelectedTargetText="Selected Target"
    MeasurementToolText="Measurement Tool"
}
