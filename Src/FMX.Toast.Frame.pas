Unit FMX.Toast.Frame;

Interface

Uses
  System.SysUtils, System.Types, System.UITypes, System.Classes,
  System.Variants, FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms,
  FMX.Dialogs, FMX.StdCtrls, FMX.Objects, FMX.Layouts, FMX.Effects;

Type
  TFrameToast = Class(TFrame)
    RetContent: TRectangle;
    LytText: TLayout;
    LytClose: TLayout;
    LytIcon: TLayout;
    ImgIcon: TPath;
    RetLine: TRectangle;
    TxtTitle: TText;
    TxtMessage: TText;
    ImgClose: TPath;
    ShadowEffect: TShadowEffect;
    Procedure RetContentClick(Sender: TObject);
  Private
    // Private Declarations
    FOnClose: TProc;
  Public
    // Public Declarations
    Property OnClose: TProc Read FOnClose Write FOnClose;
  End;

Implementation

{$R *.fmx}

Procedure TFrameToast.RetContentClick(Sender: TObject);
Begin
  // Esconder o Frame
  Self.Visible := False;

  IF Assigned(FOnClose) Then
  Begin
    FOnClose;
  End;
End;

End.
