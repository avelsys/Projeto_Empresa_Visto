unit Saudacao.Model.Cumprimento;

interface

uses
  System.SysUtils, System.DateUtils;

type
  TSaudacaoModelCumprimento = class
  private
    FHora: TTime;
    procedure SetHora(const Value: TTime);
  public
    constructor Create;
    property Hora: TTime read FHora write SetHora;
    function ObterCumprimento: string;
  end;

implementation

{ TSaudacaoModelCumprimento }

constructor TSaudacaoModelCumprimento.Create;
begin
  inherited Create;
  FHora := Now;
end;

procedure TSaudacaoModelCumprimento.SetHora(const Value: TTime);
begin
  FHora := Value;
end;

function TSaudacaoModelCumprimento.ObterCumprimento: string;
var
  Hora: Integer;
begin
  Hora := HourOf(FHora);

  if (Hora >= 5) and (Hora < 12) then
    Result := 'Bom dia'
  else if (Hora >= 12) and (Hora < 18) then
    Result := 'Boa tarde'
  else
    Result := 'Boa noite';
end;

end.
