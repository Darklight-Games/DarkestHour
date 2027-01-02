//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHGUIMapComponent extends GUIPanel;

const SPAWN_POINTS_MAX = 63; // Max spawn points total (make sure this matches GRI)
const ADMIN_SPAWN_TRACE_HEIGHT = 10000; // Trace height for placing admin spawns via map

var automated DHGUICheckBoxButton b_SpawnPoints[SPAWN_POINTS_MAX];

var DHHud MyHud;
var DHGameReplicationInfo GRI;
var DHPlayer PC;
var DHPlayerReplicationInfo PRI;

var Material SpawnPointBlockedOverlay;

var Vector MapClickLocation;
var array<class<DHMapMarker> > MapMarkerMenuItems;
var int MapMarkerIndexToRemove;
var bool bRemoveMapMarker;

var Box Viewport;
var Box ViewportInterpStart;
var Box ViewportInterpEnd;
var float ViewportInterpStartTime;
var float ViewportInterpEndTime;
var float ViewportInterpDuration;

var int ZoomLevel;
var int ZoomLevelMin;
var int ZoomLevelMax;

var Range ZoomScaleRange;

var bool bIsPanning;
var bool bIsViewportInterpolating;

// The player's off-map target can be reshaped on the map, about its middle: its line's ends
// dragged, or a line dragged out of a target without one, its depth across the line dragged, and a
// barrage's advance flipped. Its middle can be moved a little from where it was observed.
enum EArtilleryLineHandle
{
    HANDLE_None,
    HANDLE_LineStart,
    HANDLE_LineEnd,
    HANDLE_Target, // Moves the target.
    HANDLE_NewLine, // Drags a new line out of a target without one.
    HANDLE_DepthFront, // On the box's edge the barrage advances towards.
    HANDLE_DepthBack,
    HANDLE_Advance, // Flips the way a barrage advances across the line.
};

var EArtilleryLineHandle DraggedArtilleryLineHandle;
var float ArtilleryLineHandleSize; // Half the width of a handle, in pixels at 1080p.
var float ArtilleryAdvanceArrowLength; // In pixels at 1080p.
var Vector ArtilleryTargetGrabOffset; // From the cursor to the target, where the target was grabbed.
var Color ArtilleryLineHandleColor;
var Color ArtilleryObservedColor; // Where the target was observed, and how far from it it can be moved.
var localized string ArtilleryLineSizeText;

var localized string SquadRallyPointDestroyText;
var localized string SquadRallyPointSetAsSecondaryText;
var localized string RemoveText;
var localized string ActiveTargetSelectText;
var localized string ActiveTargetDeselectText;

var localized string AdminPlaceAlliedSpawnText;
var localized string AdminPlaceAxisSpawnText;
var localized string AdminDestroyAlliedSpawnsText;
var localized string AdminDestroyAxisSpawnsText;
var localized string AdminDestroySpawnText;
var localized string AdminTeleportText;

var bool bSelectArtilleryTarget;
var bool bDeselectArtilleryTarget;
var int TargetSquadIndex;

delegate OnSpawnPointChanged(int SpawnPointIndex, optional bool bDoubleClick);
delegate OnZoomLevelChanged(int ZoomLevel);

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
    local int i;

    super.InitComponent(MyController, MyOwner);

    for (i = 0; i < arraycount(b_SpawnPoints); ++i)
    {
        b_SpawnPoints[i].Tag = i;
        b_SpawnPoints[i].ContextMenu.Tag = i;
        b_SpawnPoints[i].ContextMenu.OnOpen = MyContextOpen;
        b_SpawnPoints[i].ContextMenu.OnClose = MyContextClose;
        b_SpawnPoints[i].ContextMenu.OnSelect = MyContextSelect;
    }

    PC = DHPlayer(PlayerOwner());

    if (PC != none)
    {
        PRI = DHPlayerReplicationInfo(PC.PlayerReplicationInfo);
        GRI = DHGameReplicationInfo(PC.GameReplicationInfo);
        MyHud = DHHud(PC.myHUD);
    }
}

function SetViewport(Vector Origin, int NewZoomLevel)
{
    SetZoomLevel(NewZoomLevel);
    Viewport = ConstrainViewport(
        Class'UBox'.static.Create(Origin, GetZoomScale(NewZoomLevel)),
        vect(0, 0, 0),
        vect(1, 1, 0)
        );
}

function Vector GetViewportOrigin()
{
    return (Viewport.Min + Viewport.Max) * 0.5;
}

function UpdateSpawnPointPositions()
{
    local int i;
    local float X, Y, ViewportScale;

    if (GRI == none)
    {
        return;
    }

    ViewportScale = Viewport.Max.X - Viewport.Min.X;

    for (i = 0; i < arraycount(b_SpawnPoints); ++i)
    {
        if (b_SpawnPoints[i] == none || !b_SpawnPoints[i].bIsActive || GRI.SpawnPoints[i] == none)
        {
            continue;
        }

        if (GRI.SpawnPoints[i].BaseMapIconAttachment != none)
        {
            // Get location from a related map icon to keep both items in sync and avoid replicating the same location twice.
            GRI.GetMapCoords(
                GRI.SpawnPoints[i].BaseMapIconAttachment.GetWorldCoords(GRI), X, Y,
                b_SpawnPoints[i].WinWidth * ViewportScale, b_SpawnPoints[i].WinHeight * ViewportScale
                );
        }
        else
        {
            GRI.GetMapCoords(
                GRI.SpawnPoints[i].Location, X, Y, b_SpawnPoints[i].WinWidth * ViewportScale,
                b_SpawnPoints[i].WinHeight * ViewportScale
                );
        }

        X = FClamp(
            1.0 - X - GRI.SpawnPoints[i].SpawnPointIconOffsetMultiplierX * b_SpawnPoints[i].WinWidth * ViewportScale,
            0.0,
            1.0
            );
        Y = FClamp(
            1.0 - Y - GRI.SpawnPoints[i].SpawnPointIconOffsetMultiplierY * b_SpawnPoints[i].WinHeight * ViewportScale,
            0.0,
            1.0
            );

        X = (X - Viewport.Min.X) / ViewportScale;
        Y = (Y - Viewport.Min.Y) / ViewportScale;

        b_SpawnPoints[i].SetPosition(X, Y, b_SpawnPoints[i].WinWidth, b_SpawnPoints[i].WinHeight, true);

        // Hide if the button is not currently within the viewport.
        X += b_SpawnPoints[i].WinWidth * 0.5;
        Y += b_SpawnPoints[i].WinHeight * 0.5;
        b_SpawnPoints[i].SetVisibility(X >= 0 && X <= 1.0 && Y >= 0.0 && Y <= 1.0);
    }
}

function UpdateSpawnPoints(int TeamIndex, int RoleIndex, int VehiclePoolIndex, int SpawnPointIndex)
{
    local GUI.eFontScale FS;
    local int SquadIndex, i;

    SquadIndex = -1;

    if (PRI != none)
    {
        SquadIndex = PRI.SquadIndex;
    }

    // Spawn points
    for (i = 0; i < arraycount(b_SpawnPoints); ++i)
    {
        if (GRI != none
            && GRI.SpawnPoints[i] != none
            && GRI.SpawnPoints[i].IsVisibleTo(TeamIndex, RoleIndex, SquadIndex, VehiclePoolIndex))
        {
            b_SpawnPoints[i].bIsActive = true;
            b_SpawnPoints[i].SetVisibility(true);
            b_SpawnPoints[i].CenterText = GRI.SpawnPoints[i].GetMapText();

            if (GRI.SpawnPoints[i].CanSpawnWithParameters(
                GRI, TeamIndex, RoleIndex, SquadIndex, VehiclePoolIndex, true
                ))
            {
                // Spawn is acessible to spawn at, make the button clickable.
                b_SpawnPoints[i].MenuStateChange(MSAT_Blurry);
            }
            else
            {
                if (SpawnPointIndex != -1 && SpawnPointIndex == b_SpawnPoints[i].Tag)
                {
                    // This is our currently selected spawn, but it is inaccessible.
                    // Deselect the spawn point.
                    SelectSpawnPoint(-1);
                }

                b_SpawnPoints[i].MenuStateChange(MSAT_Disabled);
            }

            b_SpawnPoints[i].Style = GRI.SpawnPoints[i].GetStyle(Controller, FS);
        }
        else
        {
            // If spawn point that was previously selected is now hidden, deselect it.
            b_SpawnPoints[i].bIsActive = false;
            b_SpawnPoints[i].SetVisibility(false);

            if (SpawnPointIndex == b_SpawnPoints[i].Tag)
            {
                SelectSpawnPoint(-1);
            }
        }
    }
}

function bool InternalOnDraw(Canvas C)
{
    local float TimeSeconds, ViewportInterpAlpha;
    local ROHud.AbsoluteCoordsInfo SubCoords;

    // Interpolate viewport.
    TimeSeconds = PC.Level.TimeSeconds;

    if (bIsViewportInterpolating)
    {
        if (TimeSeconds >= ViewportInterpEndTime)
        {
            // Turn off the viewport interpolation flag.
            bIsViewportInterpolating = false;
        }

        ViewportInterpAlpha = (TimeSeconds - ViewportInterpStartTime)
            / (ViewportInterpEndTime - ViewportInterpStartTime);
        ViewportInterpAlpha = FClamp(ViewportInterpAlpha, 0.0, 1.0);
        Viewport = Class'UBox'.static.Interp(
            Class'UInterp'.static.Deceleration(ViewportInterpAlpha, 0.0, 1.0),
            ViewportInterpStart,
            ViewportInterpEnd
            );
    }

    UpdateSpawnPointPositions();

    if (bVisible)
    {
        SubCoords.PosX = ActualLeft();
        SubCoords.PosY = ActualTop();
        SubCoords.Width = ActualWidth();
        SubCoords.Height = ActualHeight();

        if (MyHud != none)
        {
            MyHud.DrawMap(C, SubCoords, PC, Viewport);
            DrawArtilleryLineHandles(C);
        }
    }

    return false;
}

// Returns whether the player can reshape their off-map target on the map.
function bool CanEditArtilleryLine()
{
    return PC != none && GRI != none && PC.IsSquadLeader() && PC.SavedArtilleryCoords != vect(0.0, 0.0, 0.0);
}

// Gets where a world location appears on the map, in screen coordinates.
function Vector GetMapScreenLocation(Vector WorldLocation)
{
    local Vector ScreenLocation;
    local float X, Y, ViewportSize;

    GRI.GetMapCoords(WorldLocation, X, Y);
    ViewportSize = FMax(0.001, Viewport.Max.X - Viewport.Min.X);
    ScreenLocation.X = ActualLeft() + (ActualWidth() * ((1.0 - X - Viewport.Min.X) / ViewportSize));
    ScreenLocation.Y = ActualTop() + (ActualHeight() * ((1.0 - Y - Viewport.Min.Y) / ViewportSize));

    return ScreenLocation;
}

// Gets the world location under a screen location on the map, at the height of the player's
// off-map target.
function Vector GetMapWorldLocation(float ScreenX, float ScreenY)
{
    local Vector MapLocation, WorldLocation;

    MapLocation = GetNormalizedLocation(ScreenX, ScreenY);
    WorldLocation = GRI.GetWorldCoords(
        1.0 - (Viewport.Min.X + (MapLocation.X * (Viewport.Max.X - Viewport.Min.X))),
        1.0 - (Viewport.Min.Y + (MapLocation.Y * (Viewport.Max.Y - Viewport.Min.Y)))
        );
    WorldLocation.Z = PC.SavedArtilleryCoords.Z;

    return WorldLocation;
}

// Gets the world location of the middle of an edge of the target's box: the front edge, which a
// barrage advances towards, or the back one.
function Vector GetArtilleryDepthEdge(bool bIsFront)
{
    if (bIsFront)
    {
        return PC.SavedArtilleryCoords + (PC.SavedArtilleryAdvanceDirection * PC.SavedArtilleryDepth * 0.5);
    }

    return PC.SavedArtilleryCoords - (PC.SavedArtilleryAdvanceDirection * PC.SavedArtilleryDepth * 0.5);
}

// Returns how much larger than at 1080p the target's handles are drawn, so they keep their size on
// the screen.
function float GetArtilleryHandleScale()
{
    if (Controller == none || Controller.ResY <= 0)
    {
        return 1.0;
    }

    return Controller.ResY / 1080.0;
}

// Returns half the width of a handle, in pixels.
function float GetArtilleryLineHandleSize()
{
    return ArtilleryLineHandleSize * GetArtilleryHandleScale();
}

// Gets the screen location of the tip of the arrow showing the way a barrage advances across the
// player's line. The arrow starts from the box's front edge.
function Vector GetArtilleryAdvanceArrowTip()
{
    local Vector Base, Direction;

    Base = GetDepthHandleScreenLocation(true);
    Direction = GetMapScreenLocation(
        GetArtilleryDepthEdge(true) + (PC.SavedArtilleryAdvanceDirection * Class'DHUnits'.static.MetersToUnreal(50.0))
        )
        - GetMapScreenLocation(GetArtilleryDepthEdge(true));
    Direction.Z = 0.0;

    return Base + (Normal(Direction) * ArtilleryAdvanceArrowLength * GetArtilleryHandleScale());
}

// Returns the handle of the player's off-map target under the mouse cursor.
function EArtilleryLineHandle GetArtilleryLineHandleUnderCursor()
{
    local Vector Cursor, LineStart, LineEnd;

    if (!CanEditArtilleryLine())
    {
        return HANDLE_None;
    }

    Cursor.X = Controller.MouseX;
    Cursor.Y = Controller.MouseY;

    if (!PC.GetArtilleryLine(LineStart, LineEnd))
    {
        if (IsNearScreenLocation(Cursor, GetNewLineHandleScreenLocation()))
        {
            return HANDLE_NewLine;
        }

        return GetTargetHandleUnderCursor(Cursor);
    }

    if (IsNearScreenLocation(Cursor, GetMapScreenLocation(LineStart)))
    {
        return HANDLE_LineStart;
    }

    if (IsNearScreenLocation(Cursor, GetMapScreenLocation(LineEnd)))
    {
        return HANDLE_LineEnd;
    }

    if (IsNearScreenLocation(Cursor, GetDepthHandleScreenLocation(true)))
    {
        return HANDLE_DepthFront;
    }

    if (IsNearScreenLocation(Cursor, GetDepthHandleScreenLocation(false)))
    {
        return HANDLE_DepthBack;
    }

    if (IsNearScreenSegment(Cursor, GetDepthHandleScreenLocation(true), GetArtilleryAdvanceArrowTip()))
    {
        return HANDLE_Advance;
    }

    return GetTargetHandleUnderCursor(Cursor);
}

// Returns the handle that moves the target if the cursor is on the target's handle or inside its
// box, and the target can be moved.
function EArtilleryLineHandle GetTargetHandleUnderCursor(Vector Cursor)
{
    if (!PC.CanMoveArtilleryTarget())
    {
        return HANDLE_None;
    }

    if (IsNearScreenLocation(Cursor, GetMapScreenLocation(PC.SavedArtilleryCoords)) || IsInsideArtilleryBox(Cursor))
    {
        return HANDLE_Target;
    }

    return HANDLE_None;
}

// Returns whether a screen location is inside the target's box, or close to its line when the box
// has no depth.
function bool IsInsideArtilleryBox(Vector ScreenLocation)
{
    local Vector LineStart, LineEnd, LineDirection, Offset;
    local float Tolerance;

    if (!PC.GetArtilleryLine(LineStart, LineEnd))
    {
        return false;
    }

    // The click area reaches a handle's width past the box, in world units.
    Tolerance = GetArtilleryLineHandleSize()
        * 2.5
        * VSize(
            (GetMapWorldLocation(ScreenLocation.X + 1.0, ScreenLocation.Y)
                    - GetMapWorldLocation(ScreenLocation.X, ScreenLocation.Y))
                * vect(1.0, 1.0, 0.0)
            );
    LineDirection = (LineEnd - LineStart) * vect(1.0, 1.0, 0.0);
    Offset = (GetMapWorldLocation(ScreenLocation.X, ScreenLocation.Y) - PC.SavedArtilleryCoords) * vect(1.0, 1.0, 0.0);

    return Abs(Offset dot Normal(LineDirection)) <= (VSize(LineDirection) * 0.5) + Tolerance
        && Abs(Offset dot PC.SavedArtilleryAdvanceDirection) <= (PC.SavedArtilleryDepth * 0.5) + Tolerance;
}

// Gets the screen location of the handle that drags a line out of a target without one, beside the
// target's own handle.
function Vector GetNewLineHandleScreenLocation()
{
    return GetMapScreenLocation(PC.SavedArtilleryCoords) + vect(1.0, 0.0, 0.0) * GetArtilleryLineHandleSize() * 5.0;
}

// Gets the screen location of the handle on an edge of the target's box. While the box is too
// shallow to tell its handles from the target's, they're drawn apart across the line.
function Vector GetDepthHandleScreenLocation(bool bIsFront)
{
    local Vector Middle, Edge, Across;
    local float MinApart;

    Middle = GetMapScreenLocation(PC.SavedArtilleryCoords);
    Edge = GetMapScreenLocation(GetArtilleryDepthEdge(bIsFront));
    MinApart = GetArtilleryLineHandleSize() * 4.0;

    if (VSize((Edge - Middle) * vect(1.0, 1.0, 0.0)) >= MinApart)
    {
        return Edge;
    }

    Across = GetMapScreenLocation(PC.SavedArtilleryCoords + PC.SavedArtilleryAdvanceDirection * 100.0) - Middle;
    Across.Z = 0.0;

    if (!bIsFront)
    {
        Across = -Across;
    }

    return Middle + (Normal(Across) * MinApart);
}

// Returns whether two screen locations are close enough for a click on one to pick a handle on the
// other. The area is a little larger than the handle, so it's easy to hit.
function bool IsNearScreenLocation(Vector A, Vector B)
{
    A.Z = 0.0;
    B.Z = 0.0;

    return VSize(A - B) <= GetArtilleryLineHandleSize() * 2.5;
}

// Returns whether a screen location is close enough to a line between two others for a click on it
// to pick it, as IsNearScreenLocation does for a point.
function bool IsNearScreenSegment(Vector Location, Vector A, Vector B)
{
    local Vector AB;
    local float T;

    Location.Z = 0.0;
    A.Z = 0.0;
    B.Z = 0.0;
    AB = B - A;

    if (VSize(AB) < 0.001)
    {
        return IsNearScreenLocation(Location, A);
    }

    T = FClamp(((Location - A) dot AB) / (AB dot AB), 0.0, 1.0);

    return IsNearScreenLocation(Location, A + (AB * T));
}

// Moves the dragged handle of the player's target to the mouse cursor. A dragged end of the line
// moves the other end the opposite way, and a dragged edge of the box moves the other edge, so the
// target keeps its middle.
function DragArtilleryLine()
{
    local Vector Middle, HalfLine, AdvanceTowards, LineStart, LineEnd, Target;
    local float MinHalfLength;

    if (DraggedArtilleryLineHandle == HANDLE_Target)
    {
        if (PC.CanMoveArtilleryTarget()
            && PC.GetMovedArtilleryTarget(
                GetMapWorldLocation(Controller.MouseX, Controller.MouseY) + ArtilleryTargetGrabOffset,
                Target
                ))
        {
            PC.MoveArtilleryTarget(Target);
        }

        return;
    }

    Middle = PC.SavedArtilleryCoords;
    HalfLine = GetMapWorldLocation(Controller.MouseX, Controller.MouseY) - Middle;
    HalfLine.Z = 0.0;

    if (DraggedArtilleryLineHandle == HANDLE_DepthFront || DraggedArtilleryLineHandle == HANDLE_DepthBack)
    {
        if (PC.GetArtilleryLine(LineStart, LineEnd))
        {
            PC.SaveArtilleryLine(
                LineStart,
                LineEnd,
                PC.SavedArtilleryAdvanceDirection,
                2.0 * Abs(HalfLine dot PC.SavedArtilleryAdvanceDirection)
                );
        }

        return;
    }
    MinHalfLength = Class'DHUnits'.static.MetersToUnreal(Class'DHArtilleryMission'.default.MinLineMeters * 0.5);

    if (VSize(HalfLine) < MinHalfLength)
    {
        // A new line waits until it's long enough, and an existing one keeps its direction.
        if (DraggedArtilleryLineHandle == HANDLE_NewLine || VSize(HalfLine) < 1.0)
        {
            return;
        }

        HalfLine = Normal(HalfLine) * MinHalfLength;
    }

    if (DraggedArtilleryLineHandle == HANDLE_LineStart)
    {
        HalfLine = -HalfLine;
    }

    // A new line's barrage advances away from where the target was marked from, and a line being
    // dragged keeps its side.
    AdvanceTowards = PC.SavedArtilleryAdvanceDirection;

    if (DraggedArtilleryLineHandle == HANDLE_NewLine)
    {
        AdvanceTowards = Middle - PC.CalcViewLocation;

        if (PC.SavedArtilleryObserverLocation != vect(0.0, 0.0, 0.0))
        {
            AdvanceTowards = Middle - PC.SavedArtilleryObserverLocation;
        }

        DraggedArtilleryLineHandle = HANDLE_LineEnd;
    }

    PC.SaveArtilleryLine(Middle - HalfLine, Middle + HalfLine, AdvanceTowards, PC.SavedArtilleryDepth);
}

// Flips the way a barrage advances across the player's line.
function FlipArtilleryAdvance()
{
    local Vector LineStart, LineEnd, AdvanceTowards;

    if (!PC.GetArtilleryLine(LineStart, LineEnd))
    {
        return;
    }

    AdvanceTowards = -PC.SavedArtilleryAdvanceDirection;
    PC.SaveArtilleryLine(LineStart, LineEnd, AdvanceTowards, PC.SavedArtilleryDepth);
    PC.ServerSaveArtilleryLine(LineStart, LineEnd, AdvanceTowards, PC.SavedArtilleryDepth);
}

// Draws the handles that reshape the player's off-map target: one on its middle to move it, one on
// each end of its line, one on the middle of each edge of its box for its depth, and an arrow for
// the way a barrage advances. A target without a line has a handle beside it to drag a line out.
// The handles turn with the line, so they line up with the box.
function DrawArtilleryLineHandles(Canvas C)
{
    local Vector LineStart, LineEnd, Edge, Base, Tip, Back, Side, D, Middle, Along;
    local float TextWidth, TextHeight;
    local string SizeText;
    local bool bHasLine;

    if (C == none || !CanEditArtilleryLine())
    {
        return;
    }

    DrawArtilleryObservedPoint();
    Middle = GetMapScreenLocation(PC.SavedArtilleryCoords);
    bHasLine = PC.GetArtilleryLine(LineStart, LineEnd);

    if (bHasLine)
    {
        Along = GetMapScreenLocation(LineEnd) - GetMapScreenLocation(LineStart);
    }

    if (PC.CanMoveArtilleryTarget())
    {
        DrawArtilleryLineHandle(Middle, ArtilleryLineHandleColor, Along);
    }

    if (!bHasLine)
    {
        Edge = GetNewLineHandleScreenLocation();
        DrawMapScreenLine(Middle.X, Middle.Y, Edge.X, Edge.Y, ArtilleryLineHandleColor);
        DrawArtilleryLineHandle(Edge, ArtilleryLineHandleColor);
        return;
    }

    DrawArtilleryLineHandle(GetMapScreenLocation(LineStart), ArtilleryLineHandleColor, Along);
    DrawArtilleryLineHandle(GetMapScreenLocation(LineEnd), ArtilleryLineHandleColor, Along);
    DrawArtilleryLineHandle(GetDepthHandleScreenLocation(true), ArtilleryLineHandleColor, Along);
    DrawArtilleryLineHandle(GetDepthHandleScreenLocation(false), ArtilleryLineHandleColor, Along);

    // The box: the line moved forward and back by half the depth, joined at its ends.
    if (PC.SavedArtilleryDepth > 0.0)
    {
        D = PC.SavedArtilleryAdvanceDirection * PC.SavedArtilleryDepth * 0.5;
        DrawArtilleryMapLine(LineStart + D, LineEnd + D);
        DrawArtilleryMapLine(LineStart - D, LineEnd - D);
        DrawArtilleryMapLine(LineStart + D, LineStart - D);
        DrawArtilleryMapLine(LineEnd + D, LineEnd - D);
    }

    // The arrow's head is two strokes back from its tip, either side of its shaft.
    Base = GetDepthHandleScreenLocation(true);
    Tip = GetArtilleryAdvanceArrowTip();
    Back = Normal(Base - Tip) * GetArtilleryLineHandleSize() * 2.0;
    Side.X = -Back.Y;
    Side.Y = Back.X;
    DrawMapScreenLine(Base.X, Base.Y, Tip.X, Tip.Y, ArtilleryLineHandleColor);
    DrawMapScreenLine(Tip.X, Tip.Y, Tip.X + Back.X + Side.X, Tip.Y + Back.Y + Side.Y, ArtilleryLineHandleColor);
    DrawMapScreenLine(Tip.X, Tip.Y, Tip.X + Back.X - Side.X, Tip.Y + Back.Y - Side.Y, ArtilleryLineHandleColor);

    // While a handle is dragged, the target's size shows below its back edge.
    if (DraggedArtilleryLineHandle != HANDLE_None)
    {
        SizeText = Repl(
            ArtilleryLineSizeText,
            "{0}",
            int(Class'DHUnits'.static.UnrealToMeters(VSize((LineEnd - LineStart) * vect(1.0, 1.0, 0.0))))
            );
        SizeText = Repl(SizeText, "{1}", int(Class'DHUnits'.static.UnrealToMeters(PC.SavedArtilleryDepth)));
        Edge = GetMapScreenLocation(GetArtilleryDepthEdge(false));
        C.Font = Class'DHHud'.static.GetSmallerMenuFont(C);
        C.DrawColor = ArtilleryLineHandleColor;
        C.TextSize(SizeText, TextWidth, TextHeight);
        C.SetPos(Edge.X - (TextWidth * 0.5), Edge.Y + GetArtilleryLineHandleSize() * 2.0);
        C.DrawText(SizeText);
    }
}

// Draws a line between two world locations on the map, in the handles' colour.
function DrawArtilleryMapLine(Vector WorldA, Vector WorldB)
{
    local Vector A, B;

    A = GetMapScreenLocation(WorldA);
    B = GetMapScreenLocation(WorldB);
    DrawMapScreenLine(A.X, A.Y, B.X, B.Y, ArtilleryLineHandleColor);
}

// Draws a line between two screen locations, clipped to the map so it doesn't spill past its edges.
function DrawMapScreenLine(float X0, float Y0, float X1, float Y1, Color LineColor)
{
    local Box MapBox;

    MapBox.Min.X = ActualLeft();
    MapBox.Min.Y = ActualTop();
    MapBox.Max.X = MapBox.Min.X + ActualWidth();
    MapBox.Max.Y = MapBox.Min.Y + ActualHeight();

    if (MyHud != none && Class'UCollision'.static.ClipLineToViewport(X0, Y0, X1, Y1, MapBox))
    {
        MyHud.DrawCanvasLine(X0, Y0, X1, Y1, LineColor);
    }
}

// Draws a square handle centred on a screen location, with its sides along a direction on the
// screen, or upright without one.
function DrawArtilleryLineHandle(Vector Location, Color HandleColor, optional Vector Along)
{
    local Vector Across, A, B, C, D;

    Along.Z = 0.0;

    if (VSize(Along) < 0.001)
    {
        Along = vect(1.0, 0.0, 0.0);
    }

    Along = Normal(Along) * GetArtilleryLineHandleSize();
    Across.X = -Along.Y;
    Across.Y = Along.X;
    A = Location - Along - Across;
    B = Location + Along - Across;
    C = Location + Along + Across;
    D = Location - Along + Across;
    DrawMapScreenLine(A.X, A.Y, B.X, B.Y, HandleColor);
    DrawMapScreenLine(B.X, B.Y, C.X, C.Y, HandleColor);
    DrawMapScreenLine(C.X, C.Y, D.X, D.Y, HandleColor);
    DrawMapScreenLine(D.X, D.Y, A.X, A.Y, HandleColor);
}

// Draws where the player observed their target, faintly, joined to the target if it was moved. While
// the target is dragged, a circle shows how far from there it can go.
function DrawArtilleryObservedPoint()
{
    local Vector Observed, Target, A, B;
    local float Radius;
    local int i;

    const SEGMENT_COUNT = 32;

    Observed = PC.SavedArtilleryObservedCoords;

    if (Observed == vect(0.0, 0.0, 0.0))
    {
        return;
    }

    A = GetMapScreenLocation(Observed);
    Target = GetMapScreenLocation(PC.SavedArtilleryCoords);

    if (VSize((Target - A) * vect(1.0, 1.0, 0.0)) >= 1.0)
    {
        DrawArtilleryLineHandle(A, ArtilleryObservedColor);
        DrawMapScreenLine(A.X, A.Y, Target.X, Target.Y, ArtilleryObservedColor);
    }

    if (DraggedArtilleryLineHandle != HANDLE_Target)
    {
        return;
    }

    Radius = Class'DHUnits'.static.MetersToUnreal(Class'DHArtilleryMission'.default.MaxTargetShiftMeters);
    A = GetMapScreenLocation(Observed + vect(1.0, 0.0, 0.0) * Radius);

    for (i = 1; i <= SEGMENT_COUNT; ++i)
    {
        B = GetMapScreenLocation(Observed + Vector(rot(0, 1, 0) * (65536.0 * i / SEGMENT_COUNT)) * Radius);
        DrawMapScreenLine(A.X, A.Y, B.X, B.Y, ArtilleryObservedColor);
        A = B;
    }
}

function Box ConstrainViewport(Box ViewportBox, Vector Min, Vector Max)
{
    local Vector Translation;

    Translation = -Class'UVector'.static.MinComponent(ViewportBox.Min, vect(0, 0, 0));
    ViewportBox = Class'UBox'.static.Translate(ViewportBox, Translation);

    Translation = -(Class'UVector'.static.MaxComponent(ViewportBox.Max, vect(1, 1, 0)) - vect(1, 1, 0));
    ViewportBox = Class'UBox'.static.Translate(ViewportBox, Translation);

    return ViewportBox;
}

function SelectSpawnPoint(int SpawnPointIndex)
{
    local int i;

    for (i = 0; i < arraycount(b_SpawnPoints); ++i)
    {
        b_SpawnPoints[i].SetChecked(b_SpawnPoints[i].Tag != -1 && b_SpawnPoints[i].Tag == SpawnPointIndex);
    }

    OnSpawnPointChanged(SpawnPointIndex);
}

function InternalOnCheckChanged(GUIComponent Sender, bool bChecked)
{
    local int i;

    if (bChecked)
    {
        for (i = 0; i < arraycount(b_SpawnPoints); ++i)
        {
            if (Sender == b_SpawnPoints[i])
            {
                OnSpawnPointChanged(b_SpawnPoints[i].Tag);
            }
            else
            {
                b_SpawnPoints[i].SetChecked(false);
            }
        }
    }
}

function bool OnDblClick(GUIComponent Sender)
{
    local int i;

    for (i = 0; i < arraycount(b_SpawnPoints); ++i)
    {
        if (Sender == b_SpawnPoints[i])
        {
            OnSpawnPointChanged(b_SpawnPoints[i].Tag, true);

            return true;
        }
    }

    return false;
}

function bool MyContextOpen(GUIContextMenu Sender)
{
    local DHSquadRallyPoint SRP;
    local DHSpawnPoint_Admin AdminSpawn;
    local array<DHSquadRallyPoint> RallyPoints;

    if (Sender == none || PRI == none || GRI == none)
    {
        return false;
    }

    // ADMIN SPAWN MENU
    if (PRI.IsLoggedInAsAdmin())
    {
        AdminSpawn = DHSpawnPoint_Admin(GRI.SpawnPoints[Sender.Tag]);

        if (AdminSpawn != none)
        {
            Sender.ContextItems.Length = 0;
            Sender.AddItem(AdminDestroySpawnText);

            return true;
        }
    }

    // RALLY POINT MENU
    if (PC == none || PC.SquadReplicationInfo == none || !PRI.IsSquadLeader())
    {
        return false;
    }

    SRP = DHSquadRallyPoint(GRI.SpawnPoints[Sender.Tag]);

    if (SRP == none || SRP.GetTeamIndex() != PC.GetTeamNum() || SRP.SquadIndex != PRI.SquadIndex || !SRP.IsActive())
    {
        return false;
    }

    Sender.ContextItems.Length = 0;
    Sender.AddItem(default.SquadRallyPointDestroyText);

    RallyPoints = PC.SquadReplicationInfo.GetActiveSquadRallyPoints(SRP.GetTeamIndex(), SRP.SquadIndex);

    if (RallyPoints.Length > 1)
    {
        Sender.AddItem("-");
        Sender.AddItem(default.SquadRallyPointSetAsSecondaryText);
    }

    return true;
}

function bool MyContextClose(GUIContextMenu Sender)
{
    return true;
}

function MyContextSelect(GUIContextMenu Sender, int Index)
{
    local DHSquadRallyPoint SRP;
    local DHSpawnPoint_Admin AdminSpawn;

    if (PRI == none || GRI == none || PC == none)
    {
        return;
    }

    // ADMIN SPAWN MENU
    if (PRI.IsLoggedInAsAdmin())
    {
        AdminSpawn = DHSpawnPoint_Admin(GRI.SpawnPoints[Sender.Tag]);

        if (AdminSpawn != none && Index == 0)
        {
            PC.ServerDestroyAdminSpawn(AdminSpawn);
            return;
        }
    }

    // RALLY POINT MENU
    if (!PRI.IsSquadLeader())
    {
        return;
    }

    SRP = DHSquadRallyPoint(GRI.SpawnPoints[Sender.Tag]);

    switch (Index)
    {
        case 0: // Destroy
            PC.ServerSquadDestroyRallyPoint(SRP);
            break;
        case 2: // Set as secondary
            PC.ServerSquadSwapRallyPoints();
            break;
    }
}

function Material MyGetOverlayMaterial(GUIComponent Sender)
{
    local DHSpawnPointBase SP;

    if (Sender == none || GRI == none)
    {
        return none;
    }

    SP = GRI.SpawnPoints[Sender.Tag];

    if (SP != none && SP.IsBlocked())
    {
        return SpawnPointBlockedOverlay;
    }

    return none;
}

// Sort by linear insertion based on the group index!
function SortMapMarkerClasses(out array<class<DHMapMarker> > MapMarkerClasses)
{
    local int i, j;
    local class<DHMapMarker> Temp;

    for (i = 1; i < MapMarkerClasses.Length; ++i)
    {
        for (j = i; j > 0 && MapMarkerClasses[j - 1].default.GroupIndex > MapMarkerClasses[j].default.GroupIndex; j -= 1)
        {
            Temp = MapMarkerClasses[j - 1];
            MapMarkerClasses[j - 1] = MapMarkerClasses[j];
            MapMarkerClasses[j] = Temp;
        }
    }
}

// Gets the normalized location given an absolute screen coordinate.
function Vector GetNormalizedLocation(float X, float Y)
{
    local Vector Location;

    Location.X = (X - ActualLeft(WinLeft)) / ActualWidth(WinWidth);
    Location.Y = (Y - ActualTop(WinTop)) / ActualHeight(WinHeight);

    return Location;
}

// TODO:
function bool IsMarkerUnderCursor(
    float LocationX,
    float LocationY,
    float CursorMapLocationX,
    float CursorMapLocationY
    )
{
    local float X, Y, D;

    X = LocationX - CursorMapLocationX;
    Y = LocationY - CursorMapLocationY;
    D = Sqrt(X * X + Y * Y);

    return D <= Class'DHHud'.default.MapMarkerIcon.TextureScale * 0.5;
}

function bool InternalOnOpen(GUIContextMenu Sender)
{
    local int i, ElapsedTime;
    local array<DHGameReplicationInfo.MapMarker> PersonalMapMarkers;
    local array<DHGameReplicationInfo.MapMarker> PublicMapMarkers;
    local array<class<DHMapMarker> > MapMarkerClasses;
    local int GroupIndex;

    if (Sender == none || PC == none || PRI == none || GRI == none)
    {
        return false;
    }

    MapClickLocation = GetNormalizedLocation(Controller.MouseX, Controller.MouseY);
    MapClickLocation.X = 1.0 - (Viewport.Min.X + (MapClickLocation.X * (Viewport.Max.X - Viewport.Min.X)));
    MapClickLocation.Y = 1.0 - (Viewport.Min.Y + (MapClickLocation.Y * (Viewport.Max.Y - Viewport.Min.Y)));

    Sender.ContextItems.Length = 0;

    // Iterate through existing map markers and check if any were clicked on.
    PublicMapMarkers = GRI.GetMapMarkers(PC);
    PersonalMapMarkers = PC.GetPersonalMarkers();

    MapMarkerMenuItems.Length = 0;
    MapMarkerIndexToRemove = -1;
    bRemoveMapMarker = false;
    ElapsedTime = GRI.ElapsedTime;
    bDeselectArtilleryTarget = false;
    bSelectArtilleryTarget = false;

    for (i = 0; i < PersonalMapMarkers.Length; ++i)
    {
        if (PersonalMapMarkers[i].MapMarkerClass != none
            && (PersonalMapMarkers[i].ExpiryTime == -1 || PersonalMapMarkers[i].ExpiryTime > ElapsedTime)
            && PersonalMapMarkers[i].MapMarkerClass.static.CanRemoveMarker(PRI, PersonalMapMarkers[i])
            && IsMarkerUnderCursor(
                float(PersonalMapMarkers[i].LocationX) / 255.0,
                float(PersonalMapMarkers[i].LocationY) / 255.0,
                MapClickLocation.X,
                MapClickLocation.Y
                ))
        {
            bRemoveMapMarker = true;
            MapMarkerIndexToRemove = i;
            Sender.AddItem(Repl(RemoveText, "{0}", PersonalMapMarkers[i].MapMarkerClass.default.MarkerName));
            MapMarkerMenuItems[MapMarkerMenuItems.Length] = PersonalMapMarkers[i].MapMarkerClass;
            break;
        }
    }

    if (!bRemoveMapMarker)
    {
        for (i = 0; i < PublicMapMarkers.Length; ++i)
        {
            if (PublicMapMarkers[i].MapMarkerClass != none
                && (PublicMapMarkers[i].ExpiryTime == -1 || PublicMapMarkers[i].ExpiryTime > ElapsedTime)
                && PublicMapMarkers[i].MapMarkerClass.static.CanRemoveMarker(PRI, PublicMapMarkers[i])
                && IsMarkerUnderCursor(
                    float(PublicMapMarkers[i].LocationX) / 255.0,
                    float(PublicMapMarkers[i].LocationY) / 255.0,
                    MapClickLocation.X,
                    MapClickLocation.Y
                    ))
            {
                bRemoveMapMarker = true;
                MapMarkerIndexToRemove = i;
                Sender.AddItem(Repl(RemoveText, "{0}", PublicMapMarkers[i].MapMarkerClass.default.MarkerName));
                MapMarkerMenuItems[MapMarkerMenuItems.Length] = PublicMapMarkers[i].MapMarkerClass;
                break;
            }

            if (PublicMapMarkers[i].MapMarkerClass != none
                && (PublicMapMarkers[i].ExpiryTime == -1 || PublicMapMarkers[i].ExpiryTime > ElapsedTime)
                && PublicMapMarkers[i].MapMarkerClass.default.Type == MT_OnMapArtilleryRequest
                && PublicMapMarkers[i].MapMarkerClass.static.CanSeeMarker(PRI, PublicMapMarkers[i])
                && (PC.IsArtilleryOperator()
                    && !(PC.IsArtillerySpotter() && PC.GetSquadIndex() == PublicMapMarkers[i].SquadIndex))
                && IsMarkerUnderCursor(
                    float(PublicMapMarkers[i].LocationX) / 255.0,
                    float(PublicMapMarkers[i].LocationY) / 255.0,
                    MapClickLocation.X,
                    MapClickLocation.Y
                    ))
            {
                if (PC.ArtillerySupportSquadIndex == PublicMapMarkers[i].SquadIndex)
                {
                    bDeselectArtilleryTarget = true;
                    TargetSquadIndex = -1;
                    MapMarkerMenuItems[MapMarkerMenuItems.Length] = PublicMapMarkers[i].MapMarkerClass;
                    Sender.AddItem(ActiveTargetDeselectText);
                    PC.ReceiveLocalizedMessage(Class'DHArtilleryMessage', 10);
                }
                else
                {
                    bSelectArtilleryTarget = true;
                    TargetSquadIndex = PublicMapMarkers[i].SquadIndex;
                    MapMarkerMenuItems[MapMarkerMenuItems.Length] = PublicMapMarkers[i].MapMarkerClass;
                    Sender.AddItem(ActiveTargetSelectText);
                }

                break;
            }
        }
    }

    // Fetch and sort map marker classes by group.
    for (i = 0; i < arraycount(GRI.MapMarkerClasses); ++i)
    {
        if (GRI.MapMarkerClasses[i] != none
            && GRI.MapMarkerClasses[i].static.CanBeUsed(GRI)
            && GRI.MapMarkerClasses[i].static.CanPlaceMarker(PRI))
        {
            MapMarkerClasses[MapMarkerClasses.Length] = GRI.MapMarkerClasses[i];
        }
    }

    if (!bDeselectArtilleryTarget && !bSelectArtilleryTarget)
    {
        for (i = 0; i < Class'DHPlayer'.default.PersonalMapMarkerClasses.Length; ++i)
        {
            if (Class'DHPlayer'.default.PersonalMapMarkerClasses[i].static.CanPlaceMarker(PRI))
            {
                MapMarkerClasses[MapMarkerClasses.Length] = Class'DHPlayer'.default.PersonalMapMarkerClasses[i];
            }
        }
    }

    SortMapMarkerClasses(MapMarkerClasses);

    // Add separator if any other items already exist.
    if (Sender.ContextItems.Length > 0 && MapMarkerClasses.Length > 0)
    {
        Sender.AddItem("-");
        MapMarkerMenuItems[MapMarkerMenuItems.Length] = none;
    }

    GroupIndex = -1;

    // Add an option for each map marker.
    for (i = 0; i < MapMarkerClasses.Length; ++i)
    {
        if (GroupIndex != -1 && MapMarkerClasses[i].default.GroupIndex != GroupIndex)
        {
            // New group encountered, add a separator.
            Sender.AddItem("-");
            MapMarkerMenuItems[MapMarkerMenuItems.Length] = none;
        }

        Sender.AddItem(MapMarkerClasses[i].default.MarkerName);
        MapMarkerMenuItems[MapMarkerMenuItems.Length] = MapMarkerClasses[i];
        GroupIndex = MapMarkerClasses[i].default.GroupIndex;
    }

    // Add extra items
    if (PRI.IsLoggedInAsAdmin())
    {
        Sender.AddItem(default.AdminTeleportText);
        Sender.AddItem("-");
        Sender.AddItem(default.AdminPlaceAlliedSpawnText);
        Sender.AddItem(default.AdminPlaceAxisSpawnText);
        Sender.AddItem("-");
        Sender.AddItem(default.AdminDestroyAlliedSpawnsText);
        Sender.AddItem(default.AdminDestroyAxisSpawnsText);
    }

    return Sender.ContextItems.Length > 0;
}

function bool InternalOnClose(GUIContextMenu Sender)
{
    return true;
}

function InternalOnSelect(GUIContextMenu Sender, int ClickIndex)
{
    local int ExtrasMenuClickIndex;

    if (PC == none || ClickIndex < 0 || ClickIndex >= Sender.ContextItems.Length)
    {
        return;
    }

    // Handle extra menu items
    // HACK: The context menu system was initially designed to work only with map markers,
    //       so extra menu options are handled separately to avoid big refactors.
    if (ClickIndex >= MapMarkerMenuItems.Length)
    {
        ExtrasMenuClickIndex = ClickIndex - MapMarkerMenuItems.Length;

        if (GRI == none)
        {
            return;
        }

        if (PRI.IsLoggedInAsAdmin())
        {
            switch (ExtrasMenuClickIndex)
            {
                case 0:
                    PC.ServerTeleportToMapLocation(MapClickLocation.X, MapClickLocation.Y);
                    break;
                case 2:
                    PC.ServerPlaceAdminSpawn(
                        GRI.GetWorldSurfaceCoords(MapClickLocation.X, MapClickLocation.Y, ADMIN_SPAWN_TRACE_HEIGHT),
                        ALLIES_TEAM_INDEX
                        );
                    break;
                case 3:
                    PC.ServerPlaceAdminSpawn(
                        GRI.GetWorldSurfaceCoords(MapClickLocation.X, MapClickLocation.Y, ADMIN_SPAWN_TRACE_HEIGHT),
                        AXIS_TEAM_INDEX
                        );
                    break;
                case 5:
                    PC.ServerDestroyAllAdminSpawns(ALLIES_TEAM_INDEX);
                    break;
                case 6:
                    PC.ServerDestroyAllAdminSpawns(AXIS_TEAM_INDEX);
                    break;
            }
        }

        return;
    }

    // Handle map marker items
    if (MapMarkerMenuItems[ClickIndex] == none)
    {
        return;
    }

    if (bRemoveMapMarker && ClickIndex == 0 && MapMarkerMenuItems[ClickIndex] != none)
    {
        PC.RemoveMarker(MapMarkerMenuItems[ClickIndex], MapMarkerIndexToRemove);
    }
    else
    {
        if (bSelectArtilleryTarget && ClickIndex == 0)
        {
            PC.ServerSaveArtillerySupportSquadIndex(TargetSquadIndex);
            bSelectArtilleryTarget = false;
        }
        else if (bDeselectArtilleryTarget && ClickIndex == 0)
        {
            PC.ServerSaveArtillerySupportSquadIndex(255);
            bDeselectArtilleryTarget = false;
        }
        else
        {
            PC.AddMarker(MapMarkerMenuItems[ClickIndex], MapClickLocation.X, MapClickLocation.Y);
        }
    }
}

// Gets the zoom scale based on the zoom level.
function float GetZoomScale(int TargetZoomLevel)
{
    local int ZoomLevelRange;
    local float T;

    ZoomLevelRange = ZoomLevelMax - ZoomLevelMin;
    T = float(TargetZoomLevel) * (1.0 / ZoomLevelRange);
    return Class'UInterp'.static.Deceleration(T, ZoomScaleRange.Max, ZoomScaleRange.Min);
}

function SetZoomLevel(int NewZoomLevel)
{
    ZoomLevel = Clamp(NewZoomLevel, ZoomLevelMin, ZoomLevelMax);

    OnZoomLevelChanged(ZoomLevel);
}

// Given a viewport and a location within that viewport, get the frame coordinates.
function Vector ViewportToFrame(Box ViewportBox, Vector Location)
{
    Location.X = ViewportBox.Min.X + (Location.X * (ViewportBox.Max.X - ViewportBox.Min.X));
    Location.Y = ViewportBox.Min.Y + (Location.Y * (ViewportBox.Max.Y - ViewportBox.Min.Y));
    return Location;
}

function bool CanZoomIn()
{
    return ZoomLevel < ZoomLevelMax;
}

function bool CanZoomOut()
{
    return ZoomLevel > ZoomLevelMin;
}

function InterpolateToViewport(Box NewViewport)
{
    NewViewport = ConstrainViewport(NewViewport, vect(0, 0, 0), vect(1, 1, 1));

    ViewportInterpStart = Viewport;
    ViewportInterpEnd = NewViewport;
    ViewportInterpStartTime = PC.Level.TimeSeconds;
    ViewportInterpEndTime = ViewportInterpStartTime + ViewportInterpDuration;

    bIsViewportInterpolating = true;
}

function ZoomIn()
{
    local Vector ViewportLocation;
    local Box NewViewport;
    local float OldZoomScale, NewZoomScale;

    if (!CanZoomIn())
    {
        return;
    }

    // Save the old zoom scale.
    OldZoomScale = Viewport.Max.X - Viewport.Min.X;

    // Increment the zoom level.
    SetZoomLevel(ZoomLevel + 1);

    // Calculate the new zoom scale.
    NewZoomScale = GetZoomScale(ZoomLevel);

    // Get viewport-space location of mouse cursor.
    ViewportLocation = GetNormalizedLocation(Controller.MouseX, Controller.MouseY);

    // Get the new viewport by scaling the current viewport with the mouse
    // location as the scaling origin.
    NewViewport = Class'UBox'.static.Scale(Viewport, ViewportLocation, NewZoomScale / OldZoomScale);

    InterpolateToViewport(NewViewport);
}

function ZoomOut()
{
    local Vector ViewportLocation;
    local Box NewViewport;
    local float OldZoomScale, NewZoomScale;

    if (!CanZoomOut())
    {
        return;
    }

    // Save the old zoom scale.
    OldZoomScale = Viewport.Max.X - Viewport.Min.X;

    // Increment the zoom leve.
    SetZoomLevel(ZoomLevel - 1);

    // Calculate the new zoom scale.
    NewZoomScale = GetZoomScale(ZoomLevel);

    // Get viewport-space location of mouse cursor.
    ViewportLocation = GetNormalizedLocation(Controller.MouseX, Controller.MouseY);

    // TODO: scale by max/min of current viewport
    ViewportLocation = Viewport.Min + (ViewportLocation * (Viewport.Max - Viewport.Min));

    // Get the new viewport by scaling the current viewport with the mouse
    // location as the scaling origin.
    NewViewport = Class'UBox'.static.Scale(Viewport, ViewportLocation, NewZoomScale / OldZoomScale);

    InterpolateToViewport(NewViewport);
}

function bool InternalOnKeyEvent(out byte Key, out byte State, float Delta)
{
    local Interactions.EInputKey InputKey;
    local Interactions.EInputAction InputAction;
    local DHSituationMapGUIPage Page;

    InputKey = EInputKey(Key);
    InputAction = EInputAction(State);

    // Over the situation map's fire support panel, the wheel scrolls its support table instead.
    Page = DHSituationMapGUIPage(PageOwner);

    if (InputAction == IST_Release
        && Page != none
        && Page.p_FireSupport != none
        && ((InputKey == IK_MouseWheelUp && Page.p_FireSupport.ScrollSupportAtMouse(-1))
            || (InputKey == IK_MouseWheelDown && Page.p_FireSupport.ScrollSupportAtMouse(1))))
    {
        return true;
    }

    if (InputAction == IST_Release && InputKey == IK_MouseWheelUp)
    {
        ZoomIn();
        return true;
    }
    else if (InputAction == IST_Release && InputKey == IK_MouseWheelDown)
    {
        ZoomOut();
        return true;
    }

    // TODO: maybe a "follow me" kind of option?

    return false;
}

// A press on a handle of the player's off-map target reshapes it instead of panning.
function InternalOnMousePressed(GUIComponent Sender, bool bRepeat)
{
    local EArtilleryLineHandle Handle;

    if (DraggedArtilleryLineHandle != HANDLE_None || bRepeat)
    {
        return;
    }

    Handle = GetArtilleryLineHandleUnderCursor();

    if (Handle == HANDLE_Advance)
    {
        FlipArtilleryAdvance();
        return;
    }

    if (Handle != HANDLE_None)
    {
        // The target keeps its place relative to the cursor, wherever in its box it was grabbed.
        if (Handle == HANDLE_Target)
        {
            ArtilleryTargetGrabOffset = PC.SavedArtilleryCoords
                - GetMapWorldLocation(Controller.MouseX, Controller.MouseY);
            ArtilleryTargetGrabOffset.Z = 0.0;
        }

        DraggedArtilleryLineHandle = Handle;
        return;
    }

    if (ZoomLevel > 0)
    {
        bIsPanning = true;
    }
}

// Releasing a dragged handle saves the target's new place or shape on the server.
function InternalOnMouseRelease(GUIComponent Sender)
{
    local Vector LineStart, LineEnd;

    if (DraggedArtilleryLineHandle == HANDLE_Target && PC != none)
    {
        PC.ServerMoveArtilleryTarget(PC.SavedArtilleryCoords);
    }
    else if (DraggedArtilleryLineHandle != HANDLE_None && PC != none && PC.GetArtilleryLine(LineStart, LineEnd))
    {
        PC.ServerSaveArtilleryLine(LineStart, LineEnd, PC.SavedArtilleryAdvanceDirection, PC.SavedArtilleryDepth);
    }

    DraggedArtilleryLineHandle = HANDLE_None;
    bIsPanning = false;
}

function bool InternalOnCapturedMouseMove(float DeltaX, float DeltaY)
{
    local float W, H;
    local Vector OriginDelta;

    if (DraggedArtilleryLineHandle != HANDLE_None)
    {
        if (CanEditArtilleryLine())
        {
            DragArtilleryLine();
        }

        return true;
    }

    if (!bIsViewportInterpolating && bIsPanning)
    {
        W = ActualWidth(WinWidth);
        H = ActualHeight(WinHeight);

        OriginDelta.X -= (DeltaX / W) * GetZoomScale(ZoomLevel);
        OriginDelta.Y += (DeltaY / H) * GetZoomScale(ZoomLevel);

        Viewport = Class'UBox'.static.Translate(Viewport, OriginDelta);
        Viewport = ConstrainViewport(Viewport, vect(0, 0, 0), vect(1, 1, 0));

        return true;
    }

    // TODO: Check if cursor is overtop of a player.

    return false;
}

function bool InternalOnHover(GUIComponent Sender)
{
    if (Sender == self)
    {
        SetFocus(none);
    }

    return false;
}

defaultproperties
{
    bAcceptsInput=true
    bCaptureMouse=true

    SquadRallyPointDestroyText="Destroy Rally"
    SquadRallyPointSetAsSecondaryText="Set as Secondary"
    AdminPlaceAlliedSpawnText="ADMIN: Place ALLIED spawn"
    AdminPlaceAxisSpawnText="ADMIN: Place AXIS spawn"
    AdminDestroyAlliedSpawnsText="ADMIN: Destroy ALLIED admin spawns"
    AdminDestroyAxisSpawnsText="ADMIN: Destroy AXIS admin spawns"
    AdminDestroySpawnText="ADMIN: Destroy spawn"
    AdminTeleportText="ADMIN: Teleport here"
    RemoveText="Remove {0}"
    ActiveTargetSelectText="Select as Active Target"
    ActiveTargetDeselectText="Deselect Active Target"
    TargetSquadIndex=-1;
    ArtilleryLineHandleSize=5.0
    ArtilleryAdvanceArrowLength=40.0
    ArtilleryLineHandleColor=(R=255,G=200,B=0,A=255)
    ArtilleryObservedColor=(R=150,G=120,B=0,A=255)
    ArtilleryLineSizeText="{0} m wide, {1} m deep"

    OnKeyEvent=InternalOnKeyEvent
    OnMousePressed=InternalOnMousePressed
    OnMouseRelease=InternalOnMouseRelease
    OnCapturedMouseMove=InternalOnCapturedMouseMove
    OnHover=InternalOnHover

    SpawnPointBlockedOverlay=Texture'DH_GUI_tex.spawn_point_disabled'

    OnDraw=InternalOnDraw

    Begin Object Class=DHGUIContextMenu Name=SPContextMenu
        OnOpen=DHGUIMapComponent.MyContextOpen
        OnClose=DHGUIMapComponent.MyContextClose
        OnSelect=DHGUIMapComponent.MyContextSelect
    End Object

    // Spawn points
    Begin Object Class=DHGUICheckBoxButton Name=SpawnPointButton
        StyleName="DHSpawnButtonStyle"
        WinWidth=0.04
        WinHeight=0.04
        bTabStop=false
        OnClick=OnClick
        OnDblClick=OnDblClick
        bVisible=false
        CheckedOverlay(0)=Material'DH_GUI_Tex.spawn_point_osc'
        CheckedOverlay(1)=Material'DH_GUI_Tex.spawn_point_osc'
        CheckedOverlay(2)=Material'DH_GUI_Tex.spawn_point_osc'
        CheckedOverlay(3)=Material'DH_GUI_Tex.spawn_point_osc'
        CheckedOverlay(4)=Material'DH_GUI_Tex.spawn_point_osc'
        OnCheckChanged=InternalOnCheckChanged
        bCanClickUncheck=false
        ContextMenu=SPContextMenu
        GetOverlayMaterial=MyGetOverlayMaterial
    End Object

    Begin Object Class=DHGUIContextMenu Name=MapMarkerMenu
        OnOpen=InternalOnOpen
        OnClose=InternalOnClose
        OnSelect=InternalOnSelect
    End Object
    ContextMenu=MapMarkerMenu

    //TODO: This is begging to be put into a loop somewhere
    b_SpawnPoints(0)=SpawnPointButton
    b_SpawnPoints(1)=SpawnPointButton
    b_SpawnPoints(2)=SpawnPointButton
    b_SpawnPoints(3)=SpawnPointButton
    b_SpawnPoints(4)=SpawnPointButton
    b_SpawnPoints(5)=SpawnPointButton
    b_SpawnPoints(6)=SpawnPointButton
    b_SpawnPoints(7)=SpawnPointButton
    b_SpawnPoints(8)=SpawnPointButton
    b_SpawnPoints(9)=SpawnPointButton
    b_SpawnPoints(10)=SpawnPointButton
    b_SpawnPoints(11)=SpawnPointButton
    b_SpawnPoints(12)=SpawnPointButton
    b_SpawnPoints(13)=SpawnPointButton
    b_SpawnPoints(14)=SpawnPointButton
    b_SpawnPoints(15)=SpawnPointButton
    b_SpawnPoints(16)=SpawnPointButton
    b_SpawnPoints(17)=SpawnPointButton
    b_SpawnPoints(18)=SpawnPointButton
    b_SpawnPoints(19)=SpawnPointButton
    b_SpawnPoints(20)=SpawnPointButton
    b_SpawnPoints(21)=SpawnPointButton
    b_SpawnPoints(22)=SpawnPointButton
    b_SpawnPoints(23)=SpawnPointButton
    b_SpawnPoints(24)=SpawnPointButton
    b_SpawnPoints(25)=SpawnPointButton
    b_SpawnPoints(26)=SpawnPointButton
    b_SpawnPoints(27)=SpawnPointButton
    b_SpawnPoints(28)=SpawnPointButton
    b_SpawnPoints(29)=SpawnPointButton
    b_SpawnPoints(30)=SpawnPointButton
    b_SpawnPoints(31)=SpawnPointButton
    b_SpawnPoints(32)=SpawnPointButton
    b_SpawnPoints(33)=SpawnPointButton
    b_SpawnPoints(34)=SpawnPointButton
    b_SpawnPoints(35)=SpawnPointButton
    b_SpawnPoints(36)=SpawnPointButton
    b_SpawnPoints(37)=SpawnPointButton
    b_SpawnPoints(38)=SpawnPointButton
    b_SpawnPoints(39)=SpawnPointButton
    b_SpawnPoints(40)=SpawnPointButton
    b_SpawnPoints(41)=SpawnPointButton
    b_SpawnPoints(42)=SpawnPointButton
    b_SpawnPoints(43)=SpawnPointButton
    b_SpawnPoints(44)=SpawnPointButton
    b_SpawnPoints(45)=SpawnPointButton
    b_SpawnPoints(46)=SpawnPointButton
    b_SpawnPoints(47)=SpawnPointButton
    b_SpawnPoints(48)=SpawnPointButton
    b_SpawnPoints(49)=SpawnPointButton
    b_SpawnPoints(50)=SpawnPointButton
    b_SpawnPoints(51)=SpawnPointButton
    b_SpawnPoints(52)=SpawnPointButton
    b_SpawnPoints(53)=SpawnPointButton
    b_SpawnPoints(54)=SpawnPointButton
    b_SpawnPoints(55)=SpawnPointButton
    b_SpawnPoints(56)=SpawnPointButton
    b_SpawnPoints(57)=SpawnPointButton
    b_SpawnPoints(58)=SpawnPointButton
    b_SpawnPoints(59)=SpawnPointButton
    b_SpawnPoints(60)=SpawnPointButton
    b_SpawnPoints(61)=SpawnPointButton
    b_SpawnPoints(62)=SpawnPointButton

    ZoomLevelMax=3
    ZoomScaleRange=(Min=0.25,Max=1.0)
    ViewportInterpDuration=0.33
    Viewport=(Min=(X=0,Y=0),Max=(X=1,Y=1))
}
