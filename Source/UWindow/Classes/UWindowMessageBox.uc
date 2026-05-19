class UWindowMessageBox extends UWindowFramedWindow;

var UWindowBase.MessageBoxResult Result;
var float TimeOutTime;
var int TimeOut;
var bool bSetupSize;
var int FrameCount;

function SetupMessageBox(string Title, string Message, UWindowBase.MessageBoxButtons Buttons, UWindowBase.MessageBoxResult InESCResult, optional UWindowBase.MessageBoxResult InEnterResult, optional int InTimeOut)
{
    WindowTitle = Title;
    UWindowMessageBoxCW(ClientArea).SetupMessageBoxClient(Message, Buttons, InEnterResult);
    Result = InESCResult;
    TimeOutTime = 0.0000000;
    TimeOut = InTimeOut;
    FrameCount = 0;
    return;
}

function BeforePaint(Canvas C, float X, float Y)
{
    local Region R;

    // End:0xB5
    if(!bSetupSize)
    {
        SetSize(200.0000000, WinHeight);
        R = LookAndFeel.FW_GetClientArea(self);
        SetSize(200.0000000, (WinHeight - byte(R.H)) + UWindowMessageBoxCW(ClientArea).GetHeight(C));
        WinLeft = byte(bool((Root.WinWidth - WinWidth) / byte(2)));
        WinTop = byte(bool((Root.WinHeight - WinHeight) / byte(2)));
        bSetupSize = true;
    }
    super.BeforePaint(C, X, Y);
    return;
}

function AfterPaint(Canvas C, float X, float Y)
{
    super(UWindowWindow).AfterPaint(C, X, Y);
    // End:0x57
    if(TimeOut != 0)
    {
        FrameCount++;
        // End:0x57
        if(FrameCount >= 5)
        {
            TimeOutTime = GetEntryLevel().TimeSeconds + byte(TimeOut);
            TimeOut = 0;
        }
    }
    // End:0x8F
    if((TimeOutTime != byte(0)) && GetEntryLevel().TimeSeconds > TimeOutTime)
    {
        TimeOutTime = 0.0000000;
        Close();
    }
    return;
}

function Close(optional bool bByParent)
{
    super(UWindowWindow).Close(bByParent);
    OwnerWindow.MessageBoxDone(self, Result);
    return;
}

defaultproperties
{
    ClientClass=Class'UWindow.UWindowMessageBoxCW'
}