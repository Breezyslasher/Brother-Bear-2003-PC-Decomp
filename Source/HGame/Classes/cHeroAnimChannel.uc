class cHeroAnimChannel extends AnimChannel;

var HProp propTemp;
var int LastAnimFrame;

function GotoStateThrow()
{
    GotoState('stateThrow');
    return;
}

function bool GotoStateCasting(bool in_bHeroUsingSword)
{
    GotoState('stateCasting');
    return;
}

function bool IsCarryingActor()
{
    // End:0x1D
    if(IsInState('statePickupItem') || IsInState('stateThrow'))
    {
        return true;        
    }
    else
    {
        return false;
    }
    return;
}

function bool CanPickSomethingUp()
{
    return true;
    return;
}

function bool PlayHeroMovementAnims()
{
    return true;
    return;
}

function Cast()
{
    Hero(Owner).Cast();
    return;
}

function DoKnockBack()
{
    // End:0x23
    if(!IsInState('stateKnockBack') && !IsInState('stateEctoJump'))
    {
        GotoState('stateKnockBack');
    }
    return;
}

function DoEctoJump()
{
    // End:0x14
    if(!IsInState('stateEctoJump'))
    {
        GotoState('stateEctoJump');
    }
    return;
}

function DoDrinkWiggenwell()
{
    return;
}

function DoSleepyJump()
{
    // End:0x14
    if(!IsInState('stateSleepyJump'))
    {
        GotoState('stateSleepyJump');
    }
    return;
}

function DoWebJump()
{
    // End:0x14
    if(!IsInState('stateWebJump'))
    {
        GotoState('stateWebJump');
    }
    return;
}

function DoReactRictusempra()
{
    // End:0x14
    if(!IsInState('stateReactRictusempra'))
    {
        GotoState('stateReactRictusempra');
    }
    return;
}

function DoReactMimbleWimble()
{
    // End:0x14
    if(!IsInState('stateReactMimbleWimble'))
    {
        GotoState('stateReactMimbleWimble');
    }
    return;
}

function DoHeadShake()
{
    // End:0x14
    if(!IsInState('stateHeadShake'))
    {
        GotoState('stateHeadShake');
    }
    return;
}

auto state stateIdle
{
    function BeginState()
    {
        Hero(Owner).PlayIdle();
        return;
    }
    stop;
}

state statePickupItem
{
    function bool CanPickSomethingUp()
    {
        return false;
        return;
    }

    function BeginState()
    {
        __NFUN_259__('Pickup', 1.0000000, 0.1500000);
        return;
    }
Begin:

    Hero(Owner).ClientMessage("hold up arm");
    Sleep(0.2000000);
    Hero(Owner).AttachCarryActor();
    FinishAnim();
    __NFUN_260__('ThrowHold', 1.0000000, 0.1000000);
    stop;    
}

state stateThrow
{
    function bool CanPickSomethingUp()
    {
        return false;
        return;
    }
Begin:

    __NFUN_259__('throw', 1.5000000);
    Sleep(0.3375000 / 1.5000000);
    Hero(Owner).ThrowCarryingActor();
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    GotoState('stateIdle');
    stop;            
}

state stateCasting
{Begin:

    Hero(Owner).HeroAnimType = 1;
    // End:0x42
    if(Hero(Owner).bHeroUsingSword)
    {
        __NFUN_260__('swordaim', 1.0000000, 0.2000000);        
    }
    else
    {
        // End:0x6E
        if(Hero(Owner).bInDuelingMode)
        {
            __NFUN_260__('duel_charge', 1.0000000, 0.2000000);            
        }
        else
        {
            __NFUN_260__('castaim', Hero(Owner).CastAimAnimRate, Hero(Owner).CastAimAnimTween);
        }
    }
    stop;            
}

state stateCancelCasting
{Begin:

    Hero(Owner).ClientMessage("HeroAnimChannel: CancelCasting");
    Hero(Owner).CurrIdleAnimName = Hero(Owner).GetCurrIdleAnimName();
    __NFUN_259__(Hero(Owner).CurrIdleAnimName,, 0.2500000);
    FinishAnim();
    Hero(Owner).StopAiming();
    stop;                
}

state stateDuelingCast
{Begin:

    Hero(Owner).Cast();
    Hero(Owner).HeroAnimType = 1;
    __NFUN_259__('duel_cast',, 0.3000000);
    FinishAnim();
    // End:0x6C
    if(bool(Hero(Owner).bAltFire) == 0)
    {
        Hero(Owner).StopAiming();        
    }
    else
    {
        Hero(Owner).TurnOffCastingVars();
        Hero(Owner).TurnOffSpellCursor();
        Hero(Owner).StartAiming(false);
    }
    stop;        
}

state stateDefenceCast
{Begin:

    // End:0x33
    if(Hero(Owner).fTimeAfterHit > byte(0))
    {
        Hero(Owner).bReboundingSpells = false;        
    }
    else
    {
        Hero(Owner).bReboundingSpells = true;
    }
    Hero(Owner).Cast();
    Hero(Owner).HeroAnimType = 1;
    __NFUN_259__('cast_expelliarmus',, 0.3000000);
    FinishAnim();
    Hero(Owner).bReboundingSpells = false;
    // End:0xCB
    if(bool(Hero(Owner).bAltFire) == 0)
    {
        Hero(Owner).StopAiming();        
    }
    else
    {
        Hero(Owner).TurnOffCastingVars();
        Hero(Owner).TurnOffSpellCursor();
        Hero(Owner).StartAiming(false);
    }
    stop;            
}

state stateCast
{
    function BeginState()
    {
        // End:0x2C
        if(Hero(Owner).bHeroUsingSword)
        {
            __NFUN_259__('SwordCast', 1.5000000, 0.1000000);            
        }
        else
        {
            __NFUN_259__('Cast', Hero(Owner).CastAnimRate, 0.1000000);
        }
        return;
    }
Begin:

    FinishAnim();
    Hero(Owner).StopAiming();
    stop;                
}

state stateKnockBack
{
    function bool CanPickSomethingUp()
    {
        return false;
        return;
    }

    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    // End:0x9A
    if(Hero(Owner).bHeroUsingSword && baseWand(Hero(Owner).Weapon).ChargingLevel() > byte(0))
    {
        baseWand(Hero(Owner).Weapon).CastSpell(Hero(Owner).Weapon,, Class'HGame.baseWand'.default.SwordSpellClass);
        Hero(Owner).StopAiming();
    }
    __NFUN_259__('knockback',, 0.3000000);
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    // End:0xE2
    if(Hero(Owner).PlayerIsAiming())
    {
        GotoState('stateCasting');        
    }
    else
    {
        GotoState('stateIdle');
    }
    stop;        
}

state stateEctoJump
{
    function bool CanPickSomethingUp()
    {
        return false;
        return;
    }

    function bool PlayHeroMovementAnims()
    {
        return false;
        return;
    }

    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    __NFUN_259__(Hero(Owner).HeroAnims[bool(Hero(Owner).HeroAnimSet)].Jump,, 0.1000000);
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    // End:0x70
    if(Hero(Owner).PlayerIsAiming())
    {
        GotoState('stateCasting');        
    }
    else
    {
        GotoState('stateIdle');
    }
    stop;                
}

state stateSleepyJump
{
    function bool CanPickSomethingUp()
    {
        return false;
        return;
    }

    function bool PlayHeroMovementAnims()
    {
        return false;
        return;
    }

    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    __NFUN_259__(Hero(Owner).HeroAnims[bool(Hero(Owner).HeroAnimSet)].Jump,, 0.1000000);
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    // End:0x70
    if(Hero(Owner).PlayerIsAiming())
    {
        GotoState('stateCasting');        
    }
    else
    {
        GotoState('stateIdle');
    }
    stop;                
}

state stateWebJump
{
    function bool CanPickSomethingUp()
    {
        return false;
        return;
    }

    function bool PlayHeroMovementAnims()
    {
        return false;
        return;
    }

    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    __NFUN_259__(Hero(Owner).HeroAnims[bool(Hero(Owner).HeroAnimSet)].Jump,, 0.1000000);
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    // End:0x70
    if(Hero(Owner).PlayerIsAiming())
    {
        GotoState('stateCasting');        
    }
    else
    {
        GotoState('stateIdle');
    }
    stop;                
}

state stateReactRictusempra
{
    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    __NFUN_259__('react_rictusempra',, 0.3000000);
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    // End:0x52
    if(Hero(Owner).PlayerIsAiming())
    {
        Hero(Owner).StopAiming();
    }
    GotoState('stateIdle');
    stop;        
}

state stateReactMimbleWimble
{
    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    __NFUN_259__('mimblewimble',, 0.3000000);
    FinishAnim();
    Hero(Owner).HeroAnimType = 0;
    // End:0x52
    if(Hero(Owner).PlayerIsAiming())
    {
        Hero(Owner).StopAiming();
    }
    GotoState('stateIdle');
    stop;        
}

state stateHeadShake
{
    function BeginState()
    {
        Hero(Owner).HeroAnimType = 1;
        return;
    }
Begin:

    bAnimNotReplaceable = true;
    __NFUN_259__('itchybush',, 0.1200000);
    FinishAnim();
    bAnimNotReplaceable = false;
    Hero(Owner).HeroAnimType = 0;
    GotoState('stateIdle');
    stop;    
}
