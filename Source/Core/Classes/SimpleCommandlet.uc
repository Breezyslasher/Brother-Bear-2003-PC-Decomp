class SimpleCommandlet extends Commandlet
    transient;

var int intparm;

function int TestFunction()
{
    return 666;
    return;
}

function int Main(string Parms)
{
    local int temp;
    local float floattemp;
    local string textstring, otherstring;

    LogInternal("Simple commandlet says hi.");
    LogInternal("Testing function calling.");
    temp = TestFunction();
    LogInternal("Function call returned" @ string(temp));
    LogInternal("Testing cast to int.");
    floattemp = 3.0000000;
    temp = bool(floattemp);
    LogInternal((("Temp is cast from " $ string(floattemp)) $ " to ") $ string(temp));
    LogInternal("Testing min()");
    temp = Min(32, TestFunction());
    LogInternal("Temp is min(32, 666): " $ string(temp));
    textstring = "wookie";
    LogInternal("3 is a " $ Left(textstring, 3));
    otherstring = "skywalker";
    otherstring = Mid(otherstring, InStr(otherstring, "a"));
    LogInternal("otherstring:" @ otherstring);
    return;
}

defaultproperties
{
    HelpCmd="Simple"
    HelpOneLiner="Simple"
    HelpUsage="Simple"
}