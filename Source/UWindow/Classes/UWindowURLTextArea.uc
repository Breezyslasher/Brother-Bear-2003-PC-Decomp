class UWindowURLTextArea extends UWindowDynamicTextArea
    config;

var bool bReleased;

function BeforePaint(Canvas C, float X, float Y)
{
    super.BeforePaint(C, X, Y);
    Cursor = Root.NormalCursor;
    return;
}

function Paint(Canvas C, float X, float Y)
{
    super.Paint(C, X, Y);
    bReleased = false;
    return;
}

function TextAreaClipText(Canvas C, float DrawX, float DrawY, coerce string S, optional bool bCheckHotKey)
{
    local float X, Y, W, H, ClickX, ClickY;

    local string Text, NextBlock;
    local byte bLink;
    local bool bOverLink;

    Text = S;
    X = DrawX;
    Y = DrawY;
    J0x21:

    // End:0x3F5 [Loop If]
    if(Text != "")
    {
        ProcessText(C, Text, NextBlock, W, H, bLink);
        // End:0xA3
        if(bool(bLink) != 0)
        {
            C.DrawColor.R = 0;
            C.DrawColor.G = 0;
            C.DrawColor.B = bool(255);            
        }
        else
        {
            C.DrawColor.R = bool(255);
            C.DrawColor.G = bool(255);
            C.DrawColor.B = bool(255);
        }
        GetMouseXY(ClickX, ClickY);
        bOverLink = ((((bool(bLink) != 0) && DrawX < ClickX) && (DrawX + W) > ClickX) && DrawY < ClickY) && (DrawY + H) > ClickY;
        // End:0x177
        if(bOverLink)
        {
            Cursor = Root.HandCursor;
        }
        // End:0x391
        if(bOverLink && bMouseDown || bReleased)
        {
            // End:0x33D
            if(bReleased)
            {
                LogInternal(("Clicked URL: >>" $ NextBlock) $ "<<");
                // End:0x1F6
                if(Left(NextBlock, 7) ~= "http://")
                {
                    GetPlayerOwner().ConsoleCommand("start " $ NextBlock);
                }
                // End:0x22C
                if(Left(NextBlock, 6) ~= "ftp://")
                {
                    GetPlayerOwner().ConsoleCommand("start " $ NextBlock);
                }
                // End:0x265
                if(Left(NextBlock, 9) ~= "telnet://")
                {
                    GetPlayerOwner().ConsoleCommand("start " $ NextBlock);
                }
                // End:0x29E
                if(Left(NextBlock, 9) ~= "gopher://")
                {
                    GetPlayerOwner().ConsoleCommand("start " $ NextBlock);
                }
                // End:0x2D9
                if(Left(NextBlock, 4) ~= "www.")
                {
                    GetPlayerOwner().ConsoleCommand("start http://" $ NextBlock);
                }
                // End:0x316
                if(Left(NextBlock, 4) ~= "ftp.")
                {
                    GetPlayerOwner().ConsoleCommand("start ftp://" $ NextBlock);                    
                }
                else
                {
                    // End:0x33A
                    if(Left(NextBlock, 9) ~= "unreal://")
                    {
                        LaunchUnrealURL(NextBlock);
                    }
                }                
            }
            else
            {
                C.DrawColor.R = bool(255);
                C.DrawColor.G = 0;
                C.DrawColor.B = 0;
            }
            // End:0x391
            if(bReleased)
            {
                bReleased = false;
            }
        }
        // End:0x3CC
        if(bool(bLink) != 0)
        {
            DrawStretchedTexture(C, DrawX, (DrawY + H) - byte(1), W, 1.0000000, Texture'UWindow.WhiteTexture');
        }
        ClipText(C, DrawX, DrawY, NextBlock);
        DrawX += W;
        // [Loop Continue]
        goto J0x21;
    }
    return;
}

function LaunchUnrealURL(string URL)
{
    GetPlayerOwner().ClientTravel(URL, 0, false);
    return;
}

function Click(float X, float Y)
{
    super(UWindowWindow).Click(X, Y);
    bReleased = true;
    return;
}

function ProcessText(Canvas C, out string Text, out string NextBlock, out float W, out float H, out byte bLink)
{
    local int I, J;
    local string temp;

    I = InStr(Text, "http://");
    J = InStr(Text, "www.");
    // End:0x5E
    if((I == -1) || J == -1)
    {
        I = Max(I, J);        
    }
    else
    {
        I = Min(I, J);
    }
    J = InStr(Text, "unreal://");
    // End:0xBD
    if((I == -1) || J == -1)
    {
        I = Max(I, J);        
    }
    else
    {
        I = Min(I, J);
    }
    J = InStr(Text, "ftp://");
    // End:0x119
    if((I == -1) || J == -1)
    {
        I = Max(I, J);        
    }
    else
    {
        I = Min(I, J);
    }
    J = InStr(Text, "ftp.");
    // End:0x173
    if((I == -1) || J == -1)
    {
        I = Max(I, J);        
    }
    else
    {
        I = Min(I, J);
    }
    J = InStr(Text, "telnet://");
    // End:0x1D2
    if((I == -1) || J == -1)
    {
        I = Max(I, J);        
    }
    else
    {
        I = Min(I, J);
    }
    J = InStr(Text, "gopher://");
    // End:0x231
    if((I == -1) || J == -1)
    {
        I = Max(I, J);        
    }
    else
    {
        I = Min(I, J);
    }
    bLink = 0;
    // End:0x270
    if(I == -1)
    {
        NextBlock = Text;
        Text = "";        
    }
    else
    {
        // End:0x2DF
        if(I == 0)
        {
            bLink = 1;
            I = InStr(Text, " ");
            // End:0x2B8
            if(I == -1)
            {
                NextBlock = Text;
                Text = "";                
            }
            else
            {
                NextBlock = Left(Text, I);
                Text = Mid(Text, I);
            }            
        }
        else
        {
            NextBlock = Left(Text, I);
            Text = Mid(Text, I);
        }
    }
    TextAreaTextSize(C, NextBlock, W, H);
    return;
}

defaultproperties
{
    bIgnoreLDoubleClick=true
}