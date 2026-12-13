Unit UPlayer;

Interface

Uses
  UChip,
  UMoveContext;

Const
  Waiting = True;
  NotWaiting = False;

Type
  TDie = 1..6;
  TDiePair = Array [1..2] Of TDie;
  TWaiting = Boolean;

  TPlayer = Record
    Dice  : TDiePair;
    IsWaiting : TWaiting;
    Turn : TMoveContext;
    SpotNumber : Integer;

    Procedure RollDie;
    Procedure RollDice;
    Procedure SelectChip;
    Procedure Forfeit;
  End;

Implementation

Procedure TPlayer.RollDice;
Var
  I : Integer;
Begin
  For I := 1 To 2 Do
    Dice[I] := Random(6) + 1;
End;

Procedure TPlayer.RollDie;
Begin
  Dice[1] := Random(6) + 1;
End;

Procedure TPlayer.SelectChip;
Begin

End;

Procedure TPlayer.Forfeit;
Begin

End;

End.
