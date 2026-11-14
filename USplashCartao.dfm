object FormSplashCartao: TFormSplashCartao
  Left = 450
  Top = 280
  BorderStyle = bsNone
  ClientHeight = 210
  ClientWidth = 420
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PanelFundo: TPanel
    Left = 0
    Top = 0
    Width = 420
    Height = 210
    Align = alClient
    BevelInner = bvLowered
    BevelWidth = 2
    Color = clWhite
    TabOrder = 0
    object LblTitulo: TLabel
      Left = 24
      Top = 20
      Width = 372
      Height = 23
      Alignment = taCenter
      AutoSize = False
      Caption = 'AGUARDANDO CART'#195'O DE CR'#201'DITO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LblStatus: TLabel
      Left = 24
      Top = 58
      Width = 372
      Height = 35
      Alignment = taCenter
      AutoSize = False
      Caption = 'Aproxime, insira ou passe o cart'#227'o na maquininha (POS)...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object LblTempoRestante: TLabel
      Left = 24
      Top = 104
      Width = 372
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'Tempo restante: 20:00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ProgressBarTempo: TProgressBar
      Left = 32
      Top = 128
      Width = 356
      Height = 16
      TabOrder = 0
    end
    object BtnCancelar: TBitBtn
      Left = 148
      Top = 160
      Width = 125
      Height = 32
      Caption = '&Cancelar Opera'#231#227'o'
      TabOrder = 1
      OnClick = BtnCancelarClick
    end
  end
  object TimerContagem: TTimer
    Enabled = False
    OnTimer = TimerContagemTimer
    Left = 376
    Top = 16
  end
end
