class UWindowListControl extends UWindowDialogControl;

var Class<UWindowList> ListClass;
var UWindowList Items;

function DrawItem(Canvas C, UWindowList Item, float X, float Y, float W, float H)
{
    return;
}

function Created()
{
    super.Created();
    Items = new ListClass;
    Items.Last = Items;
    Items.Next = none;
    Items.Prev = none;
    Items.Sentinel = Items;
    return;
}
