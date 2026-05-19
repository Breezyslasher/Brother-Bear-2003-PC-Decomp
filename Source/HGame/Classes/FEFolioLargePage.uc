class FEFolioLargePage extends baseFEPage;

const nLARGE_TOTEM_X = 50;
const nLARGE_TOTEM_Y = 100;
const nTOTEM_TEXT_X = 300;
const nTOTEM_TEXT_Y = 150;
const nTOTEM_TEXT_W = 250;
const nTOTEM_TEXT_H = 300;

var Texture textureCurrLargeTotem;
var UWindowWrappedTextArea ctlText;
var Sound descSound;

function Created()
{
    ctlText = UWindowWrappedTextArea(CreateControl(Class'UWindow.UWindowWrappedTextArea', 300.0000000, 150.0000000, 250.0000000, 300.0000000));
    ctlText.TextColor.R = 217;
    ctlText.TextColor.G = 209;
    ctlText.TextColor.B = 182;
    ctlText.Align = 0;
    CreateBackPageButton(537, 390);
    super(UWindowWindow).Created();
    return;
}

function SetTotemText(Class<SpiritTotemIcon> classST)
{
    local string strDescId, strTotemName, strCurrDesc;

    strTotemName = "Bears_Interface.Folio." $ classST.default.nameTextureBig;
    textureCurrLargeTotem = Texture(DynamicLoadObject(strTotemName, Class'Engine.Texture'));
    strDescId = classST.default.strDescriptionId;
    // End:0x74
    if(strDescId == "")
    {
        strCurrDesc = "";        
    }
    else
    {
        strCurrDesc = GetLocalFEString(strDescId);
    }
    ctlText.Clear();
    ctlText.AddText(strCurrDesc);
    descSound = Sound(DynamicLoadObject(classST.default.descriptionSound, Class'Engine.Sound'));
    // End:0xEB
    if(descSound != none)
    {
        GetPlayerOwner().__NFUN_264__(descSound, 6);
    }
    return;
}

function UpdateDisplayDetails()
{
    local StatusGroupSpiritTotems sgTotems;
    local StatusItemSpiritTotems siTotems;
    local Class<Actor> classST;
    local int nTotemId;
    local Hero playerHero;

    playerHero = Hero(Root.Console.Viewport.Actor);
    sgTotems = StatusGroupSpiritTotems(playerHero.managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
    siTotems = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
    nTotemId = FEBook(book).iSelectedTotemID;
    classST = siTotems.GetTotemClassFromId(nTotemId);
    SetTotemText(Class<SpiritTotemIcon>(classST));
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    // End:0x32
    if((bool(E) == 2) && C == BackPageButton)
    {
        FEBook(book).DoEscapeFromPage();
    }
    super.Notify(C, E);
    return;
}

function AfterPaint(Canvas Canvas, float X, float Y)
{
    super.AfterPaint(Canvas, X, Y);
    PaintLargeTotem(Canvas);
    return;
}

function PaintLargeTotem(Canvas Canvas)
{
    local int nLargeTotemX, nLargeTotemY;
    local float MouseX, MouseY, offX, offY, fScaleFactor;

    fScaleFactor = byte(Canvas.SizeX) / WinWidth;
    // End:0xA5
    if(byte(Canvas.SizeX) > WinWidth)
    {
        nLargeTotemX = bool(byte(25) * fScaleFactor);
        nLargeTotemY = (Canvas.SizeY / 2) - textureCurrLargeTotem.VSize;
        Canvas.SetPos(byte(nLargeTotemX), byte(nLargeTotemY));
        Canvas.DrawIcon(textureCurrLargeTotem, 1.0000000);        
    }
    else
    {
        Canvas.SetPos(50.0000000 * fScaleFactor, 100.0000000 * fScaleFactor);
        Canvas.DrawIcon(textureCurrLargeTotem, fScaleFactor);
    }
    return;
}

function PreSwitchPage()
{
    UpdateDisplayDetails();
    super.PreSwitchPage();
    return;
}

function PreExitPage()
{
    // End:0x26
    if(descSound != none)
    {
        GetPlayerOwner().__NFUN_568__(descSound, 6);
        descSound = none;
    }
    return;
}
