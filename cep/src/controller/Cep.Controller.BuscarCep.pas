unit Cep.Controller.BuscarCep;

interface

uses
  Cep.Model.Service, System.SysUtils, System.Classes;

type
  TConsultaConcluida = procedure(Endereco: TEndereco; Sucesso: Boolean; MensagemErro: string) of object;
  TConsultaIniciada = procedure of object;

  TCEPControllerGerenciador = class
  private
    FCEPService: TCEPModelService;
    FOnConsultaConcluida: TConsultaConcluida;
    FOnConsultaIniciada: TConsultaIniciada;
    FThread: TThread;
  public
    constructor Create;
    destructor Destroy; override;

    procedure ConsultarCEP(const ACEP: string);
    function ValidarCEP(const ACEP: string): Boolean;
    function FormatarCEP(const ACEP: string): string;
    function LimparCEP(const ACEP: string): string;

    property OnConsultaConcluida: TConsultaConcluida read FOnConsultaConcluida write FOnConsultaConcluida;
    property OnConsultaIniciada: TConsultaIniciada read FOnConsultaIniciada write FOnConsultaIniciada;
  end;

implementation

{ TCEPControllerGerenciador }

constructor TCEPControllerGerenciador.Create;
begin
  inherited Create;
  FCEPService := TCEPModelService.Create;
end;

destructor TCEPControllerGerenciador.Destroy;
begin
  if Assigned(FThread) and not FThread.Finished then
    FThread.Terminate;

  FCEPService.Free;
  inherited Destroy;
end;

procedure TCEPControllerGerenciador.ConsultarCEP(const ACEP: string);
begin
  if Assigned(FOnConsultaIniciada) then
    FOnConsultaIniciada;

  FThread := TThread.CreateAnonymousThread(
    procedure
    var
      Endereco: TEndereco;
      Sucesso: Boolean;
      MensagemErro: string;
    begin
      try
        Endereco := FCEPService.ConsultarCEP(ACEP);
        Sucesso := not Endereco.Erro;

        if not Sucesso then
        begin
          if not Endereco.CEPValido then
            MensagemErro := 'CEP inválido. O CEP deve conter 8 dígitos.'
          else
            MensagemErro := 'CEP não encontrado ou erro na consulta.';
        end
        else
          MensagemErro := '';

      except
        on E: Exception do
        begin
          Endereco := TEndereco.Create;
          Endereco.Erro := True;
          Sucesso := False;
          MensagemErro := 'Erro na consulta: ' + E.Message;
        end;
      end;

      TThread.Queue(nil,
        procedure
        begin
          if Assigned(FOnConsultaConcluida) then
            FOnConsultaConcluida(Endereco, Sucesso, MensagemErro);
        end
      );
    end
  );

  FThread.Start;
end;

function TCEPControllerGerenciador.ValidarCEP(const ACEP: string): Boolean;
var
  CEPLimpo: string;
begin
  CEPLimpo := LimparCEP(ACEP);
  Result := (Length(CEPLimpo) = 8);

  if Result then
  begin
    try
      CEPLimpo.ToInteger;
    except
      Result := False;
    end;
  end;
end;

function TCEPControllerGerenciador.FormatarCEP(const ACEP: string): string;
var
  CEPLimpo: string;
begin
  CEPLimpo := LimparCEP(ACEP);

  if Length(CEPLimpo) = 8 then
    Result := Copy(CEPLimpo, 1, 5) + '-' + Copy(CEPLimpo, 6, 3)
  else
    Result := ACEP;
end;

function TCEPControllerGerenciador.LimparCEP(const ACEP: string): string;
begin
  Result := StringReplace(StringReplace(ACEP, '-', '', [rfReplaceAll]), '.', '', [rfReplaceAll]);
  Result := StringReplace(Result, ' ', '', [rfReplaceAll]);
end;

end.
