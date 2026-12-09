//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapDatabase extends Object;

var localized string SizeAnyText;
var localized string SizeExtraSmallText;
var localized string SizeSmallText;
var localized string SizeMediumText;
var localized string SizeLargeText;

enum EMapSize
{
    SIZE_Any, // 0-64 players
    SIZE_ExtraSmall, // 0-24 players
    SIZE_Small, // 0-48 players
    SIZE_Medium, // 24+ players
    SIZE_Large, // 48+ players
};

struct SMapInfo
{
    var string Name;
    var EMapSize Size;
    var class<DHGameType> GameTypeClass;
    var DH_LevelInfo.EAlliedNation AlliedNation;
    var DH_LevelInfo.EAxisNation AxisNation;
};

var array<SMapInfo> MapInfos;
var HashTable_string_int MapInfoIndexTable;

function Initialize()
{
    BuildMapInfos();
}

static function string GetMapSizeString(EMapSize Size)
{
    switch (Size)
    {
        case SIZE_Any:
            return default.SizeAnyText;
        case SIZE_ExtraSmall:
            return default.SizeExtraSmallText;
        case SIZE_Small:
            return default.SizeSmallText;
        case SIZE_Medium:
            return default.SizeMediumText;
        case SIZE_Large:
            return default.SizeLargeText;
    }

    return "";
}

static function string GetAlliedNationString(DH_LevelInfo.EAlliedNation AlliedNation)
{
    switch (AlliedNation)
    {
        case NATION_USA:
            return "USA";
        case NATION_Britain:
            return "Britain";
        case NATION_Canada:
            return "Canada";
        case NATION_USSR:
            return "USSR";
        case NATION_Poland:
            return "Poland";
        case NATION_Czechoslovakia:
            return "Czechoslovakia";
    }

    return "";
}

static function string GetAxisNationString(DH_LevelInfo.EAxisNation AxisNation)
{
    switch (AxisNation)
    {
        case NATION_Germany:
            return "Germany";
        case NATION_Italy:
            return "Italy";
    }

    return "";
}

static function GetMapSizePlayerCountRange(EMapSize Size, out int PlayersMin, out int PlayersMax)
{
    switch (Size)
    {
        case SIZE_ExtraSmall:
            PlayersMin = 0;
            PlayersMax = 24;
            break;
        case SIZE_Small:
            PlayersMin = 0;
            PlayersMax = 48;
            break;
        case SIZE_Medium:
            PlayersMin = 24;
            PlayersMax = 100;
            break;
        case SIZE_Large:
            PlayersMin = 48;
            PlayersMax = 100;
            break;
        default:
            PlayersMin = 0;
            PlayersMax = 100;
            break;
    }
}

// Fills MapInfos from the official maps' data classes.
function BuildMapInfos()
{
    local class<DHMapDataRegistry> RegistryClass;
    local class<DHMapData> MapDataClass;
    local SMapInfo MI;
    local int i;

    MapInfos.Length = 0;
    RegistryClass = Class'DHMapDataRegistry'.static.GetRegistryClass();

    if (RegistryClass != none)
    {
        for (i = 0; i < RegistryClass.default.Entries.Length; ++i)
        {
            MapDataClass = RegistryClass.default.Entries[i].MapDataClass;

            if (MapDataClass == none)
            {
                continue;
            }

            MI.Name = RegistryClass.default.Entries[i].MapName;
            MI.Size = MapDataClass.default.Size;
            MI.GameTypeClass = MapDataClass.default.GameTypeClass;
            MI.AlliedNation = MapDataClass.default.AlliedNation;
            MI.AxisNation = MapDataClass.default.AxisNation;
            MapInfos[MapInfos.Length] = MI;
        }
    }

    // Build the index table for O(1) map info lookups by name
    MapInfoIndexTable = Class'HashTable_string_int'.static.Create(MapInfos.Length);

    for (i = 0; i < MapInfos.Length; ++i)
    {
        MapInfoIndexTable.Put(Locs(MapInfos[i].Name), i);
    }
}

function bool GetMapInfo(string MapName, out SMapInfo MI)
{
    local int Index;

    // Here we strip ".rom" extension because client might receive map names
    // with or without it. Local server will send map names with the extension,
    // but remote servers don't include it.
    if (MapInfoIndexTable.Get(Locs(Repl(MapName, ".rom", "")), Index))
    {
        MI = MapInfos[Index];
        return true;
    }

    return false;
}

static function string GetHumanReadableMapName(string MapName)
{
    return Repl(Repl(Repl(MapName, "_", " "), ".rom", ""), "DH-", "");
}

defaultproperties
{
    SizeAnyText="Any"
    SizeExtraSmallText="Extra Small"
    SizeSmallText="Small"
    SizeMediumText="Medium"
    SizeLargeText="Large"
}
