class MessagingSpectator extends Spectator
    abstract
    config(User)
    notplaceable;

function PostBeginPlay()
{
    super.PostBeginPlay();
    bIsPlayer = false;
    return;
}
