class SavedMove extends Info
    native
    notplaceable;

var SavedMove NextMove;
var float TimeStamp;
var float Delta;
var bool bRun;
var bool bDuck;
var bool bPressedJump;
var bool bFire;
var bool bAltFire;
var bool bForceFire;
var bool bForceAltFire;
var Actor.EDodgeDir DodgeMove;

final function Clear()
{
    TimeStamp = 0.0000000;
    Delta = 0.0000000;
    DodgeMove = 0;
    Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
    bFire = false;
    bRun = false;
    bDuck = false;
    bAltFire = false;
    bPressedJump = false;
    bForceFire = false;
    bForceAltFire = false;
    return;
}
