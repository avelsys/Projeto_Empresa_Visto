unit Cep.Model.Service;

interface

uses
  System.SysUtils, System.JSON, REST.Client, REST.Types, System.Classes;

type
  TEndereco = class
  private
    FCEP: string;
    FLogradouro: string;
    FComplemento: string;
    FBairro: string;
    FLocalidade: string;
    FUF: string;
    FIBGE: string;
    FGIA: string;
    FDDD: string;
    FSIAFI: string;
    FErro: Boolean;
    procedure SetCEP(const Value: string);
  public
    constructor Create;

    property CEP: string read FCEP write SetCEP;
    property Logradouro: string read FLogradouro write FLogradouro;
    property Complemento: string read FComplemento write FComplemento;
    property Bairro: string read FBairro write FBairro;
    property Localidade: string read FLocalidade write FLocalidade;
    property UF: string read FUF write FUF;
    property IBGE: string read FIBGE write FIBGE;
    property GIA: string read FGIA write FGIA;
    property DDD: string read FDDD write FDDD;
    property SIAFI: string read FSIAFI write FSIAFI;
    property Erro: Boolean read FErro write FErro;

    procedure LimparDados;
    function CEPValido: Boolean;
    function CEPFormatado: string;
    function EnderecoCompleto: string;
  end;

  TCEPModelService = class
  private
    FRESTClient: TRESTClient;
    FRESTRequest: TRESTRequest;
    FRESTResponse: TRESTResponse;
    const URL_BASE = 'https://viacep.com.br/ws/';
  public
    constructor Create;
    destructor Destroy; override;

    function ConsultarCEP(const ACEP: string): TEndereco;
    function ProcessarResposta(const JSONResponse: string): TEndereco;
  end;

implementation

{ TEndereco }

constructor TEndereco.Create;
begin
  inherited Create;
  LimparDados;
end;

procedure TEndereco.SetCEP(const Value: string);
begin
  FCEP := StringReplace(StringReplace(Value, '-', '', [rfReplaceAll]), '.', '', [rfReplaceAll]);
end;

procedure TEndereco.LimparDados;
begin
  FCEP := EmptyStr;
  FLogradouro := EmptyStr;
  FComplemento := EmptyStr;
  FBairro := EmptyStr;
  FLocalidade := EmptyStr;
  FUF := EmptyStr;
  FIBGE := EmptyStr;
  FGIA := EmptyStr;
  FDDD := EmptyStr;
  FSIAFI := EmptyStr;
  FErro := False;
end;

function TEndereco.CEPValido: Boolean;
begin
  Result := (Length(FCEP) = 8) and (FCEP.ToInteger > 0);
end;

function TEndereco.CEPFormatado: string;
begin
  if CEPValido then
    Result := Copy(FCEP, 1, 5) + '-' + Copy(FCEP, 6, 3)
  else
    Result := FCEP;
end;

function TEndereco.EnderecoCompleto: string;
begin
  Result := EmptyStr;
  if not FLogradouro.IsEmpty then
    Result := FLogradouro;

  if not FComplemento.IsEmpty then
  begin
    if not Result.IsEmpty then
      Result := Result + ', ';
    Result := Result + FComplemento;
  end;

  if not FBairro.IsEmpty then
  begin
    if not Result.IsEmpty then
      Result := Result + ' - ';
    Result := Result + FBairro;
  end;

  if not FLocalidade.IsEmpty then
  begin
    if not Result.IsEmpty then
      Result := Result + ', ';
    Result := Result + FLocalidade;
  end;

  if not FUF.IsEmpty then
  begin
    if not Result.IsEmpty then
      Result := Result + '/';
    Result := Result + FUF;
  end;
end;

{ TCEPModelService }

constructor TCEPModelService.Create;
begin
  inherited Create;
  FRESTClient := TRESTClient.Create(nil);
  FRESTRequest := TRESTRequest.Create(nil);
  FRESTResponse := TRESTResponse.Create(nil);

  FRESTRequest.Client := FRESTClient;
  FRESTRequest.Response := FRESTResponse;
  FRESTRequest.Method := rmGET;
end;

destructor TCEPModelService.Destroy;
begin
  FRESTResponse.Free;
  FRESTRequest.Free;
  FRESTClient.Free;
  inherited Destroy;
end;

function TCEPModelService.ConsultarCEP(const ACEP: string): TEndereco;
var
  CEPLimpo: string;
  URLCompleta: string;
begin
  Result := TEndereco.Create;
  Result.CEP := ACEP;

  try
    if not Result.CEPValido then
    begin
      Result.Erro := True;
      Exit;
    end;


    CEPLimpo := Result.CEP;
    URLCompleta := URL_BASE + CEPLimpo + '/json/';

    FRESTClient.BaseURL := URLCompleta;
    FRESTRequest.Execute;
    if FRESTResponse.StatusCode = 200 then
    begin
      Result.Free;
      Result := ProcessarResposta(FRESTResponse.Content);
    end
    else
    begin
      Result.Erro := True;
    end;

  except
    on E: Exception do
    begin
      Result.Erro := True;
    end;
  end;
end;

function TCEPModelService.ProcessarResposta(const JSONResponse: string): TEndereco;
var
  JSONObject: TJSONObject;
begin
  Result := TEndereco.Create;

  try
    JSONObject := TJSONObject.ParseJSONValue(JSONResponse) as TJSONObject;

    if Assigned(JSONObject) then
    begin
      try
        if JSONObject.GetValue('erro') <> nil then
        begin
          Result.Erro := True;
          Exit;
        end;

        if JSONObject.GetValue('cep') <> nil then
          Result.CEP := JSONObject.GetValue('cep').Value;

        if JSONObject.GetValue('logradouro') <> nil then
          Result.Logradouro := JSONObject.GetValue('logradouro').Value;

        if JSONObject.GetValue('complemento') <> nil then
          Result.Complemento := JSONObject.GetValue('complemento').Value;

        if JSONObject.GetValue('bairro') <> nil then
          Result.Bairro := JSONObject.GetValue('bairro').Value;

        if JSONObject.GetValue('localidade') <> nil then
          Result.Localidade := JSONObject.GetValue('localidade').Value;

        if JSONObject.GetValue('uf') <> nil then
          Result.UF := JSONObject.GetValue('uf').Value;

        if JSONObject.GetValue('ibge') <> nil then
          Result.IBGE := JSONObject.GetValue('ibge').Value;

        if JSONObject.GetValue('gia') <> nil then
          Result.GIA := JSONObject.GetValue('gia').Value;

        if JSONObject.GetValue('ddd') <> nil then
          Result.DDD := JSONObject.GetValue('ddd').Value;

        if JSONObject.GetValue('siafi') <> nil then
          Result.SIAFI := JSONObject.GetValue('siafi').Value;

      finally
        JSONObject.Free;
      end;
    end
    else
    begin
      Result.Erro := True;
    end;

  except
    Result.Erro := True;
  end;
end;

end.
