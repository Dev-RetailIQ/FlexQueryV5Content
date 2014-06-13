program FQCreate;

uses
  ExceptionLog,
  Forms,
  umain in 'umain.pas' {frmMain},
  ufrmInfo in 'ufrmInfo.pas' {frmInfo};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(TfrmInfo, frmInfo);
  Application.Run;
end.
