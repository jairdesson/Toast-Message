Program Toast_Message;

Uses
  System.StartUpCopy,
  FMX.Forms,
  FMX.Toast.Frame In 'FMX.Toast.Frame.pas' {FrameToast: TFrame} ,
  FMX.Toast.Types In 'FMX.Toast.Types.pas',
  FMX.Toast In 'FMX.Toast.pas' {$R *.res};

{$R *.res}

Begin
  Application.Initialize;
  ReportMemoryLeaksOnShutdown := True;
  Application.Run;

End.
