class BlockMonstersLedge_Manager extends Info
    notplaceable;

var BlockMonstersLedge _a;

auto state stateInactive
{    stop;
}

state stateActive
{Begin:

    // End:0x63
    foreach AllActors(Class'Engine.BlockMonstersLedge', _a)
    {
        // End:0x54
        if((Owner.Location.Z - _a.Location.Z) < byte(-30))
        {
            _a.SetCollision(, false);
            // End:0x62
            continue;
        }
        _a.SetCollision(, true);        
    }    
    Sleep(0.2000000);
    goto 'Begin';
    stop;    
}
