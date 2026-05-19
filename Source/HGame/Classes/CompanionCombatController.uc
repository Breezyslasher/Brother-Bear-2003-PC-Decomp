class CompanionCombatController extends ControllerMovement;

function PostBeginPlay()
{
    super(Actor).PostBeginPlay();
    cm("*********** PostBeginPlay CompanionCombatController");
    return;
}

auto state stateIdle
{Begin:

    Sleep(2.0000000);
    Owner.DesiredRotation.Yaw = Rand(65536);
    goto 'Begin';
    stop;        
}
