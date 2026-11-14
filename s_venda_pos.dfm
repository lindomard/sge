object Frm_Venda_Pos: TFrm_Venda_Pos
  Left = 268
  Top = 174
  Width = 1044
  Height = 540
  Caption = 'Venda Por POS'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1036
    Height = 509
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Venda POS'
      object GroupBox1: TGroupBox
        Left = 0
        Top = 41
        Width = 1028
        Height = 440
        Align = alClient
        Caption = 'Formas dos Pagamentos:'
        TabOrder = 0
        object DBGrid1: TDBGrid
          Left = 2
          Top = 15
          Width = 1024
          Height = 360
          Align = alClient
          DataSource = src_fpag
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          OnDrawColumnCell = DBGrid1DrawColumnCell
          Columns = <
            item
              Expanded = False
              FieldName = 'pfp_id'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'pfp_valor'
              Title.Alignment = taCenter
              Width = 101
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'pfp_datetime'
              Title.Alignment = taCenter
              Width = 89
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'pfp_id_smart'
              Title.Alignment = taCenter
              Width = 105
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'pfp_nomefpgto'
              Title.Alignment = taCenter
              Width = 359
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'pfp_vinculo'
              Title.Alignment = taCenter
              Width = 169
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'pfp_nsu'
              Title.Alignment = taCenter
              Width = 87
              Visible = True
            end>
        end
        object Panel1: TPanel
          Left = 2
          Top = 375
          Width = 1024
          Height = 63
          Align = alBottom
          TabOrder = 1
          object lbl_status_venda: TLabel
            Left = 1
            Top = 1
            Width = 1022
            Height = 13
            Align = alTop
            Alignment = taCenter
            Caption = 
              'Valor Total da Venda 1650,00 no cartao POS 650,00 restando aprov' +
              'ar 650,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object st_aguardando: TStaticText
            Left = 13
            Top = 37
            Width = 156
            Height = 17
            Alignment = taCenter
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'Aguardando Passar Cartao'
            Color = clRed
            ParentColor = False
            TabOrder = 0
          end
          object st_aprovado: TStaticText
            Left = 189
            Top = 37
            Width = 156
            Height = 17
            Alignment = taCenter
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'Cart'#227'o Aprovado'
            Color = clTeal
            ParentColor = False
            TabOrder = 1
          end
          object bbAcionarProximo: TBitBtn
            Left = 376
            Top = 32
            Width = 145
            Height = 25
            Caption = 'Acionar Proximo Cart'#227'o'
            TabOrder = 2
            OnClick = bbAcionarProximoClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000130B0000130B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
              FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
              FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
              007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
              7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
              99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
              99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
              99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
              93337FFFF7737777733300000033333333337777773333333333}
            NumGlyphs = 2
          end
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1028
        Height = 41
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object Label1: TLabel
          Left = 87
          Top = 11
          Width = 112
          Height = 13
          Caption = 'Smarts Disponiveis:'
        end
        object cb_smart: TComboBox
          Left = 211
          Top = 9
          Width = 649
          Height = 21
          ItemHeight = 13
          TabOrder = 0
          Text = 'cb_smart'
          OnClick = cb_smartClick
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'TabSheet2'
      ImageIndex = 1
      object Memo1: TMemo
        Left = 24
        Top = 40
        Width = 945
        Height = 393
        Lines.Strings = (
          'Memo1')
        TabOrder = 0
      end
    end
  end
  object src_fpag: TDataSource
    DataSet = cds_fpag
    Left = 220
    Top = 128
  end
  object cds_fpag: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 436
    Top = 136
    object cds_fpagpfp_id: TIntegerField
      DisplayLabel = 'Id da forma'
      FieldName = 'pfp_id'
    end
    object cds_fpagpfp_valor: TFloatField
      DisplayLabel = 'Valor da Forma'
      FieldName = 'pfp_valor'
    end
    object cds_fpagpfp_id_smart: TIntegerField
      DisplayLabel = 'Chave Id do Smart'
      FieldName = 'pfp_id_smart'
    end
    object cds_fpagpfp_nomefpgto: TStringField
      DisplayLabel = 'Nome da Fpgto'
      FieldName = 'pfp_nomefpgto'
      Size = 100
    end
    object cds_fpagpfp_nsu: TStringField
      DisplayLabel = 'Numero NSU'
      FieldName = 'pfp_nsu'
    end
    object cds_fpagpfp_datetime: TDateTimeField
      DisplayLabel = 'Data Vcto'
      FieldName = 'pfp_datetime'
    end
    object cds_fpagpfp_smart_id_transaction: TStringField
      FieldName = 'pfp_smart_id_transaction'
      Size = 254
    end
    object cds_fpagpfp_id_ped01: TIntegerField
      DisplayLabel = 'Chave Id Ped'
      FieldName = 'pfp_id_ped01'
    end
    object cds_fpagpfp_vinculo: TIntegerField
      FieldName = 'pfp_vinculo'
    end
    object cds_fpagpfp_vinculo_nome: TStringField
      FieldName = 'pfp_vinculo_nome'
      Size = 100
    end
    object cds_fpagpfp_valor_pos: TFloatField
      FieldName = 'pfp_valor_pos'
    end
    object cds_fpagenv_number: TStringField
      FieldName = 'env_number'
      Size = 100
    end
    object cds_fpagenv_reference: TStringField
      FieldName = 'env_reference'
      Size = 100
    end
    object cds_fpagenv_sku: TStringField
      FieldKind = fkCalculated
      FieldName = 'env_sku'
      Size = 100
      Calculated = True
    end
    object cds_fpagnomecli: TStringField
      FieldName = 'nomecli'
      Size = 100
    end
    object cds_fpagpfp_comprovante_vinc: TMemoField
      FieldName = 'pfp_comprovante_vinc'
      BlobType = ftMemo
    end
    object cds_fpagpfp_bandeira: TStringField
      FieldName = 'pfp_bandeira'
      Size = 30
    end
  end
end
