unit BuscaCep.View.Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, 
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, 
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Cep.Controller.BuscarCep,
  Cep.Model.Service, Vcl.Mask;

type
  TfrmConsultaCEP = class(TForm)
    pnlTop: TPanel;
    lblTitulo: TLabel;
    pnlConsulta: TPanel;
    lblCEP: TLabel;
    edtCEP: TMaskEdit;
    btnConsultar: TButton;
    btnLimpar: TButton;
    pnlResultado: TPanel;
    lblResultadoTitulo: TLabel;
    pnlDados: TPanel;
    lblCEPResult: TLabel;
    lblLogradouro: TLabel;
    lblComplemento: TLabel;
    lblBairro: TLabel;
    lblCidade: TLabel;
    lblUF: TLabel;
    lblIBGE: TLabel;
    lblDDD: TLabel;
    edtCEPResult: TEdit;
    edtLogradouro: TEdit;
    edtComplemento: TEdit;
    edtBairro: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    edtIBGE: TEdit;
    edtDDD: TEdit;
    pnlStatus: TPanel;
    lblStatus: TLabel;
    ProgressBar: TProgressBar;
    pnlInfo: TPanel;
    lblInfo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure edtCEPKeyPress(Sender: TObject; var Key: Char);
    procedure edtCEPChange(Sender: TObject);
  private
    FController: TCEPControllerGerenciador;
    procedure OnConsultaIniciada;
    procedure OnConsultaConcluida(Endereco: TEndereco; Sucesso: Boolean; MensagemErro: string);
    procedure LimparResultados;
    procedure ExibirEndereco(Endereco: TEndereco);
    procedure ExibirErro(const Mensagem: string);
    procedure HabilitarControles(Habilitar: Boolean);
  public
    { Public declarations }
  end;

var
  frmConsultaCEP: TfrmConsultaCEP;

implementation

{$R *.dfm}

{ TfrmConsultaCEP }

procedure TfrmConsultaCEP.FormCreate(Sender: TObject);
begin
  FController := TCEPControllerGerenciador.Create;
  FController.OnConsultaIniciada := OnConsultaIniciada;
  FController.OnConsultaConcluida := OnConsultaConcluida;
  edtCEP.EditMask := '00000\-000;1;_';
  ProgressBar.Visible := False;
  LimparResultados;
end;

procedure TfrmConsultaCEP.FormDestroy(Sender: TObject);
begin
  FController.Free;
end;

procedure TfrmConsultaCEP.btnConsultarClick(Sender: TObject);
begin
  if Trim(edtCEP.Text) = '' then
  begin
    ShowMessage('Por favor, informe o CEP a ser consultado.');
    edtCEP.SetFocus;
    Exit;
  end;
  
  if not FController.ValidarCEP(edtCEP.Text) then
  begin
    ShowMessage('CEP inválido. O CEP deve conter 8 dígitos.');
    edtCEP.SetFocus;
    Exit;
  end;

  FController.ConsultarCEP(edtCEP.Text);
end;

procedure TfrmConsultaCEP.btnLimparClick(Sender: TObject);
begin
  edtCEP.Clear;
  LimparResultados;
  edtCEP.SetFocus;
end;

procedure TfrmConsultaCEP.edtCEPKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0'..'9', #8]) then
    Key := #0;

  if Key = #13 then
  begin
    Key := #0;
    btnConsultarClick(Sender);
  end;
end;

procedure TfrmConsultaCEP.edtCEPChange(Sender: TObject);
begin
  if Trim(edtCEP.Text) = '' then
    LimparResultados;
end;

procedure TfrmConsultaCEP.OnConsultaIniciada;
begin
  lblStatus.Caption := 'Consultando CEP...';
  lblStatus.Font.Color := clBlue;
  ProgressBar.Visible := True;
  ProgressBar.Style := pbstMarquee;
  HabilitarControles(False);
end;

procedure TfrmConsultaCEP.OnConsultaConcluida(Endereco: TEndereco; Sucesso: Boolean; MensagemErro: string);
begin
  ProgressBar.Visible := False;
  HabilitarControles(True);
  
  if Sucesso then
  begin
    ExibirEndereco(Endereco);
    lblStatus.Caption := 'CEP consultado com sucesso!';
    lblStatus.Font.Color := clGreen;
  end
  else
  begin
    ExibirErro(MensagemErro);
    lblStatus.Caption := 'Erro na consulta: ' + MensagemErro;
    lblStatus.Font.Color := clRed;
  end;

  if Assigned(Endereco) then
    Endereco.Free;
end;

procedure TfrmConsultaCEP.LimparResultados;
begin
  edtCEPResult.Clear;
  edtLogradouro.Clear;
  edtComplemento.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtIBGE.Clear;
  edtDDD.Clear;
  lblStatus.Caption := 'Digite um CEP e clique em Consultar';
  lblStatus.Font.Color := clGray;
end;

procedure TfrmConsultaCEP.ExibirEndereco(Endereco: TEndereco);
begin
  edtCEPResult.Text := Endereco.CEPFormatado;
  edtLogradouro.Text := Endereco.Logradouro;
  edtComplemento.Text := Endereco.Complemento;
  edtBairro.Text := Endereco.Bairro;
  edtCidade.Text := Endereco.Localidade;
  edtUF.Text := Endereco.UF;
  edtIBGE.Text := Endereco.IBGE;
  edtDDD.Text := Endereco.DDD;
end;

procedure TfrmConsultaCEP.ExibirErro(const Mensagem: string);
begin
  LimparResultados;
  edtLogradouro.Text := Mensagem;
  edtLogradouro.Font.Color := clRed;
end;

procedure TfrmConsultaCEP.HabilitarControles(Habilitar: Boolean);
begin
  btnConsultar.Enabled := Habilitar;
  btnLimpar.Enabled := Habilitar;
  edtCEP.Enabled := Habilitar;
end;

end.