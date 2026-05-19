class StarCrown extends Actor
    notplaceable;

var ParticleFX TestParticleA;
var ParticleFX TestParticleB;

function PostBeginPlay()
{
    TestParticleA = __NFUN_278__(Class'HPParticle.StarsOverHead', self);
    TestParticleA.AttachToOwner('Body_HeadEnd');
    __NFUN_260__('stars');
    return;
}

function Destroyed()
{
    // End:0x17
    if(TestParticleA != none)
    {
        TestParticleA.Destroy();
    }
    super.Destroyed();
    return;
}

defaultproperties
{
    DrawType=2
    Mesh=SkeletalMesh'HPModels.skstarcrownMesh'
    DrawScale=2.0000000
    CutName="DenahiStars"
}