class FESoundBrowser extends baseFEPage;

var bool bAlreadyLoaded;
var FELangGrid langGrid;
var string MasterList[3000];
var string status[3000];
var string MasterText[3000];
var int MasterCount;

function Created()
{
    local int I;
    local Texture tempTexture;
    local float X, Y;

    super(UWindowWindow).Created();
    langGrid = FELangGrid(CreateWindow(Class'HGame.FELangGrid', 10.0000000, 20.0000000, 620.0000000, 398.0000000));
    langGrid.browser = self;
    return;
}

function Paint(Canvas Canvas, float X, float Y)
{
    local float W, H;

    super.Paint(Canvas, X, Y);
    TextSize(Canvas, "Language Browser", W, H);
    Root.SetPosScaled(Canvas, 320.0000000 - (W / byte(2)), 0.0000000);
    Canvas.__NFUN_465__("Language Browser");
    HPHUD(Root.Console.Viewport.Actor.myHUD).managerCutScene.RenderHudItemManager(Canvas, false, true, false);
    return;
}

function LoadDialogKeys()
{
    local string Id, Key;

    MasterCount = 0;
    J0x07:

    // End:0x10A [Loop If]
    if(true)
    {
        Id = "key_" $ string(MasterCount);
        Key = Localize("all", Id, "HPKeys");
        // End:0x53
        if(InStr(Key, "<") > -1)
        {
            return;
        }
        MasterList[MasterCount] = Key;
        MasterText[MasterCount] = Localize("all", MasterList[MasterCount], "HPdialog");
        // End:0xD8
        if(InStr(MasterText[MasterCount], "<") > -1)
        {
            MasterText[MasterCount] = Localize("all", MasterList[MasterCount], "BumpDialog");
        }
        // End:0x100
        if(InStr(MasterText[MasterCount], "<") > -1)
        {
            MasterText[MasterCount] = "";
        }
        MasterCount++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function PreSwitchPage()
{
    local string Text;
    local Sound Sound;
    local int I;

    // End:0x0B
    if(bAlreadyLoaded)
    {
        return;
    }
    bAlreadyLoaded = true;
    LoadDialogKeys();
    I = 0;
    J0x20:

    // End:0xC1 [Loop If]
    if(I < MasterCount)
    {
        Sound = Sound(DynamicLoadObject("ALLDialog." $ MasterList[I], Class'Engine.Sound'));
        // End:0x86
        if(MasterText[I] == "")
        {
            status[I] = "NOTXT";
            // [Explicit Continue]
            goto J0xB7;
        }
        // End:0xA7
        if(Sound == none)
        {
            status[I] = "NOSND";
            // [Explicit Continue]
            goto J0xB7;
        }
        status[I] = "OK";
        J0xB7:

        I++;
        // [Loop Continue]
        goto J0x20;
    }
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local int I;

    // End:0x0D
    if(bool(E) == 2)
    {
    }
    return;
}
