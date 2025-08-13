unit Saudacao.Controller.Cumprimento;

interface

uses
  Saudacao.Model.Cumprimento, System.SysUtils;

type
  TSaudacaoControllerCumprimento = class
  private
    FModel: TSaudacaoModelCumprimento;
  public
    constructor Create;
    destructor Destroy; override;

    procedure DefinirHora(const AHora: TTime);
    function ObterHoraAtual: string;
    function ObterCumprimento: string;
    function ObterHoraFormatada: string;
  end;

implementation

{ TSaudacaoControllerCumprimento }

constructor TSaudacaoControllerCumprimento.Create;
begin
  inherited Create;
  FModel := TSaudacaoModelCumprimento.Create;
end;

destructor TSaudacaoControllerCumprimento.Destroy;
begin
  FModel.Free;
  inherited Destroy;
end;

procedure TSaudacaoControllerCumprimento.DefinirHora(const AHora: TTime);
begin
  FModel.Hora := AHora;
end;

function TSaudacaoControllerCumprimento.ObterCumprimento: string;
begin
  Result := FModel.ObterCumprimento;
end;

function TSaudacaoControllerCumprimento.ObterHoraAtual: string;
begin
  Result := TimeToStr(Now);
end;

function TSaudacaoControllerCumprimento.ObterHoraFormatada: string;
begin
  Result := TimeToStr(FModel.Hora);
end;

end.
