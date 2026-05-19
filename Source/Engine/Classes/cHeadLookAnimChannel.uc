class cHeadLookAnimChannel extends AnimChannel
    notplaceable;

enum YawDir
{
    Y_L90,                          // 0
    Y_L45,                          // 1
    Y_Forward,                      // 2
    Y_R45,                          // 3
    Y_R90                           // 4
};

enum PitchDir
{
    P_Up,                           // 0
    P_Level,                        // 1
    P_Down                          // 2
};

struct AnimInfo
{
    var name AnimName;
};

struct YawAnimInfo
{
    var AnimInfo Pitch[3];
};

struct DirAnimInfo
{
    var YawAnimInfo Yaw[5];
};

var name CurrAnim;
var Vector CurrWatchPosition;
var Actor CurrWatchTarget;
var Vector CurrWatchOffset;
var bool bFirstWatchFramePassed;
var float TempFrame;
var DirAnimInfo AnimTable;

function LookInDirection(cHeadLookAnimChannel.YawDir NewYawDir, cHeadLookAnimChannel.PitchDir NewPitchDir)
{
    local name AnimName;

    // End:0x7B
    if(bFirstWatchFramePassed)
    {
        AnimName = AnimTable.Yaw[bool(NewYawDir)].Pitch[bool(NewPitchDir)].AnimName;
        // End:0x7B
        if(AnimName != AnimSequence)
        {
            // End:0x54
            if(GetStateName() == 'Idle')
            {
                GotoState('Looking');
            }
            __NFUN_259__(AnimName,, Pawn(Owner).TweenIntoHeadLookTime);
            CurrAnim = AnimName;
        }
    }
    return;
}

function LookInDirectionOfRotator(Rotator NewLookRot)
{
    local cHeadLookAnimChannel.YawDir eYawDir;
    local cHeadLookAnimChannel.PitchDir ePitchDir;
    local name AnimName;

    NewLookRot.Yaw = NewLookRot.Yaw & 65535;
    // End:0x3B
    if(NewLookRot.Yaw > 61440)
    {
        eYawDir = 2;        
    }
    else
    {
        // End:0x5A
        if(NewLookRot.Yaw > 53248)
        {
            eYawDir = 1;            
        }
        else
        {
            // End:0x79
            if(NewLookRot.Yaw > 32768)
            {
                eYawDir = 0;                
            }
            else
            {
                // End:0x98
                if(NewLookRot.Yaw > 12288)
                {
                    eYawDir = 4;                    
                }
                else
                {
                    // End:0xB7
                    if(NewLookRot.Yaw > 4096)
                    {
                        eYawDir = 3;                        
                    }
                    else
                    {
                        eYawDir = 2;
                    }
                }
            }
        }
    }
    NewLookRot.Pitch = NewLookRot.Pitch & 65535;
    // End:0xFA
    if(NewLookRot.Pitch > 61440)
    {
        ePitchDir = 1;        
    }
    else
    {
        // End:0x119
        if(NewLookRot.Pitch > 32768)
        {
            ePitchDir = 2;            
        }
        else
        {
            // End:0x138
            if(NewLookRot.Pitch > 4096)
            {
                ePitchDir = 0;                
            }
            else
            {
                ePitchDir = 1;
            }
        }
    }
    LookInDirection(eYawDir, ePitchDir);
    return;
}

function LookInDirectionOfVector(Vector NewLookDir)
{
    LookInDirectionOfRotator(Rotator(NewLookDir));
    return;
}

function LookAtPosition(Vector NewLookPosition)
{
    LookInDirectionOfVector((NewLookPosition - Owner.Location) << Owner.Rotation);
    return;
}

function LookAtActor(Actor NewLookTarget, optional Vector Offset)
{
    LookAtPosition(NewLookTarget.Location + Offset);
    return;
}

function WatchPosition(Vector NewWatchPosition)
{
    CurrWatchPosition = NewWatchPosition;
    GotoState('WatchingPosition');
    return;
}

function WatchActor(Actor NewWatchTarget, optional Vector Offset)
{
    CurrWatchTarget = NewWatchTarget;
    CurrWatchOffset = Offset;
    GotoState('WatchingTarget');
    return;
}

function StopLooking()
{
    CurrAnim = 'None';
    GotoState('Idle');
    return;
}

auto state Idle
{TestLoop:

    // End:0x199
    if(((Owner.AnimSequence != 'Climb64') && Owner.AnimSequence != 'Climb96') && Owner.AnimSequence != 'Climb32')
    {
        bAnimNotReplaceable = false;
        bFirstWatchFramePassed = false;
        Owner.__NFUN_259__(Owner.AnimSequence,, Pawn(Owner).TweenOutOfHeadLookTime);
        Sleep(Pawn(Owner).TweenOutOfHeadLookTime);
        // End:0x188
        if(((Owner.AnimSequence != 'Climb64') && Owner.AnimSequence != 'Climb96') && Owner.AnimSequence != 'Climb32')
        {
            // End:0x143
            if(Owner.bAnimLoop)
            {
                TempFrame = Owner.AnimFrame;
                Owner.__NFUN_260__(Owner.AnimSequence);
                Owner.AnimFrame = TempFrame;                
            }
            else
            {
                TempFrame = Owner.AnimFrame;
                Owner.__NFUN_259__(Owner.AnimSequence);
                Owner.AnimFrame = TempFrame;
            }            
        }
        else
        {
            Sleep(0.0100000);
            goto 'TestLoop';
        }        
    }
    else
    {
        Sleep(0.0100000);
        goto 'TestLoop';
    }
    stop;                
}

state Looking
{
    function Tick(float DeltaTime)
    {
        // End:0x36
        if(!bFirstWatchFramePassed)
        {
            __NFUN_260__(Owner.AnimSequence,, 0.0000000);
            AnimFrame = Owner.AnimFrame;
        }
        bFirstWatchFramePassed = true;
        bAnimNotReplaceable = true;
        super(Actor).Tick(DeltaTime);
        return;
    }
Begin:

    // End:0x13
    if(CurrWatchTarget == none)
    {
        bAnimNotReplaceable = true;
    }
Loop:


    Sleep(0.1000000);
    goto 'Loop';
    stop;        
}

state WatchingPosition extends Looking
{
    event Tick(float DeltaTime)
    {
        LookAtPosition(CurrWatchPosition);
        super.Tick(DeltaTime);
        return;
    }
    stop;
}

state WatchingTarget extends Looking
{
    function BeginState()
    {
        bFirstWatchFramePassed = false;
        super(Object).BeginState();
        return;
    }

    event Tick(float DeltaTime)
    {
        // End:0x1C
        if(bFirstWatchFramePassed)
        {
            LookAtActor(CurrWatchTarget, CurrWatchOffset);            
        }
        else
        {
            // End:0x5F
            if(AnimSequence != Owner.AnimSequence)
            {
                __NFUN_260__(Owner.AnimSequence,, 0.0000000);
                AnimFrame = Owner.AnimFrame;
            }
        }
        bFirstWatchFramePassed = true;
        bAnimNotReplaceable = true;
        super.Tick(DeltaTime);
        return;
    }
    stop;
}

defaultproperties
{
    AnimTable=()
}