class UWindowClientWindow extends UWindowWindow;

function Close(optional bool bByParent)
{
    // End:0x20
    if(!bByParent)
    {
        ParentWindow.Close(bByParent);
    }
    super.Close(bByParent);
    return;
}
