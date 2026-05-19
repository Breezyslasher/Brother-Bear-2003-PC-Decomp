class Creatures extends HChar
    config;

function PreBeginPlay()
{
    super.PreBeginPlay();
    // End:0x48
    if(Shadow != none)
    {
        LogInternal(string(self) $ " Setting MultiDecalLevel to 10");
        Shadow.MultiDecalLevel = 10;
    }
    return;
}
