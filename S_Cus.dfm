inherited Frm_Cus: TFrm_Cus
  Left = 155
  Width = 556
  Height = 473
  Caption = 'Manuten'#231#227'o em Configura'#231#245'es do pre'#231'o de custo'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 548
    inherited lbl_emp: TLabel
      Left = 503
    end
    inherited BBnAtu: TBitBtn
      OnClick = BBnAtuClick
    end
    inherited Edit1: TMaskEdit
      OnExit = Edit1Exit
    end
  end
  inherited PC1: TPageControl
    Width = 548
    Height = 307
    inherited tsCad: TTabSheet
      object Label1: TLabel
        Left = 16
        Top = 8
        Width = 44
        Height = 13
        Caption = 'C'#243'digo:'
      end
      object Label2: TLabel
        Left = 16
        Top = 29
        Width = 62
        Height = 13
        Caption = 'Descri'#231#227'o:'
      end
      object DBEdit1: TDBEdit
        Left = 104
        Top = 1
        Width = 68
        Height = 21
        DataField = 'PCCODIGO'
        DataSource = DM1.Src_Pcus
        Enabled = False
        TabOrder = 0
        OnExit = DBEdit1Exit
      end
      object DBEdit2: TDBEdit
        Left = 103
        Top = 23
        Width = 167
        Height = 21
        DataField = 'PCNOME'
        DataSource = DM1.Src_Pcus
        TabOrder = 1
      end
      object DBRG_APLICSOB: TDBRadioGroup
        Left = 16
        Top = 47
        Width = 321
        Height = 33
        Caption = 'Aplicar sob:'
        Columns = 3
        DataField = 'PCAPLS'
        DataSource = DM1.Src_Pcus
        Items.Strings = (
          'Valor Origem'
          'Acumulado'
          'Fator Geral')
        TabOrder = 2
        Values.Strings = (
          '0'
          '1'
          '2')
      end
      object DBRG_PCOPCIO: TDBRadioGroup
        Left = 16
        Top = 83
        Width = 321
        Height = 33
        Caption = 'Compor no Pre'#231'o de:'
        Columns = 4
        DataField = 'PCOPCIO'
        DataSource = DM1.Src_Pcus
        Items.Strings = (
          'Compra'
          'Custo'
          'Encargos'
          'Venda')
        TabOrder = 3
        Values.Strings = (
          '0'
          '1'
          '2'
          '3')
      end
      object DBRG_FATOR: TDBRadioGroup
        Left = 16
        Top = 128
        Width = 321
        Height = 33
        Caption = 'Fator de:'
        Columns = 2
        DataField = 'PCFATOR'
        DataSource = DM1.Src_Pcus
        Items.Strings = (
          'Amplia'#231#227'o'
          'Dedu'#231#227'o')
        TabOrder = 4
        Values.Strings = (
          '0'
          '1')
      end
      object DBR_FORMULA: TDBRadioGroup
        Left = 16
        Top = 164
        Width = 321
        Height = 33
        Caption = 'Formula'
        Columns = 2
        DataField = 'PFORMULA'
        DataSource = DM1.Src_Pcus
        Items.Strings = (
          'Divisao'
          'Valor')
        TabOrder = 5
        Values.Strings = (
          '0'
          '1')
      end
      object DBRG_TIPO: TDBRadioGroup
        Left = 16
        Top = 204
        Width = 321
        Height = 33
        Caption = 'Modelo'
        Columns = 2
        DataField = 'PTIPO'
        DataSource = DM1.Src_Pcus
        Items.Strings = (
          'Percentual [%]'
          'Reais [$]')
        TabOrder = 6
        Values.Strings = (
          '0'
          '1')
      end
    end
    inherited tsTab: TTabSheet
      inherited DBGrid1: TDBGrid
        Width = 532
        Height = 272
        DataSource = DM1.Src_Pcus
        Columns = <
          item
            Expanded = False
            FieldName = 'PCCODIGO'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PCNOME'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PCAPLS'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PCFATOR'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PCOPCIO'
            Visible = True
          end>
      end
    end
  end
  inherited MANUT: TGroupBox
    Top = 336
    Width = 548
    inherited GRAVAR: TBitBtn
      OnClick = GRAVARClick
    end
  end
  inherited GroupBox2: TGroupBox
    Top = 389
    Width = 548
    inherited DBNavigator1: TDBNavigator
      DataSource = DM1.Src_Pcus
    end
  end
  object cdsNFSe: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 197
    Top = 120
    object cdsNFSeNNFSe: TStringField
      FieldName = 'NNFSe'
      Size = 15
    end
    object cdsNFSeCVerif: TStringField
      FieldName = 'CVerif'
      Size = 60
    end
    object cdsNFSeDhEmi: TDateTimeField
      FieldName = 'DhEmi'
    end
    object cdsNFSexNomeEmit: TStringField
      FieldName = 'xNomeEmit'
      Size = 100
    end
    object cdsNFSeCNPJ_Emit: TStringField
      FieldName = 'CNPJ_Emit'
      Size = 18
    end
    object cdsNFSeEndEmit: TStringField
      FieldName = 'EndEmit'
      Size = 250
    end
    object cdsNFSexNomeToma: TStringField
      FieldName = 'xNomeToma'
      Size = 100
    end
    object cdsNFSeCNPJ_Toma: TStringField
      FieldName = 'CNPJ_Toma'
      Size = 18
    end
    object cdsNFSeEndToma: TStringField
      FieldName = 'EndToma'
      Size = 250
    end
    object cdsNFSeXDescServ: TStringField
      FieldName = 'XDescServ'
      Size = 500
    end
    object cdsNFSeCTribNac: TStringField
      FieldName = 'CTribNac'
      Size = 500
    end
    object cdsNFSeVServ: TFloatField
      FieldName = 'VServ'
      DisplayFormat = '#,##0.00'
    end
    object cdsNFSeVISS: TFloatField
      FieldName = 'VISS'
      DisplayFormat = '#,##0.00'
    end
    object cdsNFSeVLiq: TFloatField
      FieldName = 'VLiq'
      DisplayFormat = '#,##0.00'
    end
    object cdsNFSeVBC_IBS: TFloatField
      FieldName = 'VBC_IBS'
      DisplayFormat = '#,##0.00'
    end
    object cdsNFSeVCBS: TFloatField
      FieldName = 'VCBS'
      DisplayFormat = '#,##0.00'
    end
    object cdsNFSexLocUfEmit: TStringField
      FieldName = 'xLocUfEmit'
      Size = 200
    end
    object cdsNFSetpAmb: TStringField
      FieldName = 'tpAmb'
      Size = 1
    end
    object cdsNFSeambGer: TStringField
      FieldName = 'ambGer'
      Size = 1
    end
    object cdsNFSechAcesso: TStringField
      FieldName = 'chAcesso'
      Size = 60
    end
    object cdsNFSevChaveAcesso: TStringField
      FieldName = 'vChaveAcesso'
      Size = 60
    end
    object cdsNFSedCompet: TStringField
      FieldName = 'dCompet'
    end
    object cdsNFSeemitente: TStringField
      FieldName = 'emitente'
      Size = 30
    end
    object cdsNFSesituacaoNFSe: TStringField
      FieldName = 'situacaoNFSe'
      Size = 30
    end
    object cdsNFSefinNFSe: TStringField
      FieldName = 'finNFSe'
      Size = 0
    end
    object cdsNFSenDPS: TStringField
      FieldName = 'nDPS'
      Size = 10
    end
    object cdsNFSesitDPS: TStringField
      FieldName = 'sitDPS'
    end
    object cdsNFSeserieDPS: TStringField
      FieldName = 'serieDPS'
    end
    object cdsNFSedhEmitDps: TDateTimeField
      FieldName = 'dhEmitDps'
    end
    object cdsNFSeIMEmit: TStringField
      FieldName = 'IMEmit'
      Size = 30
    end
    object cdsNFSefoneEmit: TStringField
      FieldName = 'foneEmit'
      Size = 30
    end
    object cdsNFSecepEmit: TStringField
      FieldName = 'cepEmit'
      Size = 30
    end
    object cdsNFSeemailEmitente: TStringField
      FieldName = 'emailEmitente'
      Size = 254
    end
    object cdsNFSeopSimpNac: TStringField
      FieldName = 'opSimpNac'
      Size = 1
    end
    object cdsNFSesnDtComp: TStringField
      FieldName = 'snDtComp'
    end
    object cdsNFSeIMTomador: TStringField
      FieldName = 'IMTomador'
      Size = 30
    end
    object cdsNFSefoneTomador: TStringField
      FieldName = 'foneTomador'
      Size = 30
    end
    object cdsNFSexLocUfTomador: TStringField
      FieldName = 'xLocUfTomador'
      Size = 250
    end
    object cdsNFSecepTomador: TStringField
      FieldName = 'cepTomador'
      Size = 10
    end
    object cdsNFSeemailTomador: TStringField
      FieldName = 'emailTomador'
      Size = 254
    end
  end
end
