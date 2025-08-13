unit cadastro.view.principal;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.Menus;

type
  TfrmPrincipal = class(TForm)
    mmPrincipal: TMainMenu;
    Cadastro1: TMenuItem;
    mnCadPessoa: TMenuItem;
    procedure mnCadPessoaClick(Sender: TObject);
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

uses
  cadastro.view.cadpessoa;

{$R *.dfm}

procedure TfrmPrincipal.mnCadPessoaClick(Sender: TObject);
var
  frmCadastroPessoaCompleto: TfrmCadastroPessoaCompleto;
begin
  frmCadastroPessoaCompleto := TfrmCadastroPessoaCompleto.Create(nil);
  frmCadastroPessoaCompleto.Show;
end;

end.
