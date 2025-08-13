program Saudacao;

uses
  Vcl.Forms,
  Saudacao.Model.Cumprimento in 'src\model\Saudacao.Model.Cumprimento.pas',
  Saudacao.Controller.Cumprimento in 'src\controller\Saudacao.Controller.Cumprimento.pas',
  Saudacai.View.Main in 'src\virew\Saudacai.View.Main.pas' {frmMain};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
