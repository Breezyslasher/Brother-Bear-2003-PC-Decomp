class MapList extends Info
    config
    notplaceable;

var(Maps) config string Maps[32];
var config int MapNum;

function string GetNextMap()
{
    local string CurrentMap;
    local int I;

    CurrentMap = GetURLMap();
    // End:0x8A
    if(CurrentMap != "")
    {
        // End:0x37
        if(Right(CurrentMap, 4) ~= ".unr")
        {
            CurrentMap = CurrentMap;            
        }
        else
        {
            CurrentMap = CurrentMap $ ".unr";
        }
        I = 0;
        J0x51:

        // End:0x8A [Loop If]
        if(I < 32)
        {
            // End:0x80
            if(CurrentMap ~= Maps[I])
            {
                MapNum = I;
                // [Explicit Break]
                goto J0x8A;
            }
            I++;
            // [Loop Continue]
            goto J0x51;
        }
    }
    J0x8A:

    MapNum++;
    // End:0xA7
    if(MapNum > (32 - 1))
    {
        MapNum = 0;
    }
    // End:0xC0
    if(Maps[MapNum] == "")
    {
        MapNum = 0;
    }
    SaveConfig();
    return Maps[MapNum];
    return;
}
