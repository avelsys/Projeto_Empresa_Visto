unit Saudacai.View.Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, 
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, 
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Saudacao.Controller.Cumprimento;

type
  TfrmMain = class(TForm)
    pnlTop: TPanel;
    lblTitulo: TLabel;
    pnlCenter: TPanel;
    lblHora: TLabel;
    dtpHora: TDateTimePicker;
    btnDefinirHora: TButton;
    btnHoraAtual: TButton;
    pnlBottom: TPanel;
    lblResultado: TLabel;
    lblCumprimento: TLabel;
    btnObterCumprimento: TButton;
    pnlInfo: TPanel;
    lblInfo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnDefinirHoraClick(Sender: TObject);
    procedure btnHoraAtualClick(Sender: TObject);
    procedure btnObterCumprimentoClick(Sender: TObject);
    procedure dtpHoraChange(Sender: TObject);
  private
    FController: TSaudacaoControllerCumprimento;
    procedure AtualizarInterface;
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

{ TfrmMain }

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FController := TSaudacaoControllerCumprimento.Create;
  dtpHora.Kind := dtkTime;
  dtpHora.Time := Now;
  AtualizarInterface;
end;

procedure TfrmMain.FormDestroy(Sender: TObject);
begin
  FController.Free;
end;

procedure TfrmMain.btnDefinirHoraClick(Sender: TObject);
begin 
  FController.DefinirHora(dtpHora.Time);
  AtualizarInterface;
  ShowMessage('Hora definida com sucesso!');
end;

procedure TfrmMain.btnHoraAtualClick(Sender: TObject);
begin
  dtpHora.Time := Now;
  FController.DefinirHora(Now);
  AtualizarInterface;
end;

procedure TfrmMain.btnObterCumprimentoClick(Sender: TObject);
begin
  lblCumprimento.Caption := FController.ObterCumprimento;
  lblCumprimento.Font.Size := 16;
  lblCumprimento.Font.Style := [fsBold];
  
  if lblCumprimento.Caption = 'Bom dia' then
    lblCumprimento.Font.Color := clBlue
  else if lblCumprimento.Caption = 'Boa tarde' then
    lblCumprimento.Font.Color := clMaroon
  else
    lblCumprimento.Font.Color := clNavy;
end;

procedure TfrmMain.dtpHoraChange(Sender: TObject);
begin
  FController.DefinirHora(dtpHora.Time);
end;

procedure TfrmMain.AtualizarInterface;
begin
  lblResultado.Caption := 'Hora atual no modelo: ' + FController.ObterHoraFormatada;
end;

end.
