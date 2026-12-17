object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiInputOTP4D - Demonstra'#231#227'o Interativa'
  ClientHeight = 760
  ClientWidth = 1040
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 174
    Height = 76
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 204
    Top = 30
    Width = 220
    Height = 30
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 440
    Top = 0
    Width = 600
    Height = 760
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object pnlHeroCard: TPanel
      Left = 20
      Top = 18
      Width = 560
      Height = 236
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lbHeroTitle: TLabel
        Left = 18
        Top = 14
        Width = 460
        Height = 20
        Caption = 'Verifica'#231#227'o 2FA '#8226' Pr'#233'-visualiza'#231#227'o ao Vivo (TFluiInputOTP)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbHeroHint: TLabel
        Left = 18
        Top = 36
        Width = 524
        Height = 15
        Caption = 'Digite, use setas/Backspace ou cole com Ctrl+V (ex.: 123-456). C'#243'digo de teste v'#225'lido: 123456.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object pnlHeroStage: TPanel
        Left = 18
        Top = 58
        Width = 524
        Height = 96
        BevelKind = bkFlat
        BevelOuter = bvNone
        Color = 16448250
        ParentBackground = False
        TabOrder = 0
      end
      object btnVerifyCode: TButton
        Left = 18
        Top = 164
        Width = 196
        Height = 30
        Caption = 'Verificar C'#243'digo (123456)'
        TabOrder = 1
        OnClick = btnVerifyCodeClick
      end
      object lbEventStatus: TLabel
        Left = 226
        Top = 171
        Width = 316
        Height = 18
        AutoSize = False
        Caption = 'C'#243'digo atual: "482" (aguardando conclus'#227'o...)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbHeroCompleteInfo: TLabel
        Left = 18
        Top = 204
        Width = 524
        Height = 16
        AutoSize = False
        Caption = 'Dica: clique em "Verificar C'#243'digo" com outro valor para testar a anima'#231#227'o Error Shake.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlVariantsCard: TPanel
      Left = 20
      Top = 268
      Width = 560
      Height = 246
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lbVariantsTitle: TLabel
        Left = 18
        Top = 12
        Width = 480
        Height = 20
        Caption = 'Variantes Visuais '#8226' PIN Mascarado, Alfanum'#233'rico e Underline'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVar1: TLabel
        Left = 18
        Top = 54
        Width = 186
        Height = 18
        Caption = 'PIN 4 D'#237'gitos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVar1Sub: TLabel
        Left = 18
        Top = 73
        Width = 186
        Height = 16
        Caption = 'osSeparated '#8226' Masked'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object lbVar2: TLabel
        Left = 18
        Top = 122
        Width = 186
        Height = 18
        Caption = 'Alfanum'#233'rico 6 Slots'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVar2Sub: TLabel
        Left = 18
        Top = 141
        Width = 186
        Height = 16
        Caption = 'osGrouped '#8226' Slash (/)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object lbVar3: TLabel
        Left = 18
        Top = 188
        Width = 186
        Height = 18
        Caption = 'Estilo Linha Inferior'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVar3Sub: TLabel
        Left = 18
        Top = 207
        Width = 186
        Height = 16
        Caption = 'osUnderline '#8226' Dot ('#8226')'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlStatesCard: TPanel
      Left = 20
      Top = 528
      Width = 560
      Height = 214
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lbStatesTitle: TLabel
        Left = 18
        Top = 12
        Width = 460
        Height = 20
        Caption = 'Estados de Valida'#231#227'o, Pill, Somente Leitura e Desabilitado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbStateSuccess: TLabel
        Left = 24
        Top = 42
        Width = 220
        Height = 16
        Caption = 'Sucesso Verificado (osPill '#8226' ovsSuccess)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6919685
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbStateError: TLabel
        Left = 296
        Top = 42
        Width = 230
        Height = 16
        Caption = 'C'#243'digo Inv'#225'lido (osSeparated '#8226' ovsError)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2500316
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbStateReadOnly: TLabel
        Left = 24
        Top = 128
        Width = 220
        Height = 16
        Caption = 'Somente Leitura (ReadOnly = True)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbStateDisabled: TLabel
        Left = 296
        Top = 128
        Width = 220
        Height = 16
        Caption = 'Desabilitado (Enabled = False)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 438
    Height = 668
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbLayout: TGroupBox
      Left = 14
      Top = 6
      Width = 398
      Height = 246
      Caption = ' Estilo, Quantidade e Separador '
      TabOrder = 0
      object lbStyle: TLabel
        Left = 14
        Top = 24
        Width = 104
        Height = 15
        Caption = 'Estilo (Style):'
      end
      object lbLength: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Comprimento:'
      end
      object lbGroupSize: TLabel
        Left = 14
        Top = 74
        Width = 124
        Height = 15
        Caption = 'Agrupamento:'
      end
      object lbSeparator: TLabel
        Left = 208
        Top = 74
        Width = 110
        Height = 15
        Caption = 'Separador:'
      end
      object lbSlotWidth: TLabel
        Left = 14
        Top = 126
        Width = 136
        Height = 15
        Caption = 'Largura Slot: 44 px'
      end
      object lbSlotHeight: TLabel
        Left = 208
        Top = 126
        Width = 134
        Height = 15
        Caption = 'Altura Slot: 50 px'
      end
      object lbRounding: TLabel
        Left = 14
        Top = 188
        Width = 148
        Height = 15
        Caption = 'Arredondamento: 8 px'
      end
      object cbbStyle: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'osGrouped (Shadcn)'
          'osSeparated (Separados)'
          'osUnderline (Linha)'
          'osPill (P'#237'lula)')
      end
      object cbbLength: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = LiveConfigChange
        Items.Strings = (
          '4 d'#237'gitos'
          '6 d'#237'gitos'
          '8 d'#237'gitos')
      end
      object cbbGroupSize: TComboBox
        Left = 14
        Top = 92
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        OnChange = LiveConfigChange
        Items.Strings = (
          '0 (Sem divis'#227'o)'
          '2 (2-2-2)'
          '3 (3-3)'
          '4 (4-4)')
      end
      object cbbSeparator: TComboBox
        Left = 208
        Top = 92
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 3
        OnChange = LiveConfigChange
        Items.Strings = (
          'ossDash (-)'
          'ossDot ('#8226')'
          'ossSlash (/)'
          'ossSpace (Espa'#231'o)')
      end
      object tbarSlotWidth: TTrackBar
        Left = 10
        Top = 144
        Width = 186
        Height = 30
        Max = 58
        Min = 32
        Position = 44
        TabOrder = 4
        OnChange = LiveConfigChange
      end
      object tbarSlotHeight: TTrackBar
        Left = 204
        Top = 144
        Width = 182
        Height = 30
        Max = 64
        Min = 36
        Position = 50
        TabOrder = 5
        OnChange = LiveConfigChange
      end
      object tbarRounding: TTrackBar
        Left = 10
        Top = 206
        Width = 376
        Height = 30
        Max = 20
        Min = 0
        Position = 8
        TabOrder = 6
        OnChange = LiveConfigChange
      end
    end
    object gbInput: TGroupBox
      Left = 14
      Top = 260
      Width = 398
      Height = 136
      Caption = ' Entrada, M'#225'scara e Valida'#231#227'o '
      TabOrder = 1
      object lbInputMode: TLabel
        Left = 14
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Modo de Entrada:'
      end
      object lbValidation: TLabel
        Left = 208
        Top = 24
        Width = 122
        Height = 15
        Caption = 'Estado Valida'#231#227'o:'
      end
      object cbbInputMode: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'oimNumeric (0-9)'
          'oimAlphaNumeric (0-9, A-Z)'
          'oimAlpha (A-Z)'
          'oimHex (0-9, A-F)'
          'oimAny (Qualquer)')
      end
      object cbbValidation: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = LiveConfigChange
        Items.Strings = (
          'ovsNone (Padr'#227'o)'
          'ovsError (Erro)'
          'ovsSuccess (Sucesso)'
          'ovsWarning (Aviso)')
      end
      object chkMasked: TCheckBox
        Left = 14
        Top = 78
        Width = 176
        Height = 17
        Caption = 'Ocultar d'#237'gitos (Masked)'
        TabOrder = 2
        OnClick = LiveConfigChange
      end
      object chkUpperCase: TCheckBox
        Left = 208
        Top = 78
        Width = 176
        Height = 17
        Caption = 'Mai'#250'sculas (UpperCase)'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = LiveConfigChange
      end
      object chkFocusRing: TCheckBox
        Left = 14
        Top = 104
        Width = 180
        Height = 17
        Caption = 'Anel de Foco (FocusRing)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = LiveConfigChange
      end
      object chkShowSeparator: TCheckBox
        Left = 208
        Top = 104
        Width = 170
        Height = 17
        Caption = 'Exibir Separador'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = LiveConfigChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 404
      Width = 398
      Height = 132
      Caption = ' Cores Personalizadas '
      TabOrder = 2
      object lbBgColor: TLabel
        Left = 14
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Fundo dos Slots:'
      end
      object lbBorderColor: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Borda (BorderColor):'
      end
      object lbFocusedColor: TLabel
        Left = 14
        Top = 76
        Width = 122
        Height = 15
        Caption = 'Foco (FocusedColor):'
      end
      object lbTextColor: TLabel
        Left = 208
        Top = 76
        Width = 108
        Height = 15
        Caption = 'Texto (TextColor):'
      end
      object cbBackgroundColor: TColorBox
        Left = 14
        Top = 42
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 0
        OnChange = ColorConfigChange
      end
      object cbBorderColor: TColorBox
        Left = 208
        Top = 42
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 1
        OnChange = ColorConfigChange
      end
      object cbFocusedColor: TColorBox
        Left = 14
        Top = 94
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 2
        OnChange = ColorConfigChange
      end
      object cbTextColor: TColorBox
        Left = 208
        Top = 94
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 3
        OnChange = ColorConfigChange
      end
    end
    object gbActions: TGroupBox
      Left = 14
      Top = 544
      Width = 398
      Height = 104
      Caption = ' A'#231#245'es R'#225'pidas '
      TabOrder = 3
      object btnFillDemo: TButton
        Left = 14
        Top = 24
        Width = 178
        Height = 28
        Caption = 'Preencher ''482915'''
        TabOrder = 0
        OnClick = btnFillDemoClick
      end
      object btnErrorShake: TButton
        Left = 204
        Top = 24
        Width = 178
        Height = 28
        Caption = 'Simular Erro + Shake'
        TabOrder = 1
        OnClick = btnErrorShakeClick
      end
      object btnClear: TButton
        Left = 14
        Top = 62
        Width = 178
        Height = 28
        Caption = 'Limpar (Clear)'
        TabOrder = 2
        OnClick = btnClearClick
      end
      object btnCopyCode: TButton
        Left = 204
        Top = 62
        Width = 178
        Height = 28
        Caption = 'Copiar C'#243'digo'
        TabOrder = 3
        OnClick = btnCopyCodeClick
      end
    end
  end
end
