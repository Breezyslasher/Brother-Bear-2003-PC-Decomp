class Rabbit extends Critters
    config;

var() float fJumpTime;
var int JumpOutOfWayCount;
var bool bBearRoared;

function PlayRunAnim(optional float TweenTime)
{
    __NFUN_260__('hop', 3.0000000, 0.1200000);
    return;
}

function PlayWaiting(optional float TweenTime)
{
    __NFUN_260__('Idle',, TweenTime);
    return;
}

state PathToGoal
{
    function BeginState()
    {
        local BearsDialogManager BDM;

        // End:0x52
        if(!Level.PlayerHeroActor.bIsCaptured && PathActorTag == 'RabbitRunH')
        {
            // End:0x51
            foreach AllActors(Class'HGame.BearsDialogManager', BDM)
            {
                BDM.RabbitHackComment();
                // End:0x51
                break;                
            }            
        }
        LogInternal(string(self) $ " Entered PathToGoal state");
        super.BeginState();
        return;
    }

    function EndState()
    {
        local BearsDialogManager BDM;

        // End:0x52
        if(!Level.PlayerHeroActor.bIsCaptured && PathActorTag == 'RabbitRunH')
        {
            // End:0x51
            foreach AllActors(Class'HGame.BearsDialogManager', BDM)
            {
                BDM.RabbitHackCommentTwo();
                // End:0x51
                break;                
            }            
        }
        super.EndState();
        return;
    }
    stop;
}

state IdleWander
{
    function BeginState()
    {
        SetTimer(0.1250000, true);
        super.BeginState();
        return;
    }

    function Timer()
    {
        // End:0x53
        if(VSize(Kenai(Level.PlayerHeroActor).Location - Location) < byte(400))
        {
            // End:0x50
            if(bPanicking == false)
            {
                bPanicking = true;
                GotoState('IdleWander', 'Turn');
            }            
        }
        else
        {
            // End:0x73
            if(bBearRoared == false)
            {
                // End:0x73
                if(bPanicking == true)
                {
                    bPanicking = false;
                }
            }
        }
        return;
    }

    function SetTurn()
    {
        local float YawErr;
        local Actor HitActor;
        local Vector HitNormal, HitLocation, RandomDir, X, Y, Z;

        local float TraceDist;
        local Vector Extent;

        Extent.X = CollisionRadius;
        Extent.Y = CollisionRadius;
        Extent.Z = CollisionHeight;
        // End:0x66
        if(!bPanicking || ThreatBear == none)
        {
            bPanicFailed = false;
            RandomDir = VRand();
            TraceDist = 64.0000000;            
        }
        else
        {
            RandomDir = Normal(Location - ThreatBear.Location);
            TraceDist = 32.0000000;
        }
        RandomDir.Z = 0.0000000;
        GetAxes(Rotation, X, Y, Z);
        HitActor = Trace(HitLocation, HitNormal, Location, Location + (RandomDir * TraceDist), true, Extent);
        // End:0x114
        if(HitActor != none)
        {
            Destination = Location + (WanderDistance * (RandomDir * byte(-1)));            
        }
        else
        {
            Destination = Location + (WanderDistance * RandomDir);
        }
        DesiredRotation = Rotator(Destination - Location);
        DesiredRotation.Yaw = DesiredRotation.Yaw & 65535;
        YawErr = byte(bool(byte(DesiredRotation.Yaw - (Rotation.Yaw & 65535))) & 65535);
        // End:0x236
        if((YawErr > byte(16384)) && YawErr < byte(49151))
        {
            // End:0x1DA
            if(YawErr > byte(32768))
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw + 16384;                
            }
            else
            {
                DesiredRotation.Yaw = DesiredRotation.Yaw - 16384;
            }
            Destination = Location + (WanderDistance * int(DesiredRotation));
            HitActor = Trace(HitLocation, HitNormal, Destination, Location, true, Extent);            
        }
        else
        {
            HitActor = Trace(HitLocation, HitNormal, Destination, Location, true, Extent);
        }
        // End:0x34B
        if((HitActor != none) && !PointReachable(Destination))
        {
            // End:0x2B5
            if(!bPanicking)
            {
                bPanicFailed = true;
                DesiredRotation.Yaw = Rotation.Yaw;
                PlayWaiting(0.1200000);
                GotoState('IdleWander', 'AboutFace');                
            }
            else
            {
                RandomDir = TurnAwayFromKenai();
                // End:0x33F
                if(RandomDir != vect(0.0000000, 0.0000000, 0.0000000))
                {
                    HitActor = Trace(HitLocation, HitNormal, Location, Location + (RandomDir * TraceDist), true, Extent);
                    // End:0x330
                    if(HitActor == none)
                    {
                        Destination = Location + (RandomDir * WanderDistance);                        
                    }
                    else
                    {
                        GotoState('IdleWander', 'RunAway');
                    }                    
                }
                else
                {
                    GotoState('IdleWander', 'RunAway');
                }
            }
        }
        return;
    }

    function Vector TurnAwayFromKenai()
    {
        local Vector vK, vToMe, vCross;
        local float JumpDist;

        vK = Kenai(Level.PlayerHeroActor).Velocity;
        vK = Normal(vK * vect(1.0000000, 1.0000000, 0.0000000));
        vToMe = (Location - Kenai(Level.PlayerHeroActor).Location) * vect(1.0000000, 1.0000000, 0.0000000);
        vCross = vK Cross vToMe;
        // End:0xD7
        if(vK != vect(0.0000000, 0.0000000, 0.0000000))
        {
            // End:0xC6
            if((vK Dot vToMe) > byte(0))
            {
                return Normal(vCross Cross vK);                
            }
            else
            {
                return vect(0.0000000, 0.0000000, 0.0000000);
            }            
        }
        else
        {
            return vect(0.0000000, 0.0000000, 0.0000000);
        }
        return;
    }
RunAway:

    StopMoving();
    PlayWaiting();
    Sleep(1.0000000);
    GotoState('IdleWander', 'Begin');
    stop;            
}

defaultproperties
{
    fJumpTime=0.8000000
    CritterSounds(0)=Sound'HPSounds.Critters.bunny_chatter01'
    CritterSounds(1)=Sound'HPSounds.Critters.bunny_chatter02'
    CritterSounds(2)=Sound'HPSounds.Critters.bunny_chatter03'
    CritterSounds(3)=Sound'HPSounds.Critters.bunny_chatter04'
    GroundSpeed=250.0000000
    AccelRate=3000.0000000
    WalkAnimName="hop"
    RunAnimName="hop"
    bPersistent=true
    Mesh=SkeletalMesh'HPModels.skRabbitMesh'
    CollisionRadius=13.0000000
    CollisionHeight=18.0000000
}