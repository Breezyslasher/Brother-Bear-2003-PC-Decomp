class CutLogWindow extends UWindowFramedWindow;

function Created()
{
    super.Created();
    bSizable = false;
    bStatusBar = false;
    bLeaveOnscreen = true;
    return;
}

defaultproperties
{
    ClientClass=Class'HGame.CutLogClientWindow'
    WindowTitle="CutScene Log"
}