Unit UMoveContext;

{$mode objfpc}{$H+}
{$modeswitch advancedrecords}

Interface

Uses
  UChip,
  Types;

Type
  ETurnAction = (E_MOVE, E_PICKUP, E_CAPTURE, E_ROLLIN);
  { Backgammon word that I didn't know existed     }
  { Basicly the paste tense of picking up a piece  }
  EBoardLocation = (E_PLAYFIELD, E_BAR, E_BORNE_OFF);

  TBoardArea = Record
    AreaType : EBoardLocation;
    Case AreaType Of
      E_PLAYFIELD: (Spot : Integer);
      E_BAR: ();
      E_BORNE_OFF: ();
  End;

  TMoveContext = Record
    Action  : ETurnAction;
    Color   : EColor;
    Src     : TBoardArea;
    Dest    : TBoardArea;
    Function Serialize: String;
    Function ToText: String;
  End;

Implementation

Uses
  SysUtils;

Function TMoveContext.Serialize: String;
Const
  ACTION_CHARS: array[ETurnAction] of Char = ('M','P','C','R');
  COLOR_CHARS: array[EColor] of Char = ('R','B');
  LOCATION_CHARS: array[EBoardLocation] of Char = ('P', 'B', 'O');

  Function FormatArea(Const Area: TBoardArea): String;
  Begin
    If Area.AreaType = E_PLAYFIELD Then
      FormatArea := LOCATION_CHARS[Area.AreaType] + IntToStr(Area.Spot)
    Else
      FormatArea := LOCATION_CHARS[Area.AreaType];
  End;

Begin
  Serialize := Format('%s;%s;%s;%s', [
    ACTION_CHARS[Action],
    COLOR_CHARS[Color],
    FormatArea(Src),
    FormatArea(Dest)
  ]);
End;

Function TMoveContext.ToText: String;
Const
  ACTION_WORDS: array[ETurnAction] of String = (
    'Moved From %s To %s',
    'Picked Up From %s',
    'Captured At %s From %s',
    'Rolled In From %s To %s'
  );

  COLOR_WORDS: array[EColor] of String = ('Red', 'Black');

  Function AreaText(Const Area: TBoardArea): String;
  Begin
    Case Area.AreaType Of
      E_PLAYFIELD: AreaText := 'Spot ' + IntToStr(Area.Spot);
      E_BAR:       AreaText := 'The Bar';
      E_BORNE_OFF: AreaText := 'Off The Board';
    End;
  End;

Begin
  Case Action Of
    E_PICKUP:
      ToText := Format('%s %s', [
        COLOR_WORDS[Color],
        Format(ACTION_WORDS[Action], [AreaText(Src)])
      ]);

    E_CAPTURE:
      ToText := Format('%s %s', [
        COLOR_WORDS[Color],
        Format(ACTION_WORDS[Action], [AreaText(Dest), AreaText(Src)])
      ]);

  Else
    ToText := Format('%s %s', [
      COLOR_WORDS[Color],
      Format(ACTION_WORDS[Action], [AreaText(Src), AreaText(Dest)])
    ]);
  End;
End;

End.
