program FQCreateRPS;

uses
  Forms,
  umainRPS in 'umainRPS.pas' {frmMain},
  ufrmInfoRPS in 'ufrmInfoRPS.pas' {frmInfo},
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
