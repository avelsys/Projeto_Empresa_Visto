object frmConsultaCEP: TfrmConsultaCEP
  Left = 0
  Top = 0
  Caption = 'Consulta CEP - ViaCEP API'
  ClientHeight = 600
  ClientWidth = 700
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 700
    Height = 80
    Align = alTop
    BevelOuter = bvNone
    Color = clNavy
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 0
      Top = 0
      Width = 700
      Height = 80
      Align = alClient
      Alignment = taCenter
      Caption = 'Sistema de Consulta CEP'#13#10'API ViaCEP - Padr'#227'o MVC'
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      ExplicitWidth = 228
      ExplicitHeight = 50
    end
  end
  object pnlConsulta: TPanel
    Left = 0
    Top = 80
    Width = 700
    Height = 100
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblCEP: TLabel
      Left = 30
      Top = 20
      Width = 70
      Height = 15
      Caption = 'Digite o CEP:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtCEP: TMaskEdit
      Left = 30
      Top = 40
      Width = 150
      Height = 21
      EditMask = '00000\-000;1;_'
      MaxLength = 9
      TabOrder = 0
      Text = '     -   '
      OnChange = edtCEPChange
      OnKeyPress = edtCEPKeyPress
    end
    object btnConsultar: TButton
      Left = 200
      Top = 38
      Width = 100
      Height = 28
      Caption = 'Consultar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnConsultarClick
    end
    object btnLimpar: TButton
      Left = 320
      Top = 38
      Width = 80
      Height = 28
      Caption = 'Limpar'
      TabOrder = 2
      OnClick = btnLimparClick
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 180
    Width = 700
    Height = 340
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object lblResultadoTitulo: TLabel
      Left = 30
      Top = 10
      Width = 58
      Height = 15
      Caption = 'Resultado:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object pnlDados: TPanel
      Left = 30
      Top = 35
      Width = 640
      Height = 280
      BevelOuter = bvLowered
      TabOrder = 0
      DesignSize = (
        640
        280)
      object lblCEPResult: TLabel
        Left = 20
        Top = 20
        Width = 22
        Height = 13
        Caption = 'CEP:'
      end
      object lblLogradouro: TLabel
        Left = 20
        Top = 50
        Width = 64
        Height = 13
        Caption = 'Logradouro:'
      end
      object lblComplemento: TLabel
        Left = 20
        Top = 80
        Width = 75
        Height = 13
        Caption = 'Complemento:'
      end
      object lblBairro: TLabel
        Left = 20
        Top = 110
        Width = 34
        Height = 13
        Caption = 'Bairro:'
      end
      object lblCidade: TLabel
        Left = 20
        Top = 140
        Width = 39
        Height = 13
        Caption = 'Cidade:'
      end
      object lblUF: TLabel
        Left = 20
        Top = 170
        Width = 38
        Height = 13
        Caption = 'Estado:'
      end
      object lblIBGE: TLabel
        Left = 20
        Top = 200
        Width = 27
        Height = 13
        Caption = 'IBGE:'
      end
      object lblDDD: TLabel
        Left = 20
        Top = 230
        Width = 27
        Height = 13
        Caption = 'DDD:'
      end
      object edtCEPResult: TEdit
        Left = 110
        Top = 17
        Width = 150
        Height = 21
        ReadOnly = True
        TabOrder = 0
      end
      object edtLogradouro: TEdit
        Left = 110
        Top = 47
        Width = 500
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        ReadOnly = True
        TabOrder = 1
      end
      object edtComplemento: TEdit
        Left = 110
        Top = 77
        Width = 500
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        ReadOnly = True
        TabOrder = 2
      end
      object edtBairro: TEdit
        Left = 110
        Top = 107
        Width = 300
        Height = 21
        ReadOnly = True
        TabOrder = 3
      end
      object edtCidade: TEdit
        Left = 110
        Top = 137
        Width = 300
        Height = 21
        ReadOnly = True
        TabOrder = 4
      end
      object edtUF: TEdit
        Left = 110
        Top = 167
        Width = 80
        Height = 21
        ReadOnly = True
        TabOrder = 5
      end
      object edtIBGE: TEdit
        Left = 110
        Top = 197
        Width = 120
        Height = 21
        ReadOnly = True
        TabOrder = 6
      end
      object edtDDD: TEdit
        Left = 110
        Top = 227
        Width = 80
        Height = 21
        ReadOnly = True
        TabOrder = 7
      end
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 520
    Width = 700
    Height = 80
    Align = alBottom
    BevelOuter = bvNone
    Color = clInfoBk
    ParentBackground = False
    TabOrder = 3
    DesignSize = (
      700
      80)
    object lblStatus: TLabel
      Left = 30
      Top = 15
      Width = 194
      Height = 15
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Digite um CEP e clique em Consultar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object ProgressBar: TProgressBar
      Left = 30
      Top = 40
      Width = 640
      Height = 20
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
    end
    object pnlInfo: TPanel
      Left = 480
      Top = 5
      Width = 210
      Height = 70
      BevelOuter = bvLowered
      TabOrder = 1
      object lblInfo: TLabel
        Left = 8
        Top = 8
        Width = 119
        Height = 48
        Caption = 
          'API: ViaCEP'#13#10'Formato: 00000-000'#13#10'Exemplo: 01001-000'#13#10'Pressione E' +
          'nter para consultar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
    end
  end
end
