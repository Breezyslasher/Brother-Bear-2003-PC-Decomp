class Menu extends Actor
    native
    notplaceable;

var Menu ParentMenu;
var int Selection;
var() int MenuLength;
var bool bConfigChanged;
var bool bExitAllMenus;
var PlayerPawn PlayerOwner;
var() localized string HelpMessage[24];
var() localized string MenuList[24];
var() localized string LeftString;
var() localized string RightString;
var() localized string CenterString;
var() localized string EnabledString;
var() localized string DisabledString;
var() localized string MenuTitle;
var() localized string YesString;
var() localized string NoString;

function bool ProcessSelection()
{
    return;
}

function bool ProcessLeft()
{
    return;
}

function bool ProcessRight()
{
    return;
}

function bool ProcessYes()
{
    return;
}

function bool ProcessNo()
{
    return;
}

function SaveConfigs()
{
    return;
}

function PlaySelectSound()
{
    return;
}

function PlayModifySound()
{
    return;
}

function PlayEnterSound()
{
    return;
}

function ProcessMenuInput(coerce string InputString)
{
    return;
}

function ProcessMenuUpdate(coerce string InputString)
{
    return;
}

function ProcessMenuEscape()
{
    return;
}

function ProcessMenuKey(int KeyNo, string KeyName)
{
    return;
}

function MenuTick(float DeltaTime)
{
    return;
}

function MenuInit()
{
    return;
}

function DrawMenu(Canvas Canvas)
{
    return;
}

function ExitAllMenus()
{
    J0x00:
    // End:0x39 [Loop If]
    if(HUD(Owner).MainMenu != none)
    {
        HUD(Owner).MainMenu.ExitMenu();
        // [Loop Continue]
        goto J0x00;
    }
    return;
}

function Menu ExitMenu()
{
    HUD(Owner).MainMenu = ParentMenu;
    // End:0x28
    if(bConfigChanged)
    {
        SaveConfigs();
    }
    // End:0x8D
    if(ParentMenu == none)
    {
        PlayerOwner.bShowMenu = false;
        PlayerOwner.Player.Console.GotoState('None');
        // End:0x8D
        if(bool(Level.NetMode) == bool(NM_Standalone))
        {
            PlayerOwner.SetPause(false);
        }
    }
    Destroy();
    return;
}

function SetFontBrightness(Canvas Canvas, bool bBright)
{
    // End:0x51
    if(bBright)
    {
        Canvas.DrawColor.R = bool(255);
        Canvas.DrawColor.G = bool(255);
        Canvas.DrawColor.B = bool(255);        
    }
    else
    {
        Canvas.DrawColor = Canvas.default.DrawColor;
    }
    return;
}

function MenuProcessInput(byte KeyNum, byte ActionNum)
{
    // End:0x1F
    if(bool(KeyNum) == bool(27))
    {
        PlayEnterSound();
        ExitMenu();
        return;        
    }
    else
    {
        // End:0x53
        if(bool(KeyNum) == bool(38))
        {
            PlaySelectSound();
            Selection--;
            // End:0x50
            if(Selection < 1)
            {
                Selection = MenuLength;
            }            
        }
        else
        {
            // End:0x87
            if(bool(KeyNum) == bool(40))
            {
                PlaySelectSound();
                Selection++;
                // End:0x84
                if(Selection > MenuLength)
                {
                    Selection = 1;
                }                
            }
            else
            {
                // End:0xAF
                if(bool(KeyNum) == bool(13))
                {
                    bConfigChanged = true;
                    // End:0xAC
                    if(ProcessSelection())
                    {
                        PlayEnterSound();
                    }                    
                }
                else
                {
                    // End:0xD7
                    if(bool(KeyNum) == bool(37))
                    {
                        bConfigChanged = true;
                        // End:0xD4
                        if(ProcessLeft())
                        {
                            PlayModifySound();
                        }                        
                    }
                    else
                    {
                        // End:0xFF
                        if(bool(KeyNum) == bool(39))
                        {
                            bConfigChanged = true;
                            // End:0xFC
                            if(ProcessRight())
                            {
                                PlayModifySound();
                            }                            
                        }
                        else
                        {
                            // End:0x12E
                            if(Chr(bool(KeyNum)) ~= Left(YesString, 1))
                            {
                                bConfigChanged = true;
                                // End:0x12B
                                if(ProcessYes())
                                {
                                    PlayModifySound();
                                }                                
                            }
                            else
                            {
                                // End:0x15A
                                if(Chr(bool(KeyNum)) ~= Left(NoString, 1))
                                {
                                    bConfigChanged = true;
                                    // End:0x15A
                                    if(ProcessNo())
                                    {
                                        PlayModifySound();
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    // End:0x169
    if(bExitAllMenus)
    {
        ExitAllMenus();
    }
    return;
}

defaultproperties
{
    Selection=1
    HelpMessage(1)="This menu has not yet been implemented."
    LeftString="Left"
    RightString="Right"
    CenterString="Center"
    EnabledString="Enabled"
    DisabledString="Disabled"
    YesString="yes"
    NoString="no"
    bHidden=true
}