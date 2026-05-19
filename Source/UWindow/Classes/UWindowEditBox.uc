class UWindowEditBox extends UWindowDialogControl;

var string Value;
var string Value2;
var int CaretOffset;
var int MaxLength;
var float LastDrawTime;
var bool bShowCaret;
var float Offset;
var UWindowDialogControl NotifyOwner;
var bool bNumericOnly;
var bool bNumericFloat;
var bool bCanEdit;
var bool bAllSelected;
var bool bSelectOnFocus;
var bool bDelayedNotify;
var bool bChangePending;
var bool bControlDown;
var bool bShiftDown;
var bool bHistory;
var bool bKeyDown;
var UWindowEditBoxHistory HistoryList;
var UWindowEditBoxHistory CurrentHistory;

function Created()
{
    super.Created();
    bCanEdit = true;
    bControlDown = false;
    bShiftDown = false;
    MaxLength = 255;
    CaretOffset = 0;
    Offset = 0.0000000;
    LastDrawTime = GetLevel().TimeSeconds;
    return;
}

function SetHistory(bool bInHistory)
{
    bHistory = bInHistory;
    // End:0x4B
    if(bHistory && HistoryList == none)
    {
        HistoryList = new (none) Class'UWindow.UWindowEditBoxHistory';
        HistoryList.SetupSentinel();
        CurrentHistory = none;        
    }
    else
    {
        // End:0x71
        if(!bHistory && HistoryList != none)
        {
            HistoryList = none;
            CurrentHistory = none;
        }
    }
    return;
}

function SetEditable(bool bEditable)
{
    bCanEdit = bEditable;
    return;
}

function SetValue(string NewValue, optional string NewValue2)
{
    Value = NewValue;
    Value2 = NewValue2;
    // End:0x34
    if(CaretOffset > Len(Value))
    {
        CaretOffset = Len(Value);
    }
    Notify(1);
    return;
}

function Clear()
{
    CaretOffset = 0;
    Value = "";
    Value2 = "";
    bAllSelected = false;
    // End:0x33
    if(bDelayedNotify)
    {
        bChangePending = true;        
    }
    else
    {
        Notify(1);
    }
    return;
}

function SelectAll()
{
    // End:0x2C
    if(bCanEdit && Value != "")
    {
        CaretOffset = Len(Value);
        bAllSelected = true;
    }
    return;
}

function string GetValue()
{
    return Value;
    return;
}

function string GetValue2()
{
    return Value2;
    return;
}

function Notify(byte E)
{
    // End:0x22
    if(NotifyOwner != none)
    {
        NotifyOwner.Notify(E);        
    }
    else
    {
        super.Notify(E);
    }
    return;
}

function InsertText(string Text)
{
    local int I;

    I = 0;
    J0x07:

    // End:0x38 [Loop If]
    if(I < Len(Text))
    {
        Insert(bool(Asc(Mid(Text, I, 1))));
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    return;
}

function bool Insert(byte C)
{
    local string NewValue;

    NewValue = (Left(Value, CaretOffset) $ Chr(bool(C))) $ Mid(Value, CaretOffset);
    // End:0x3D
    if(Len(NewValue) > MaxLength)
    {
        return false;
    }
    CaretOffset++;
    Value = NewValue;
    // End:0x63
    if(bDelayedNotify)
    {
        bChangePending = true;        
    }
    else
    {
        Notify(1);
    }
    return true;
    return;
}

function bool Backspace()
{
    local string NewValue;

    // End:0x0D
    if(CaretOffset == 0)
    {
        return false;
    }
    NewValue = Left(Value, CaretOffset - 1) $ Mid(Value, CaretOffset);
    CaretOffset--;
    Value = NewValue;
    // End:0x56
    if(bDelayedNotify)
    {
        bChangePending = true;        
    }
    else
    {
        Notify(1);
    }
    return true;
    return;
}

function bool Delete()
{
    local string NewValue;

    // End:0x13
    if(CaretOffset == Len(Value))
    {
        return false;
    }
    NewValue = Left(Value, CaretOffset) $ Mid(Value, CaretOffset + 1);
    Value = NewValue;
    Notify(1);
    return true;
    return;
}

function bool WordLeft()
{
    J0x00:
    // End:0x2F [Loop If]
    if((CaretOffset > 0) && Mid(Value, CaretOffset - 1, 1) == " ")
    {
        CaretOffset--;
        // [Loop Continue]
        goto J0x00;
    }
    J0x2F:

    // End:0x5E [Loop If]
    if((CaretOffset > 0) && Mid(Value, CaretOffset - 1, 1) != " ")
    {
        CaretOffset--;
        // [Loop Continue]
        goto J0x2F;
    }
    LastDrawTime = GetLevel().TimeSeconds;
    bShowCaret = true;
    return true;
    return;
}

function bool MoveLeft()
{
    // End:0x0D
    if(CaretOffset == 0)
    {
        return false;
    }
    CaretOffset--;
    LastDrawTime = GetLevel().TimeSeconds;
    bShowCaret = true;
    return true;
    return;
}

function bool MoveRight()
{
    // End:0x13
    if(CaretOffset == Len(Value))
    {
        return false;
    }
    CaretOffset++;
    LastDrawTime = GetLevel().TimeSeconds;
    bShowCaret = true;
    return true;
    return;
}

function bool WordRight()
{
    J0x00:
    // End:0x32 [Loop If]
    if((CaretOffset < Len(Value)) && Mid(Value, CaretOffset, 1) != " ")
    {
        CaretOffset++;
        // [Loop Continue]
        goto J0x00;
    }
    J0x32:

    // End:0x64 [Loop If]
    if((CaretOffset < Len(Value)) && Mid(Value, CaretOffset, 1) == " ")
    {
        CaretOffset++;
        // [Loop Continue]
        goto J0x32;
    }
    LastDrawTime = GetLevel().TimeSeconds;
    bShowCaret = true;
    return true;
    return;
}

function bool MoveHome()
{
    CaretOffset = 0;
    LastDrawTime = GetLevel().TimeSeconds;
    bShowCaret = true;
    return true;
    return;
}

function bool MoveEnd()
{
    CaretOffset = Len(Value);
    LastDrawTime = GetLevel().TimeSeconds;
    bShowCaret = true;
    return true;
    return;
}

function EditCopy()
{
    // End:0x2B
    if(bAllSelected || !bCanEdit)
    {
        GetPlayerOwner().CopyToClipboard(Value);
    }
    return;
}

function EditPaste()
{
    // End:0x2E
    if(bCanEdit)
    {
        // End:0x18
        if(bAllSelected)
        {
            Clear();
        }
        InsertText(GetPlayerOwner().PasteFromClipboard());
    }
    return;
}

function EditCut()
{
    // End:0x38
    if(bCanEdit)
    {
        // End:0x35
        if(bAllSelected)
        {
            GetPlayerOwner().CopyToClipboard(Value);
            bAllSelected = false;
            Clear();
        }        
    }
    else
    {
        EditCopy();
    }
    return;
}

function KeyType(int Key, float MouseX, float MouseY)
{
    // End:0x8E
    if(bCanEdit && bKeyDown)
    {
        // End:0x8E
        if(!bControlDown)
        {
            // End:0x2E
            if(bAllSelected)
            {
                Clear();
            }
            bAllSelected = false;
            // End:0x68
            if(bNumericOnly)
            {
                // End:0x65
                if((Key >= 48) && Key <= 57)
                {
                    Insert(bool(Key));
                }                
            }
            else
            {
                // End:0x8E
                if((Key >= 32) && Key < 128)
                {
                    Insert(bool(Key));
                }
            }
        }
    }
    return;
}

function KeyUp(int Key, float X, float Y)
{
    local PlayerPawn p;

    bKeyDown = false;
    p = GetPlayerOwner();
    switch(Key)
    {
        // End:0x35
        case bool(p.17):
            bControlDown = false;
            // End:0x52
            break;
        // End:0x4F
        case bool(p.16):
            bShiftDown = false;
            // End:0x52
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function KeyDown(int Key, float X, float Y)
{
    local PlayerPawn p;

    bKeyDown = true;
    p = GetPlayerOwner();
    switch(Key)
    {
        // End:0x35
        case bool(p.17):
            bControlDown = true;
            // End:0x45A
            break;
        // End:0x4F
        case bool(p.16):
            bShiftDown = true;
            // End:0x45A
            break;
        // End:0x61
        case bool(p.27):
            // End:0x45A
            break;
        // End:0xD7
        case bool(p.13):
            // End:0xD4
            if(bCanEdit)
            {
                // End:0xCC
                if(bHistory)
                {
                    // End:0xC1
                    if(Value != "")
                    {
                        CurrentHistory = UWindowEditBoxHistory(HistoryList.Insert(Class'UWindow.UWindowEditBoxHistory'));
                        CurrentHistory.HistoryText = Value;
                    }
                    CurrentHistory = HistoryList;
                }
                Notify(7);
            }
            // End:0x45A
            break;
        // End:0xFA
        case bool(p.236):
            // End:0xF7
            if(bCanEdit)
            {
                Notify(14);
            }
            // End:0x45A
            break;
        // End:0x11D
        case bool(p.237):
            // End:0x11A
            if(bCanEdit)
            {
                Notify(15);
            }
            // End:0x45A
            break;
        // End:0x158
        case bool(p.39):
            // End:0x14D
            if(bCanEdit)
            {
                // End:0x147
                if(bControlDown)
                {
                    WordRight();                    
                }
                else
                {
                    MoveRight();
                }
            }
            bAllSelected = false;
            // End:0x45A
            break;
        // End:0x193
        case bool(p.37):
            // End:0x188
            if(bCanEdit)
            {
                // End:0x182
                if(bControlDown)
                {
                    WordLeft();                    
                }
                else
                {
                    MoveLeft();
                }
            }
            bAllSelected = false;
            // End:0x45A
            break;
        // End:0x215
        case bool(p.38):
            // End:0x212
            if(bCanEdit && bHistory)
            {
                bAllSelected = false;
                // End:0x212
                if((CurrentHistory != none) && CurrentHistory.Next != none)
                {
                    CurrentHistory = UWindowEditBoxHistory(CurrentHistory.Next);
                    SetValue(CurrentHistory.HistoryText);
                    MoveEnd();
                }
            }
            // End:0x45A
            break;
        // End:0x297
        case bool(p.40):
            // End:0x294
            if(bCanEdit && bHistory)
            {
                bAllSelected = false;
                // End:0x294
                if((CurrentHistory != none) && CurrentHistory.Prev != none)
                {
                    CurrentHistory = UWindowEditBoxHistory(CurrentHistory.Prev);
                    SetValue(CurrentHistory.HistoryText);
                    MoveEnd();
                }
            }
            // End:0x45A
            break;
        // End:0x2C0
        case bool(p.36):
            // End:0x2B5
            if(bCanEdit)
            {
                MoveHome();
            }
            bAllSelected = false;
            // End:0x45A
            break;
        // End:0x2E9
        case bool(p.35):
            // End:0x2DE
            if(bCanEdit)
            {
                MoveEnd();
            }
            bAllSelected = false;
            // End:0x45A
            break;
        // End:0x324
        case bool(p.8):
            // End:0x319
            if(bCanEdit)
            {
                // End:0x313
                if(bAllSelected)
                {
                    Clear();                    
                }
                else
                {
                    Backspace();
                }
            }
            bAllSelected = false;
            // End:0x45A
            break;
        // End:0x35F
        case bool(p.46):
            // End:0x354
            if(bCanEdit)
            {
                // End:0x34E
                if(bAllSelected)
                {
                    Clear();                    
                }
                else
                {
                    Delete();
                }
            }
            bAllSelected = false;
            // End:0x45A
            break;
        // End:0x36E
        case bool(p.190):
        // End:0x395
        case bool(p.110):
            // End:0x392
            if(bNumericFloat)
            {
                Insert(bool(Asc(".")));
            }
            // End:0x45A
            break;
        // End:0xFFFF
        default:
            // End:0x416
            if(bControlDown)
            {
                // End:0x3C7
                if((Key == Asc("c")) || Key == Asc("C"))
                {
                    EditCopy();
                }
                // End:0x3ED
                if((Key == Asc("v")) || Key == Asc("V"))
                {
                    EditPaste();
                }
                // End:0x413
                if((Key == Asc("x")) || Key == Asc("X"))
                {
                    EditCut();
                }                
            }
            else
            {
                // End:0x442
                if(NotifyOwner != none)
                {
                    NotifyOwner.KeyDown(Key, X, Y);                    
                }
                else
                {
                    super.KeyDown(Key, X, Y);
                }
            }
            // End:0x45A
            break;
            break;
    }
    return;
}

function Click(float X, float Y)
{
    Notify(2);
    return;
}

function LMouseDown(float X, float Y)
{
    super(UWindowWindow).LMouseDown(X, Y);
    Notify(10);
    return;
}

function Paint(Canvas C, float X, float Y)
{
    local float W, H, TextY;

    C.Font = Root.Fonts[Font];
    TextSize(C, "A", W, H);
    TextY = (WinHeight - H) / byte(2);
    TextSize(C, Left(Value, CaretOffset), W, H);
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    // End:0xD8
    if((W + Offset) < byte(0))
    {
        Offset = -W;
    }
    // End:0x121
    if((W + Offset) > (WinWidth - byte(2)))
    {
        Offset = (WinWidth - byte(2)) - W;
        // End:0x121
        if(Offset > byte(0))
        {
            Offset = 0.0000000;
        }
    }
    C.DrawColor = TextColor;
    // End:0x1ED
    if(bAllSelected)
    {
        DrawStretchedTexture(C, Offset + byte(1), TextY, W, H, Texture'UWindow.WhiteTexture');
        C.DrawColor.R = bool(255 ^ bool(C.DrawColor.R));
        C.DrawColor.G = bool(255 ^ bool(C.DrawColor.G));
        C.DrawColor.B = bool(255 ^ bool(C.DrawColor.B));
    }
    ClipText(C, Offset + byte(1), TextY, Value);
    // End:0x22E
    if(!bHasKeyboardFocus || !bCanEdit)
    {
        bShowCaret = false;        
    }
    else
    {
        // End:0x28D
        if((GetLevel().TimeSeconds > (LastDrawTime + 0.3000000)) || GetLevel().TimeSeconds < LastDrawTime)
        {
            LastDrawTime = GetLevel().TimeSeconds;
            bShowCaret = !bShowCaret;
        }
    }
    // End:0x2B9
    if(bShowCaret)
    {
        ClipText(C, (Offset + W) - byte(1), TextY, "|");
    }
    return;
}

function Close(optional bool bByParent)
{
    // End:0x19
    if(bChangePending)
    {
        bChangePending = false;
        Notify(1);
    }
    bKeyDown = false;
    super(UWindowWindow).Close(bByParent);
    return;
}

function FocusOtherWindow(UWindowWindow W)
{
    // End:0x19
    if(bChangePending)
    {
        bChangePending = false;
        Notify(1);
    }
    // End:0x3B
    if(NotifyOwner != none)
    {
        NotifyOwner.FocusOtherWindow(W);        
    }
    else
    {
        super(UWindowWindow).FocusOtherWindow(W);
    }
    return;
}

function KeyFocusEnter()
{
    // End:0x1C
    if(bSelectOnFocus && !bHasKeyboardFocus)
    {
        SelectAll();
    }
    super.KeyFocusEnter();
    return;
}

function DoubleClick(float X, float Y)
{
    super(UWindowWindow).DoubleClick(X, Y);
    SelectAll();
    return;
}

function KeyFocusExit()
{
    bAllSelected = false;
    super.KeyFocusExit();
    return;
}
