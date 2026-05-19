class CutScriptDisk extends CutScript
    placeable;

var string lineArray[4096];
var int curScriptLine;

function bool GetNextLine(out string Line)
{
    local int xx;

    Line = lineArray[curScriptLine];
    curScriptLine++;
    // End:0x26
    if(Line == "")
    {
        return false;
    }
    return true;
    return;
}

function load(string threadName, string Filename)
{
    local int I;
    local string Line;

    I = 0;
    J0x07:

    // End:0x7C [Loop If]
    if(I < 9999)
    {
        Line = Localize(threadName, "line_" $ string(I), Filename);
        // End:0x61
        if((Line == "") || InStr(Line, "<?") > -1)
        {
            // [Explicit Break]
            goto J0x7C;
        }
        lineArray[I] = Line;
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    J0x7C:

    return;
}
