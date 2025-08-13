program Cadastro;

uses
  Vcl.Forms,
  cadastro.dao.dmprincipal in 'src\dao\cadastro.dao.dmprincipal.pas' {dmPrincipal: TDataModule},
  cadastro.view.principal in 'src\view\cadastro.view.principal.pas' {frmPrincipal},
  cadastro.view.cadpessoa in 'src\view\cadastro.view.cadpessoa.pas' {frmCadastroPessoaCompleto};

{$R *.res}

begin
  {$IFDEF DEBUG}
  ReportMemoryLeaksOnShutdown := True;
  {$ENDIF}
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmPrincipal, dmPrincipal);
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.Run;
end.
