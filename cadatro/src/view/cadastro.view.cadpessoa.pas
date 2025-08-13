unit cadastro.view.cadpessoa;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Data.DB,
  Vcl.StdCtrls,
  Vcl.Mask,
  Vcl.DBCtrls,
  Vcl.ExtCtrls,
  Vcl.Buttons,
  Vcl.ExtDlgs,
  Vcl.Imaging.jpeg,
  Vcl.Imaging.pngimage;

type
  TfrmCadastroPessoaCompleto = class(TForm)
    pnlPrincipal: TPanel;
    pnlBotoes: TPanel;
    pnlSalvar: TPanel;
    lblID: TLabel;
    lblNome: TLabel;
    lblSobrenome: TLabel;
    lblIdade: TLabel;
    lblFoto: TLabel;
    edtID: TDBEdit;
    edtNome: TDBEdit;
    edtSobrenome: TDBEdit;
    edtIdade: TDBEdit;
    dbImagem: TDBImage;
    btnPrimeiro: TSpeedButton;
    btnAnterior: TSpeedButton;
    btnProximo: TSpeedButton;
    btnUltimo: TSpeedButton;
    btnNovo: TSpeedButton;
    btnExcluir: TSpeedButton;
    btnEditar: TSpeedButton;
    btnSalvar: TSpeedButton;
    btnCancelar: TSpeedButton;
    btnAtualizar: TSpeedButton;
    btnSalvarGrande: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnSalvarGrandeClick(Sender: TObject);
    procedure dbImagemDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure ConfigurarCampos;
    procedure HabilitarControles(Estado: string);
    procedure ConfigurarBotoes;
    function ValidarCampos: Boolean;
    procedure CarregarImagemParaDB(const CaminhoArquivo: string);
  end;

var
  frmCadastroPessoaCompleto: TfrmCadastroPessoaCompleto;

implementation

uses
  cadastro.dao.dmprincipal;

{$R *.dfm}

procedure TfrmCadastroPessoaCompleto.FormCreate(Sender: TObject);
begin
  Caption := 'Cadastro de Pessoa';
  FormStyle := fsMDIChild;
  Position := poScreenCenter;

  ConfigurarCampos;
  ConfigurarBotoes;
end;

procedure TfrmCadastroPessoaCompleto.FormShow(Sender: TObject);
begin
  HabilitarControles('navegacao');
  if Assigned(dmPrincipal) then
  begin
    if not dmPrincipal.qryPessoa.Active then
      dmPrincipal.AbrirTabelaPessoa;
  end;
end;

procedure TfrmCadastroPessoaCompleto.ConfigurarCampos;
begin
  if Assigned(dmPrincipal) then
  begin
    edtID.DataSource := dmPrincipal.dsPessoa;
    edtID.DataField := 'ID';

    edtNome.DataSource := dmPrincipal.dsPessoa;
    edtNome.DataField := 'NOME';

    edtSobrenome.DataSource := dmPrincipal.dsPessoa;
    edtSobrenome.DataField := 'SOBRENOME';

    edtIdade.DataSource := dmPrincipal.dsPessoa;
    edtIdade.DataField := 'IDADE';

    dbImagem.DataSource := dmPrincipal.dsPessoa;
    dbImagem.DataField := 'FOTO';
  end;
end;

procedure TfrmCadastroPessoaCompleto.ConfigurarBotoes;
begin
  btnPrimeiro.Font.Style := [fsBold];
  btnAnterior.Font.Style := [fsBold];
  btnProximo.Font.Style := [fsBold];
  btnUltimo.Font.Style := [fsBold];

  btnNovo.Font.Style := [fsBold];
  btnNovo.Font.Color := clGreen;

  btnExcluir.Font.Style := [fsBold];
  btnExcluir.Font.Color := clRed;

  btnEditar.Font.Style := [fsBold];
  btnEditar.Font.Color := clBlue;

  btnSalvar.Font.Style := [fsBold];
  btnSalvar.Font.Color := clGreen;

  btnCancelar.Font.Style := [fsBold];
  btnCancelar.Font.Color := clRed;

  btnAtualizar.Font.Style := [fsBold];
  btnAtualizar.Font.Color := clBlue;

  btnPrimeiro.Hint := 'Primeiro registro';
  btnAnterior.Hint := 'Registro anterior';
  btnProximo.Hint := 'Próximo registro';
  btnUltimo.Hint := 'Último registro';
  btnNovo.Hint := 'Novo registro';
  btnExcluir.Hint := 'Excluir registro';
  btnEditar.Hint := 'Editar registro';
  btnSalvar.Hint := 'Salvar alterações';
  btnCancelar.Hint := 'Cancelar alterações';
  btnAtualizar.Hint := 'Atualizar dados';

  btnPrimeiro.ShowHint := True;
  btnAnterior.ShowHint := True;
  btnProximo.ShowHint := True;
  btnUltimo.ShowHint := True;
  btnNovo.ShowHint := True;
  btnExcluir.ShowHint := True;
  btnEditar.ShowHint := True;
  btnSalvar.ShowHint := True;
  btnCancelar.ShowHint := True;
  btnAtualizar.ShowHint := True;

  dbImagem.Hint := 'Clique duplo para alterar a foto';
  dbImagem.ShowHint := True;
end;

procedure TfrmCadastroPessoaCompleto.HabilitarControles(Estado: string);
begin
  if Estado = 'navegacao' then
  begin
    btnPrimeiro.Enabled := True;
    btnAnterior.Enabled := True;
    btnProximo.Enabled := True;
    btnUltimo.Enabled := True;

    btnNovo.Enabled := True;
    btnExcluir.Enabled := True;
    btnEditar.Enabled := True;
    btnSalvar.Enabled := False;
    btnCancelar.Enabled := False;
    btnAtualizar.Enabled := True;

    btnSalvarGrande.Enabled := False;
    edtNome.ReadOnly := True;
    edtSobrenome.ReadOnly := True;
    edtIdade.ReadOnly := True;
  end
  else if Estado = 'edicao' then
  begin
    btnPrimeiro.Enabled := False;
    btnAnterior.Enabled := False;
    btnProximo.Enabled := False;
    btnUltimo.Enabled := False;

    btnNovo.Enabled := False;
    btnExcluir.Enabled := False;
    btnEditar.Enabled := False;
    btnSalvar.Enabled := True;
    btnCancelar.Enabled := True;
    btnAtualizar.Enabled := False;
    btnSalvarGrande.Enabled := True;

    edtNome.ReadOnly := False;
    edtSobrenome.ReadOnly := False;
    edtIdade.ReadOnly := False;
  end;
end;

function TfrmCadastroPessoaCompleto.ValidarCampos: Boolean;
var
  LIdadeTexto: string;
  LIdadeValor: Integer;
begin
  Result := True;

  if Trim(edtNome.Text) = '' then
  begin
    ShowMessage('Campo Nome é obrigatório!');
    edtNome.SetFocus;
    Result := False;
    Exit;
  end;

  LIdadeTexto := Trim(edtIdade.Text);
  if LIdadeTexto <> '' then
  begin
    try
      LIdadeValor := StrToInt(LIdadeTexto);
      if (LIdadeValor < 0) or (LIdadeValor > 150) then
      begin
        ShowMessage('Idade deve estar entre 0 e 150 anos!');
        edtIdade.SetFocus;
        Result := False;
        Exit;
      end;
    except
      ShowMessage('Idade deve ser um número válido!');
      edtIdade.SetFocus;
      Result := False;
      Exit;
    end;
  end;
end;

procedure TfrmCadastroPessoaCompleto.CarregarImagemParaDB(const CaminhoArquivo: string);
var
  LMemoryStream: TMemoryStream;
  LPicture: TPicture;
  LBitmap: TBitmap;
begin
  if not FileExists(CaminhoArquivo) then
  begin
    ShowMessage('Arquivo não encontrado: ' + CaminhoArquivo);
    Exit;
  end;

  LMemoryStream := TMemoryStream.Create;
  LPicture := TPicture.Create;
  LBitmap := TBitmap.Create;
  try
    try
      LPicture.LoadFromFile(CaminhoArquivo);
      LBitmap.SetSize(LPicture.Width, LPicture.Height);
      LBitmap.Canvas.Draw(0, 0, LPicture.Graphic);
      LBitmap.SaveToStream(LMemoryStream);
      LMemoryStream.Position := 0;
      TBlobField(dmPrincipal.qryPessoa.FieldByName('FOTO')).LoadFromStream(LMemoryStream);

      ShowMessage('Foto carregada com sucesso! Salve o registro para confirmar.');
    except
      on E: Exception do
        ShowMessage('Erro ao carregar imagem: ' + E.Message);
    end;
  finally
    LBitmap.Free;
    LPicture.Free;
    LMemoryStream.Free;
  end;
end;

procedure TfrmCadastroPessoaCompleto.btnPrimeiroClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
    dmPrincipal.qryPessoa.First;
end;

procedure TfrmCadastroPessoaCompleto.btnAnteriorClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
    dmPrincipal.qryPessoa.Prior;
end;

procedure TfrmCadastroPessoaCompleto.btnProximoClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
    dmPrincipal.qryPessoa.Next;
end;

procedure TfrmCadastroPessoaCompleto.btnUltimoClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
    dmPrincipal.qryPessoa.Last;
end;

procedure TfrmCadastroPessoaCompleto.btnNovoClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
  begin
    dmPrincipal.qryPessoa.Insert;
    HabilitarControles('edicao');
    edtNome.SetFocus;
  end;
end;

procedure TfrmCadastroPessoaCompleto.btnExcluirClick(Sender: TObject);
var
  LMsgResult: Integer;
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
  begin
    LMsgResult := MessageDlg('Confirma a exclusão deste registro?',
                          mtConfirmation, [mbYes, mbNo], 0);
    if LMsgResult = mrYes then
    begin
      try
        dmPrincipal.qryPessoa.Delete;
        ShowMessage('Registro excluído com sucesso!');
      except
        on E: Exception do
          ShowMessage('Erro ao excluir registro: ' + E.Message);
      end;
    end;
  end;
end;

procedure TfrmCadastroPessoaCompleto.btnEditarClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
  begin
    dmPrincipal.qryPessoa.Edit;
    HabilitarControles('edicao');
    edtNome.SetFocus;
  end;
end;

procedure TfrmCadastroPessoaCompleto.btnSalvarClick(Sender: TObject);
begin
  btnSalvarGrandeClick(Sender);
end;

procedure TfrmCadastroPessoaCompleto.btnSalvarGrandeClick(Sender: TObject);
begin
  if not ValidarCampos then
    Exit;

  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
  begin
    try
      dmPrincipal.qryPessoa.Post;
      HabilitarControles('navegacao');
      ShowMessage('Registro salvo com sucesso!');
    except
      on E: Exception do
        ShowMessage('Erro ao salvar registro: ' + E.Message);
    end;
  end;
end;

procedure TfrmCadastroPessoaCompleto.btnCancelarClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) and dmPrincipal.qryPessoa.Active then
  begin
    dmPrincipal.qryPessoa.Cancel;
    HabilitarControles('navegacao');
  end;
end;

procedure TfrmCadastroPessoaCompleto.btnAtualizarClick(Sender: TObject);
begin
  if Assigned(dmPrincipal) then
  begin
    try
      dmPrincipal.qryPessoa.Refresh;
      ShowMessage('Dados atualizados!');
    except
      on E: Exception do
        ShowMessage('Erro ao atualizar dados: ' + E.Message);
    end;
  end;
end;

procedure TfrmCadastroPessoaCompleto.dbImagemDblClick(Sender: TObject);
var
  LQueryState: TDataSetState;
  LOpenDialog: TOpenPictureDialog;
begin
  if not Assigned(dmPrincipal) then
    Exit;

  LQueryState := dmPrincipal.qryPessoa.State;
  if LQueryState in [dsEdit, dsInsert] then
  begin
    LOpenDialog := TOpenPictureDialog.Create(Self);
    try
      LOpenDialog.Title := 'Selecionar Foto';
      LOpenDialog.Filter := 'Imagens|*.bmp;*.jpg;*.jpeg;*.png;*.gif|' +
                          'Bitmap (*.bmp)|*.bmp|' +
                          'JPEG (*.jpg;*.jpeg)|*.jpg;*.jpeg|' +
                          'PNG (*.png)|*.png|' +
                          'GIF (*.gif)|*.gif|' +
                          'Todos os arquivos|*.*';
      LOpenDialog.FilterIndex := 1; // Selecionar "Imagens" por padrão

      if LOpenDialog.Execute then
      begin
        try
          CarregarImagemParaDB(LOpenDialog.FileName);
        except
          on E: Exception do
            ShowMessage('Erro ao carregar imagem: ' + E.Message);
        end;
      end;
    finally
      LOpenDialog.Free;
    end;
  end
  else
    ShowMessage('Coloque o registro em modo de edição primeiro!');
end;

procedure TfrmCadastroPessoaCompleto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
