unit s_venda_pos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, ExtCtrls, DB, DBClient, Grids,
  DBGrids,  IdHTTP, IdSSLOpenSSL, uLkJSON,ComObj,dbtables;

type
  TFrm_Venda_Pos = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    src_fpag: TDataSource;
    cds_fpag: TClientDataSet;
    cds_fpagpfp_id: TIntegerField;
    cds_fpagpfp_valor: TFloatField;
    cds_fpagpfp_id_smart: TIntegerField;
    cds_fpagpfp_nomefpgto: TStringField;
    cds_fpagpfp_nsu: TStringField;
    Panel1: TPanel;
    cds_fpagpfp_datetime: TDateTimeField;
    st_aguardando: TStaticText;
    st_aprovado: TStaticText;
    lbl_status_venda: TLabel;
    bbAcionarProximo: TBitBtn;
    cds_fpagpfp_smart_id_transaction: TStringField;
    cds_fpagpfp_id_ped01: TIntegerField;
    cds_fpagpfp_vinculo: TIntegerField;
    cds_fpagpfp_vinculo_nome: TStringField;
    Panel2: TPanel;
    Label1: TLabel;
    cb_smart: TComboBox;
    cds_fpagpfp_valor_pos: TFloatField;
    cds_fpagenv_number: TStringField;
    cds_fpagenv_reference: TStringField;
    cds_fpagenv_sku: TStringField;
    TabSheet2: TTabSheet;
    Memo1: TMemo;
    cds_fpagnomecli: TStringField;
    cds_fpagpfp_comprovante_vinc: TMemoField;
    cds_fpagpfp_bandeira: TStringField;
    procedure bbAcionarProximoClick(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cb_smartClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }

    mIdDoSmart: integer;

     URL_SGE: String;
     CONTENT_TYPE: String;
     CLIENT_ID: String;
     MERCHANT_ID: String;
     ACCESS_TOKEN: String;
     AUTHORIZATION: String;
     SMART_STATUS: String;

     mTotalPos: Real;
     mTotalPosFalta: Real;
     mTotalGeral: Real;


     procedure fAtualizarDadosSmart(pIdSmart: integer);


     procedure fAtualizarSmarts;


     procedure fApresentaTotais;


     function fPegarIdSelecionado(const AJsonStr: string):String;


  public
    { Public declarations }
     function fPopularCadpfp(pIdNew: integer): boolean;

  end;




var
  Frm_Venda_Pos: TFrm_Venda_Pos;

implementation

uses USplashCartao, S_DM1, Func, func_excecoes, funcoes_especificas;

{$R *.dfm}


procedure TFrm_Venda_Pos.fAtualizarDadosSmart(pIdSmart: integer);
var
query_dados_smart: tQuery;


begin
query_dados_smart := tQuery.Create(nil);

query_dados_smart.DatabaseName := DM1.SG_ASSOC.DatabaseName;
query_dados_smart.sql.add('select POS_CONTENT_TYPE,  POS_URL,  POS_CLIENT_ID,  POS_MERCHANT_ID  '
                         +', POS_TOKEN_API,  POS_AUTHORIZATION,POS_SMART_STATUS '
                         +' from CADPOS  where POS_ID='+Inttostr(pIdSmart));
try
   query_dados_smart.Open;
   mIdDoSmart := pIdSmart;
except on e : exception do
   begin
   ex_erroSql_Novo(query_dados_smart,95,'SGE','CADPOS');
   end;
   end;



if not query_dados_smart.IsEmpty then
   begin
   URL_SGE        := query_dados_smart.fieldByName('POS_URL').AsString;
   CONTENT_TYPE   := query_dados_smart.fieldByName('POS_CONTENT_TYPE').AsString;
   CLIENT_ID      := query_dados_smart.fieldByName('POS_CLIENT_ID').AsString;
   MERCHANT_ID    := query_dados_smart.fieldByName('POS_MERCHANT_ID').AsString;
   ACCESS_TOKEN   := query_dados_smart.fieldByName('POS_TOKEN_API').AsString;
   AUTHORIZATION  := query_dados_smart.fieldByName('POS_AUTHORIZATION').AsString;
   SMART_STATUS   := query_dados_smart.fieldByName('POS_SMART_STATUS').AsString;
   end
else
   MessageDlg('Nao Foi possivel atualizar os dados do SMART '+IntToStr(pIdSmart),mtWarning,[mbOk],0);
query_dados_smart.close;
freeandnil(query_dados_smart);

end;



procedure TFrm_Venda_Pos.bbAcionarProximoClick(Sender: TObject);
var
  Http: OleVariant;

  Params: String;

  SSLHandler: TIdSSLIOHandlerSocket; // <-- Nome correto para o Indy 9 (Delphi 7 nativo)
  JsonResponse: string;
//  JsonObj: TlkJSONobject;

  StatusPedido, StatusTransacao, AutCode, Nsu, Bandeira: string;
  ValorCentavos: Integer;
  idTransaction: String;


  UltimaConsulta: Cardinal;      // <-- Declarada aqui
  PagamentoConfirmado: Boolean;  // <-- E a de confirmação também, se precisar
  mIdEncontrado: integer;

// inicio




  // Função interna para consultar a API via MSXML2
  // ver status de retorno

  function LerRetornoCieloLIO(const AJsonString: string): boolean;
  var
  JsonRaiz: TlkJSONbase;
  ObjPedido, ObjTransacao, ObjCard: TlkJSONobject;
  ListaTransacoes: TlkJSONlist;
  begin
  result:=false;
     JsonRaiz := TlkJSON.ParseText(AJsonString);
     if not Assigned(JsonRaiz) then
        raise Exception.Create('JSON inválido ou vazio.');
     try
    // Como o JSON começa com '[', verificamos se é uma lista e pegamos o índice 0
     if (JsonRaiz is TlkJSONlist) and (JsonRaiz.Count > 0) then
         begin
         ObjPedido := JsonRaiz.Child[0] as TlkJSONobject;

      // 1. Leitura do Status do Pedido e Valor
         StatusPedido  := ObjPedido.getString('status'); // Retorna 'PAID'
         ValorCentavos := ObjPedido.getInt('price');     // Retorna 15 (R$ 0,15)

      // 2. Leitura do array 'transactions' (onde fica a confirmação do pagamento)
         ListaTransacoes := ObjPedido.Field['transactions'] as TlkJSONlist;
         if Assigned(ListaTransacoes) and (ListaTransacoes.Count > 0) then
         begin
           ObjTransacao := ListaTransacoes.Child[0] as TlkJSONobject;

           StatusTransacao := ObjTransacao.getString('status');             // 'CONFIRMED'
           AutCode         := ObjTransacao.getString('authorization_code'); // '334297'
           Nsu             := ObjTransacao.getString('number');             // '849273'

        // Dados do cartão (objeto aninhado)
           ObjCard := ObjTransacao.Field['card'] as TlkJSONobject;
           if Assigned(ObjCard) then
             Bandeira := ObjCard.getString('brand'); // 'VISA'
         end;

      if (StatusPedido = 'PAID') and (StatusTransacao = 'CONFIRMED') then
         begin
         result:=true;
{
        ShowMessage(Format(
          'Pagamento Aprovado!' + sLineBreak +
          'Bandeira: %s | AUT: %s | NSU: %s | Valor: R$ %.2f',
          [Bandeira, AutCode, Nsu, ValorCentavos / 100]
        ));
}
      end;
{
      else
          ShowMessage('Nao Aprovado!');
          }
    end;
  finally
    JsonRaiz.Free;
  end;
end;


  // ver status de retorno



  function fVerificaSeEfetivouCartao: boolean;
  begin
    Result := False;

    // Controla o intervalo de 3 segundos (3000 ms)
    if (GetTickCount - UltimaConsulta > 3000) or (UltimaConsulta = 0) then
    begin
      UltimaConsulta := GetTickCount;

      try
        FormSplashCartao.AtualizarMensagem('Consultando status no POS...');

        Params := '?number=' + cds_fpagenv_number.AsString +
                  '&reference=' + cds_fpagenv_reference.AsString;

        // Cria e consome via MSXML2
        Http := CreateOleObject('MSXML2.XMLHTTP.6.0');
        Http.open('GET', URL_SGE + Params, False);

        Http.setRequestHeader('Content-Type', CONTENT_TYPE);
        Http.setRequestHeader('Client-ID', CLIENT_ID);
        Http.setRequestHeader('merchant-id', MERCHANT_ID);
        Http.setRequestHeader('access-token', ACCESS_TOKEN);
        Http.setRequestHeader('Authorization', AUTHORIZATION);

        Http.send();

       JsonResponse := Http.responseText;

//        showMessage(JsonResponse);
        if trim(JsonResponse)<>'' then
           begin

// inicio
           result:=LerRetornoCieloLIO(JsonResponse);


// termino




        end;

      except
        on E: Exception do
        begin
          // Erro de rede ou timeout pontual na requisição
          FormSplashCartao.AtualizarMensagem('Aguardando resposta da operadora...');
          Result := False; // Continua tentando no próximo ciclo do loop
        end;
      end;
    end;
  end;

  procedure fAtualizarCadpfp;


    procedure fAtualizarBanco;
    var
    query_pfp: tQuery;
    begin
    query_pfp:=tQuery.create(nil);
    query_pfp.DatabaseName:=DM1.SG_ASSOC.databasename;
    query_pfp.SQL.add('update CADPFP set PFPCOMPROVANTE_VINC = :PFPCOMPROVANTE_VINC, PFPNSU_NUMERO_AUTORIZACAO = :PFPNSU_NUMERO_AUTORIZACAO '
                      +', PFPBANDEIRA = :PFPBANDEIRA, PFPID_SMART_POS=:PFPID_SMART_POS, PFPID_SMART_ID_TRANSACTION =:PFPID_SMART_ID_TRANSACTION '
                      +' where PFPID_NEW = :PFPID_NEW ');
    query_pfp.ParamByName('PFPCOMPROVANTE_VINC').value := cds_fpagpfp_comprovante_vinc.AsString;
    query_pfp.ParamByName('PFPNSU_NUMERO_AUTORIZACAO').value := cds_fpagpfp_nsu.AsString;

    query_pfp.ParamByName('PFPBANDEIRA').value := cds_fpagpfp_bandeira.AsString;
    query_pfp.ParamByName('PFPID_SMART_POS').value := cds_fpagpfp_id_smart.AsInteger;
    query_pfp.ParamByName('PFPID_SMART_ID_TRANSACTION').value := cds_fpagpfp_smart_id_transaction.AsString;

    query_pfp.ParamByName('PFPID_NEW').value := cds_fpagpfp_id.AsInteger;
    try
       query_pfp.ExecSQL;
    except on e : exception do
       begin
       ex_erroSql_Novo(query_pfp,632,'SGE','CADPFP');
       end;
       end;
    query_pfp.close;
    freeandnil(query_pfp);
    end;



  begin
  cds_fpag.Edit;
  if (trim(cds_fpagpfp_nsu.AsString)='') and (trim(Nsu)<>'') then
     mTotalPosFalta:=mTotalPosFalta-cds_fpagpfp_valor.AsFloat;
  cds_fpagpfp_nsu.Value :=   Nsu;
  cds_fpagpfp_comprovante_vinc.Value := JsonResponse;
  cds_fpagpfp_bandeira.Value := Bandeira;
  cds_fpagpfp_id_smart.Value := mIdDoSmart;

  cds_fpag.post;
  fAtualizarBanco;
  fApresentaTotais;




   end;

   function fEnviarSolitacao: boolean;
   var
   Http: OleVariant;
   Json: String;
   mResult : String;
   begin
   memo1.lines.clear;
   Json := '{' +
        '"number": "'+cds_fpagenv_number.AsString+'",' +
        '"reference": "'+cds_fpagenv_reference.AsString+'",' +
        '"status": "'+SMART_STATUS+'",' +
        '"items": [{' +
          '"sku": "'+cds_fpagenv_sku.Text+'",' +
          '"name": "'+cds_fpagpfp_nomefpgto.AsString +fPegarPrimeiroNome(cds_fpagnomecli.Value)+'",' +
          '"unit_price": '+FormatFloat('0', cds_fpagpfp_valor.Value*100)+',' +
          '"quantity": 1 ,' +
          '"unit_of_measure": "UND"' +
        '}],' +
        '"transactions": [],' +
        '"price": "'+FormatFloat('0', cds_fpagpfp_valor.Value*100)+'",' +
        '"remaining": "10"' +
      '}';

      Memo1.Lines.Add(json);
      // Cria o objeto do Windows
      Http := CreateOleObject('MSXML2.XMLHTTP.6.0');
      Http.open('POST', URL_SGE, False);

      Http.setRequestHeader('Content-Type',  CONTENT_TYPE);
      Http.setRequestHeader('Client-ID', CLIENT_ID);
      Http.setRequestHeader('merchant-id', MERCHANT_ID);
      Http.setRequestHeader('access-token', ACCESS_TOKEN);
      Http.setRequestHeader('Authorization', AUTHORIZATION);


      Memo1.Lines.Add('');
      Memo1.Lines.Add('Content-Type' +CONTENT_TYPE );

      Memo1.Lines.Add('Client-ID' + CLIENT_ID);
      Memo1.Lines.Add('merchant-id' +  MERCHANT_ID);
      Memo1.Lines.Add('access-token' + ACCESS_TOKEN);
      Memo1.Lines.Add('Authorization' + AUTHORIZATION);
      Memo1.Lines.Add('url' + URL_SGE);


      try
         Http.send(Json);
         if http.status=201 then
            begin
            cds_fpag.Edit;
            cds_fpagpfp_smart_id_transaction.Value:=fPegarIdSelecionado( Http.responseText);
            result:=true;
            cds_fpag.post;
            end
         else
            begin
            Result := false;
            MessageDlg('Status: ' + IntToStr(Http.status) + #13#10 + Http.responseText,mtWarning,[mbOk],0);
            end;
      except on E: Exception do
         begin
         MessageDlg('ERRO ' + e.Message,mtWarning,[mbOk],0);
         Result := false;
         end;
         end;
      end;

// termino


begin
UltimaConsulta := 0;
PagamentoConfirmado := False;
mIdEncontrado :=0;

While not cds_fpag.eof do
  begin
  if (cds_fpagpfp_valor_pos.AsFloat<=0) or (trim(cds_fpagpfp_nsu.AsString)<>'') then
     begin
     cds_fpag.Next;
     continue;
     end;
   mIdEncontrado:=cds_fpagpfp_id.AsInteger;
   break;
   end;
if mIdEncontrado=0 then
   begin
   cds_fpag.First;
   While not cds_fpag.eof do
     begin
     if (cds_fpagpfp_valor_pos.AsFloat<=0) or (trim(cds_fpagpfp_nsu.AsString)<>'') then
        begin
        cds_fpag.Next;
        continue;
        end;
      mIdEncontrado:=cds_fpagpfp_id.AsInteger;
      break;
      end;
   end;

if mIdEncontrado=0 then
   begin
   MessageDlg('Não Encontrado nenhum Registro Pendente!',mtWarning,[mbOk],0);
   close();
   exit;
   end;

if not fEnviarSolitacao then
   begin
   exit;
   end;


Application.CreateForm(TFormSplashCartao, FormSplashCartao);
try
//   FormSplashCartao.FormStyle:=fsNormal;
   FormSplashCartao.Show;
   Application.ProcessMessages;

  // Loop aguardando retorno da API/POS ou até estourar 20 min / cancelar
   while (not PagamentoConfirmado) and
        (not FormSplashCartao.CanceladoPeloUsuario) and
        (not FormSplashCartao.TempoEsgotado) do
      begin
      Application.ProcessMessages;

// inicio
      PagamentoConfirmado := fVerificaSeEfetivouCartao;

// termino


      Sleep(100); // Evita consumo de 100% de CPU

    // Aqui você verifica o status da transação (ex: consulta API ou retorno DLL)
    // Se mudar o status, pode atualizar o texto:
    // FormSplashCartao.AtualizarMensagem('Digitando senha no terminal...');
      end;
{
   if FormSplashCartao.TempoEsgotado then
      ShowMessage('Tempo limite de 20 minutos excedido. Operação cancelada.')
    else if FormSplashCartao.CanceladoPeloUsuario then
      ShowMessage('Operação cancelada pelo operador.')
    else if PagamentoConfirmado then
      ShowMessage('Pagamento aprovado com sucesso!');
      }
finally
   FormSplashCartao.Free;
   end;
//showmessage('status da transacao' +StatusTransacao);
if (StatusTransacao='APROVADO') or (StatusTransacao='CONFIRMED') then
   begin
   fAtualizarCadpfp;
   end;

end;



function TFrm_Venda_Pos.fPopularCadpfp(pIdNew: integer): boolean;
var
query_fpgto: tQuery;



begin
mTotalPos      :=0;
mTotalPosFalta :=0;
mTotalGeral    :=0;

result:=false;
query_fpgto:=TQuery.create(nil);
query_fpgto.DatabaseName:=DM1.SG_ASSOC.DatabaseName;
query_fpgto.SQL.ADD('SELECT PFPID_NEW,PFPDATA,PFPVALOR, PFPNOMFOR,PFPID_SMART_ID_TRANSACTION,PFPID_SMART_POS,PFPNSU_NUMERO_AUTORIZACAO,PFPVINCULO, '
                   +' case when PFPVINCULO IN ('+inttostr(mCartaoCreditoPos)+','+inttostr(mCartaoDebitoPos)+','+inttostr(mPixPos)+') THEN PFPVALOR ELSE 0 END as TEF_POS ');

query_fpgto.SQL.ADD(',P1CODCLI ,CRAZAO '
                   +',CASE WHEN P1CODCLI=1 THEN NVL((SELECT MAX(CFRAZAO) FROM CADCSF WHERE CFID_PED01_NEW=P1ID_NEW),CRAZAO) ELSE CRAZAO END AS NOMCLI ');

query_fpgto.SQL.ADD('  FROM CADPFP,CADP01,CADCLI  WHERE P1ID_NEW=PFPID_PED01_NEW '
                   +' AND CCODCLI=P1CODCLI  and PFPID_PED01_NEW ='+intToStr(pIdNew));

try
   query_fpgto.open;

except on e : exception do
   begin
   ex_erroSql_Novo(query_fpgto,111,'SGE','CADPFP');
   query_fpgto.close;
   FreeAndNil(query_fpgto);
   result:=false;
   end;
   end;
While not query_fpgto.Eof do
   begin
   mTotalPos:=mTotalPos+ query_fpgto.fieldbyName('TEF_POS').AsFloat;

   if length(query_fpgto.fieldbyname('PFPNSU_NUMERO_AUTORIZACAO').AsString)<1 then
      mTotalPosFalta := mTotalPosFalta + query_fpgto.fieldbyName('TEF_POS').AsFloat;
   query_fpgto.next;
   end;
if mTotalPos>0 then
   begin
   cds_fpag.CreateDataSet;
   cds_fpag.Open;
   cds_fpag.DisableControls;
   query_fpgto.First;
   While not query_fpgto.eof do
      begin
      cds_fpag.Append;
      cds_fpagpfp_id.Value        := query_fpgto.fieldbyName('PFPID_NEW').AsInteger;
      cds_fpagpfp_valor.Value     := query_fpgto.fieldbyName('PFPVALOR').AsFloat;
      cds_fpagpfp_valor_pos.Value := query_fpgto.fieldbyName('TEF_POS').AsFloat;
      cds_fpagpfp_id_smart.Value  := query_fpgto.fieldbyName('PFPID_SMART_POS').AsInteger;
      cds_fpagpfp_nomefpgto.Value := query_fpgto.fieldbyName('PFPNOMFOR').AsString;
      cds_fpagpfp_vinculo.Value   := query_fpgto.fieldbyName('PFPVINCULO').AsInteger;

      try
         cds_fpagpfp_vinculo_nome.Value   := inttostr(FORMAS_PAGAMENTO[query_fpgto.fieldbyName('PFPVINCULO').AsInteger].Codigo)+' - '
                                             + FORMAS_PAGAMENTO[query_fpgto.fieldbyName('PFPVINCULO').AsInteger].Descricao;
      except
         cds_fpagpfp_vinculo_nome.Value   := '** nao encontrado '+ query_fpgto.fieldbyName('PFPVINCULO').AsString+' ***';
         end;

      cds_fpagpfp_nsu.Value := query_fpgto.fieldbyName('PFPNSU_NUMERO_AUTORIZACAO').AsString;
      cds_fpagpfp_datetime.Value := query_fpgto.fieldbyName('PFPDATA').AsDateTime;
      cds_fpagpfp_smart_id_transaction.Value := query_fpgto.fieldbyName('PFPID_SMART_ID_TRANSACTION').AsString;
      cds_fpagpfp_id_ped01.Value := query_fpgto.fieldbyName('PFPID_NEW').Value;
      cds_fpagnomecli.Value := query_fpgto.fieldbyName('NOMCLI').AsString;

      cds_fpagenv_number.Value      := cds_fpagpfp_id_smart.AsString + cds_fpagpfp_id.AsString;
      cds_fpagenv_reference.Value   := fPegarPrimeiroNome(cds_fpagnomecli.Value)+'_'+ cds_fpagpfp_id_ped01.AsString;
      cds_fpagenv_sku.Value         := 'SKU ' + fPegarPrimeiroNome(cds_fpagnomecli.Value)+'_'+ cds_fpagpfp_id_ped01.AsString;

      cds_fpag.Post;

      mTotalGeral := mTotalGeral + cds_fpagpfp_valor.Value;
      query_fpgto.next;
      end;
   cds_fpag.EnableControls;
   end;
query_fpgto.close;
freeandnil(query_fpgto);

fApresentaTotais;

result := mTotalPos>0;
end;
procedure TFrm_Venda_Pos.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
if (length(trim(cds_fpagpfp_nsu.AsString))>1) then
   begin
      DBGrid1.Canvas.Brush.Color:=st_aprovado.Color;
      DBGrid1.DefaultDrawColumnCell(Rect,DataCol,Column,State);
   end
else if (cds_fpagpfp_vinculo.AsInteger in [mCartaoCreditoPos,mCartaoDebitoPos,mPixPos] )  then 
   begin
      DBGrid1.Canvas.Font.Color:=st_aguardando.Color;
   end


end;



procedure TFrm_Venda_Pos.fAtualizarSmarts;
var
query_smart: tQuery;
begin

query_smart :=tQuery.Create(nil);
query_smart.DatabaseName:=DM1.SG_ASSOC.DatabaseName;
query_smart.sql.add('select POS_ID,POS_BANDEIRA from CADPOS '
                   +' ORDER BY POS_BANDEIRA');
try
   query_smart.Open;
except on e : exception do
   begin
   ex_erroSql_Novo(query_smart,6319,'SGE','CADPOS');
   end;
   end;

cb_smart.Items.Clear;
While not query_smart.Eof do
   begin
   cb_smart.Items.Add(query_smart.fieldbyname('POS_ID').AsString+' - '+query_smart.fieldbyname('POS_BANDEIRA').AsString);
   query_smart.next;
   end;

query_smart.close;
freeandnil(query_smart);
if cb_smart.Items.Count>0 then
   begin
   cb_smart.ItemIndex:=0;
   cb_smartClick(Self);

   end;


end;

procedure TFrm_Venda_Pos.cb_smartClick(Sender: TObject);
begin

fAtualizarDadosSmart(valint(copy(cb_smart.Text,1,pos('-',cb_smart.text)-1)));
end;

procedure TFrm_Venda_Pos.FormCreate(Sender: TObject);
begin
fAtualizarSmarts;
end;

procedure TFrm_Venda_Pos.fApresentaTotais;
begin
lbl_status_venda.Caption:='Valor Total da Venda '+FormatFloat(mcasas, mTotalGeral)+' no cartao POS '+formatFloat(mcasas, mTotalPos)+' restando aprovar '+FormatFloat(mcasas, mTotalPosFalta);
if mTotalPosFalta<=0 then
   close();
end;





function TFrm_Venda_Pos.fPegarIdSelecionado(const AJsonStr: string): String;
var
  jsRoot: TlkJSONbase;
  jsArray: TlkJSONlist;
  jsObj, jsItemObj, jsTransObj: TlkJSONobject;
  jsItemsList, jsTransList: TlkJSONlist;
  i, j, k: Integer;
begin
result:='';
// Faz o parse da string JSON
jsRoot := TlkJSON.ParseText(AJsonStr);
try
   if Assigned(jsRoot)  then
      begin
      // Lendo propriedades principais do pedido
      result := jsRoot.Field['id'].Value;
      end;
finally
   jsRoot.Free; // Importante para liberar memória
   end;
end;



{
    cb_formas_pag.Items.add('CREDITO_AVISTA');
    cb_formas_pag.Items.add('CREDITO_PARCELADO_BNCO');
    cb_formas_pag.Items.add('CREDITO_PARCELADO_ADM');
    cb_formas_pag.Items.add('CREDITO_PARCELADO_LOJA');
    cb_formas_pag.Items.add('DEBITO_PAGTO_FATURA_DEBITO');
    cb_formas_pag.Items.add('DEBITO_AVISTA');
    cb_formas_pag.Items.add('VOUCHER_REFEICAO');
    cb_formas_pag.Items.add('VOUCHER_ALIMENTACAO');
    cb_formas_pag.Items.add('VOUCHER_AUTOMOTIVO');
    cb_formas_pag.Items.add('VOUCHER_CULTURA');
    cb_formas_pag.Items.add('VOUCHER_PEDAGIO');
    cb_formas_pag.Items.add('VOUCHER_BENEFICIOS');
    cb_formas_pag.Items.add('VOUCHER_AUTO');
    cb_formas_pag.Items.add('VOUCHER_CONSULTA_SALDO');
    cb_formas_pag.Items.add('VOUCHER_VALE_PEDAGIO');
    cb_formas_pag.Items.add('CARTAO_LOJA_AVISTA');
    cb_formas_pag.Items.add('CARTAO_LOJA_PARCELADO_LOJA');
    cb_formas_pag.Items.add('CARTAO_LOJA_PARCELADO_BANCO');
    cb_formas_pag.Items.add('CARTAO_LOJA_PAGTO_FATURA_CHEQUE');
    cb_formas_pag.Items.add('CARTAO_LOJA_PAGTO_FATURA_DINHEIRO');
    cb_formas_pag.Items.add('PRE_AUTORIZACAO');
    cb_formas_pag.Items.add('PIX');
}
end.
