class BushItchyPoison extends BearsBushes
    config;

var bool makeCloud;
var float waitTime;
var() bool bMainPlayerOnly;

auto state StateBegin
{
    function Timer()
    {
        makeCloud = true;
        __NFUN_260__('BushStill');
        return;
    }

    function Touch(Actor Other)
    {
        super(HProp).Touch(Other);
        // End:0xA1
        if(Other.__NFUN_303__('Hero'))
        {
            // End:0xA1
            if(Other.__NFUN_303__('Kenai') || Other.__NFUN_303__('Koda') && !bMainPlayerOnly)
            {
                // End:0xA1
                if(makeCloud == true)
                {
                    makeCloud = false;
                    __NFUN_259__('BushReact');
                    SetTimer(waitTime, false);
                    __NFUN_278__(Class'HGame.ItchyCloud',,, Location + Vec(0.0000000, 0.0000000, -10.0000000));
                }
            }
        }
        return;
    }

    function Bump(Actor Other)
    {
        Touch(Other);
        return;
    }
Begin:

    __NFUN_260__('BushStill');
    stop;            
}

defaultproperties
{
    makeCloud=true
    waitTime=1.5000000
    bMainPlayerOnly=true
    bHighDetail=false
    Mesh=SkeletalMesh'HProps.skBushItchyPoisonMesh'
    AmbientGlow=125
    CollisionRadius=55.0000000
    CollisionHeight=65.0000000
}