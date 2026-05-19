class ShortCutButton extends UWindowButton;

var string strText;

function Created()
{
    super.Created();
    UpTexture = Texture'HGame.Icons.ButtonUpTexture';
    DownTexture = Texture'HGame.Icons.ButtonDownTexture';
    OverTexture = Texture'HGame.Icons.ButtonUpTexture';
    strText = "NOSTR";
    return;
}

function SetText(string NewText)
{
    strText = NewText;
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    super.Paint(Canvas, X, Y);
    Canvas.DrawColor.R = 0;
    Canvas.DrawColor.G = 0;
    Canvas.DrawColor.B = 0;
    ClipText(Canvas, 4.0000000, 4.0000000, strText);
    return;
}
