class BearClickablePageDirector extends ClickablePageDirector
    config;

function Use2DCursor(bool b2D)
{
    bUse2DCursor = b2D;
    GameCursor.Use2DCursor(bUse2DCursor);
    SetMouseSpeed();
    playerHero.ClientMessage("Use2DCursor " $ string(bUse2DCursor));
    return;
}

function ToggleUse2DCursor()
{
    bUse2DCursor = !bUse2DCursor;
    GameCursor.Use2DCursor(bUse2DCursor);
    SetMouseSpeed();
    playerHero.ClientMessage("Use2DCursor " $ string(bUse2DCursor));
    return;
}

function SetMouseSpeed()
{
    // End:0x37
    if(GameCursor.bUse2DCursor)
    {
        playerHero.ScreenMouseSpeed = BearHero(playerHero).fScreenMouseSpeed2D;        
    }
    else
    {
        playerHero.ScreenMouseSpeed = BearHero(playerHero).fScreenMouseSpeed3D;
    }
    return;
}

function OnClickLevel()
{
    BearHero(playerHero).OnClickLevel(FocusedHitLocation, FocusedHitNormal);
    GameCursor.OnClickLevel();
    return;
}

function OnClickFocusedActor()
{
    BearHero(playerHero).CachedGoalActor = FocusedActor;
    BearHero(playerHero).OnClickFocusedActor(FocusedActor);
    GameCursor.OnClickFocusedActor();
    return;
}

function ClearMouseRollover()
{
    super.ClearMouseRollover();
    GameCursor.ClearMouseRollover();
    return;
}

function OnRolloverFocusedActor()
{
    playerHero.bCanJump = false;
    // End:0x3F
    if(BearHero(playerHero).ActorReachable(FocusedActor))
    {
        super.OnRolloverFocusedActor();
        GameCursor.OnRolloverFocusedActor();
    }
    playerHero.bCanJump = true;
    return;
}

function EnableEverything()
{
    SetMouseSpeed();
    // End:0x20
    if(GameCursor.bUse2DCursor)
    {
        super.EnableEverything();
        return;
    }
    bEverythingDisabled = false;
    return;
}

defaultproperties
{
    bActive=true
    HiliteParticleClass(0)=Class'HPParticle.BearObjectRollover_01'
    HiliteParticleClass(1)=Class'HPParticle.BearObjectRollover_02'
}