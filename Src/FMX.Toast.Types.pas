Unit FMX.Toast.Types;

Interface

Uses System.UITypes;

Type
{$SCOPEDENUMS ON}
  TToastType = (Warning, Info, Success, Error);
{$SCOPEDENUMS OFF}

  TToastTypeHelper = Record Helper For TToastType
  Private
    Function GetWarningIcon: String;
    Function GetSuccessIcon: String;
    Function GetInfoIcon: String;
  Public
    Function GetPicture: String;
    Function GetColor: TAlphaColor;
    Function GetTitle: String;
  End;

Implementation

Function TToastTypeHelper.GetColor: TAlphaColor;
Begin
  Case Self Of
    TToastType.Warning:
      Result := $FFFFC021;
    TToastType.Info:
      Result := $FF2F86EB;
    TToastType.Success:
      Result := $FF006060;
  Else
    Result := $FFDA4C4B;
  End;
End;

Function TToastTypeHelper.GetInfoIcon: String;
Begin
  Result := 'M13,9H11V7H13M13,17H11V11H13M12,2A10,10 0 0,0 2,12A10,10 0 0,0 12,22A10,10 0 0,0 22,12A10,10 0 0,0 12,2Z';
End;

Function TToastTypeHelper.GetPicture: String;
Begin
  Case Self Of
    TToastType.Warning:
      Result := GetWarningIcon;
    TToastType.Info:
      Result := GetInfoIcon;
    TToastType.Success:
      Result := GetSuccessIcon;
    TToastType.Error:
      Result := GetWarningIcon;
  End;
End;

Function TToastTypeHelper.GetSuccessIcon: String;
Begin
  Result := 'M10,17L5,12L6.41,10.58L10,14.17L17.59,6.58L19,8M12,2A10,10 0 0,0 2,12A10,10 0 0,0 12,22A10,10 0 0,0 22,12A10,10 '
    + '0 0,0 12,2Z';
End;

Function TToastTypeHelper.GetTitle: String;
Begin
  Case Self Of
    TToastType.Warning:
      Result := 'Atenção';
    TToastType.Info:
      Result := 'Info';
    TToastType.Success:
      Result := 'Sucesso';
    TToastType.Error:
      Result := 'Erro';
  End;
End;

Function TToastTypeHelper.GetWarningIcon: String;
Begin
  Result := 'M13,13 L11,13 L11,7 L13,7 M13,17 L11,17 L11,15 L13,15 M12,2 C6.4771523475647,2 2,6.4771523475647 2,12 '
    + 'C2,17.5228481292725 6.4771523475647,22 12,22 C17.5228481292725,22 22,17.5228481292725 22,12 C22,6.4771523475647 '
    + '17.5228481292725,2 12,2 Z';
End;

End.
