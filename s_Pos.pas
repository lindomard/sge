unit s_Pos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, S_C, DBCtrls, StdCtrls, Grids, DBGrids, ComCtrls, Mask, Buttons,
  ExtCtrls, DB, DBTables, RxDBComb;

type
  TFrm_Pos = class(TFrm_C)
    Tb_Pos: TQuery;
    U_Pos: TUpdateSQL;
    Src_Pos: TDataSource;

    Tb_PosPOS_ID: TFloatField;
    Tb_PosPOS_BANDEIRA: TStringField;
    Tb_PosPOS_NUMERO_LOGICO: TStringField;
    Tb_PosPOS_DADOS_EC: TStringField;
    Tb_PosPOS_SERIAL: TStringField;
    Tb_PosPOS_DATHOR_INC: TDateTimeField;
    Tb_PosPOS_CODUSR_INC: TFloatField;
    Tb_PosPOS_ID_EMP_ORIGEM_INC: TFloatField;
    Tb_PosPOS_ORIGEM_INC: TStringField;
    Tb_PosPOS_DATHOR_UEVE: TDateTimeField;
    Tb_PosPOS_CODUSR_UEVE: TFloatField;
    Tb_PosPOS_ID_EMP_ORIGEM_UEVE: TFloatField;
    Tb_PosPOS_ORIGEM_UEVE: TStringField;

    Label1: TLabel;
    DBE_POS_ID: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    DBE_POS_NUMERO_LOGICO: TDBEdit;
    Label4: TLabel;
    DBE_POS_DADOS_EC: TDBEdit;
    Label5: TLabel;
    DBE_POS_SERIAL: TDBEdit;
    lbl_filtros_extras: TLabel;
    edt_filtros_extras: TEdit;
    Tb_PosPOS_CONTENT_TYPE: TStringField;
    Tb_PosPOS_URL: TStringField;
    Tb_PosPOS_CLIENT_ID: TStringField;
    Tb_PosPOS_MERCHANT_ID: TStringField;
    Tb_PosPOS_TOKEN_API: TStringField;
    Tb_PosPOS_AUTHORIZATION: TStringField;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    Label7: TLabel;
    DBEdit2: TDBEdit;
    Label8: TLabel;
    DBEdit3: TDBEdit;
    Label9: TLabel;
    DBEdit4: TDBEdit;
    Label10: TLabel;
    DBEdit5: TDBEdit;
    Label11: TLabel;
    DBEdit6: TDBEdit;
    dbcb_POS_BANDEIRA: TRxDBComboBox;

    procedure INCLUIRClick(Sender: TObject);
    procedure ALTERARClick(Sender: TObject);
    procedure EXCLUIRClick(Sender: TObject);
    procedure GRAVARClick(Sender: TObject);
    procedure CANCELARClick(Sender: TObject);
    procedure SAIRClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BBnAtuClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
    moper_pos: integer;
    mcodigo: string;

    function fJaExiste(pId: integer; pSerial: String; pNumLogico: String): boolean;
    function flcadpos_local(ptipo, ppre: Integer; pvalor: String): Boolean;

  public
    { Public declarations }
    pos_ori: String;
  end;

var
  Frm_Pos: TFrm_Pos;

implementation

uses S_mensagem, S_DM1, func_excecoes, Func, lerarq, S_DM4, Func2;

{$R *.dfm}

procedure TFrm_Pos.INCLUIRClick(Sender: TObject);
begin
  inherited;
  moper_pos := 0;
  Tb_Pos.Append;
  mcodigo := Tb_PosPOS_ID.AsString;
  Tb_PosPOS_BANDEIRA.AsString := 'CIELO';
  Tb_PosPOS_DATHOR_INC.AsDateTime := Now;
  Tb_PosPOS_CODUSR_INC.AsInteger := codcar;
  Tb_PosPOS_ID_EMP_ORIGEM_INC.AsInteger := codemp;
  Tb_PosPOS_ORIGEM_INC.AsString := 'S_POS';
  Tb_PosPOS_BANDEIRA.Value := 'CIELO';
  DBE_POS_ID.Enabled := False;
  DBE_POS_NUMERO_LOGICO.SetFocus;
end;

procedure TFrm_Pos.ALTERARClick(Sender: TObject);
begin
  inherited;
  if Tb_PosPOS_ID.IsNull then
  begin
    fmensagem('NÃ£o hÃ¡ registro a ser alterado', 0, ['1'], 0);
    exit;
  end;
  moper_pos := 1;
  Tb_Pos.Edit;
  DBE_POS_NUMERO_LOGICO.SetFocus;
end;

procedure TFrm_Pos.EXCLUIRClick(Sender: TObject);
begin
  inherited;
  if Tb_PosPOS_ID.IsNull then
  begin
    fmensagem('NÃ£o hÃ¡ registro a ser excluÃ­do!', 0, ['1'], 0);
    exit;
  end;

  if fmensagem('Quer Realmente Excluir este Registro?', 0, ['1', '2'], 2) = mrYes then
  begin
    FAtualizaBanco(2, 'CADPOS', '', '', ['POS_ID'], [Tb_PosPOS_ID.AsString], Tb_Pos);
    Tb_Pos.Delete;
  end;
end;

procedure TFrm_Pos.GRAVARClick(Sender: TObject);
begin
  inherited;
  if (Trim(Tb_PosPOS_BANDEIRA.AsString) = '') or (Tb_PosPOS_BANDEIRA.IsNull) then
  begin
    fmensagem('Bandeira Inválida!', 0, ['1'], 0);
    dbcb_POS_BANDEIRA.SetFocus;
    exit;
  end;

  if (Trim(Tb_PosPOS_NUMERO_LOGICO.AsString) = '') and (Trim(Tb_PosPOS_SERIAL.AsString) = '') then
  begin
    fmensagem('Informe o Número Llógico ou o Serial!', 0, ['1'], 0);
    DBE_POS_NUMERO_LOGICO.SetFocus;
    exit;
  end;

  if not fJaExiste(Tb_PosPOS_ID.AsInteger, Tb_PosPOS_SERIAL.AsString, Tb_PosPOS_NUMERO_LOGICO.AsString) then
  begin
    if Tb_PosPOS_ID.AsInteger <= 0 then
      Tb_PosPOS_ID.AsInteger := fBuscarSequencia('CADPOS_SEQ');

    Tb_PosPOS_DATHOR_UEVE.AsDateTime := Now;
    Tb_PosPOS_CODUSR_UEVE.AsInteger := codcar;
    Tb_PosPOS_ID_EMP_ORIGEM_UEVE.AsInteger := codemp;
    Tb_PosPOS_ORIGEM_UEVE.AsString := 'S_POS';

    FAtualizaBanco(moper_pos, 'CADPOS', '', '', ['POS_ID'], [Tb_PosPOS_ID.AsString], Tb_Pos);
    Tb_Pos.Post;
    CANCELAR.Click;
  end;
end;

procedure TFrm_Pos.CANCELARClick(Sender: TObject);
begin
  inherited;
  if Tb_Pos.State in [dsEdit, dsInsert] then
    Tb_Pos.Cancel;
end;

procedure TFrm_Pos.SAIRClick(Sender: TObject);
begin
  inherited;
  close;
end;

function TFrm_Pos.fJaExiste(pId: integer; pSerial: String; pNumLogico: String): boolean;
var
  query_existe: tQuery;
  mMensagem: String;

  procedure pFechartudo;
  begin
    query_existe.close;
    freeandnil(query_existe);
  end;

begin
  mMensagem := '';
  if (trim(pNumLogico) = '') and (trim(pSerial) = '') then
    mMensagem := mMensagem + 'Número Lógico ou Serial são obrigatório!' + mQuebraLinha;

  if trim(mMensagem) <> '' then
  begin
    MessageDlg(mMensagem, mtWarning, [mbOk], 0);
    result := false;
    exit;
  end;

  query_existe := tQuery.Create(nil);
  query_existe.DatabaseName := DM1.SG_ASSOC.DatabaseName;
  query_existe.sql.add('SELECT POS_ID, POS_SERIAL, POS_NUMERO_LOGICO from CADPOS where 1=1 ');

  if (pId <> 0) then
  begin
    if (trim(pSerial) <> '') or (trim(pNumLogico) <> '') then
      query_existe.SQL.add(' and POS_ID <> ' + IntToStr(pId) +
        ' and (POS_SERIAL = ' + QuotedStr(pSerial) +
        ' or POS_NUMERO_LOGICO = ' + QuotedStr(pNumLogico) + ')');
  end;

  try
    query_existe.Open;
  except
    ON E: Exception do
    begin
      ex_erroSql_Novo(query_existe, 169, '_stru ' + e.message, 'user');
      pfechartudo;
      result := false;
      exit;
    end;
  end;

  if query_existe.IsEmpty then
  begin
    result := false;
  end
  else
  begin
    MessageDlg('Já¡ existe um registro com este Serial ou Número Lógico! Id: ' + query_existe.fieldbyName('POS_ID').AsString, mtWarning, [mbOk], 0);
    result := true;
  end;
  pFechartudo;
end;

procedure TFrm_Pos.FormCreate(Sender: TObject);
begin
  inherited;
  pos_ori := '';
  if flcadactab(0, 0, IntToStr(codcar), 'CADPOS') then
  begin
    if DM4.Tb_AcTabAT_INC.Value = 1 then bbinc_true := False;
    if DM4.Tb_AcTabAT_ALT.Value = 1 then bbalt_true := False;
    if DM4.Tb_AcTabAT_EXC.Value = 1 then bbexc_true := False;
  end
  else
  begin
    bbinc_true := true;
    bbalt_true := true;
    bbexc_true := true;
  end;

  INCLUIR.Enabled := bbinc_true;
  ALTERAR.Enabled := bbalt_true;
  EXCLUIR.Enabled := bbexc_true;
  DBNavigator1.DataSource := Src_Pos;
  DBGrid1.DataSource := Src_Pos;


end;

procedure TFrm_Pos.BBnAtuClick(Sender: TObject);
begin
  inherited;
  flcadpos_local(CAMPO.ItemIndex, 1, Edit1.Text);
end;

function TFrm_Pos.flcadpos_local(ptipo, ppre: Integer; pvalor: String): Boolean;
begin
  Tb_Pos.Close;
  Tb_Pos.Sql.clear;
  Tb_Pos.Sql.add('Select * from CADPOS where 1=1 ');

  if PTIPO < 1 then
  begin
    if ppre = 0 then
      Tb_Pos.SQl.Add(' and POS_SERIAL = ' + QuotedStr(pvalor))
    else
      Tb_Pos.SQl.Add(' and POS_SERIAL like ' + QuotedStr(pvalor + '%'));
    if trim(edt_filtros_extras.Text) <> '' then
       Tb_Pos.sql.add(' and ' + edt_filtros_extras.Text);
    Tb_Pos.SQl.add(' order by POS_SERIAL');
  end
  else if (ptipo = 1) then
  begin
    if (trim(pvalor) <> '') then
      Tb_Pos.SQl.add(' and POS_NUMERO_LOGICO like ' + QuotedStr(pvalor + '%'));
    Tb_Pos.SQl.add(' order by POS_NUMERO_LOGICO');
  end
  else if (ptipo = 2) then
  begin
    if (trim(pvalor) <> '') then
      Tb_Pos.SQl.add(' and POS_BANDEIRA like ' + QuotedStr(pvalor + '%'));
    Tb_Pos.SQl.add(' order by POS_BANDEIRA');
  end
  else if (ptipo = 3) then
  begin
    if (trim(pvalor) <> '') then
      Tb_Pos.SQl.add(' and POS_DADOS_EC like ' + QuotedStr(pvalor + '%'));
    Tb_Pos.SQl.add(' order by POS_DADOS_EC');
  end
  else
  begin
    if (trim(pvalor) <> '') then
      Tb_Pos.SQl.add(' and POS_ID like ' + fdeixanum('0' + pvalor + '%'));
    Tb_Pos.SQl.Add(' order by POS_ID');
  end;

  Tb_Pos.open;
  if Tb_Pos.Eof then
    Result := False
  else
    Result := True;
end;

procedure TFrm_Pos.DBGrid1DblClick(Sender: TObject);
begin
  inherited;
  if pos_ori = '' then
  begin
    PC1.ActivePageIndex := 0;
    ALTERAR.SetFocus;
  end
  else
  begin
    ModalResult := MrOk;
  end;
end;

procedure TFrm_Pos.DBGrid1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if key = 9 then
  begin
    if pos_ori = '' then
    begin
      PC1.ActivePageIndex := 0;
      ALTERAR.SetFocus;
    end
    else
    begin
      ModalResult := MrOk;
    end;
    abort;
  end;
end;

procedure TFrm_Pos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (FormState <> [fsModal]) then
    Action := caFree;
end;

procedure TFrm_Pos.FormShow(Sender: TObject);
begin
  if codemp < 100 then
  begin
    if (DM1.Tb_PargerPTEXTOBAIXO.AsString) <> '' then
    begin
      Caption := mcaporig + ' ' + DM1.Tb_PargerPTEXTOBAIXO.Value;
      lbl_emp.Caption := DM1.Tb_PargerPTEXTOBAIXO.Value;
      lbl_emp.Font.Color := DM1.Tb_PargerPCORTEXBAIXO.AsInteger;
    end
    else
    begin
      Caption := mcaporig;
      lbl_emp.Caption := '';
    end;
  end
  else
  begin
    if (DM1.Tb_PargerPTEXTOALTO.AsString) <> '' then
    begin
      Caption := mcaporig + ' ' + DM1.Tb_PargerPTEXTOALTO.Value;
      lbl_emp.Caption := DM1.Tb_PargerPTEXTOALTO.Value;
      lbl_emp.Font.Color := DM1.Tb_PargerPCORTEXALTO.AsInteger;
    end
    else
    begin
      Caption := mcaporig;
      lbl_emp.Caption := '';
    end;
  end;
  if CAMPO.ItemIndex = -1 then
    CAMPO.ItemIndex := 0;
  if mtipo <> 1 then
    BBnAtu.Click;
end;

end.