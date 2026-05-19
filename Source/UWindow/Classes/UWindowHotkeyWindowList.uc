class UWindowHotkeyWindowList extends UWindowList;

var UWindowWindow Window;

function UWindowHotkeyWindowList FindWindow(UWindowWindow W)
{
    local UWindowHotkeyWindowList L;

    L = UWindowHotkeyWindowList(Next);
    J0x10:

    // End:0x55 [Loop If]
    if(L != none)
    {
        // End:0x39
        if(L.Window == W)
        {
            return L;
        }
        L = UWindowHotkeyWindowList(L.Next);
        // [Loop Continue]
        goto J0x10;
    }
    return none;
    return;
}
