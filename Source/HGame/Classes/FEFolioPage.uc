class FEFolioPage extends baseFEPage;

var int HaveTotem[6];
var UWindowButton TotemBut[6];

function Created()
{
    local int I;

    TotemBut[0] = UWindowButton(CreateWindow(Class'UWindow.UWindowButton', 50.0000000, 0.0000000, 150.0000000, 200.0000000));
    TotemBut[1] = UWindowButton(CreateWindow(Class'UWindow.UWindowButton', 250.0000000, 0.0000000, 150.0000000, 200.0000000));
    TotemBut[2] = UWindowButton(CreateWindow(Class'UWindow.UWindowButton', 425.0000000, 0.0000000, 150.0000000, 200.0000000));
    TotemBut[3] = UWindowButton(CreateWindow(Class'UWindow.UWindowButton', 50.0000000, 200.0000000, 150.0000000, 200.0000000));
    TotemBut[4] = UWindowButton(CreateWindow(Class'UWindow.UWindowButton', 250.0000000, 200.0000000, 150.0000000, 200.0000000));
    TotemBut[5] = UWindowButton(CreateWindow(Class'UWindow.UWindowButton', 425.0000000, 200.0000000, 150.0000000, 200.0000000));
    I = 0;
    J0x113:

    // End:0x13F [Loop If]
    if(I != 6)
    {
        TotemBut[I].Register(self);
        ++I;
        // [Loop Continue]
        goto J0x113;
    }
    CreateBackPageButton(537, 390);
    super(UWindowWindow).Created();
    return;
}

function UpdateDisplayDetails()
{
    local int I;
    local StatusGroupSpiritTotems sgTotems;
    local StatusItemSpiritTotems siTotems;
    local Class<Actor> classST;
    local int nTotemId;
    local string texName, texNameRO, texNameMissing, ttString;
    local Hero playerHero;

    playerHero = Hero(Root.Console.Viewport.Actor);
    sgTotems = StatusGroupSpiritTotems(playerHero.managerStatus.GetStatusGroup(Class'HGame.StatusGroupSpiritTotems'));
    siTotems = StatusItemSpiritTotems(sgTotems.GetStatusItem(Class'HGame.StatusItemSpiritTotems'));
    I = 0;
    J0x79:

    // End:0xB2 [Loop If]
    if(I < 6)
    {
        HaveTotem[I] = siTotems.IsPickedUp(I + 1);
        I++;
        // [Loop Continue]
        goto J0x79;
    }
    I = 0;
    J0xB9:

    // End:0x2ED [Loop If]
    if(I < 6)
    {
        nTotemId = I + 1;
        classST = siTotems.GetTotemClassFromId(nTotemId);
        // End:0x21D
        if(HaveTotem[I] != 0)
        {
            ttString = Class<SpiritTotemIcon>(classST).default.strToolTip;
            texName = "Bears_Interface.Folio." $ Class<SpiritTotemIcon>(classST).default.nameTextureSmall;
            texNameRO = "Bears_Interface.Folio." $ Class<SpiritTotemIcon>(classST).default.nameHighlightSmall;
            TotemBut[I].UpTexture = Texture(DynamicLoadObject(texName, Class'Engine.Texture'));
            TotemBut[I].OverTexture = Texture(DynamicLoadObject(texNameRO, Class'Engine.Texture'));
            TotemBut[I].DownTexture = TotemBut[I].UpTexture;
            TotemBut[I].ToolTipString = GetLocalFEString(ttString);
            // [Explicit Continue]
            goto J0x2E3;
        }
        texNameMissing = "Bears_Interface.Folio." $ Class<SpiritTotemIcon>(classST).default.nameTextureMissing;
        TotemBut[I].UpTexture = Texture(DynamicLoadObject(texNameMissing, Class'Engine.Texture'));
        TotemBut[I].DownTexture = TotemBut[I].UpTexture;
        TotemBut[I].OverTexture = TotemBut[I].UpTexture;
        TotemBut[I].ToolTipString = "";
        J0x2E3:

        I++;
        // [Loop Continue]
        goto J0xB9;
    }
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    local int I;

    // End:0xBB
    if(bool(E) == 2)
    {
        switch(C)
        {
            // End:0x33
            case BackPageButton:
                FEBook(book).DoEscapeFromPage();
                // End:0xBB
                break;
            // End:0xFFFF
            default:
                I = 0;
                J0x3D:

                // End:0xB8 [Loop If]
                if(I != 6)
                {
                    // End:0xAE
                    if(TotemBut[I] == C)
                    {
                        // End:0xAB
                        if(HaveTotem[I] != 0)
                        {
                            FEBook(book).iSelectedTotemID = I + 1;
                            FEBook(book).ChangePageNamed("FOLIOLARGE");
                        }
                        // [Explicit Break]
                        goto J0xB8;
                    }
                    ++I;
                    // [Loop Continue]
                    goto J0x3D;
                }
                J0xB8:

                // End:0xBB
                break;
                break;
        }
    }
    super.Notify(C, E);
    return;
}

function PreSwitchPage()
{
    UpdateDisplayDetails();
    super.PreSwitchPage();
    return;
}
