class StatusGroup extends Actor
    abstract
    notplaceable;

const BASE_RESOLUTION_X = 640.0;
const FLY_TO_HUD_CAM_DIST = 150;

enum EEffectType
{
    ET_Fade,                        // 0
    ET_Fly,                         // 1
    ET_Permanent,                   // 2
    ET_Menu                         // 3
};

enum EMenuProps
{
    Menu_Always,                    // 0
    Menu_IfEverHadAny,              // 1
    Menu_IfCurrentlyHaveAny,        // 2
    Menu_Never                      // 3
};

var StatusGroup sgNext;
var StatusItem siList;
var StatusManager smParent;
var float fCurrEffectInTime;
var float fCurrEffectOutTime;
var StatusGroup.EEffectType CurrEffectType;
var bool bDisplayJustFirstItem;
var bool bDisplayHorizontally;
var int nSpaceBetweenIcons;
var float fTotalEffectInTime;
var float fTotalHoldTime;
var float fTotalEffectOutTime;
var StatusGroup.EEffectType GameEffectType;
var bool bDisplayOnMenu;
var StatusGroup.EMenuProps MenuProps;
var bool bNormallyRenderInCutScene;
var bool bCurrRenderInCutScene;

function GetGroupFinalXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, Canvas.SizeX, Canvas.SizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function GetGroupFinalXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    LogInternal("Error:  Derived StatusGroup objects should override GetGroupFinalXY_2");
    nOutX = 0;
    nOutY = 0;
    return;
}

function GetGroupFlyOriginXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    LogInternal("Error:  Derived StatusGroup objects should override GetGroupFlyOriginXY");
    nOutX = 0;
    nOutY = 0;
    return;
}

function SetEffectTypeToPermanent()
{
    CurrEffectType = 2;
    SetTimer(0.0000000, false);
    GotoState('Hold');
    return;
}

function SetEffectTypeToNormal()
{
    CurrEffectType = GameEffectType;
    GotoState('Idle');
    return;
}

function SetCutSceneRenderModeToNormal()
{
    bCurrRenderInCutScene = bNormallyRenderInCutScene;
    return;
}

function SetCutSceneRenderMode(bool bRenderInCutScenes)
{
    bCurrRenderInCutScene = bRenderInCutScenes;
    return;
}

function StatusItem GetStatusItem(Class<StatusItem> classItem)
{
    local StatusItem siLoop;

    // End:0x3A
    if(siList == none)
    {
        siList = __NFUN_278__(classItem);
        // End:0x34
        if(siList != none)
        {
            siList.sgParent = self;
        }
        return siList;
    }
    // End:0xE3
    if(siList != none)
    {
        siLoop = siList;
        J0x50:

        // End:0xE3 [Loop If]
        if(siLoop != none)
        {
            // End:0x79
            if(siLoop.Class == classItem)
            {
                return siLoop;
            }
            // End:0xCC
            if(siLoop.siNext == none)
            {
                siLoop.siNext = __NFUN_278__(classItem);
                siLoop.siNext.sgParent = self;
                return siLoop.siNext;
            }
            siLoop = siLoop.siNext;
            // [Loop Continue]
            goto J0x50;
        }
    }
    LogInternal("Error: StatusGroup::GetStatusItem- should not get to here");
    return none;
    return;
}

function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
{
    local StatusItem siLoop;
    local int nCurrX, nCurrY;
    local bool bFirstIconInList;
    local Color colorSave;
    local float fScaleFactor;
    local bool bIncrementPosition;

    nCurrX = 0;
    nCurrY = 0;
    bFirstIconInList = true;
    fScaleFactor = GetScaleFactor(Canvas.SizeX);
    // End:0x3B
    if(bMenuMode)
    {
        return;
    }
    // End:0x60
    if((!bMenuMode && !bCurrRenderInCutScene) && bFullCutMode)
    {
        return;
    }
    HandleMenuModeSwitching(bMenuMode);
    colorSave = Canvas.DrawColor;
    Canvas.DrawColor = GetDrawColor();
    siLoop = siList;
    J0xA0:

    // End:0x22E [Loop If]
    if(siLoop != none)
    {
        // End:0x217
        if(bMenuMode || !bMenuMode && siLoop.bMenuModeOnly == false)
        {
            // End:0x125
            if(bFirstIconInList == true)
            {
                GetGroupCurrXY(bMenuMode, Canvas, siLoop.GetHudIconUSize(), siLoop.GetHudIconVSize(), nCurrX, nCurrY);
                bFirstIconInList = false;
            }
            // End:0x194
            if((siLoop.nCount > 0) || (siLoop.nCount == 0) && siLoop.bDisplayWhenCountZero == true)
            {
                siLoop.DrawItem(Canvas, nCurrX, nCurrY, fScaleFactor);
                bIncrementPosition = true;                
            }
            else
            {
                bIncrementPosition = siLoop.bIncrementPosWhenCountZero;
            }
            // End:0x20B
            if(bIncrementPosition)
            {
                // End:0x1E5
                if(bDisplayHorizontally)
                {
                    nCurrX += bool(fScaleFactor * byte(siLoop.GetHudIconUSize() + nSpaceBetweenIcons));                    
                }
                else
                {
                    nCurrY += bool(fScaleFactor * byte(siLoop.GetHudIconVSize() + nSpaceBetweenIcons));
                }
            }
            // End:0x217
            if(bDisplayJustFirstItem)
            {
                // [Explicit Break]
                goto J0x22E;
            }
        }
        siLoop = siLoop.siNext;
        // [Loop Continue]
        goto J0xA0;
    }
    J0x22E:

    Canvas.DrawColor = colorSave;
    return;
}

function HandleMenuModeSwitching(bool bMenuMode)
{
    // End:0x28
    if(bMenuMode)
    {
        CurrEffectType = 3;
        // End:0x25
        if(!IsInState('Hold'))
        {
            GotoState('Hold');
        }        
    }
    else
    {
        // End:0x65
        if(bool(CurrEffectType) == bool(3))
        {
            CurrEffectType = GameEffectType;
            // End:0x65
            if(!IsInState('Idle') && bool(CurrEffectType) != bool(2))
            {
                GotoState('Idle');
            }
        }
    }
    return;
}

function GetItemPosition(Class<StatusItem> classItem, bool bMenuMode, out int nOutX, out int nOutY, optional int nCanvasSizeX, optional int nCanvasSizeY)
{
    local StatusItem si, siLoop;
    local bool bFirstInList;
    local float fScaleFactor;

    nOutX = 0;
    nOutY = 0;
    // End:0x2D
    if(nCanvasSizeX == 0)
    {
        nCanvasSizeX = smParent.nCanvasSizeX;
    }
    // End:0x4C
    if(nCanvasSizeY == 0)
    {
        nCanvasSizeY = smParent.nCanvasSizeY;
    }
    bFirstInList = true;
    fScaleFactor = GetScaleFactor(nCanvasSizeX);
    si = GetStatusItem(classItem);
    // End:0xAE
    if(si == none)
    {
        LogInternal("Error:  Could not get StatusItem " $ string(classItem));
    }
    siLoop = siList;
    J0xB9:

    // End:0x1B5 [Loop If]
    if(siLoop != none)
    {
        // End:0x116
        if(bFirstInList == true)
        {
            GetGroupCurrXY_2(bMenuMode, nCanvasSizeX, nCanvasSizeY, siLoop.GetHudIconUSize(), siLoop.GetHudIconVSize(), nOutX, nOutY);
            bFirstInList = false;
        }
        // End:0x13A
        if(siLoop.Class == si.Class)
        {
            // [Explicit Break]
            goto J0x1B5;
        }
        // End:0x16C
        if(bDisplayHorizontally)
        {
            nOutX += bool(fScaleFactor * byte(siLoop.GetHudIconUSize() + nSpaceBetweenIcons));            
        }
        else
        {
            nOutY += bool(fScaleFactor * byte(siLoop.GetHudIconVSize() + nSpaceBetweenIcons));
        }
        // End:0x19E
        if(bDisplayJustFirstItem)
        {
            // [Explicit Break]
            goto J0x1B5;
        }
        siLoop = siLoop.siNext;
        // [Loop Continue]
        goto J0xB9;
    }
    J0x1B5:

    return;
}

function Vector GetItemLocation(Class<StatusItem> classItem, bool bMenuMode, optional bool bUpperLeft)
{
    local int nHudX, nHudY;
    local Vector vectReturn, ScreenPos;
    local Hero playerHero;
    local StatusItem si;

    playerHero = smParent.playerHero;
    GetItemPosition(classItem, bMenuMode, nHudX, nHudY);
    // End:0x7F
    if(!bUpperLeft)
    {
        si = GetStatusItem(classItem);
        nHudX += (si.GetHudIconUSize() / 4);
        nHudY += (si.GetHudIconVSize() / 4);
    }
    ScreenPos.X = byte(nHudX);
    ScreenPos.Y = byte(nHudY);
    ScreenPos.Z = 1.0000000;
    vectReturn = NewScreenToWorld(ScreenPos, byte(smParent.nCanvasSizeX), byte(smParent.nCanvasSizeY), playerHero.FovAngle, playerHero.Cam.Location, playerHero.Cam.Rotation);
    return vectReturn;
    return;
}

function Color GetDrawColor()
{
    local Color colorReturn;
    local int nFadeValue;

    nFadeValue = GetFadeValue();
    colorReturn.R = bool(nFadeValue);
    colorReturn.G = bool(nFadeValue);
    colorReturn.B = bool(nFadeValue);
    return colorReturn;
    return;
}

function GetGroupCurrXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nX, out int nY)
{
    GetGroupFinalXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nX, nY);
    return;
}

function GetGroupCurrXY_2(bool bMenuMode, int nCanvasSizeX, int nCanvasSizeY, int nIconWidth, int nIconHeight, out int nOutX, out int nOutY)
{
    GetGroupFinalXY_2(bMenuMode, nCanvasSizeX, nCanvasSizeY, nIconWidth, nIconHeight, nOutX, nOutY);
    return;
}

function int GetFadeValue()
{
    return 255;
    return;
}

function bool IncrementCount(Class<StatusItem> classItem, int nNum)
{
    local StatusItem siUpdate;

    siUpdate = GetStatusItem(classItem);
    // End:0x38
    if(siUpdate != none)
    {
        siUpdate.IncrementCount(nNum);
        OnCountIncremented();
        return true;
    }
    return false;
    return;
}

function bool IncrementCountPotential(Class<StatusItem> classItem, int nNum)
{
    local StatusItem siUpdate;

    siUpdate = GetStatusItem(classItem);
    // End:0x38
    if(siUpdate != none)
    {
        siUpdate.IncrementCountPotential(nNum);
        OnCountIncremented();
        return true;
    }
    return false;
    return;
}

function OnCountIncremented()
{
    return;
}

function float GetTimeRatio(float fCurrTime, float fTotalTime)
{
    // End:0x18
    if(fTotalTime < fCurrTime)
    {
        return 1.0000000;        
    }
    else
    {
        return (fTotalTime - fCurrTime) / fTotalTime;
    }
    return;
}

function int CalcFadeValue(bool bIn, float fCurrTime, float fTotalTime)
{
    local float fFadeRatio;
    local int nFadeValue;

    fFadeRatio = GetTimeRatio(fCurrTime, fTotalTime);
    // End:0x8C
    if(bIn == true)
    {
        nFadeValue = bool(byte(127) + (byte(128) * fFadeRatio));
        // End:0x89
        if(Clamp(nFadeValue, 127, 255) != nFadeValue)
        {
            LogInternal("Error:  Error in fade value calculation");
            nFadeValue = Clamp(nFadeValue, 127, 255);
        }        
    }
    else
    {
        nFadeValue = bool(byte(255) - (byte(128) * fFadeRatio));
        // End:0xF8
        if(Clamp(nFadeValue, 127, 255) != nFadeValue)
        {
            LogInternal("Error:  Fade value should never be under 127");
            nFadeValue = Clamp(nFadeValue, 127, 255);
        }
    }
    return nFadeValue;
    return;
}

function CalcFlyXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, bool bFlyIn, float fCurrTime, float fTotalTime, out int nX, out int nY)
{
    local float fFlyRatio;
    local int nFinalX, nFinalY, nOriginFlyX, nOriginFlyY, nOffsetX, nOffsetY;

    local bool bFlyOriginFromTop, bFlyOriginFromLeft;

    GetGroupFinalXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nFinalX, nFinalY);
    GetGroupFlyOriginXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nOriginFlyX, nOriginFlyY);
    fFlyRatio = GetTimeRatio(fCurrTime, fTotalTime);
    bFlyOriginFromTop = nFinalY > nOriginFlyY;
    bFlyOriginFromLeft = nFinalX > nOriginFlyX;
    // End:0xDD
    if(bFlyOriginFromTop)
    {
        nOffsetY = bool(byte(nFinalY - nOriginFlyY) * fFlyRatio);
        // End:0xC8
        if(bFlyIn)
        {
            nY = nOriginFlyY + nOffsetY;            
        }
        else
        {
            nY = nFinalY - nOffsetY;
        }        
    }
    else
    {
        nOffsetY = bool(byte(nOriginFlyY - nFinalY) * fFlyRatio);
        // End:0x116
        if(bFlyIn)
        {
            nY = nOriginFlyY - nOffsetY;            
        }
        else
        {
            nY = nFinalY + nOffsetY;
        }
    }
    // End:0x17F
    if(bFlyOriginFromLeft)
    {
        nOffsetX = bool(byte(nFinalX - nOriginFlyX) * fFlyRatio);
        // End:0x16A
        if(bFlyIn)
        {
            nX = nOriginFlyX + nOffsetX;            
        }
        else
        {
            nX = nFinalX - nOffsetX;
        }        
    }
    else
    {
        nOffsetX = bool(byte(nOriginFlyX - nFinalX) * fFlyRatio);
        // End:0x1B8
        if(bFlyIn)
        {
            nX = nOriginFlyX - nOffsetX;            
        }
        else
        {
            nX = nFinalX + nOffsetX;
        }
    }
    return;
}

function float GetScaleFactor(int nCanvasSizeX)
{
    local float fScale;

    fScale = byte(nCanvasSizeX) / 640.0000000;
    return fScale;
    return;
}

event PreBeginPlay()
{
    CurrEffectType = GameEffectType;
    return;
}

auto state Idle
{
    function OnCountIncremented()
    {
        // End:0x28
        if((bool(CurrEffectType) == bool(2)) || bool(CurrEffectType) == bool(3))
        {
            GotoState('Hold');            
        }
        else
        {
            GotoState('EffectIn');
        }
        return;
    }

    function RenderHudItemManager(Canvas Canvas, bool bMenuMode, bool bFullCutMode, bool bHalfCutMode)
    {
        // End:0x15
        if(bDisplayOnMenu)
        {
            HandleMenuModeSwitching(bMenuMode);
        }
        return;
    }

    function BeginState()
    {
        // End:0x25
        if((bool(CurrEffectType) == bool(2)) || bool(CurrEffectType) == bool(3))
        {
            GotoState('Hold');
        }
        return;
    }
    stop;
}

state EffectIn
{
    event Tick(float fDeltaTime)
    {
        // End:0x38
        if(fCurrEffectInTime > 0.0000000)
        {
            fCurrEffectInTime -= fDeltaTime;
            // End:0x35
            if(fCurrEffectInTime < 0.0000000)
            {
                fCurrEffectInTime = 0.0000000;
            }            
        }
        else
        {
            GotoState('Hold');
        }
        return;
    }

    function int GetFadeValue()
    {
        local float fFadeRatio;
        local int nFadeValue, nFadeStart;

        // End:0x23
        if(bool(CurrEffectType) == bool(0))
        {
            return CalcFadeValue(true, fCurrEffectInTime, fTotalEffectInTime);            
        }
        else
        {
            return 255;
        }
        return;
    }

    function GetGroupCurrXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nX, out int nY)
    {
        // End:0x41
        if(bool(CurrEffectType) == bool(1))
        {
            CalcFlyXY(bMenuMode, Canvas, nIconWidth, nIconHeight, true, fCurrEffectInTime, fTotalEffectInTime, nX, nY);            
        }
        else
        {
            GetGroupFinalXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nX, nY);
        }
        return;
    }

    function BeginState()
    {
        fCurrEffectInTime = fTotalEffectInTime;
        return;
    }
    stop;
}

state Hold
{
    event Timer()
    {
        SetTimer(0.0000000, false);
        GotoState('EffectOut');
        return;
    }

    function OnCountIncremented()
    {
        // End:0x30
        if((bool(CurrEffectType) != bool(2)) || bool(CurrEffectType) == bool(3))
        {
            SetTimer(0.0000000, false);
            SetTimer(fTotalHoldTime, false);
        }
        return;
    }

    function BeginState()
    {
        // End:0x27
        if((bool(CurrEffectType) != bool(2)) || bool(CurrEffectType) == bool(3))
        {
            SetTimer(fTotalHoldTime, false);
        }
        return;
    }
    stop;
}

state EffectOut
{
    event Tick(float fDeltaTime)
    {
        // End:0x38
        if(fCurrEffectOutTime > 0.0000000)
        {
            fCurrEffectOutTime -= fDeltaTime;
            // End:0x35
            if(fCurrEffectOutTime < 0.0000000)
            {
                fCurrEffectOutTime = 0.0000000;
            }            
        }
        else
        {
            GotoState('Idle');
        }
        return;
    }

    function OnCountIncremented()
    {
        // End:0x25
        if((bool(CurrEffectType) != bool(2)) || bool(CurrEffectType) == bool(3))
        {
            GotoState('Hold');
        }
        return;
    }

    function int GetFadeValue()
    {
        local float fFadeRatio;
        local int nFadeValue, nFadeStart;

        // End:0x23
        if(bool(CurrEffectType) == bool(0))
        {
            return CalcFadeValue(false, fCurrEffectOutTime, fTotalEffectOutTime);            
        }
        else
        {
            return 255;
        }
        return;
    }

    function GetGroupCurrXY(bool bMenuMode, Canvas Canvas, int nIconWidth, int nIconHeight, out int nX, out int nY)
    {
        // End:0x41
        if(bool(CurrEffectType) == bool(1))
        {
            CalcFlyXY(bMenuMode, Canvas, nIconWidth, nIconHeight, false, fCurrEffectOutTime, fTotalEffectOutTime, nX, nY);            
        }
        else
        {
            GetGroupFinalXY(bMenuMode, Canvas, nIconWidth, nIconHeight, nX, nY);
        }
        return;
    }

    function BeginState()
    {
        fCurrEffectOutTime = fTotalEffectOutTime;
        return;
    }
    stop;
}

defaultproperties
{
    bDisplayHorizontally=true
    nSpaceBetweenIcons=4
    bHidden=true
    DrawType=0
}