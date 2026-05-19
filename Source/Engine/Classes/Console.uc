class Console extends Object
    transient
    native
    noexport;

const MaxBorder = 6;
const MaxLines = 64;
const MaxHistory = 16;
const TextMsgSize = 128;

enum EInputAction
{
    IST_None,                       // 0
    IST_Press,                      // 1
    IST_Hold,                       // 2
    IST_Release,                    // 3
    IST_Axis                        // 4
};

enum EInputKey
{
    IK_None,                        // 0
    IK_LeftMouse,                   // 1
    IK_RightMouse,                  // 2
    IK_Cancel,                      // 3
    IK_MiddleMouse,                 // 4
    IK_Unknown05,                   // 5
    IK_Unknown06,                   // 6
    IK_Unknown07,                   // 7
    IK_Backspace,                   // 8
    IK_Tab,                         // 9
    IK_Unknown0A,                   // 10
    IK_Unknown0B,                   // 11
    IK_Unknown0C,                   // 12
    IK_Enter,                       // 13
    IK_Unknown0E,                   // 14
    IK_Unknown0F,                   // 15
    IK_Shift,                       // 16
    IK_Ctrl,                        // 17
    IK_Alt,                         // 18
    IK_Pause,                       // 19
    IK_CapsLock,                    // 20
    IK_Unknown15,                   // 21
    IK_Unknown16,                   // 22
    IK_Unknown17,                   // 23
    IK_Unknown18,                   // 24
    IK_Unknown19,                   // 25
    IK_Unknown1A,                   // 26
    IK_Escape,                      // 27
    IK_Unknown1C,                   // 28
    IK_Unknown1D,                   // 29
    IK_Unknown1E,                   // 30
    IK_Unknown1F,                   // 31
    IK_Space,                       // 32
    IK_PageUp,                      // 33
    IK_PageDown,                    // 34
    IK_End,                         // 35
    IK_Home,                        // 36
    IK_Left,                        // 37
    IK_Up,                          // 38
    IK_Right,                       // 39
    IK_Down,                        // 40
    IK_Select,                      // 41
    IK_Print,                       // 42
    IK_Execute,                     // 43
    IK_PrintScrn,                   // 44
    IK_Insert,                      // 45
    IK_Delete,                      // 46
    IK_Help,                        // 47
    IK_0,                           // 48
    IK_1,                           // 49
    IK_2,                           // 50
    IK_3,                           // 51
    IK_4,                           // 52
    IK_5,                           // 53
    IK_6,                           // 54
    IK_7,                           // 55
    IK_8,                           // 56
    IK_9,                           // 57
    IK_Unknown3A,                   // 58
    IK_Unknown3B,                   // 59
    IK_Unknown3C,                   // 60
    IK_Unknown3D,                   // 61
    IK_Unknown3E,                   // 62
    IK_Unknown3F,                   // 63
    IK_Unknown40,                   // 64
    IK_A,                           // 65
    IK_B,                           // 66
    IK_C,                           // 67
    IK_D,                           // 68
    IK_E,                           // 69
    IK_F,                           // 70
    IK_G,                           // 71
    IK_H,                           // 72
    IK_I,                           // 73
    IK_J,                           // 74
    IK_K,                           // 75
    IK_L,                           // 76
    IK_M,                           // 77
    IK_N,                           // 78
    IK_O,                           // 79
    IK_P,                           // 80
    IK_Q,                           // 81
    IK_R,                           // 82
    IK_S,                           // 83
    IK_T,                           // 84
    IK_U,                           // 85
    IK_V,                           // 86
    IK_W,                           // 87
    IK_X,                           // 88
    IK_Y,                           // 89
    IK_Z,                           // 90
    IK_Unknown5B,                   // 91
    IK_Unknown5C,                   // 92
    IK_Unknown5D,                   // 93
    IK_Unknown5E,                   // 94
    IK_Unknown5F,                   // 95
    IK_NumPad0,                     // 96
    IK_NumPad1,                     // 97
    IK_NumPad2,                     // 98
    IK_NumPad3,                     // 99
    IK_NumPad4,                     // 100
    IK_NumPad5,                     // 101
    IK_NumPad6,                     // 102
    IK_NumPad7,                     // 103
    IK_NumPad8,                     // 104
    IK_NumPad9,                     // 105
    IK_GreyStar,                    // 106
    IK_GreyPlus,                    // 107
    IK_Separator,                   // 108
    IK_GreyMinus,                   // 109
    IK_NumPadPeriod,                // 110
    IK_GreySlash,                   // 111
    IK_F1,                          // 112
    IK_F2,                          // 113
    IK_F3,                          // 114
    IK_F4,                          // 115
    IK_F5,                          // 116
    IK_F6,                          // 117
    IK_F7,                          // 118
    IK_F8,                          // 119
    IK_F9,                          // 120
    IK_F10,                         // 121
    IK_F11,                         // 122
    IK_F12,                         // 123
    IK_F13,                         // 124
    IK_F14,                         // 125
    IK_F15,                         // 126
    IK_F16,                         // 127
    IK_F17,                         // 128
    IK_F18,                         // 129
    IK_F19,                         // 130
    IK_F20,                         // 131
    IK_F21,                         // 132
    IK_F22,                         // 133
    IK_F23,                         // 134
    IK_F24,                         // 135
    IK_Unknown88,                   // 136
    IK_Unknown89,                   // 137
    IK_Unknown8A,                   // 138
    IK_Unknown8B,                   // 139
    IK_Unknown8C,                   // 140
    IK_Unknown8D,                   // 141
    IK_Unknown8E,                   // 142
    IK_Unknown8F,                   // 143
    IK_NumLock,                     // 144
    IK_ScrollLock,                  // 145
    IK_Unknown92,                   // 146
    IK_Unknown93,                   // 147
    IK_Unknown94,                   // 148
    IK_Unknown95,                   // 149
    IK_Unknown96,                   // 150
    IK_Unknown97,                   // 151
    IK_Unknown98,                   // 152
    IK_Unknown99,                   // 153
    IK_Unknown9A,                   // 154
    IK_Unknown9B,                   // 155
    IK_Unknown9C,                   // 156
    IK_Unknown9D,                   // 157
    IK_Unknown9E,                   // 158
    IK_Unknown9F,                   // 159
    IK_LShift,                      // 160
    IK_RShift,                      // 161
    IK_LControl,                    // 162
    IK_RControl,                    // 163
    IK_UnknownA4,                   // 164
    IK_UnknownA5,                   // 165
    IK_UnknownA6,                   // 166
    IK_UnknownA7,                   // 167
    IK_UnknownA8,                   // 168
    IK_UnknownA9,                   // 169
    IK_UnknownAA,                   // 170
    IK_UnknownAB,                   // 171
    IK_UnknownAC,                   // 172
    IK_UnknownAD,                   // 173
    IK_UnknownAE,                   // 174
    IK_UnknownAF,                   // 175
    IK_UnknownB0,                   // 176
    IK_UnknownB1,                   // 177
    IK_UnknownB2,                   // 178
    IK_UnknownB3,                   // 179
    IK_UnknownB4,                   // 180
    IK_UnknownB5,                   // 181
    IK_UnknownB6,                   // 182
    IK_UnknownB7,                   // 183
    IK_UnknownB8,                   // 184
    IK_UnknownB9,                   // 185
    IK_Semicolon,                   // 186
    IK_Equals,                      // 187
    IK_Comma,                       // 188
    IK_Minus,                       // 189
    IK_Period,                      // 190
    IK_Slash,                       // 191
    IK_Tilde,                       // 192
    IK_UnknownC1,                   // 193
    IK_UnknownC2,                   // 194
    IK_UnknownC3,                   // 195
    IK_UnknownC4,                   // 196
    IK_UnknownC5,                   // 197
    IK_UnknownC6,                   // 198
    IK_UnknownC7,                   // 199
    IK_Joy1,                        // 200
    IK_Joy2,                        // 201
    IK_Joy3,                        // 202
    IK_Joy4,                        // 203
    IK_Joy5,                        // 204
    IK_Joy6,                        // 205
    IK_Joy7,                        // 206
    IK_Joy8,                        // 207
    IK_Joy9,                        // 208
    IK_Joy10,                       // 209
    IK_Joy11,                       // 210
    IK_Joy12,                       // 211
    IK_Joy13,                       // 212
    IK_Joy14,                       // 213
    IK_Joy15,                       // 214
    IK_Joy16,                       // 215
    IK_UnknownD8,                   // 216
    IK_UnknownD9,                   // 217
    IK_UnknownDA,                   // 218
    IK_LeftBracket,                 // 219
    IK_Backslash,                   // 220
    IK_RightBracket,                // 221
    IK_SingleQuote,                 // 222
    IK_UnknownDF,                   // 223
    IK_JoyX,                        // 224
    IK_JoyY,                        // 225
    IK_JoyZ,                        // 226
    IK_JoyR,                        // 227
    IK_MouseX,                      // 228
    IK_MouseY,                      // 229
    IK_MouseZ,                      // 230
    IK_MouseW,                      // 231
    IK_JoyU,                        // 232
    IK_JoyV,                        // 233
    IK_UnknownEA,                   // 234
    IK_UnknownEB,                   // 235
    IK_MouseWheelUp,                // 236
    IK_MouseWheelDown,              // 237
    IK_Unknown10E,                  // 238
    UK_Unknown10F,                  // 239
    IK_UnknownF0,                   // 240
    IK_UnknownF1,                   // 241
    IK_UnknownF2,                   // 242
    IK_UnknownF3,                   // 243
    IK_UnknownF4,                   // 244
    IK_UnknownF5,                   // 245
    IK_Attn,                        // 246
    IK_CrSel,                       // 247
    IK_ExSel,                       // 248
    IK_ErEof,                       // 249
    IK_Play,                        // 250
    IK_Zoom,                        // 251
    IK_NoName,                      // 252
    IK_PA1,                         // 253
    IK_OEMClear                     // 254
};

var private const int vtblOut;
var Viewport Viewport;
var int HistoryTop;
var int HistoryBot;
var int HistoryCur;
var string TypedStr;
var string History[16];
var int Scrollback;
var int NumLines;
var int TopLine;
var int TextLines;
var float MsgTime;
var float MsgTickTime;
var string MsgText[64];
var name MsgType[64];
var PlayerReplicationInfo MsgPlayer[64];
var float MsgTick[64];
var int BorderSize;
var int ConsoleLines;
var int BorderLines;
var int BorderPixels;
var float ConsolePos;
var float ConsoleDest;
var float FrameX;
var float FrameY;
var Texture ConBackground;
var Texture Border;
var bool bNoStuff;
var bool bTyping;
var bool bNoDrawWorld;
var bool bDrewWorld;
var bool bTimeDemo;
var bool bStartTimeDemo;
var bool bRestartTimeDemo;
var bool bSaveTimeDemoToFile;
var float StartTime;
var float ExtraTime;
var float LastFrameTime;
var float LastSecondStartTime;
var int FrameCount;
var int LastSecondFrameCount;
var float MinFPS;
var float MaxFPS;
var float LastSecFPS;
var Font TimeDemoFont;
var float FadeOutTime;
var float FadeInTime;
var localized string LoadingMessage;
var localized string SavingMessage;
var localized string ConnectingMessage;
var localized string PausedMessage;
var localized string PrecachingMessage;
var localized string FrameRateText;
var localized string AvgText;
var localized string LastSecText;
var localized string MinText;
var localized string MaxText;
var localized string fpsText;
var localized string SecondsText;
var localized string FramesText;

// Export UConsole::execConsoleCommand(FFrame&, void* const)
native function bool ConsoleCommand(coerce string S);

// Export UConsole::execSaveTimeDemo(FFrame&, void* const)
native function SaveTimeDemo(string S);

// Export UConsole::execCreateNativeFont(FFrame&, void* const)
native function Font CreateNativeFont(string FontName, int Height);

exec function Type()
{
    TypedStr = "";
    GotoState('Typing');
    return;
}

exec function Talk()
{
    TypedStr = "Say ";
    bNoStuff = true;
    GotoState('Typing');
    return;
}

exec function TeamTalk()
{
    TypedStr = "TeamSay ";
    bNoStuff = true;
    GotoState('Typing');
    return;
}

exec function ViewUp()
{
    BorderSize = Clamp(BorderSize - 1, 0, 6);
    return;
}

exec function ViewDown()
{
    BorderSize = Clamp(BorderSize + 1, 0, 6);
    return;
}

function string GetMsgText(int Index)
{
    return MsgText[Index];
    return;
}

function SetMsgText(int Index, string NewMsgText)
{
    MsgText[Index] = NewMsgText;
    return;
}

function name GetMsgType(int Index)
{
    return MsgType[Index];
    return;
}

function SetMsgType(int Index, name NewMsgType)
{
    MsgType[Index] = NewMsgType;
    return;
}

function PlayerReplicationInfo GetMsgPlayer(int Index)
{
    return MsgPlayer[Index];
    return;
}

function SetMsgPlayer(int Index, PlayerReplicationInfo NewMsgPlayer)
{
    MsgPlayer[Index] = NewMsgPlayer;
    return;
}

function float GetMsgTick(int Index)
{
    return MsgTick[Index];
    return;
}

function SetMsgTick(int Index, int NewMsgTick)
{
    MsgTick[Index] = byte(NewMsgTick);
    return;
}

function ClearMessages()
{
    local int I;

    I = 0;
    J0x07:

    // End:0x5A [Loop If]
    if(I < 64)
    {
        MsgText[I] = "";
        MsgType[I] = 'None';
        MsgPlayer[I] = none;
        MsgTick[I] = 0.0000000;
        I++;
        // [Loop Continue]
        goto J0x07;
    }
    MsgTime = 0.0000000;
    return;
}

event Message(PlayerReplicationInfo PRI, coerce string Msg, name N)
{
    // End:0x93
    if(Msg != "")
    {
        TopLine = bool(byte(TopLine + 1) % byte(64));
        NumLines = Min(NumLines + 1, 64 - 1);
        MsgType[TopLine] = N;
        MsgTime = 6.0000000;
        TextLines++;
        MsgText[TopLine] = Msg;
        MsgPlayer[TopLine] = PRI;
        MsgTick[TopLine] = MsgTickTime + MsgTime;
    }
    return;
}

event AddString(coerce string Msg)
{
    // End:0x8F
    if(Msg != "")
    {
        TopLine = bool(byte(TopLine + 1) % byte(64));
        NumLines = Min(NumLines + 1, 64 - 1);
        MsgType[TopLine] = 'Event';
        MsgTime = 6.0000000;
        TextLines++;
        MsgText[TopLine] = Msg;
        MsgPlayer[TopLine] = none;
        MsgTick[TopLine] = MsgTickTime + MsgTime;
    }
    return;
}

event bool KeyType(Console.EInputKey Key)
{
    return;
}

event bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
{
    // End:0x54
    if(Viewport.Actor.myHUD != none)
    {
        // End:0x54
        if(Viewport.Actor.myHUD.ProcessKeyEvent(bool(Key), bool(Action), Delta))
        {
            return true;
        }
    }
    // End:0x67
    if(bool(Action) != bool(1))
    {
        return false;        
    }
    else
    {
        // End:0xA5
        if(bool(Key) == bool(192))
        {
            // End:0x99
            if(ConsoleDest == 0.0000000)
            {
                ConsoleDest = 0.6000000;
                GotoState('Typing');                
            }
            else
            {
                GotoState('None');
            }
            return true;            
        }
        else
        {
            return false;
        }
    }
    return;
}

event Tick(float Delta)
{
    local int I;

    MsgTickTime += Delta;
    // End:0x37
    if(ConsolePos < ConsoleDest)
    {
        ConsolePos = FMin(ConsolePos + Delta, ConsoleDest);        
    }
    else
    {
        // End:0x5F
        if(ConsolePos > ConsoleDest)
        {
            ConsolePos = FMax(ConsolePos - Delta, ConsoleDest);
        }
    }
    // End:0x89
    if(((MsgTime -= Delta) <= 0.0000000) && TextLines > 0)
    {
        TextLines--;
    }
    return;
}

event PreRender(Canvas C)
{
    return;
}

event VideoChange()
{
    return;
}

event NotifyLevelChange()
{
    bRestartTimeDemo = true;
    ClearMessages();
    return;
}

event ConnectFailure(string FailCode, string URL)
{
    return;
}

event DrawLevelInfo(Canvas C, string URL)
{
    return;
}

function DrawLevelAction(Canvas C)
{
    local string BigMessage;

    // End:0x8C
    if((Viewport.Actor.Level.Pauser != "") && bool(Viewport.Actor.Level.LevelAction) == bool(0))
    {
        C.Font = C.MedFont;
        BigMessage = PausedMessage;
        PrintActionMessage(C, BigMessage);
        return;
    }
    // End:0xDF
    if((bool(Viewport.Actor.Level.LevelAction) == bool(0)) || Viewport.Actor.bShowMenu)
    {
        BigMessage = "";
        return;        
    }
    else
    {
        // End:0x116
        if(bool(Viewport.Actor.Level.LevelAction) == bool(1))
        {
            BigMessage = LoadingMessage;            
        }
        else
        {
            // End:0x14D
            if(bool(Viewport.Actor.Level.LevelAction) == bool(2))
            {
                BigMessage = SavingMessage;                
            }
            else
            {
                // End:0x184
                if(bool(Viewport.Actor.Level.LevelAction) == bool(3))
                {
                    BigMessage = ConnectingMessage;                    
                }
                else
                {
                    // End:0x1B8
                    if(bool(Viewport.Actor.Level.LevelAction) == bool(4))
                    {
                        BigMessage = PrecachingMessage;
                    }
                }
            }
        }
    }
    // End:0x202
    if(BigMessage != "")
    {
        C.Style = 1;
        C.Font = C.LargeFont;
        PrintActionMessage(C, BigMessage);
    }
    return;
}

function PrintActionMessage(Canvas C, string BigMessage)
{
    local float XL, YL;

    C.bCenter = false;
    C.__NFUN_464__(BigMessage, XL, YL);
    C.SetPos((FrameX / byte(2)) - (XL / byte(2)), (FrameY / byte(2)) - (YL / byte(2)));
    C.__NFUN_465__(BigMessage, false);
    return;
}

event PostRender(Canvas C)
{
    local int YStart, YEnd, Y, I, J, Line,
	    iLine;

    // End:0x57
    if(bNoDrawWorld)
    {
        C.SetPos(0.0000000, 0.0000000);
        C.DrawPattern(Texture'Engine.Border', C.ClipX, C.ClipY, 1.0000000);
    }
    // End:0x71
    if(bTimeDemo)
    {
        TimeDemoCalc();
        TimeDemoRender(C);
    }
    DrawLevelAction(C);
    // End:0x110
    if(ConsoleLines > 0)
    {
        C.SetOrigin(0.0000000, byte(ConsoleLines) - (FrameY * 0.6000000));
        C.SetPos(0.0000000, 0.0000000);
        C.__NFUN_466__(ConBackground, FrameX, FrameY * 0.6000000, C.CurX, C.CurY, FrameX, FrameY);
    }
    // End:0x2A5
    if((BorderLines > 0) || BorderPixels > 0)
    {
        YStart = BorderLines + ConsoleLines;
        YEnd = bool(FrameY - byte(BorderLines));
        // End:0x1ED
        if(BorderLines > 0)
        {
            C.SetOrigin(0.0000000, 0.0000000);
            C.SetPos(0.0000000, 0.0000000);
            C.DrawPattern(Border, FrameX, byte(BorderLines), 1.0000000);
            C.SetPos(0.0000000, byte(YEnd));
            C.DrawPattern(Border, FrameX, byte(BorderLines), 1.0000000);
        }
        // End:0x2A5
        if(BorderPixels > 0)
        {
            C.SetOrigin(0.0000000, 0.0000000);
            C.SetPos(0.0000000, byte(YStart));
            C.DrawPattern(Border, byte(BorderPixels), byte(YEnd - YStart), 1.0000000);
            C.SetPos(FrameX - byte(BorderPixels), byte(YStart));
            C.DrawPattern(Border, byte(BorderPixels), byte(YEnd - YStart), 1.0000000);
        }
    }
    C.SetOrigin(0.0000000, 0.0000000);
    // End:0x2D7
    if(ConsoleLines > 0)
    {
        DrawConsoleView(C);        
    }
    else
    {
        DrawSingleView(C);
    }
    return;
}

simulated function DrawConsoleView(Canvas C)
{
    local int Y, I, Line;
    local float XL, YL;

    Y = ConsoleLines - 1;
    MsgText[bool(byte((TopLine + 1) + 64) % byte(64))] = "(>" @ TypedStr;
    I = Scrollback;
    J0x3E:

    // End:0x213 [Loop If]
    if(I < (NumLines + 1))
    {
        Line = bool(byte((TopLine + (64 * 2)) - (I - 1)) % byte(64));
        C.Font = C.MedFont;
        // End:0xFC
        if((MsgType[Line] == 'Say') || MsgType[Line] == 'TeamSay')
        {
            C.__NFUN_464__((MsgPlayer[Line].PlayerName $ ":") @ MsgText[Line], XL, YL);            
        }
        else
        {
            C.__NFUN_464__(MsgText[Line], XL, YL);
        }
        // End:0x134
        if(YL == byte(0))
        {
            YL = 5.0000000;
        }
        Y -= bool(YL);
        // End:0x158
        if((byte(Y) + YL) < byte(0))
        {
            // [Explicit Break]
            goto J0x213;
        }
        C.SetPos(4.0000000, byte(Y));
        C.Font = C.MedFont;
        // End:0x1F1
        if((MsgType[Line] == 'Say') || MsgType[Line] == 'TeamSay')
        {
            C.__NFUN_465__((MsgPlayer[Line].PlayerName $ ":") @ MsgText[Line], false);
            // [Explicit Continue]
            goto J0x209;
        }
        C.__NFUN_465__(MsgText[Line], false);
        J0x209:

        I++;
        // [Loop Continue]
        goto J0x3E;
    }
    J0x213:

    return;
}

simulated function DrawSingleView(Canvas C)
{
    local string TypingPrompt;
    local int I, J;
    local float XL, YL;
    local string ShortMessages[4];
    local int ExtraSpace;

    C.SetOrigin(0.0000000, 0.0000000);
    // End:0x63
    if((Viewport.Actor.myHUD != none) && Viewport.Actor.myHUD.DisplayMessages(C))
    {
        return;
    }
    // End:0x115
    if(!Viewport.Actor.bShowMenu)
    {
        // End:0x115
        if(bTyping)
        {
            TypingPrompt = ("(>" @ TypedStr) $ "_";
            C.Font = C.MedFont;
            C.__NFUN_464__(TypingPrompt, XL, YL);
            C.SetPos(2.0000000, ((FrameY - byte(ConsoleLines)) - YL) - byte(1));
            C.__NFUN_465__(TypingPrompt, false);
        }
    }
    // End:0x317
    if((TextLines > 0) && !Viewport.Actor.bShowMenu || Viewport.Actor.bShowScores)
    {
        J = TopLine;
        I = 0;
        J0x16E:

        // End:0x231 [Loop If]
        if((I < 4) && J >= 0)
        {
            // End:0x227
            if(((MsgText[J] != "") && MsgTick[J] > 0.0000000) && MsgTick[J] > MsgTickTime)
            {
                // End:0x209
                if(MsgType[J] == 'Say')
                {
                    ShortMessages[I] = (string(MsgPlayer[J]) $ ":") @ MsgText[J];                    
                }
                else
                {
                    ShortMessages[I] = MsgText[J];
                }
                I++;
            }
            J--;
            // [Loop Continue]
            goto J0x16E;
        }
        J = 0;
        C.Font = C.MedFont;
        I = 0;
        J0x25C:

        // End:0x317 [Loop If]
        if(I < 4)
        {
            // End:0x30D
            if(ShortMessages[3 - I] != "")
            {
                C.SetPos(4.0000000, (2.0000000 + byte(10 * J)) + byte(10 * ExtraSpace));
                C.__NFUN_464__(ShortMessages[3 - I], XL, YL);
                C.__NFUN_465__(ShortMessages[3 - I], false);
                // End:0x306
                if(YL == 18.0000000)
                {
                    ExtraSpace++;
                }
                J++;
            }
            I++;
            // [Loop Continue]
            goto J0x25C;
        }
    }
    return;
}

exec function TimeDemo(bool bEnabled, optional bool bSaveToFile)
{
    bSaveTimeDemoToFile = bSaveToFile;
    // End:0x1F
    if(bEnabled)
    {
        StartTimeDemo();        
    }
    else
    {
        StopTimeDemo();
    }
    return;
}

function StartTimeDemo()
{
    // End:0x0B
    if(bTimeDemo)
    {
        return;
    }
    bTimeDemo = true;
    bStartTimeDemo = true;
    return;
}

function StopTimeDemo()
{
    // End:0x0D
    if(!bTimeDemo)
    {
        return;
    }
    bTimeDemo = false;
    PrintTimeDemoResult();
    return;
}

function PrintTimeDemoResult()
{
    local LevelInfo Entry;
    local float Avg, Delta;
    local string AvgString, Temp;

    Entry = Viewport.Actor.GetEntryLevel();
    Delta = (Entry.TimeSeconds - StartTime) - ExtraTime;
    // End:0x5A
    if(Delta <= byte(0))
    {
        Avg = 0.0000000;        
    }
    else
    {
        Avg = byte(FrameCount) / Delta;
    }
    AvgString = ((((((((((string(FrameCount) @ FramesText) @ FormatFloat(Delta)) @ SecondsText) @ MinText) @ FormatFloat(MinFPS)) @ MaxText) @ FormatFloat(MaxFPS)) @ AvgText) @ FormatFloat(Avg)) @ fpsText) $ ".";
    Viewport.Actor.ClientMessage(AvgString);
    LogInternal(AvgString);
    // End:0x1A1
    if(bSaveTimeDemoToFile)
    {
        Temp = (((((((((((FormatFloat(Avg) $ " Unreal ") $ Viewport.Actor.Level.EngineVersion) $ Chr(13)) $ Chr(10)) $ FormatFloat(MinFPS)) $ " Min") $ Chr(13)) $ Chr(10)) $ FormatFloat(MaxFPS)) $ " Max") $ Chr(13)) $ Chr(10);
        SaveTimeDemo(Temp);
    }
    return;
}

function TimeDemoCalc()
{
    local LevelInfo Entry;
    local float Delta;

    Entry = Viewport.Actor.GetEntryLevel();
    // End:0x3B
    if(bRestartTimeDemo)
    {
        StopTimeDemo();
        StartTimeDemo();
        bRestartTimeDemo = false;
    }
    // End:0xB2
    if(bStartTimeDemo)
    {
        bStartTimeDemo = false;
        StartTime = Entry.TimeSeconds;
        ExtraTime = 0.0000000;
        LastFrameTime = StartTime;
        LastSecondStartTime = StartTime;
        FrameCount = 0;
        LastSecondFrameCount = 0;
        MinFPS = 0.0000000;
        MaxFPS = 0.0000000;
        LastSecFPS = 0.0000000;
        return;
    }
    Delta = Entry.TimeSeconds - LastFrameTime;
    // End:0x119
    if(Delta > 0.5000000)
    {
        ExtraTime += Delta;
        LastSecondStartTime = Entry.TimeSeconds;
        LastSecondFrameCount = 0;
        LastFrameTime = Entry.TimeSeconds;
        return;
    }
    FrameCount++;
    LastSecondFrameCount++;
    // End:0x1C3
    if((Entry.TimeSeconds - LastSecondStartTime) > byte(1))
    {
        LastSecFPS = byte(LastSecondFrameCount) / (Entry.TimeSeconds - LastSecondStartTime);
        // End:0x18E
        if((MinFPS == byte(0)) || LastSecFPS < MinFPS)
        {
            MinFPS = LastSecFPS;
        }
        // End:0x1A8
        if(LastSecFPS > MaxFPS)
        {
            MaxFPS = LastSecFPS;
        }
        LastSecondFrameCount = 0;
        LastSecondStartTime = Entry.TimeSeconds;
    }
    LastFrameTime = Entry.TimeSeconds;
    return;
}

function TimeDemoRender(Canvas C)
{
    local string AText, LText;
    local float W, H;

    C.Font = TimeDemoFont;
    C.DrawColor.R = bool(255);
    C.DrawColor.G = bool(255);
    C.DrawColor.B = bool(255);
    AText = AvgText @ FormatFloat(byte(FrameCount) / ((Viewport.Actor.GetEntryLevel().TimeSeconds - StartTime) - ExtraTime));
    LText = LastSecText @ FormatFloat(LastSecFPS);
    C.__NFUN_470__(AText, W, H);
    C.SetPos(C.ClipX - W, 0.3000000 * C.ClipY);
    C.__NFUN_465__(AText);
    C.__NFUN_470__(LText, W, H);
    C.SetPos(C.ClipX - W, (0.3000000 * C.ClipY) + H);
    C.__NFUN_465__(LText);
    return;
}

final function string FormatFloat(float F)
{
    local string S;
    local int I;

    S = string(F);
    I = InStr(S, ".");
    // End:0x41
    if(I != -1)
    {
        S = Left(S, I + 3);
    }
    return S;
    return;
}

state Typing
{
    exec function Type()
    {
        TypedStr = "";
        GotoState('None');
        return;
    }

    function bool KeyType(Console.EInputKey Key)
    {
        // End:0x13
        if(bNoStuff)
        {
            bNoStuff = false;
            return true;
        }
        // End:0x74
        if((((bool(Key) >= 32) && bool(Key) < 256) && bool(Key) != Asc("~")) && bool(Key) != Asc("`"))
        {
            TypedStr = TypedStr $ Chr(bool(Key));
            Scrollback = 0;
            return true;
        }
        return;
    }

    function BeginState()
    {
        bTyping = true;
        Viewport.Actor.Typing(bTyping);
        return;
    }

    function EndState()
    {
        bTyping = false;
        Viewport.Actor.Typing(bTyping);
        ConsoleDest = 0.0000000;
        return;
    }
    stop;
}

state Menuing
{
    function bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
    {
        // End:0x10
        if(bool(Action) != bool(1))
        {
            return false;
        }
        // End:0x57
        if((Viewport.Actor.myHUD == none) || Viewport.Actor.myHUD.MainMenu == none)
        {
            return false;
        }
        Viewport.Actor.myHUD.MainMenu.MenuProcessInput(Key, Action);
        Scrollback = 0;
        return true;
        return;
    }

    function BeginState()
    {
        return;
    }

    function EndState()
    {
        return;
    }
    stop;
}

state EndMenuing
{
    function bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
    {
        // End:0x47
        if((Viewport.Actor.myHUD == none) || Viewport.Actor.myHUD.MainMenu == none)
        {
            return false;
        }
        Viewport.Actor.myHUD.MainMenu.MenuProcessInput(Key, Action);
        Scrollback = 0;
        return true;
        return;
    }
    stop;
}

state MenuTyping
{
    function bool KeyType(Console.EInputKey Key)
    {
        // End:0xE7
        if(((((bool(Key) >= 32) && bool(Key) < 256) && bool(Key) != Asc("~")) && bool(Key) != Asc("`")) && bool(Key) != Asc(" "))
        {
            TypedStr = TypedStr $ Chr(bool(Key));
            Scrollback = 0;
            // End:0xE5
            if((Viewport.Actor.myHUD != none) && Viewport.Actor.myHUD.MainMenu != none)
            {
                Viewport.Actor.myHUD.MainMenu.ProcessMenuUpdate(TypedStr);
            }
            return true;
        }
        return;
    }

    function bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
    {
        local Menu PlayerMenu;

        // End:0x10
        if(bool(Action) != bool(1))
        {
            return false;
        }
        // End:0x57
        if((Viewport.Actor.myHUD == none) || Viewport.Actor.myHUD.MainMenu == none)
        {
            return false;
        }
        PlayerMenu = Viewport.Actor.myHUD.MainMenu;
        // End:0xD7
        if(bool(Key) == bool(27))
        {
            // End:0xA0
            if(Scrollback != 0)
            {
                Scrollback = 0;                
            }
            else
            {
                // End:0xB7
                if(TypedStr != "")
                {
                    TypedStr = "";                    
                }
                else
                {
                    GotoState('Menuing');
                }
            }
            PlayerMenu.ProcessMenuEscape();
            Scrollback = 0;            
        }
        else
        {
            // End:0x133
            if(bool(Key) == bool(13))
            {
                // End:0xFA
                if(Scrollback != 0)
                {
                    Scrollback = 0;                    
                }
                else
                {
                    // End:0x11A
                    if(TypedStr != "")
                    {
                        PlayerMenu.ProcessMenuInput(TypedStr);
                    }
                    TypedStr = "";
                    GotoState('Menuing');
                    Scrollback = 0;
                }                
            }
            else
            {
                // End:0x190
                if((bool(Key) == bool(8)) || bool(Key) == bool(37))
                {
                    // End:0x175
                    if(Len(TypedStr) > 0)
                    {
                        TypedStr = Left(TypedStr, Len(TypedStr) - 1);
                    }
                    Scrollback = 0;
                    PlayerMenu.ProcessMenuUpdate(TypedStr);
                }
            }
        }
        return true;
        return;
    }

    function BeginState()
    {
        LogInternal("Console entering MenuTyping");
        return;
    }

    function EndState()
    {
        LogInternal("Console leaving MenuTyping");
        return;
    }
    stop;
}

state KeyMenuing
{
    function bool KeyType(Console.EInputKey Key)
    {
        ConsoleDest = 0.0000000;
        // End:0x88
        if((Viewport.Actor.myHUD != none) && Viewport.Actor.myHUD.MainMenu != none)
        {
            Viewport.Actor.myHUD.MainMenu.ProcessMenuKey(bool(Key), Chr(bool(Key)));
        }
        Scrollback = 0;
        GotoState('Menuing');
        return;
    }

    function bool KeyEvent(Console.EInputKey Key, Console.EInputAction Action, float Delta)
    {
        // End:0xB4
        if(bool(Action) == bool(1))
        {
            ConsoleDest = 0.0000000;
            // End:0xA4
            if((Viewport.Actor.myHUD != none) && Viewport.Actor.myHUD.MainMenu != none)
            {
                Viewport.Actor.myHUD.MainMenu.ProcessMenuKey(bool(Key), Mid(string(GetEnum(Enum'Engine.Actor.EInputKey', bool(Key))), 3));
            }
            Scrollback = 0;
            GotoState('Menuing');
            return true;
        }
        return;
    }

    function BeginState()
    {
        return;
    }

    function EndState()
    {
        return;
    }
    stop;
}

defaultproperties
{
    ConBackground=Texture'Engine.ConsoleBack'
    Border=Texture'Engine.Border'
    TimeDemoFont=Font'Engine.SmallFont'
    LoadingMessage="LOADING"
    SavingMessage="SAVING"
    ConnectingMessage="CONNECTING"
    PausedMessage="PAUSED"
    PrecachingMessage="PRECACHING"
    FrameRateText="Frame Rate"
    AvgText="Avg"
    LastSecText="Last Sec"
    MinText="Min"
    MaxText="Max"
    fpsText="fps"
    SecondsText="seconds."
    FramesText="frames rendered in"
}