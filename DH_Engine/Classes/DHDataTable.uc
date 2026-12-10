//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHDataTable extends Object;

struct STableColumn
{
    var string Header;
    var Color TextColor;
    var int Width;
    var int HeaderJustification;
    var int RowJustification;
};

struct STableRowColumn
{
    var string Value;
    var Color TextColor;
};

struct STableRow
{
    var array<STableRowColumn> Columns;
};

var Font Font;
var int PaddingHorizontal;
var int PaddingVertical;
var string HeaderLineSeparator; // Splits a column header into lines (e.g., "Pitch per|+10m").
var array<STableColumn> Columns;
var array<STableRow> Rows;

function int GetWidth()
{
    local int i;
    local int Width;

    for (i = 0; i < Columns.Length; ++i)
    {
        Width += Columns[i].Width;
    }

    return Width;
}

function int GetHeight(Canvas C)
{
    local float XL, YL;

    C.Font = Font;
    C.TextSize("A", XL, YL);

    return (YL + (PaddingVertical * 2)) * (Rows.Length + GetHeaderLineCount());
}

// Gets the lines of a column's header, which always has at least one (possibly empty) line.
function GetHeaderLines(int ColumnIndex, out array<string> Lines)
{
    Lines.Length = 0;

    if (ColumnIndex >= 0 && ColumnIndex < Columns.Length)
    {
        Split(Columns[ColumnIndex].Header, HeaderLineSeparator, Lines);
    }

    if (Lines.Length == 0)
    {
        Lines[0] = "";
    }
}

// Gets how many lines the header row has, which is the most lines of any column's header.
function int GetHeaderLineCount()
{
    local array<string> Lines;
    local int i, LineCount;

    LineCount = 1;

    for (i = 0; i < Columns.Length; ++i)
    {
        GetHeaderLines(i, Lines);
        LineCount = Max(LineCount, Lines.Length);
    }

    return LineCount;
}

// Gets the width of the widest line of a column's header.
function float GetHeaderWidth(Canvas C, int ColumnIndex)
{
    local array<string> Lines;
    local float XL, YL, Width;
    local int i;

    if (C == none)
    {
        return 0.0;
    }

    C.Font = Font;
    GetHeaderLines(ColumnIndex, Lines);

    for (i = 0; i < Lines.Length; ++i)
    {
        C.TextSize(Lines[i], XL, YL);
        Width = FMax(Width, XL);
    }

    return Width;
}

function DrawTable(Canvas C, float X, float Y)
{
    local int i, j, k;
    local float X1, Y1, XL, YL, TX, TY, X2, X3, XL2, LineY;
    local int TableWidth, TableHeight, HeaderLineCount;
    local array<string> HeaderLines;

    C.Font = Font; // TODO: have font not enter into this at all, just use whatever is set
    C.TextSize("W", XL, YL);
    YL += PaddingVertical * 2;

    TableWidth = GetWidth();
    TableHeight = GetHeight(C);
    HeaderLineCount = GetHeaderLineCount();

    X1 = X;
    Y1 = Y;

    // Header
    for (i = 0; i < Columns.Length; ++i)
    {
        GetHeaderLines(i, HeaderLines);

        // Bottom align the header, so that its last line is level with every other header's last line.
        for (j = 0; j < HeaderLines.Length; ++j)
        {
            C.TextSize(HeaderLines[j], TX, TY);

            X2 = X1 + PaddingHorizontal;
            X3 = X1 + Columns[i].Width - PaddingHorizontal;
            XL2 = X3 - X2;

            // If the header is too long, we can afford to draw it outside the
            // table if it's the first or last column.
            if (i == 0)
            {
                X2 -= Max(0, TX - XL2);
            }
            else if (i == Columns.Length - 1)
            {
                X3 += Max(0, TX - XL2);
            }

            LineY = Y1 + (HeaderLineCount - HeaderLines.Length + j) * YL;

            C.DrawColor = Columns[i].TextColor;
            C.DrawTextJustified(
                HeaderLines[j], Columns[i].HeaderJustification, X2, LineY + PaddingVertical, X3,
                LineY + YL - PaddingVertical
                );
        }

        if (i > 0)
        {
            // Draw vertical column separator
            C.DrawColor = Class'UColor'.default.DarkGray;
            C.SetPos(X1, Y);
            C.DrawVertical(X1, TableHeight);
        }

        X1 += Columns[i].Width;
    }

    Y1 += (YL * HeaderLineCount) + PaddingVertical;

    // Draw horizontal header separator
    C.DrawColor = Class'UColor'.default.DarkGray;
    C.SetPos(X, Y1);
    C.DrawHorizontal(Y1 - 2, TableWidth);

    // Draw Rows
    for (i = 0; i < Rows.Length; ++i)
    {
        X1 = X;

        for (k = 0; k < Rows[i].Columns.Length; ++k)
        {
            C.DrawColor = Rows[i].Columns[k].TextColor;

            C.DrawTextJustified(
                Rows[i].Columns[k].Value, Columns[k].RowJustification, X1 + PaddingHorizontal, Y1 + PaddingVertical,
                X1 + Columns[k].Width - PaddingHorizontal, Y1 + YL - PaddingVertical
                );

            X1 += Columns[k].Width;
        }

        Y1 += YL;
    }
}

defaultproperties
{
    PaddingHorizontal=8
    PaddingVertical=2
    HeaderLineSeparator="|"
}
