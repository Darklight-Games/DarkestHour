//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Maps each official map's name to its DHMapData class. The entries live in
// DH_MapData, which builds after the packages it references, so DH_Engine loads
// the registry by name at runtime.
//==============================================================================

class DHMapDataRegistry extends Object
    abstract;

struct SMapDataEntry
{
    var string MapName;
    var class<DHMapData> MapDataClass;
};

var array<SMapDataEntry> Entries;

var string RegistryClassName;

// Returns the registry class with the official map entries, or none if DH_MapData can't be loaded.
static function class<DHMapDataRegistry> GetRegistryClass()
{
    return class<DHMapDataRegistry>(DynamicLoadObject(default.RegistryClassName, Class'Class', true));
}

// Returns the data class for a map, or none if the map has none. The name may include ".rom" and is matched ignoring case.
static function class<DHMapData> GetMapDataClass(string MapName)
{
    local class<DHMapDataRegistry> RegistryClass;
    local int i;

    RegistryClass = GetRegistryClass();

    if (RegistryClass == none)
    {
        return none;
    }

    MapName = Locs(Repl(MapName, ".rom", ""));

    for (i = 0; i < RegistryClass.default.Entries.Length; ++i)
    {
        if (Locs(RegistryClass.default.Entries[i].MapName) == MapName)
        {
            return RegistryClass.default.Entries[i].MapDataClass;
        }
    }

    return none;
}

defaultproperties
{
    RegistryClassName="DH_MapData.DHMapDataRegistry_Official"
}
