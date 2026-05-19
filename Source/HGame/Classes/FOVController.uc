class FOVController extends Actor
    notplaceable;

const EaseFromX = 0.2928932188;
const EaseFromY = 0.171573;
const EaseFromM = 1.171573;
const EaseFromB = -0.171573;

var() float FOVTime;
var() float FOVEnd;
var float FOVStart;
var float CurTime;
var Hero playerHero;
var bool bEaseTo;

function float EaseTo(float t)
{
    // End:0x15
    if(t <= byte(0))
    {
        return 0.0000000;        
    }
    else
    {
        // End:0x3C
        if(t < (byte(1) - 0.2928932))
        {
            return (1.1715730 * t) + byte(0);            
        }
        else
        {
            // End:0x77
            if(t < 1.0000000)
            {
                return 1.0000000 - ((2.0000000 * (1.0000000 - t)) * (1.0000000 - t));                
            }
            else
            {
                return 1.0000000;
            }
        }
    }
    return;
}

event BeginPlay()
{
    super.BeginPlay();
    playerHero = Hero(Level.PlayerHeroActor);
    DestroyAllFOVControllers();
    FOVStart = playerHero.FovAngle;
    return;
}

function Init(float SetFOVEnd, float SetTime, optional bool bInEaseTo)
{
    FOVTime = SetTime;
    FOVEnd = SetFOVEnd;
    FOVStart = playerHero.FovAngle;
    bEaseTo = bInEaseTo;
    playerHero.ClientMessage((((("FOVController -> FOVStart: " $ string(FOVStart)) $ " FOVEnd: ") $ string(FOVEnd)) $ " FOVTime: ") $ string(FOVTime));
    return;
}

function DestroyAllFOVControllers()
{
    local FOVController A;

    // End:0x2B
    foreach AllActors(Class'HGame.FOVController', A)
    {
        // End:0x2A
        if(A != self)
        {
            A.Finish();
        }        
    }    
    return;
}

function CutBypass()
{
    Finish();
    super.CutBypass();
    return;
}

function Finish()
{
    playerHero.DesiredFOV = FOVEnd;
    playerHero.FovAngle = FOVEnd;
    playerHero.ClientMessage((((("FOVController -> Finish Called, Start: " $ string(FOVStart)) $ " FOVEnd: ") $ string(FOVEnd)) $ " FOVTime: ") $ string(FOVTime));
    Destroy();
    return;
}

auto state stateUpdateFOV
{
    event Tick(float fTimeDelta)
    {
        CurTime += fTimeDelta;
        // End:0xB5
        if(CurTime <= FOVTime)
        {
            // End:0x64
            if(bEaseTo)
            {
                playerHero.DesiredFOV = FOVStart + ((FOVEnd - FOVStart) * (EaseTo(FMin(CurTime / FOVTime, 1.0000000))));                
            }
            else
            {
                playerHero.DesiredFOV += ((FOVEnd - FOVStart) * FMin(fTimeDelta / FOVTime, 1.0000000));
            }
            playerHero.FovAngle = playerHero.DesiredFOV;            
        }
        else
        {
            Finish();
        }
        return;
    }
    stop;
}

defaultproperties
{
    FOVTime=2.0000000
    FOVEnd=90.0000000
    bHidden=true
}