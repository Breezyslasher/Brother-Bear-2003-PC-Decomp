class baseWarning extends basePopup
    notplaceable;

var string DisplayText;
var float fFlashTime;
var bool bShow;

function Tick(float fDeltaTime)
{
    super(Actor).Tick(fDeltaTime);
    fFlashTime += fDeltaTime;
    return;
}

function Draw(Canvas Canvas)
{
    local Font saveFont;
    local float fTextHeight, fTextWidth;
    local int t;
    local Texture Background;

    saveFont = Canvas.Font;
    // End:0x24C
    if(bShow)
    {
        // End:0x3C
        if(fFlashTime > byte(1))
        {
            bShow = true;
            fFlashTime = 0.0000000;
        }
        Background = Texture'HGame.Icons.leftPanel';
        Background.Alpha = 0.5000000;
        Background.bTransparent = true;
        Canvas.Font = baseConsole(playerHero.Player.Console).LocalBigFont;
        Canvas.__NFUN_470__(DisplayText, fTextWidth, fTextHeight);
        // End:0x193
        if(fTextWidth > byte(Canvas.SizeX - 32))
        {
            Canvas.Font = baseConsole(playerHero.Player.Console).LocalMedFont;
            Canvas.__NFUN_470__(DisplayText, fTextWidth, fTextHeight);
            // End:0x193
            if(fTextWidth > byte(Canvas.SizeX - 32))
            {
                Canvas.Font = baseConsole(playerHero.Player.Console).LocalSmallFont;
                Canvas.__NFUN_470__(DisplayText, fTextWidth, fTextHeight);
            }
        }
        Canvas.SetPos((byte(Canvas.SizeX / 2) - (fTextWidth / byte(2))) - byte(8), 8.0000000);
        Canvas.__NFUN_466__(Background, fTextWidth + byte(16), fTextHeight + byte(16), 0.0000000, 0.0000000, 1.0000000, 1.0000000);
        Canvas.SetPos(byte(Canvas.SizeX / 2) - (fTextWidth / byte(2)), 16.0000000);
        Canvas.__NFUN_465__(DisplayText, false);        
    }
    else
    {
        // End:0x26E
        if(fFlashTime > 0.5000000)
        {
            bShow = true;
            fFlashTime = 0.0000000;
        }
    }
    Canvas.Font = saveFont;
    return;
}

defaultproperties
{
    DisplayText="WARNING"
    bShow=true
    LifeSpan=0.0000000
}