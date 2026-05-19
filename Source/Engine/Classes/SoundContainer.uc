class SoundContainer extends Object
    native;

struct SoundSet
{
    var() Sound Sound;
    var() float Pitch;
    var() float PitchVar;
    var() float Volume;
    var() float VolumeVar;
};

struct CreatureSoundGroup
{
    var() Sound Sound0;
    var() Sound Sound1;
    var() Sound Sound2;
    var() Sound Sound3;
    var() Sound Sound4;
    var() Sound Sound5;
    var() Sound Sound6;
    var() Sound Sound7;
    var() Sound Sound8;
    var() Sound Sound9;
    var() int NumSounds;
    var() float Pitch;
    var() float PitchVar;
    var() float Volume;
    var() float VolumeVar;
    var() float Radius;
};
