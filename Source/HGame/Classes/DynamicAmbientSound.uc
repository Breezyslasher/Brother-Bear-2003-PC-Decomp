class DynamicAmbientSound extends Keypoint;

var() bool bInitiallyOn;
var() Sound Sounds[16];
var() float playProbability;
var() float minReCheckTime;
var() float maxReCheckTime;
var() bool bDontRepeat;
var bool soundPlaying;
var float rePlayTime;
var int NumSounds;
var int lastSound;

function BeginPlay()
{
    local int I;

    NumSounds = 6;
    I = 0;
    J0x0F:

    // End:0x44 [Loop If]
    if(I < 16)
    {
        // End:0x3A
        if(Sounds[I] == none)
        {
            NumSounds = I;
            // [Explicit Break]
            goto J0x44;
        }
        I++;
        // [Loop Continue]
        goto J0x0F;
    }
    J0x44:

    lastSound = -1;
    // End:0x7E
    if(bInitiallyOn)
    {
        I = Rand(NumSounds);
        __NFUN_264__(Sounds[I]);
        lastSound = I;
    }
    rePlayTime = ((maxReCheckTime - minReCheckTime) * FRand()) + minReCheckTime;
    SetTimer(rePlayTime, false);
    return;
}

function Timer()
{
    local int I;

    // End:0x69
    if(FRand() <= playProbability)
    {
        I = Rand(NumSounds);
        J0x19:

        // End:0x50 [Loop If]
        if(((I == lastSound) && bDontRepeat) && NumSounds > 1)
        {
            I = Rand(NumSounds);
            // [Loop Continue]
            goto J0x19;
        }
        __NFUN_264__(Sounds[I]);
        lastSound = I;
    }
    rePlayTime = ((maxReCheckTime - minReCheckTime) * FRand()) + minReCheckTime;
    SetTimer(rePlayTime, false);
    return;
}

defaultproperties
{
    playProbability=0.6000000
    minReCheckTime=5.0000000
    maxReCheckTime=10.0000000
    bStatic=false
}