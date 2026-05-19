class HPCreditsControl extends UWindowDialogControl;

var float _StartTime;
var int _FirstVisibleCreditIdx;
var float _FirstVisibleCreditYDelta;

function Created()
{
    super.Created();
    _StartTime = -1.0000000;
    bAlwaysOnTop = true;
    return;
}

function Reset()
{
    _StartTime = -1.0000000;
    return;
}

function Paint(Canvas C, float MouseX, float MouseY)
{
    local float LineWidth, LineHeight, Y, YDelta;
    local int idx;
    local bool bDone;
    local int FontIdx;
    local string S;

    // End:0x36
    if(_StartTime < 0.0000000)
    {
        _StartTime = GetLevel().TimeSeconds;
        _FirstVisibleCreditIdx = 0;
        _FirstVisibleCreditYDelta = 0.0000000;
    }
    C.DrawColor = TextColor;
    Y = WinHeight - ((GetLevel().TimeSeconds - _StartTime) * 30.0000000);
    YDelta = _FirstVisibleCreditYDelta;
    idx = _FirstVisibleCreditIdx;
    bDone = false;
    J0x92:

    // End:0x227 [Loop If]
    if(!bDone)
    {
        C.Font = Root.Fonts[2];
        S = Localize("all", "Line" $ string(idx), "Credits");
        // End:0x159
        if(Left(S, 1) == "/")
        {
            // End:0x119
            if(Mid(S, 1, 1) ~= "Q")
            {
                bDone = true;
                S = "";                
            }
            else
            {
                // End:0x159
                if(Mid(S, 1, 1) ~= "B")
                {
                    C.Font = Root.Fonts[3];
                    S = Mid(S, 2);
                }
            }
        }
        // End:0x1AF
        if(S != "")
        {
            TextSize(C, S, LineWidth, LineHeight);
            ClipText(C, (WinWidth - LineWidth) / byte(2), Y + YDelta, S);            
        }
        else
        {
            TextSize(C, "A", LineWidth, LineHeight);
        }
        YDelta += LineHeight;
        idx++;
        // End:0x206
        if((Y + YDelta) < 0.0000000)
        {
            _FirstVisibleCreditIdx = idx;
            _FirstVisibleCreditYDelta = YDelta;
        }
        // End:0x224
        if((Y + YDelta) > WinHeight)
        {
            bDone = true;
        }
        // [Loop Continue]
        goto J0x92;
    }
    // End:0x248
    if((Y + YDelta) < 0.0000000)
    {
        _StartTime = -1.0000000;
    }
    return;
}

defaultproperties
{
    TextColor=(R=255,G=255,B=255,A=0)
}