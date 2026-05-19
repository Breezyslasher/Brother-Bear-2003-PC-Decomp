class BlockMonstersLedge extends BlockMonsters
    notplaceable;

var bool bDisabled;

function Trigger(Actor Other, Pawn EventInstigator)
{
    SetCollision(false, false, false);
    Destroy();
    return;
}
