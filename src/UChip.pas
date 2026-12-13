{$mode objfpc}{$H+}
{$modeswitch advancedrecords}

Unit UChip;

Interface

Type
  EColor = (ERed, EBlack);
  TChip  = Record
    Color : EColor;
    Constructor Create(c : EColor);
  End;

Implementation

Constructor TChip.Create(c : EColor);
Begin
  Self.Color := c;
End;

End.
