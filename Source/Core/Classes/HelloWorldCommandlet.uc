class HelloWorldCommandlet extends Commandlet
    transient;

var int intparm;
var string strparm;

function int Main(string Parms)
{
    LogInternal("Hello, world!");
    // End:0x40
    if(Parms != "")
    {
        LogInternal("Command line parameters=" $ Parms);
    }
    // End:0x6D
    if(intparm != 0)
    {
        LogInternal("You specified intparm=" $ string(intparm));
    }
    // End:0x9A
    if(strparm != "")
    {
        LogInternal("You specified strparm=" $ strparm);
    }
    return;
}

defaultproperties
{
    HelpCmd="HelloWorld"
    HelpOneLiner="Sample"
    HelpUsage="HelloWorld"
    HelpParm(0)="IntParm"
    HelpParm(1)="StrParm"
    HelpDesc(0)="An integer parameter"
    HelpDesc(1)="A string parameter"
}