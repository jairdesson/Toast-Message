Unit FMX.Toast;

Interface

Uses FMX.Layouts, FMX.Types, FMX.VirtualKeyboard, FMX.Graphics, System.UITypes,
  FMX.Platform, FMX.Forms, FMX.Toast.Frame, FMX.Toast.Types, System.SysUtils,
  System.DateUtils, FMX.Ani;

Type
  TToast = Class
  Private
    // Private Declarations
    FOwner: TFmxObject;
    FPosition: TAlignLayout;
    FMarginTop: Single;
    FMarginLeft: Single;
    FMarginRight: Single;
    FMarginBottom: Single;
    FTitleColor: TAlphaColor;
    FMessageColor: TAlphaColor;
    FTag: Integer;
    FDuration: Integer;
    FAnimation: TFloatAnimation;
    FFrame: TFrame;
    FContent: TLayout;
    FType: TToastType;
    FMessage: String;
    Procedure DeleteToast(Sender: TObject);
    Procedure CreateContent;
    Procedure CreateFrame;
    Procedure CreateAnimation;
    Procedure ForceStop;
    Procedure Show;
    Constructor Create(Const AOwner: TFmxObject);
  Public
    // Public Declarations
    Class Function New(Const AOwner: TFmxObject): TToast;
    Function Position(Const APosition: TAlignLayout): TToast;
    Function Margins(Const Top, Left, Right, Bottom: Single): TToast;
    Function TextColor(Const AColor: TAlphaColor): TToast;
    Function MessageColor(Const AColor: TAlphaColor): TToast;
    Function Colors(Const TitleColor, MessageColor: TAlphaColor): TToast;
    Function Tag(Const ATag: Integer): TToast;
    Function Duration(Const ADuration: Integer): TToast;
    Procedure Warning(Const AMessage: String);
    Procedure Error(Const AMessage: String);
    Procedure Success(Const AMessage: String);
    Procedure Info(Const AMessage: String);
    Destructor Destroy; Override;
  End;

Implementation

// Cores Para o Título da Mensagem e Texto da Mensagem
Function TToast.Colors(Const TitleColor, MessageColor: TAlphaColor): TToast;
Begin
  FTitleColor := TitleColor;
  FMessageColor := MessageColor;
  Result := Self;
End;

// Create
Constructor TToast.Create(Const AOwner: TFmxObject);
Begin
  FOwner := AOwner;

  // Alinhamento Padrão
  FPosition := TAlignLayout.Top;

  // Duração Padrão
  FDuration := 4;

  // Maegens Padrão
  FMarginTop := 10;
  FMarginLeft := 10;
  FMarginRight := 10;
  FMarginBottom := 10;

  // Cores Padrão do Título e Mensagem
  FTitleColor := TAlphaColors.Black;
  FMessageColor := TAlphaColors.Gainsboro;

End;

// Criar Animação de Exibição
Procedure TToast.CreateAnimation;
{$IFDEF ANDROID}
Var
  LService: IFMXVirtualKeyboardService;
{$ENDIF}
Begin
  FAnimation := TFloatAnimation.Create(FFrame);
  FAnimation.Parent := FFrame;
  FAnimation.PropertyName := 'Opacity';
  FAnimation.StartValue := 0;
  FAnimation.StopValue := 1;
  FAnimation.Duration := FDuration / 2;
  FAnimation.Delay := 0;
  FAnimation.AutoReverse := True;
  FAnimation.Loop := False;
  FAnimation.OnFinish := Self.DeleteToast;
  FFrame.Opacity := 0;
  FFrame.Visible := True;

{$IFDEF ANDROID}
  If TPlatformServices.Current.SupportsPlatformService
    (IFMXVirtualKeyboardService, IInterface(LService)) Then
    LService.HideVirtualKeyboard;
{$ENDIF}
  FAnimation.Enabled := True;
End;

// Criar Conteúdo
Procedure TToast.CreateContent;
Begin
  FContent := TLayout.Create(FOwner);
  FContent.Parent := TFmxObject(FOwner);
  FContent.Opacity := 1;
  FContent.Align := TAlignLayout.Contents;
  FContent.Visible := True;
  FContent.HitTest := False;
  FContent.BringToFront;
End;

// Criar Frame
Procedure TToast.CreateFrame;
Begin
  // Frame
  FFrame := TFrameToast.Create(FOwner);
  FFrame.Align := FPosition;
  FFrame.Parent := FContent;
  FFrame.Tag := FTag;
  FFrame.Name := FFrame.ClassName + MilliSecondOf(Now).ToString +
    Random(1000).ToString;

  // Margins
  FFrame.Margins.Top := FMarginTop;
  FFrame.Margins.Left := FMarginLeft;
  FFrame.Margins.Right := FMarginRight;
  FFrame.Margins.Bottom := FMarginBottom;

  // TFrame
  TFrameToast(FFrame).RetLine.Fill.Color := FType.GetColor;
  TFrameToast(FFrame).ImgIcon.Fill.Color := FType.GetColor;
  TFrameToast(FFrame).ImgIcon.Data.Data := FType.GetPicture;
  TFrameToast(FFrame).TxtTitle.Text := FType.GetTitle;
  TFrameToast(FFrame).TxtMessage.Text := FMessage;
  TFrameToast(FFrame).TxtTitle.TextSettings.FontColor := FTitleColor;
  TFrameToast(FFrame).TxtMessage.TextSettings.FontColor := FMessageColor;
  TFrameToast(FFrame).OnClose := Self.ForceStop;
End;

// Deletar Toast Message
Procedure TToast.DeleteToast(Sender: TObject);
Begin
  { * IF Assigned(FContent) Then
    FContent.Visible := False;
    Self.DisposeOf;* }

  FreeAndNil(FAnimation);
  FreeAndNil(FFrame);
  FreeAndNil(FContent);
  Free;
End;

// Destuir Objeto
Destructor TToast.Destroy;
Begin
  IF Assigned(FAnimation) Then
  Begin
    FAnimation.Owner.RemoveComponent(FAnimation);
    FreeAndNil(FAnimation);
  End;

  IF Assigned(FFrame) Then
  Begin
    FFrame.Owner.RemoveComponent(FFrame);
    FreeAndNil(FFrame);
  End;

  IF Assigned(FContent) Then
  Begin
    FContent.Owner.RemoveComponent(FContent);
    FreeAndNil(FContent);
  End;

  FreeAndNil(FAnimation);
  FreeAndNil(FFrame);
  FreeAndNil(FContent);

  // FAnimation := Nil;
  // FFrame := Nil;
  // FContent := Nil;
  Inherited;
End;

// Duração da Mensagem
Function TToast.Duration(Const ADuration: Integer): TToast;
Begin
  FDuration := ADuration;
  Result := Self;
End;

// Forçar a Parada da Mensagem
Procedure TToast.ForceStop;
Begin
  IF Assigned(FAnimation) And FAnimation.Running Then
    FAnimation.Stop;
End;

// Margens Padrão
Function TToast.Margins(Const Top, Left, Right, Bottom: Single): TToast;
Begin
  FMarginTop := Top;
  FMarginLeft := Left;
  FMarginRight := Right;
  FMarginBottom := Bottom;
  Result := Self;
End;

// Cor da Mensagem
Function TToast.MessageColor(Const AColor: TAlphaColor): TToast;
Begin
  FMessageColor := AColor;
  Result := Self;
End;

// New
Class Function TToast.New(Const AOwner: TFmxObject): TToast;
Begin
  Result := TToast.Create(AOwner);
End;

// Posição Padrão
Function TToast.Position(Const APosition: TAlignLayout): TToast;
Begin
  FPosition := APosition;
  Result := Self;
End;

// Exibir o Frame
Procedure TToast.Show;
Begin
  CreateContent;
  CreateFrame;
  CreateAnimation;
End;

// Mensagem de Sucesso!
Procedure TToast.Success(Const AMessage: String);
Begin
  FType := TToastType.Success;
  FMessage := AMessage;
  Self.Show;
End;

Function TToast.Tag(Const ATag: Integer): TToast;
Begin
  FTag := ATag;
  Result := Self;
End;

// Cor do Título da Mensagem
Function TToast.TextColor(Const AColor: TAlphaColor): TToast;
Begin
  FTitleColor := AColor;
  Result := Self;
End;

// Mensagem de Informação!
Procedure TToast.Info(Const AMessage: String);
Begin
  FType := TToastType.Info;
  FMessage := AMessage;
  Self.Show;
End;

// Mensagem de Atenção, Cuidado, Aviso!
Procedure TToast.Warning(Const AMessage: String);
Begin
  FType := TToastType.Warning;
  FMessage := AMessage;
  Self.Show;
End;

// Mensagem de Erro
Procedure TToast.Error(Const AMessage: String);
Begin
  FType := TToastType.Error;
  FMessage := AMessage;
  Self.Show;
End;

End.
