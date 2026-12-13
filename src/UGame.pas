Unit UGame;
{$mode objfpc}{$H+}
{$modeswitch advancedrecords}

Interface

Uses
  Generics.collections,
  raylib,
  Math,
  UChip,
  UPlayer;

Const
  SpotMax = 8;
  BoardWidth = 12;

Type
  TChipStack = specialize TStack<TChip>;

{ TODO: Add Event Log }
  TGame = Class
  Public
    Board : Array[1..BoardWidth] Of TChipStack;
    Players : Array [EColor] Of TPlayer;
    TurnCounter : Integer;
    PlayerTurn : EColor;

    Constructor Create;
    Destructor Destroy; Override;

    Procedure InitalTurn;
    Procedure NextTurn;
    Procedure AddChips(ChipColor : EColor ; Quantity : Integer);
    Procedure SetupBoard;
  End;

Implementation

Constructor TGame.Create;
Var
  I  : Integer;
Begin
  Inherited Create;
  Randomize;
  Self.TurnCounter := 0;
  For I := 1 To BoardWidth Do
  Begin
    Board[I] := TChipStack.Create;
    Board[I].Capacity := SpotMax;
  End;
End;

Destructor TGame.Destroy;
Var
  I : Integer;
Begin
    For I := 1 To BoardWidth Do
    Begin
      Board[I].Destroy;
    End;
  Inherited Destroy;
End;

Procedure TGame.InitalTurn;
Begin
  Repeat
    Players[EBlack].RollDie;
    Players[ERed].RollDie;
  Until Players[EBlack].Dice[1] <> Players[ERed].Dice[1];

  If Players[EBlack].Dice[1] > Players[ERed].Dice[1] Then
    Self.PlayerTurn := EBlack
  Else
    Self.PlayerTurn := ERed;
End;

Procedure TGame.NextTurn;
  // TMoveContextList = Array Of TMoveContext;

  // Function GetPossibleMoves : TMoveContextList;
  // Begin

  // End;

Begin
  // If Players[PlayerTurn].IsWaiting Then RollIn
  // Else
  // Begin
  //   Players[PlayerTurn].SelectChip;
  // End;
  Writeln('Hello World');
End;

Procedure TGame.AddChips(ChipColor : EColor ; Quantity : Integer);
Var
  I : Integer;
  Chip : TChip;
Begin
  For I := 1 To Max(1, Quantity) Do
  Begin
    Board[I].Push(Chip.Create(ChipColor));
  End;
End;

Procedure TGame.SetupBoard;
Const
  NumberChips = 12;
  ChipLayout : Array [1..NumberChips] Of Integer =
    (5, 0, 0, 0, 3, 0, 5, 0, 0, 0, 0, 2);
Var
  I : Integer;

Begin
  For I := 1 To NumberChips Do
  Begin
    AddChips(ERed, ChipLayout[I]);
    AddChips(EBlack, ChipLayout[I]);
  End;
End;

End.
