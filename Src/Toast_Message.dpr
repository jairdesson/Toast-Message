program Toast_Message;

uses
  System.StartUpCopy,
  FMX.Forms,
  FMX.Toast.Frame in 'FMX.Toast.Frame.pas' {FrameToast: TFrame},
  FMX.Toast.Types in 'FMX.Toast.Types.pas',
  FMX.Toast in 'FMX.Toast.pas',
  Unit_Teste in 'Unit_Teste.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  ReportMemoryLeaksOnShutdown:= True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
