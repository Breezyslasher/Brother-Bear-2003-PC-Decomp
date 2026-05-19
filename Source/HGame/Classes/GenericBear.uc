class GenericBear extends Creatures
    abstract
    config;

function bool CutCommand(string Command, optional string cue, optional bool bFastFlag)
{
    local string sActualCommand, sCutName;
    local Actor A;
    local string sSayText, sSayTextID;
    local Characters CurrCharacter;
    local bool bReturnStatus;

    sActualCommand = ParseDelimitedString(Command, " ", 1, false);
    // End:0x40
    if(sActualCommand ~= "CutJump")
    {
        return CutCommand_CutJump(Command, cue, bFastFlag);
    }
    return super(HChar).CutCommand(Command, cue, bFastFlag);
    return;
}

function bool CutCommand_CutJump(string Command, optional string cue, optional bool bFastFlag)
{
    LogInternal((((string(self) $ " =========== CutCommand_CutJump: ") $ Command) $ " ") $ cue);
    sCutNotifyCue = cue;
    LogInternal((string(self) $ " new sCutNotifyCue is now ") $ cue);
    GotoState('CutJump');
    return true;
    return;
}

function MovingToInit()
{
    local float AnimScale;
    local name AnimName;

    AnimScale = 1.0000000;
    // End:0x71
    if(bDoingWalk)
    {
        // End:0x4C
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;
            // End:0x49
            if(GroundWalkSpeed != byte(0))
            {
                AnimScale = fMoveToSpeed / GroundWalkSpeed;
            }            
        }
        else
        {
            // End:0x63
            if(GroundWalkSpeed != byte(0))
            {
                GroundSpeed = GroundWalkSpeed;
            }
        }
        AnimName = WalkAnimName;        
    }
    else
    {
        AnimScale = RunAnimRate;
        // End:0xB4
        if(fMoveToSpeed != byte(0))
        {
            GroundSpeed = fMoveToSpeed;
            // End:0xB1
            if(GroundRunSpeed != byte(0))
            {
                AnimScale = fMoveToSpeed / GroundRunSpeed;
            }            
        }
        else
        {
            // End:0xCB
            if(GroundRunSpeed != byte(0))
            {
                GroundSpeed = GroundRunSpeed;
            }
        }
        AnimName = RunAnimName;
    }
    AirSpeed = GroundSpeed;
    __NFUN_260__(AnimName,, 1.0000000);
    return;
}

state CutJump
{
    function AnimNotifyJump()
    {
        return;
    }

    event MayFall()
    {
        bCanJump = true;
        return;
    }

    function AnimEnd()
    {
        return;
    }

    function EndState()
    {
        bAvoidLedges = default.bAvoidLedges;
        bStopAtLedges = default.bStopAtLedges;
        return;
    }
Begin:

    bAvoidLedges = false;
    bStopAtLedges = false;
    __NFUN_259__('StartJump',, 0.1200000);
    FinishAnim();
    SetPhysics(2);
    __NFUN_260__('jumploop',, 0.1200000);
    DesiredRotation = Rotation;
    Velocity = int(Rotation) * byte(96);
    Velocity.Z = 275.0000000;
    WaitForLanding();
    __NFUN_259__('EndJump',, 0.1200000);
    FinishAnim();
    OnEvent('ActionDone');
    DoCutCueNotify();
    GotoState('stateIdle');
    stop;            
}

defaultproperties
{
    AnimTurnLeft="turnleft"
    AnimTurnRight="turnright"
    GroundSpeed=270.0000000
    GroundRunSpeed=270.0000000
}