unit ContaBancaria;

interface

type
  TContaBancaria = class
  private
    FNumero: string;
    FTitular: string;
    FSaldo: Double;
  public
    constructor Create(ANumero, ATitular: string);

    property Numero: string read FNumero;
    property Titular: string read FTitular;
    property Saldo: Double read FSaldo;

    procedure Depositar(Valor: Double);
    function Sacar(Valor: Double): Boolean;
    function ExibirSaldo: Double;
  end;

implementation

{ TContaBancaria }

constructor TContaBancaria.Create(ANumero, ATitular: string);
begin
  FNumero := ANumero;
  FTitular := ATitular;
  FSaldo := 0;
end;

procedure TContaBancaria.Depositar(Valor: Double);
begin
  if Valor > 0 then
    FSaldo := FSaldo + Valor;
end;

function TContaBancaria.Sacar(Valor: Double): Boolean;
begin
  if (Valor > 0) and (Valor <= FSaldo) then
  begin
    FSaldo := FSaldo - Valor;
    Result := True;
  end
  else
    Result := False;
end;

function TContaBancaria.ExibirSaldo: Double;
begin
  Result := FSaldo;
end;

end.
