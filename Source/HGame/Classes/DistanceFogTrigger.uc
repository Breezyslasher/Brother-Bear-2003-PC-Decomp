class DistanceFogTrigger extends Trigger;

var() bool bDistanceFog;
var() Color DistanceFogColor;
var() float DistanceFogStart;
var() float DistanceFogEnd;
var() float DistanceFogBlendTime;
var() name ZoneName;
var bool bTriggered;

function Activate(Actor Other, Pawn Instigator)
{
    local DistanceFogTrigger fogTrigger;
    local Hero playerHero;
    local ZoneInfo MyZone;

    LogInternal((((("DistanceFogTrigger activate Other " $ string(Other)) $ " bTriggered ") $ string(bTriggered)) $ " bDoActionWhenTriggered ") $ string(bDoActionWhenTriggered));
    // End:0x1E8
    if(bTriggered == false)
    {
        // End:0xC2
        if(bDoActionWhenTriggered && ZoneName != 'None')
        {
            // End:0xBE
            foreach AllActors(Class'Engine.ZoneInfo', MyZone)
            {
                // End:0xBD
                if(MyZone.Name == ZoneName)
                {
                    // End:0xBE
                    break;
                }                
            }                        
        }
        else
        {
            // End:0x14C
            if((Other != none) && Hero(Other) != none)
            {
                // End:0x14C
                if((PlayerPawn(Other) != none) && PlayerPawn(Other).bIsMainPlayer)
                {
                    LogInternal("DistanceFogTrigger activated!!!!!!");
                    MyZone = Hero(Other).Region.Zone;
                }
            }
        }
        // End:0x1E8
        if(MyZone != none)
        {
            MyZone.bDistanceFog = bDistanceFog;
            MyZone.DistanceFogColor = DistanceFogColor;
            MyZone.DistanceFogStart = DistanceFogStart;
            MyZone.DistanceFogEnd = DistanceFogEnd;
            MyZone.DistanceFogBlendTime = DistanceFogBlendTime;
            // End:0x1DF
            foreach AllActors(Class'HGame.DistanceFogTrigger', fogTrigger)
            {
                fogTrigger.bTriggered = false;                
            }            
            bTriggered = true;
        }
    }
    return;
}
