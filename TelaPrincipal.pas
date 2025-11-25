unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Data.DB, Datasnap.DBClient,
  ContaBancaria;

type
  TfrmTelaPrincipal = class(TForm)
    pnlMenu: TPanel;
    pnlCadastros: TPanel;
    btnNovaConta: TButton;
    btnDeposito: TButton;
    btnSaque: TButton;
    btnSaldo: TButton;
    edtNumeroConta: TEdit;
    edtTitular: TEdit;
    edtValor: TEdit;
    lblResultado: TLabel;
    lblNumeroConta: TLabel;
    lblTitular: TLabel;
    lblValor: TLabel;
    DBGrid1: TDBGrid;
    cdsConta: TClientDataSet;
    dtsConta: TDataSource;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnNovaContaClick(Sender: TObject);
    procedure btnDepositoClick(Sender: TObject);
    procedure btnSaqueClick(Sender: TObject);
    procedure btnSaldoClick(Sender: TObject);
    procedure edtNumeroContaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtTitularKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtValorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure cdsContaAfterScroll(DataSet: TDataSet);

  private
    Conta: TContaBancaria;
    OperacaoAtual: string;

    procedure CriarConta;
    procedure RegistrarOperacao(const Tipo: string; Valor: Double);
    procedure SincronizarContaComGrid;
    procedure HabilitarCampos(N1, N2, N3: Boolean);
    procedure LimparCampos;

  public
  end;

var
  frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

procedure TfrmTelaPrincipal.FormCreate(Sender: TObject);
begin
  cdsConta.Close;
  cdsConta.FieldDefs.Clear;

  cdsConta.FieldDefs.Add('NumeroConta', ftString, 20);
  cdsConta.FieldDefs.Add('Titular', ftString, 50);
  cdsConta.FieldDefs.Add('Saldo', ftFloat);
  cdsConta.FieldDefs.Add('Operacao', ftString, 20);
  cdsConta.FieldDefs.Add('Valor', ftFloat);

  cdsConta.CreateDataSet;
  cdsConta.Open;

  dtsConta.DataSet := cdsConta;

  HabilitarCampos(True, False, False);
  LimparCampos;
end;

procedure TfrmTelaPrincipal.FormDestroy(Sender: TObject);
begin
  try
    if Assigned(Conta) then
      Conta.Free;
  finally
    Conta := nil;
  end;
end;

procedure TfrmTelaPrincipal.HabilitarCampos(N1, N2, N3: Boolean);
begin
  edtNumeroConta.Enabled := N1;
  edtTitular.Enabled := N2;
  edtValor.Enabled := N3;
end;

procedure TfrmTelaPrincipal.LimparCampos;
begin
  edtNumeroConta.Clear;
  edtTitular.Clear;
  edtValor.Clear;
  lblResultado.Caption := '';
end;

procedure TfrmTelaPrincipal.btnNovaContaClick(Sender: TObject);
begin
  LimparCampos;
  HabilitarCampos(True, True, False);
  edtNumeroConta.SetFocus;
end;

procedure TfrmTelaPrincipal.edtNumeroContaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if edtNumeroConta.Text = '' then
    begin
      ShowMessage('Digite o número da conta.');
      Exit;
    end;

    edtTitular.Enabled := True;
    edtTitular.SetFocus;
  end;
end;

procedure TfrmTelaPrincipal.edtTitularKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if edtTitular.Text = '' then
    begin
      ShowMessage('Digite o nome do titular.');
      Exit;
    end;

    CriarConta;
  end;
end;

procedure TfrmTelaPrincipal.CriarConta;
var
  Numero, Titular: string;
begin
  Numero := edtNumeroConta.Text;
  Titular := edtTitular.Text;

  cdsConta.Append;
  cdsConta.FieldByName('NumeroConta').AsString := Numero;
  cdsConta.FieldByName('Titular').AsString := Titular;
  cdsConta.FieldByName('Saldo').AsFloat := 0;
  cdsConta.FieldByName('Operacao').AsString := 'Abertura';
  cdsConta.FieldByName('Valor').AsFloat := 0;
  cdsConta.Post;

  lblResultado.Caption := 'Conta criada com saldo inicial de R$ 0,00';

  HabilitarCampos(False, False, False);

  SincronizarContaComGrid;
end;

procedure TfrmTelaPrincipal.DBGrid1CellClick(Column: TColumn);
begin
  SincronizarContaComGrid;
end;

procedure TfrmTelaPrincipal.cdsContaAfterScroll(DataSet: TDataSet);
begin
  SincronizarContaComGrid;
end;

procedure TfrmTelaPrincipal.SincronizarContaComGrid;
begin
  if cdsConta.IsEmpty then Exit;

  edtNumeroConta.Text := cdsConta.FieldByName('NumeroConta').AsString;
  edtTitular.Text     := cdsConta.FieldByName('Titular').AsString;

  lblResultado.Caption :=
    Format('Saldo atual: R$ %.2f', [cdsConta.FieldByName('Saldo').AsFloat]);

  FreeAndNil(Conta);

  Conta := TContaBancaria.Create(
    cdsConta.FieldByName('NumeroConta').AsString,
    cdsConta.FieldByName('Titular').AsString
  );

  Conta.Depositar(cdsConta.FieldByName('Saldo').AsFloat);

  edtValor.Clear;
end;

procedure TfrmTelaPrincipal.btnDepositoClick(Sender: TObject);
begin
  if cdsConta.IsEmpty then
  begin
    ShowMessage('Nenhuma conta selecionada.');
    Exit;
  end;

  OperacaoAtual := 'DEPOSITO';
  edtValor.Enabled := True;
  edtValor.SetFocus;
end;

procedure TfrmTelaPrincipal.btnSaqueClick(Sender: TObject);
begin
  if cdsConta.IsEmpty then
  begin
    ShowMessage('Nenhuma conta selecionada.');
    Exit;
  end;

  OperacaoAtual := 'SAQUE';
  edtValor.Enabled := True;
  edtValor.SetFocus;
end;

procedure TfrmTelaPrincipal.edtValorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  V: Double;
begin
  if Key = VK_RETURN then
  begin
    if not TryStrToFloat(edtValor.Text, V) or (V <= 0) then
    begin
      ShowMessage('Valor inválido.');
      Exit;
    end;

    if OperacaoAtual = 'DEPOSITO' then
      RegistrarOperacao('Depósito', V)
    else if OperacaoAtual = 'SAQUE' then
      RegistrarOperacao('Saque', V)
    else
      ShowMessage('Escolha Depósito ou Saque.');

    edtValor.Clear;
    OperacaoAtual := '';
  end;
end;

procedure TfrmTelaPrincipal.RegistrarOperacao(const Tipo: string; Valor: Double);
var
  SaldoAtual, NovoSaldo: Double;
begin
  if not Assigned(Conta) then Exit;

  SaldoAtual := cdsConta.FieldByName('Saldo').AsFloat;

  if (Tipo = 'Saque') and (Valor > SaldoAtual) then
  begin
    ShowMessage('Saldo insuficiente.');
    Exit;
  end;

  if Tipo = 'Depósito' then
    NovoSaldo := SaldoAtual + Valor
  else
    NovoSaldo := SaldoAtual - Valor;

  cdsConta.Edit;
  cdsConta.FieldByName('Saldo').AsFloat := NovoSaldo;
  cdsConta.FieldByName('Operacao').AsString := Tipo;
  cdsConta.FieldByName('Valor').AsFloat := Valor;
  cdsConta.Post;

  FreeAndNil(Conta);
  SincronizarContaComGrid;

  lblResultado.Caption :=
    Format('%s realizado! Saldo atual: R$ %.2f', [Tipo, NovoSaldo]);
end;

procedure TfrmTelaPrincipal.btnSaldoClick(Sender: TObject);
begin
  if cdsConta.IsEmpty then
  begin
    ShowMessage('Nenhuma conta selecionada.');
    Exit;
  end;

  ShowMessage(
    Format('Saldo atual: R$ %.2f',
      [cdsConta.FieldByName('Saldo').AsFloat])
  );
end;

end.
