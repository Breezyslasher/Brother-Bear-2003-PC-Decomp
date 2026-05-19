class ShortCutBrowser extends UWindowDialogClientWindow;

const MAX_LISTS = 8;

struct List
{
    var string strName;
    var ShortCutList List;
};

var UWindowComboControl ComboBoxListTypes;
var UWindowComboControl ComboBoxGameStates;
var ShortCutButton buttonLaunch;
var int iNumLists;
var int iCurList;
var List ListArray[8];
var int iNumStates;
var int iCurState;
var array<string> StateArray;

function Created()
{
    super(UWindowWindow).Created();
    bTransient = false;
    ComboBoxListTypes = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 0.0000000, 0.0000000, 128.0000000, 16.0000000));
    ComboBoxListTypes.SetFont(0);
    ComboBoxListTypes.SetEditable(false);
    ComboBoxListTypes.SetButtons(false);
    ComboBoxListTypes.SetHelpText("ComboBoxListTypes help text");
    ComboBoxGameStates = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 128.0000000, 0.0000000, 94.0000000, 16.0000000));
    ComboBoxGameStates.SetFont(0);
    ComboBoxGameStates.SetEditable(false);
    ComboBoxGameStates.SetButtons(false);
    ComboBoxGameStates.SetHelpText("ComboBoxGameStates help text");
    buttonLaunch = ShortCutButton(CreateControl(Class'HGame.ShortCutButton', 222.0000000, 0.0000000, 64.0000000, 16.0000000));
    buttonLaunch.ShowWindow();
    buttonLaunch.CancelAcceptsFocus();
    buttonLaunch.ToolTipString = "Launch current shortcut";
    buttonLaunch.SetText("Launch");
    iCurList = 0;
    return;
}

function Activated()
{
    UpdateCurrentGameStateSelection();
    return;
}

function Resized()
{
    ListArray[iCurList].List.WinWidth = WinWidth;
    ListArray[iCurList].List.WinHeight = WinHeight - byte(4);
    ListArray[iCurList].List.Resized();
    super(UWindowWindow).Resized();
    return;
}

function AddList(string strName, ShortCutList newList)
{
    // End:0x1E
    if((newList == none) || (iNumLists + 1) >= 8)
    {
        return;
    }
    ComboBoxListTypes.AddItem(strName);
    ListArray[iNumLists].List = newList;
    ListArray[iNumLists].List.HideWindow();
    ListArray[iNumLists].strName = strName;
    // End:0x99
    if(iNumLists == 0)
    {
        ComboBoxListTypes.SetSelectedIndex(0);
        ListTypeComboBoxChanged();
    }
    iNumLists++;
    return;
}

function UpdateCurrentGameStateSelection()
{
    ComboBoxGameStates.SetSelectedIndex(ComboBoxGameStates.List.FindItemIndex(GetPlayerOwner().CurrentGameState, true));
    return;
}

function AddGameState(string strState)
{
    // End:0x0F
    if(Len(strState) == 0)
    {
        return;
    }
    ComboBoxGameStates.AddItem(strState);
    iNumStates++;
    return;
}

function Notify(UWindowDialogControl C, byte E)
{
    super.Notify(C, E);
    switch(E)
    {
        // End:0x4B
        case 1:
            switch(C)
            {
                // End:0x34
                case ComboBoxListTypes:
                    ListTypeComboBoxChanged();
                    // End:0x48
                    break;
                // End:0x45
                case ComboBoxGameStates:
                    GameStateComboBoxChanged();
                    // End:0x48
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x8B
            break;
        // End:0x88
        case 2:
            switch(C)
            {
                // End:0x82
                case buttonLaunch:
                    ListArray[iCurList].List.OnLaunchButton();
                    FocusWindow();
                    // End:0x85
                    break;
                // End:0xFFFF
                default:
                    break;
            }
            // End:0x8B
            break;
        // End:0xFFFF
        default:
            break;
    }
    return;
}

function GameStateComboBoxChanged()
{
    Hero(GetPlayerOwner()).SetGameState(ComboBoxGameStates.GetValue());
    return;
}

function ListTypeComboBoxChanged()
{
    local string strNewName;
    local int I;

    I = 0;
    strNewName = ComboBoxListTypes.GetValue();
    J0x1C:

    // End:0xE1 [Loop If]
    if(I < 8)
    {
        // End:0xD7
        if(strNewName == ListArray[I].strName)
        {
            ListArray[iCurList].List.HideWindow();
            ListArray[iCurList].List.CancelAcceptsFocus();
            iCurList = I;
            ListArray[I].List.ShowWindow();
            ListArray[I].List.SetAcceptsFocus();
            ListArray[I].List.Reset();
            Resized();
            return;
        }
        ++I;
        // [Loop Continue]
        goto J0x1C;
    }
    return;
}
