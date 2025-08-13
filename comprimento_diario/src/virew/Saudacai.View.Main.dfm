object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Sistema de Cumprimentos - MVC'
  ClientHeight = 500
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 600
    Height = 80
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 0
      Top = 0
      Width = 600
      Height = 80
      Align = alClient
      Alignment = taCenter
      Caption = 'Sistema de Cumprimentos'#13#10'Padr'#227'o MVC '
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      ExplicitWidth = 251
      ExplicitHeight = 46
    end
  end
  object pnlCenter: TPanel
    Left = 0
    Top = 80
    Width = 600
    Height = 280
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      600
      280)
    object lblHora: TLabel
      Left = 50
      Top = 30
      Width = 101
      Height = 16
      Caption = 'Selecione a hora:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblResultado: TLabel
      Left = 50
      Top = 140
      Width = 172
      Height = 16
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Hora atual no modelo: --:--:--'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCumprimento: TLabel
      Left = 50
      Top = 200
      Width = 251
      Height = 19
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      Caption = '[Cumprimento aparecer'#225' aqui]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtpHora: TDateTimePicker
      Left = 50
      Top = 52
      Width = 150
      Height = 24
      Date = 45648.000000000000000000
      Time = 0.500000000000000000
      Kind = dtkTime
      TabOrder = 0
      OnChange = dtpHoraChange
    end
    object btnDefinirHora: TButton
      Left = 220
      Top = 50
      Width = 100
      Height = 28
      Caption = 'Definir Hora'
      TabOrder = 1
      OnClick = btnDefinirHoraClick
    end
    object btnHoraAtual: TButton
      Left = 340
      Top = 50
      Width = 100
      Height = 28
      Caption = 'Hora Atual'
      TabOrder = 2
      OnClick = btnHoraAtualClick
    end
    object btnObterCumprimento: TButton
      Left = 50
      Top = 170
      Width = 150
      Height = 28
      Caption = 'Obter Cumprimento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnObterCumprimentoClick
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 360
    Width = 600
    Height = 140
    Align = alBottom
    BevelOuter = bvNone
    Color = clInfoBk
    ParentBackground = False
    TabOrder = 2
    object pnlInfo: TPanel
      Left = 10
      Top = 10
      Width = 580
      Height = 120
      BevelOuter = bvLowered
      TabOrder = 0
      object lblInfo: TLabel
        Left = 10
        Top = 10
        Width = 369
        Height = 91
        Caption = 
          'INFORMA'#195#199#213'ES'#13#10#13#10'Bom dia: 05:00 '#225's 11:59'#13#10'Boa tarde: 12:00 '#225's 17:' +
          '59'#13#10'Boa noite: 18:00 '#225's 04:59'#13#10#13#10'Este projeto demonstra o padr'#227'o' +
          ' MVC em Delphi com Orienta'#231#245'es a Objetos.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
    end
  end
end
