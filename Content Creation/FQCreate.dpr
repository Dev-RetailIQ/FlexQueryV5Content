program FQCreate;

uses
  Forms,
  umain in 'umain.pas' {frmMain},
  ufrmInfo in 'ufrmInfo.pas' {frmInfo},
  Vcl.Themes,
  Vcl.Styles;

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('Sapphire Kamri');
  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(TfrmInfo, frmInfo);
  Application.Run;
end.
