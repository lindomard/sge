inherited Frm_Pos: TFrm_Pos
  Left = 78
  Top = 260
  Width = 1222
  Height = 500
  Caption = 'Cadastro de POS'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 1214
    Height = 57
    inherited lbl_emp: TLabel
      Left = 1169
      Height = 55
    end
    object lbl_filtros_extras: TLabel [2]
      Left = 27
      Top = 32
      Width = 78
      Height = 13
      Caption = 'Filtros Extras:'
      Visible = False
    end
    inherited BBnAtu: TBitBtn
      OnClick = BBnAtuClick
    end
    inherited CAMPO: TComboBox
      Items.Strings = (
        'Serial'
        'N'#250'mero L'#243'gico'
        'Bandeira'
        'Dados EC'
        'Chave Id')
    end
    object edt_filtros_extras: TEdit
      Left = 112
      Top = 28
      Width = 777
      Height = 21
      Enabled = False
      TabOrder = 3
      Visible = False
    end
  end
  inherited PC1: TPageControl
    Top = 57
    Width = 1214
    Height = 306
    inherited tsCad: TTabSheet
      object Label1: TLabel
        Left = 40
        Top = 15
        Width = 56
        Height = 13
        Caption = 'Chave Id:'
        FocusControl = DBE_POS_ID
      end
      object Label2: TLabel
        Left = 40
        Top = 55
        Width = 51
        Height = 13
        Caption = 'Bandeira'
      end
      object Label3: TLabel
        Left = 200
        Top = 55
        Width = 86
        Height = 13
        Caption = 'N'#250'mero L'#243'gico'
        FocusControl = DBE_POS_NUMERO_LOGICO
      end
      object Label4: TLabel
        Left = 40
        Top = 105
        Width = 57
        Height = 13
        Caption = 'Dados EC'
        FocusControl = DBE_POS_DADOS_EC
      end
      object Label5: TLabel
        Left = 40
        Top = 155
        Width = 33
        Height = 13
        Caption = 'Serial'
        FocusControl = DBE_POS_SERIAL
      end
      object DBE_POS_ID: TDBEdit
        Left = 40
        Top = 30
        Width = 100
        Height = 21
        DataField = 'POS_ID'
        DataSource = Src_Pos
        Enabled = False
        TabOrder = 0
      end
      object DBE_POS_NUMERO_LOGICO: TDBEdit
        Left = 200
        Top = 70
        Width = 200
        Height = 21
        DataField = 'POS_NUMERO_LOGICO'
        DataSource = Src_Pos
        TabOrder = 2
      end
      object DBE_POS_DADOS_EC: TDBEdit
        Left = 40
        Top = 120
        Width = 360
        Height = 21
        DataField = 'POS_DADOS_EC'
        DataSource = Src_Pos
        TabOrder = 3
      end
      object DBE_POS_SERIAL: TDBEdit
        Left = 40
        Top = 170
        Width = 360
        Height = 21
        DataField = 'POS_SERIAL'
        DataSource = Src_Pos
        TabOrder = 4
      end
      object GroupBox1: TGroupBox
        Left = 430
        Top = 12
        Width = 761
        Height = 281
        Caption = 'Dados Para acesso:'
        TabOrder = 5
        object Label6: TLabel
          Left = 24
          Top = 24
          Width = 77
          Height = 13
          Caption = 'Content Type'
          FocusControl = DBEdit1
        end
        object Label7: TLabel
          Left = 24
          Top = 64
          Width = 26
          Height = 13
          Caption = 'URL'
          FocusControl = DBEdit2
        end
        object Label8: TLabel
          Left = 24
          Top = 104
          Width = 50
          Height = 13
          Caption = 'Client ID'
          FocusControl = DBEdit3
        end
        object Label9: TLabel
          Left = 24
          Top = 144
          Width = 71
          Height = 13
          Caption = 'Merchant ID'
          FocusControl = DBEdit4
        end
        object Label10: TLabel
          Left = 24
          Top = 184
          Width = 61
          Height = 13
          Caption = 'Token API'
          FocusControl = DBEdit5
        end
        object Label11: TLabel
          Left = 24
          Top = 224
          Width = 75
          Height = 13
          Caption = 'Authorization'
          FocusControl = DBEdit6
        end
        object DBEdit1: TDBEdit
          Left = 24
          Top = 40
          Width = 700
          Height = 21
          DataField = 'POS_CONTENT_TYPE'
          DataSource = Src_Pos
          TabOrder = 0
        end
        object DBEdit2: TDBEdit
          Left = 24
          Top = 80
          Width = 700
          Height = 21
          DataField = 'POS_URL'
          DataSource = Src_Pos
          TabOrder = 1
        end
        object DBEdit3: TDBEdit
          Left = 24
          Top = 120
          Width = 700
          Height = 21
          DataField = 'POS_CLIENT_ID'
          DataSource = Src_Pos
          TabOrder = 2
        end
        object DBEdit4: TDBEdit
          Left = 24
          Top = 160
          Width = 700
          Height = 21
          DataField = 'POS_MERCHANT_ID'
          DataSource = Src_Pos
          TabOrder = 3
        end
        object DBEdit5: TDBEdit
          Left = 24
          Top = 200
          Width = 700
          Height = 21
          DataField = 'POS_TOKEN_API'
          DataSource = Src_Pos
          TabOrder = 4
        end
        object DBEdit6: TDBEdit
          Left = 24
          Top = 240
          Width = 700
          Height = 21
          DataField = 'POS_AUTHORIZATION'
          DataSource = Src_Pos
          TabOrder = 5
        end
      end
      object dbcb_POS_BANDEIRA: TRxDBComboBox
        Left = 41
        Top = 70
        Width = 155
        Height = 21
        Style = csDropDownList
        Ctl3D = True
        DataField = 'POS_BANDEIRA'
        DataSource = Src_Pos
        EnableValues = True
        ItemHeight = 13
        Items.Strings = (
          'CIELO'
          'REDE'
          'GETNET'
          'STONE'
          'PAGSEGURO'
          'MERCADO PAGO')
        ParentCtl3D = False
        TabOrder = 1
        Values.Strings = (
          'CIELO'
          'REDE'
          'GETNET'
          'STONE'
          'PAGSEGURO'
          'MERCADO PAGO')
      end
    end
    inherited tsTab: TTabSheet
      inherited DBGrid1: TDBGrid
        Width = 907
        Height = 278
        DataSource = Src_Pos
        OnDblClick = DBGrid1DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'POS_ID'
            Title.Alignment = taCenter
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POS_BANDEIRA'
            Title.Alignment = taCenter
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POS_NUMERO_LOGICO'
            Title.Alignment = taCenter
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POS_DADOS_EC'
            Title.Alignment = taCenter
            Width = 180
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'POS_SERIAL'
            Title.Alignment = taCenter
            Width = 200
            Visible = True
          end>
      end
    end
  end
  inherited MANUT: TGroupBox
    Top = 363
    Width = 1214
    inherited GRAVAR: TBitBtn
      OnClick = GRAVARClick
    end
  end
  inherited GroupBox2: TGroupBox
    Top = 416
    Width = 1214
    inherited DBNavigator1: TDBNavigator
      DataSource = Src_Pos
    end
  end
  object Tb_Pos: TQuery
    CachedUpdates = True
    DatabaseName = 'SG_ASSOC'
    SQL.Strings = (
      'Select * from CADPOS where 1=1')
    UpdateMode = upWhereKeyOnly
    UpdateObject = U_Pos
    Left = 320
    Top = 79
    object Tb_PosPOS_ID: TFloatField
      DisplayLabel = 'Chave Id'
      FieldName = 'POS_ID'
      Origin = 'SG_ASSOC.CADPOS.POS_ID'
    end
    object Tb_PosPOS_BANDEIRA: TStringField
      DisplayLabel = 'Bandeira'
      FieldName = 'POS_BANDEIRA'
      Origin = 'SG_ASSOC.CADPOS.POS_BANDEIRA'
      Size = 50
    end
    object Tb_PosPOS_NUMERO_LOGICO: TStringField
      DisplayLabel = 'N'#250'mero L'#243'gico'
      FieldName = 'POS_NUMERO_LOGICO'
      Origin = 'SG_ASSOC.CADPOS.POS_NUMERO_LOGICO'
      Size = 100
    end
    object Tb_PosPOS_DADOS_EC: TStringField
      DisplayLabel = 'Dados EC'
      FieldName = 'POS_DADOS_EC'
      Origin = 'SG_ASSOC.CADPOS.POS_DADOS_EC'
      Size = 100
    end
    object Tb_PosPOS_SERIAL: TStringField
      DisplayLabel = 'Serial'
      FieldName = 'POS_SERIAL'
      Origin = 'SG_ASSOC.CADPOS.POS_SERIAL'
      Size = 100
    end
    object Tb_PosPOS_DATHOR_INC: TDateTimeField
      FieldName = 'POS_DATHOR_INC'
      Origin = 'SG_ASSOC.CADPOS.POS_DATHOR_INC'
    end
    object Tb_PosPOS_CODUSR_INC: TFloatField
      FieldName = 'POS_CODUSR_INC'
      Origin = 'SG_ASSOC.CADPOS.POS_CODUSR_INC'
    end
    object Tb_PosPOS_ID_EMP_ORIGEM_INC: TFloatField
      FieldName = 'POS_ID_EMP_ORIGEM_INC'
      Origin = 'SG_ASSOC.CADPOS.POS_ID_EMP_ORIGEM_INC'
    end
    object Tb_PosPOS_ORIGEM_INC: TStringField
      FieldName = 'POS_ORIGEM_INC'
      Origin = 'SG_ASSOC.CADPOS.POS_ORIGEM_INC'
      Size = 100
    end
    object Tb_PosPOS_DATHOR_UEVE: TDateTimeField
      FieldName = 'POS_DATHOR_UEVE'
      Origin = 'SG_ASSOC.CADPOS.POS_DATHOR_UEVE'
    end
    object Tb_PosPOS_CODUSR_UEVE: TFloatField
      FieldName = 'POS_CODUSR_UEVE'
      Origin = 'SG_ASSOC.CADPOS.POS_CODUSR_UEVE'
    end
    object Tb_PosPOS_ID_EMP_ORIGEM_UEVE: TFloatField
      FieldName = 'POS_ID_EMP_ORIGEM_UEVE'
      Origin = 'SG_ASSOC.CADPOS.POS_ID_EMP_ORIGEM_UEVE'
    end
    object Tb_PosPOS_ORIGEM_UEVE: TStringField
      FieldName = 'POS_ORIGEM_UEVE'
      Origin = 'SG_ASSOC.CADPOS.POS_ORIGEM_UEVE'
      Size = 100
    end
    object Tb_PosPOS_CONTENT_TYPE: TStringField
      DisplayLabel = 'Content Type'
      FieldName = 'POS_CONTENT_TYPE'
      Origin = 'SG_ASSOC.CADPOS.POS_CONTENT_TYPE'
      Size = 100
    end
    object Tb_PosPOS_URL: TStringField
      DisplayLabel = 'URL'
      FieldName = 'POS_URL'
      Origin = 'SG_ASSOC.CADPOS.POS_URL'
      Size = 254
    end
    object Tb_PosPOS_CLIENT_ID: TStringField
      DisplayLabel = 'Client ID'
      FieldName = 'POS_CLIENT_ID'
      Origin = 'SG_ASSOC.CADPOS.POS_CLIENT_ID'
      Size = 254
    end
    object Tb_PosPOS_MERCHANT_ID: TStringField
      DisplayLabel = 'Merchant ID'
      FieldName = 'POS_MERCHANT_ID'
      Origin = 'SG_ASSOC.CADPOS.POS_MERCHANT_ID'
      Size = 254
    end
    object Tb_PosPOS_TOKEN_API: TStringField
      DisplayLabel = 'Token API'
      FieldName = 'POS_TOKEN_API'
      Origin = 'SG_ASSOC.CADPOS.POS_TOKEN_API'
      Size = 254
    end
    object Tb_PosPOS_AUTHORIZATION: TStringField
      DisplayLabel = 'Authorization'
      FieldName = 'POS_AUTHORIZATION'
      Origin = 'SG_ASSOC.CADPOS.POS_AUTHORIZATION'
      Size = 254
    end
  end
  object U_Pos: TUpdateSQL
    ModifySQL.Strings = (
      'update CADPOS'
      'set'
      '  POS_BANDEIRA = :POS_BANDEIRA,'
      '  POS_NUMERO_LOGICO = :POS_NUMERO_LOGICO,'
      '  POS_DADOS_EC = :POS_DADOS_EC,'
      '  POS_SERIAL = :POS_SERIAL,'
      '  POS_DATHOR_UEVE = SYSDATE,'
      '  POS_CODUSR_UEVE = :POS_CODUSR_UEVE,'
      '  POS_ID_EMP_ORIGEM_UEVE = :POS_ID_EMP_ORIGEM_UEVE,'
      '  POS_ORIGEM_UEVE = :POS_ORIGEM_UEVE'
      '  ,POS_CONTENT_TYPE = :POS_CONTENT_TYPE'
      '  ,POS_URL,POS_CLIENT_ID = :POS_URL,POS_CLIENT_ID'
      '  ,POS_MERCHANT_ID = :POS_MERCHANT_ID'
      '  ,POS_TOKEN_API = :POS_TOKEN_API'
      '  ,POS_AUTHORIZATION = :POS_AUTHORIZATION'
      'where'
      '  POS_ID = :OLD_POS_ID')
    InsertSQL.Strings = (
      'insert into CADPOS'
      
        '  (POS_ID, POS_BANDEIRA, POS_NUMERO_LOGICO, POS_DADOS_EC, POS_SE' +
        'RIAL, POS_DATHOR_INC, POS_CODUSR_INC,'
      '   POS_ID_EMP_ORIGEM_INC, POS_ORIGEM_INC'
      
        '   ,POS_CONTENT_TYPE,POS_URL,POS_CLIENT_ID,POS_MERCHANT_ID,POS_T' +
        'OKEN_API,POS_AUTHORIZATION'
      '   )'
      'values'
      
        '  (:POS_ID, :POS_BANDEIRA, :POS_NUMERO_LOGICO, :POS_DADOS_EC, :P' +
        'OS_SERIAL, SYSDATE, :POS_CODUSR_INC,'
      '   :POS_ID_EMP_ORIGEM_INC, :POS_ORIGEM_INC'
      
        '   ,:POS_CONTENT_TYPE,:POS_URL,POS_CLIENT_ID,:POS_MERCHANT_ID,:P' +
        'OS_TOKEN_API,:POS_AUTHORIZATION)')
    DeleteSQL.Strings = (
      'delete from CADPOS'
      'where'
      '  POS_ID = :OLD_POS_ID')
    Left = 348
    Top = 82
  end
  object Src_Pos: TDataSource
    DataSet = Tb_Pos
    Left = 408
    Top = 82
  end
end
