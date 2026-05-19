class BearSelectionDirector extends SelectionDirector
    notplaceable;

function OnActionKeyPressed()
{
    super.OnActionKeyPressed();
    // End:0x33
    if(SelectedPawn != none)
    {
        BearHero(Level.PlayerHeroActor).OnClickFocusedActor(SelectedPawn);
    }
    return;
}

function bool IsBetterSelectedPawnByDistance(Pawn NearbyPawn)
{
    // End:0x28
    if(super.IsBetterSelectedPawnByDistance(NearbyPawn))
    {
        return BearHero(playerHero).ActorReachable(NearbyPawn);        
    }
    else
    {
        return false;
    }
    return;
}

function bool IsBetterSelectedPawnByAngle(Pawn NearbyPawn)
{
    // End:0x28
    if(super.IsBetterSelectedPawnByAngle(NearbyPawn))
    {
        return BearHero(playerHero).ActorReachable(NearbyPawn);        
    }
    else
    {
        return false;
    }
    return;
}

defaultproperties
{
    HighlightParticleClass=Class'HPParticle.Starhighlight'
    SelectedParticleClass=Class'HPParticle.StarSelection'
    SelectedRadius=200.0000000
    Tag="BearSelectionDirector"
}