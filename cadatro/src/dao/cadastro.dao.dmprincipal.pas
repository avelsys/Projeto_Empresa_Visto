unit cadastro.dao.dmprincipal;

interface

uses
  System.SysUtils,
  System.Classes,
  Vcl.Forms,
  Vcl.Dialogs,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  FireDAC.Phys.FB,
  FireDAC.Phys.FBDef,
  FireDAC.VCLUI.Wait,
  FireDAC.Phys.IBBase,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  FireDAC.DatS,
  FireDAC.DApt.Intf,
  FireDAC.DApt,
  FireDAC.Comp.DataSet,
  Data.DB;

const
  DLL_FIREBIRD      = 'fbclient.dll';
  DLL_FIREBIRD_3_0  = 'C:\Program Files\Firebird\Firebird_3_0\fbclient.dll';
  DLL_FIREBIRD_4_0  = 'C:\Program Files\Firebird\Firebird_4_0\fbclient.dll';
  NOME_BANCO_DADOS  = 'db.fdb';

type
  TdmPrincipal = class(TDataModule)
    fdcConector: TFDConnection;
    physDriverFireBird: TFDPhysFBDriverLink;
    qryPessoa: TFDQuery;
    dsPessoa: TDataSource;
    qryPessoaID: TIntegerField;
    qryPessoaNOME: TStringField;
    qryPessoaSOBRENOME: TStringField;
    qryPessoaIDADE: TIntegerField;
    qryPessoaEMAIL: TStringField;
    qryPessoaTELEFONE: TStringField;
    qryPessoaENDERECO: TStringField;
    qryPessoaCIDADE: TStringField;
    qryPessoaUF: TStringField;
    qryPessoaCEP: TStringField;
    qryPessoaFOTO: TBlobField;
    procedure DataModuleCreate(Sender: TObject);
  public
    procedure AbrirTabelaPessoa;
  end;

var
  dmPrincipal: TdmPrincipal;

implementation

uses
  System.AnsiStrings;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmPrincipal.DataModuleCreate(Sender: TObject);
var
  LFirebirdPath: string;
  LBaseDados: string;
begin
  LFirebirdPath := Format('%s%s',[ExtractFilePath(Application.ExeName), DLL_FIREBIRD]);
  LBaseDados := Format('%s%s%s',[ExtractFilePath(Application.ExeName),'DataBase\', NOME_BANCO_DADOS]);

  if FileExists(LFirebirdPath) then
    physDriverFireBird.VendorLib := DLL_FIREBIRD
  else if FileExists(DLL_FIREBIRD_3_0) then
    physDriverFireBird.VendorLib := DLL_FIREBIRD_3_0
  else if FileExists(DLL_FIREBIRD_4_0) then
    physDriverFireBird.VendorLib := DLL_FIREBIRD_4_0;

  try
    fdcConector.Params.Clear;
    fdcConector.Params.Add('Database= ' + LBaseDados );
    fdcConector.Params.Add('User_Name=SYSDBA');
    fdcConector.Params.Add('Password=masterkey');
    fdcConector.Params.Add('DriverID=FB');
    fdcConector.Connected := True;
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao conectar com o banco de dados:' + sLineBreak + E.Message +
                  sLineBreak + sLineBreak +
                  'Verifique se:' + sLineBreak +
                  '1. O Firebird está instalado' + sLineBreak +
                  '2. O arquivo fbclient.dll está no diretório da aplicação' + sLineBreak +
                  '3. O caminho do banco está correto' + sLineBreak +
                  '4. O serviço do Firebird está executando');
    end;
  end;
end;

procedure TdmPrincipal.AbrirTabelaPessoa;
begin
  if fdcConector.Connected then
  begin
    qryPessoa.SQL.Clear;
    qryPessoa.SQL.Add('SELECT ID, NOME, SOBRENOME, IDADE, EMAIL, TELEFONE,');
    qryPessoa.SQL.Add('       ENDERECO, CIDADE, UF, CEP, FOTO');
    qryPessoa.SQL.Add('FROM PESSOA');
    qryPessoa.SQL.Add('ORDER BY NOME');
    try
      qryPessoa.Open;
    except
      on E: Exception do
        ShowMessage('Erro ao abrir tabela PESSOA: ' + E.Message);
    end;
  end;
end;

end.
