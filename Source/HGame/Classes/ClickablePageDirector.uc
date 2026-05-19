class ClickablePageDirector extends HPawn
    config;

var() bool bActive;
var() bool bStoryBook;
var() float fClickDistance;
var() Class<ParticleFX> HiliteParticleClass[2];
var int PageIndex;
var Actor FocusedActor;
var Vector FocusedHitLocation;
var Vector FocusedHitNormal;
var bool bEverythingDisabled;
var Cursor GameCursor;
var bool bUse2DCursor;

function ClearAllClickableActors()
{
    local Actor A;

    // End:0x40
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0x3F
        if((IsClickableActor(A)) && A != FocusedActor)
        {
            RemoveHiliteParticleFX(A, 1.0000000);
        }        
    }    
    return;
}

function AddHiliteParticleFX(Actor A)
{
    // End:0x10
    if(HiliteParticleFXIsOn(A))
    {
        return;
    }
    HPawn(A).attachedParticleClass[0] = HiliteParticleClass[0];
    HPawn(A).attachedParticleClass[1] = HiliteParticleClass[1];
    HPawn(A).CreateAttachedParticleFX();
    return;
}

function RemoveHiliteParticleFX(Actor A, float Time)
{
    HPawn(A).killAttachedParticleFX(Time);
    HPawn(A).attachedParticleClass[0] = none;
    HPawn(A).attachedParticleClass[1] = none;
    return;
}

function bool HiliteParticleFXIsOn(Actor A)
{
    // End:0x1D
    if(HPawn(A).attachedParticleClass[0] != none)
    {
        return true;
    }
    // End:0x3A
    if(HPawn(A).attachedParticleClass[1] != none)
    {
        return true;
    }
    return false;
    return;
}

function PostBeginPlay()
{
    super.PostBeginPlay();
    // End:0x1E
    if(!bActive && bStoryBook)
    {
        return;
    }
    // End:0x38
    if(bStoryBook)
    {
        playerHero.bHidden = true;
    }
    // End:0x4C
    foreach AllActors(Class'HGame.Cursor', GameCursor)
    {
        // End:0x4C
        break;        
    }    
    // End:0x96
    if(GameCursor == none)
    {
        GameCursor = __NFUN_278__(Class'HGame.Cursor',,, Vec(77.0000000, 77.0000000, 77.0000000));
        GameCursor.bUse2DCursor = bUse2DCursor;        
    }
    else
    {
        bUse2DCursor = GameCursor.bUse2DCursor;
    }
    return;
}

function bool OnMouseClick()
{
    // End:0x23
    if(FocusedActor == playerHero.Level)
    {
        OnClickLevel();
        return true;        
    }
    else
    {
        // End:0x51
        if((FocusedActor != none) && !HPawn(FocusedActor).bClickableClicked)
        {
            OnClickFocusedActor();
            return true;
        }
    }
    return false;
    return;
}

function OnClickLevel()
{
    GameCursor.OnClickLevel();
    SpawnDecal();
    return;
}

function OnClickFocusedActor()
{
    GameCursor.OnClickFocusedActor();
    HPawn(FocusedActor).bClickableClicked = true;
    return;
}

function ClearMouseRollover()
{
    GameCursor.ClearMouseRollover();
    ClearAllClickableActors();
    return;
}

function OnRolloverFocusedActor()
{
    GameCursor.OnRolloverFocusedActor();
    AddHiliteParticleFX(FocusedActor);
    return;
}

function Texture GetCursorTexture()
{
    // End:0x1B
    if(GameCursor != none)
    {
        return GameCursor.GetCurrentTexture();
    }
    return none;
    return;
}

function float GetCursorScale()
{
    // End:0x1B
    if(GameCursor != none)
    {
        return GameCursor.GetScale();
    }
    return 1.0000000;
    return;
}

function SpawnDecal()
{
    __NFUN_278__(Class'HGame.HPDecal',,, FocusedHitLocation, Rotator(FocusedHitNormal));
    return;
}

function DisableEverything()
{
    GameCursor.DisableEverything();
    ClearMouseRollover();
    RemoveHiliteParticleFX(FocusedActor, 0.0000000);
    bEverythingDisabled = true;
    return;
}

function EnableEverything()
{
    GameCursor.EnableEverything();
    bEverythingDisabled = false;
    return;
}

function bool WaitTillCanClick()
{
    // End:0x14
    if(playerHero.bIsCaptured)
    {
        return true;
    }
    // End:0x28
    if(GameCursor.IsDisabled())
    {
        return true;
    }
    // End:0x35
    if(FocusedActor == none)
    {
        return false;
    }
    // End:0x4E
    if(HPawn(FocusedActor).bClickableClicked)
    {
        return true;
    }
    return false;
    return;
}

function Tick(float deltaT)
{
    local UWindowRootWindow Root;
    local float mX, mY, GUIScale, Width, Height, Scale,
	    CanvasX, CanvasY;

    super.Tick(deltaT);
    // End:0x159
    if(bActive)
    {
        // End:0x5D
        if(bStoryBook)
        {
            HPConsole(Hero(Level.PlayerHeroActor).Player.Console).menuBook.OpenClickablePage();            
        }
        else
        {
            Root = HPConsole(Level.PlayerHeroActor.Player.Console).Root;
            Width = Root.WinWidth;
            Height = Root.WinHeight;
            Scale = Root.GUIScale;
            CanvasX = Width * Scale;
            CanvasY = Height * Scale;
            mX = playerHero.ScreenMouseX;
            mY = playerHero.ScreenMouseY;
            GetCursorEndLocation(CanvasX, CanvasY, mX, mY, Scale, bEverythingDisabled);
            // End:0x150
            if(WaitTillCanClick())
            {
                DisableEverything();                
            }
            else
            {
                EnableEverything();
            }
        }        
    }
    else
    {
        // End:0x171
        if(!bStoryBook)
        {
            DisableEverything();
            FocusedActor = none;
        }
    }
    return;
}

function bool CursorIsNearLeftEdge()
{
    return GameCursor.IsNearLeftEdge();
    return;
}

function bool CursorIsNearRightEdge()
{
    return GameCursor.IsNearRightEdge();
    return;
}

function bool IsClickableActor(Actor A)
{
    local int pIndex;

    // End:0x14
    if(A.bHidden)
    {
        return false;
    }
    // End:0x2C
    if(!A.__NFUN_303__('HPawn'))
    {
        return false;
    }
    // End:0x47
    if(!HPawn(A).bClickableHPawn)
    {
        return false;
    }
    // End:0x62
    if(!HPawn(A).bClickableActive)
    {
        return false;
    }
    // End:0x87
    if(HPawn(A).ClickableEvent[PageIndex] != 'None')
    {
        return true;
    }
    // End:0xA8
    if(HPawn(A).ClickableOnPage[PageIndex] != 0)
    {
        return true;
    }
    return false;
    return;
}

function Actor GetFocusedActor(Vector Start, Vector End, out Vector HitLocation, out Vector HitNormal)
{
    local Actor HitActor;

    // End:0x6C
    foreach TraceActors(Class'Engine.Actor', HitActor, HitLocation, HitNormal, End, Start)
    {
        // End:0x48
        if(!IsClickableActor(HitActor) && HitActor != Level)
        {            
            return none;
        }
        // End:0x59
        if(IsClickableActor(HitActor))
        {
            // End:0x6C
            break;
        }
        // End:0x6B
        if(HitActor == Level)
        {
            // End:0x6C
            break;
        }        
    }    
    return HitActor;
    return;
}

function Vector GetWorldLoc(Vector ScreenPos, float canvSizeX, float canvSizeY)
{
    local Vector WorldLoc;

    // End:0x6C
    if(GameCursor.bUse2DCursor)
    {
        WorldLoc = NewScreenToWorld(ScreenPos, canvSizeX, canvSizeY, playerHero.FovAngle, playerHero.Cam.Location, playerHero.Cam.Rotation);        
    }
    else
    {
        WorldLoc = GameCursor.vHotSpot;
    }
    return WorldLoc;
    return;
}

function Vector GetTargetPosition(Vector ScreenPos, float canvSizeX, float canvSizeY, float mX, float mY)
{
    local Vector WorldLoc, TargetPos;

    WorldLoc = GetWorldLoc(ScreenPos, canvSizeX, canvSizeY);
    TargetPos = playerHero.Cam.Location + (fClickDistance * Normal(WorldLoc - playerHero.Cam.Location));
    return TargetPos;
    return;
}

function GetCursorEndLocation(float canvSizeX, float canvSizeY, float mX, float mY, float GUIScale, bool bEverythingWasDisabled)
{
    local Actor localFocusedActor;
    local int TextBoxHeight;
    local float X, Y;
    local Vector TargetPos, ScreenPos, hitvector, HitNormal;
    local float Width;

    X = mX * GUIScale;
    Y = mY * GUIScale;
    Width = HPConsole(Level.PlayerHeroActor.Player.Console).Root.WinWidth;
    GameCursor.SetNearLeftEdge(mX == byte(0));
    GameCursor.SetNearRightEdge(mX == Width);
    ScreenPos.X = X;
    ScreenPos.Y = Y;
    ScreenPos.Z = 1.0000000;
    GameCursor.Update2DPosition(ScreenPos);
    ClearMouseRollover();
    TextBoxHeight = bool((byte(175) * canvSizeX) / 800.0000000);
    // End:0x108
    if(!bStoryBook)
    {
        TextBoxHeight = 0;
    }
    // End:0x134
    if(bEverythingWasDisabled || Y > (canvSizeY - byte(TextBoxHeight)))
    {
        localFocusedActor = none;        
    }
    else
    {
        TargetPos = GetTargetPosition(ScreenPos, canvSizeX, canvSizeY, mX, mY);
        localFocusedActor = GetFocusedActor(playerHero.Cam.Location, TargetPos, hitvector, HitNormal);
        FocusedHitLocation = hitvector;
        FocusedHitNormal = HitNormal;
    }
    // End:0x1B7
    if(FocusedActor == none)
    {
        FocusedActor = localFocusedActor;
    }
    // End:0x20A
    if((FocusedActor != none) && !HPawn(FocusedActor).bClickableClicked)
    {
        FocusedActor = localFocusedActor;
        // End:0x20A
        if((FocusedActor != none) && FocusedActor != Level)
        {
            OnRolloverFocusedActor();
        }
    }
    return;
}

defaultproperties
{
    fClickDistance=10000.0000000
    HiliteParticleClass(0)=Class'HPParticle.Lock'
    HiliteParticleClass(1)=Class'HPParticle.Lock'
    PageIndex=1
    bUse2DCursor=true
    bHidden=true
}