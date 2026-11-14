object Frm_Venda_Api: TFrm_Venda_Api
  Left = 192
  Top = 117
  Width = 1044
  Height = 540
  Caption = 'Venda Api'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 1036
    Height = 225
    Align = alTop
    Caption = 'Dados do Retorno:'
    TabOrder = 0
    object Memo_retorno: TMemo
      Left = 2
      Top = 15
      Width = 1032
      Height = 208
      Align = alClient
      Lines.Strings = (
        'Memo_retorno')
      TabOrder = 0
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 225
    Width = 1036
    Height = 41
    Align = alTop
    TabOrder = 1
    object bbEnviar: TBitBtn
      Left = 64
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Enviar'
      TabOrder = 0
      OnClick = bbEnviarClick
    end
  end
end
