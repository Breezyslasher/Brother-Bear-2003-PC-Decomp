class RenderIterator extends Object
    native
    noexport;

struct ActorBuffer
{
    var byte Padding[520];
};

struct ActorNode
{
    var ActorBuffer ActorProxy;
    var Actor NextNode;
};

var() int MaxItems;
var int Index;
var transient PlayerPawn Observer;
var transient Actor Frame;

defaultproperties
{
    MaxItems=1
}