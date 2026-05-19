class TriggerChangeBearCamera extends Triggers;

var(Camera) bool LookAtOffsetChange;
var(Camera) Vector LookAtOffset_;
var(Camera) bool LookAtDistanceChange;
var(Camera) float LookAtDistance_;
var(Camera) bool RotTightnessChange;
var(Camera) float RotTightness_;
var(Camera) bool RotSpeedChange;
var(Camera) float RotSpeed_;
var(Camera) bool MoveTightnessChange;
var(Camera) float MoveTightness_;
var(Camera) bool MoveSpeedChange;
var(Camera) float MoveSpeed_;
var(Camera) bool MinPitchDegreesChange;
var(Camera) float MinPitchDegrees_;
var(Camera) bool MaxPitchDegreesChange;
var(Camera) float MaxPitchDegrees_;
var(Camera) bool YawOffsetDegreesChange;
var(Camera) float YawOffsetDegrees_;

function Trigger(Actor Other, Pawn EventInstigator)
{
    // End:0x39
    if(LookAtOffsetChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetOffset(LookAtOffset_);
    }
    // End:0x72
    if(LookAtDistanceChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetDistance(LookAtDistance_);
    }
    // End:0xAB
    if(RotTightnessChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetRotTightness(RotTightness_);
    }
    // End:0xE4
    if(RotSpeedChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetRotSpeed(RotSpeed_);
    }
    // End:0x11D
    if(MoveTightnessChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetMoveTightness(MoveTightness_);
    }
    // End:0x156
    if(MoveSpeedChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetMoveSpeed(MoveSpeed_);
    }
    // End:0x196
    if(MinPitchDegreesChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetMinPitch(byte(ConvertToUTValue(MinPitchDegrees_)));
    }
    // End:0x1D6
    if(MaxPitchDegreesChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetMaxPitch(byte(ConvertToUTValue(MaxPitchDegrees_)));
    }
    // End:0x215
    if(YawOffsetDegreesChange)
    {
        BearsCam(BearHero(Level.PlayerHeroActor).Cam).SetExtraYaw(ConvertToUTValue(YawOffsetDegrees_));
    }
    return;
}

function int ConvertToUTValue(float degrees)
{
    LogInternal((string(self) $ " Converting ") $ string(degrees));
    return bool((degrees * 65536.0000000) / 360.0000000);
    return;
}
