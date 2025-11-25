object frmTelaPrincipal: TfrmTelaPrincipal
  Left = 0
  Top = 0
  Caption = 'Conta Banco'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlMenu: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 65
    Align = alTop
    TabOrder = 0
    object lblResultado: TLabel
      Left = 344
      Top = 25
      Width = 52
      Height = 15
      Caption = 'Resultado'
    end
    object btnNovaConta: TButton
      Left = 8
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Nova Conta'
      TabOrder = 0
      OnClick = btnNovaContaClick
    end
    object btnDeposito: TButton
      Left = 89
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Deposito'
      TabOrder = 1
      OnClick = btnDepositoClick
    end
    object btnSaque: TButton
      Left = 170
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Saque'
      TabOrder = 2
      OnClick = btnSaqueClick
    end
    object btnSaldo: TButton
      Left = 251
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Saldo'
      TabOrder = 3
      OnClick = btnSaldoClick
    end
  end
  object pnlCadastros: TPanel
    Left = 0
    Top = 65
    Width = 624
    Height = 376
    Align = alClient
    TabOrder = 1
    object lblNumeroConta: TLabel
      Left = 32
      Top = 19
      Width = 82
      Height = 15
      Caption = 'N'#250'mero Conta:'
    end
    object lblTitular: TLabel
      Left = 75
      Top = 59
      Width = 39
      Height = 15
      Caption = 'T'#237'tular: '
    end
    object lblValor: TLabel
      Left = 352
      Top = 9
      Width = 122
      Height = 15
      Caption = 'Valor Dep'#243'sito/ Saque: '
    end
    object edtNumeroConta: TEdit
      Left = 152
      Top = 16
      Width = 121
      Height = 23
      TabOrder = 0
      OnKeyDown = edtNumeroContaKeyDown
    end
    object edtTitular: TEdit
      Left = 152
      Top = 56
      Width = 121
      Height = 23
      TabOrder = 1
      OnKeyDown = edtTitularKeyDown
    end
    object edtValor: TEdit
      Left = 480
      Top = 6
      Width = 121
      Height = 23
      TabOrder = 2
      OnKeyDown = edtValorKeyDown
    end
    object grdContatos: TDBGrid
      Left = 8
      Top = 152
      Width = 603
      Height = 209
      DataSource = dtsConta
      TabOrder = 3
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
  end
  object dtsConta: TDataSource
    DataSet = cdsConta
    Left = 480
    Top = 225
  end
  object cdsConta: TClientDataSet
    Aggregates = <>
    Params = <>
    AfterScroll = cdsContaAfterScroll
    Left = 488
    Top = 305
  end
end
