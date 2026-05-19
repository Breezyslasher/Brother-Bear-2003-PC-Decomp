class BaseCamTarget extends HiddenHPawn
    config;

var Actor aAttachedTo;
var Vector vOffset;
var bool bRelative;
var BaseCam Cam;

function bool IsAttached()
{
    return aAttachedTo != none;
    return;
}

function SetOffset(Vector V)
{
    vOffset = V;
    UpdateOrientation();
    return;
}

function SetXOffset(float X)
{
    vOffset.X = X;
    UpdateOrientation();
    return;
}

function SetYOffset(float Y)
{
    vOffset.Y = Y;
    UpdateOrientation();
    return;
}

function SetZOffset(float Z)
{
    vOffset.Z = Z;
    UpdateOrientation();
    return;
}

function SetRelative(bool R)
{
    bRelative = R;
    UpdateOrientation();
    return;
}

function SetAttachedTo(Actor A)
{
    aAttachedTo = A;
    UpdateOrientation();
    TickParent = aAttachedTo;
    return;
}

function bool SetAttachedToByName(name nName)
{
    local Actor A;

    // End:0xEC
    if(nName != 'None')
    {
        // End:0xEB
        foreach AllActors(Class'Engine.Actor', A)
        {
            // End:0xEA
            if((A.Name == nName) || A.CutName ~= string(nName))
            {
                aAttachedTo = A;
                // End:0x92
                if(bRelative)
                {
                    SetLocation(aAttachedTo.Location + (vOffset >> aAttachedTo.Rotation));                    
                }
                else
                {
                    SetLocation(aAttachedTo.Location + vOffset);
                }
                TickParent = aAttachedTo;
                playerHero.ClientMessage("CamTarget is AttachedTo: " $ string(aAttachedTo));                
                return true;
            }            
        }        
    }
    playerHero.ClientMessage("Could not find targetActor with the name -> " $ string(nName));
    playerHero.ClientMessage("Valid names you can use are as follows:");
    // End:0x18F
    foreach AllActors(Class'Engine.Actor', A)
    {
        playerHero.ClientMessage(string(A));        
    }    
    return false;
    return;
}

function bool SetAttachedToByCutName(string sCutName)
{
    local Actor A;

    // End:0x19
    if(sCutName ~= "none")
    {
        aAttachedTo = none;
        return true;
    }
    // End:0xC3
    foreach AllActors(Class'Engine.Actor', A)
    {
        // End:0xC2
        if((A.CutName ~= sCutName) || string(A.Name) ~= sCutName)
        {
            aAttachedTo = A;
            // End:0x9C
            if(bRelative)
            {
                SetLocation(aAttachedTo.Location + (vOffset >> aAttachedTo.Rotation));                
            }
            else
            {
                SetLocation(aAttachedTo.Location + vOffset);
            }
            TickParent = aAttachedTo;            
            return true;
        }        
    }    
    Cam.CutErrorString = "baseCam target could not find the actor with the CutName: " $ sCutName;
    return false;
    return;
}

function SetNewRotation(Rotator Rot)
{
    DesiredRotation = Rot;
    DesiredRotation.Yaw = DesiredRotation.Yaw & 65535;
    DesiredRotation.Pitch = DesiredRotation.Pitch & 65535;
    DesiredRotation.Roll = DesiredRotation.Roll & 65535;
    SetRotation(DesiredRotation);
    return;
}

event Tick(float fTimeDelta)
{
    super(HPawn).Tick(fTimeDelta);
    UpdateOrientation();
    return;
}

function UpdateOrientation()
{
    local Vector Delta;

    // End:0x95
    if(aAttachedTo != none)
    {
        Delta = Vec(0.0000000, 0.0000000, aAttachedTo.SavedPrePivotZ);
        SetNewRotation(aAttachedTo.Rotation);
        // End:0x76
        if(bRelative)
        {
            SetLocation((aAttachedTo.Location + Delta) + (vOffset >> Rotation));            
        }
        else
        {
            SetLocation((aAttachedTo.Location + Delta) + vOffset);
        }
    }
    return;
}

defaultproperties
{
    bIgnoreZonePainDamage=true
}