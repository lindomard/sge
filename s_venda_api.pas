unit s_venda_api;

interface

uses
Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IdHTTP, IdSSLOpenSSL, IdSSLOpenSSLHeaders,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, Buttons,
  ExtCtrls;
type
  TFrm_Venda_Api = class(TForm)
    GroupBox1: TGroupBox;
    Memo_retorno: TMemo;
    Panel1: TPanel;
    bbEnviar: TBitBtn;
    procedure bbEnviarClick(Sender: TObject);
  private
    { Private declarations }




  public
    { Public declarations }

    function CriarPedidoSGE(ANumber, AReference, ASku, AName: String; APrice: Integer): String;


  end;

var
  Frm_Venda_Api: TFrm_Venda_Api;

implementation

{$R *.dfm}


const
  URL_SGE = 'https://api.sge.com.br/v1/orders';
  CLIENT_ID = '28c812c6f34e4904a05b1a5bd8fa3415';
  MERCHANT_ID = '150910a0-a761-4c16-be32-418afd4e60aa';
  ACCESS_TOKEN = '8442897BF90F498a82dF9Cbd48dF4877';
  AUTH_BASIC = 'Basic MjhjODEyYzZmMzRlNDkwNGEwNWIxYTViZDhmYTM0MTU6ODQ0Mjg5N0JGOTBGNDk4YTgyZEY5Q2JkNDhkRjQ4Nzc=';

procedure TFrm_Venda_Api.bbEnviarClick(Sender: TObject);
var
mResposta: string;
const
   aNumber = 'SGE-POSTMAN-20261111-001';
   AReference = 'ESTE REAL SGE 10 CENTAVOS';
   ASku = 'TESTE-010';
   AName = 'Teste integracao SGE';
   APrice = 10;

begin
CriarPedidoSGE(ANumber, AReference, ASku, AName, APrice);

end;

function TFrm_Venda_Api.CriarPedidoSGE(ANumber, AReference, ASku, AName: String; APrice: Integer): String;
var
json: string;
PostStream: TStringStream;
  Resp: String;
 IdHTTP1: TIdHTTP;
    IdSSL1: TIdSSLIOHandlerSocket; // <-- aqui mudou
begin
  Json := '{"number":"' + ANumber + '","reference":"' + AReference + '",'
    + '"status":"ENTERED","items":[{"sku":"' + ASku + '","name":"' + AName + '",'
    + '"unit_price":' + IntToStr(APrice) + ',"quantity":1,"unit_of_measure":"EACH"}],'
    + '"transactions":[],"price":"' + IntToStr(APrice) + '","remaining":"' + IntToStr(APrice) + '"}';


  PostStream := TStringStream.Create(Json);
  try
      IdSSL1 :=  TIdSSLIOHandlerSocket.Create(self); // <-- aqui mudou



      IdHTTP1 :=TIdHTTP.Create(self);
    IdHTTP1.IOHandler := IdSSL1;
    IdSSL1.SSLOptions.Method := sslvTLSv1;
    IdSSL1.SSLOptions.Mode := sslmClient;

    IdHTTP1.Request.Clear;
    IdHTTP1.Request.ContentType := 'application/json';
    IdHTTP1.Request.CustomHeaders.Clear;
    IdHTTP1.Request.CustomHeaders.Add('Client-ID: ' + CLIENT_ID);
    IdHTTP1.Request.CustomHeaders.Add('merchant-id: ' + MERCHANT_ID);
    IdHTTP1.Request.CustomHeaders.Add('access-token: ' + ACCESS_TOKEN);
    IdHTTP1.Request.CustomHeaders.Add('Authorization: ' + AUTH_BASIC);
    IdHTTP1.HandleRedirects := True;

    try
      Resp := IdHTTP1.Post(URL_SGE, PostStream);
      Result := 'OK - ' + IntToStr(IdHTTP1.ResponseCode) + #13#10 + Resp;
    except
      on E: EIdHTTPProtocolException do
        Result := 'ERRO HTTP ' + e.ErrorMessage + #13#10 + E.ErrorMessage;
      on E: Exception do
        Result := 'ERRO: ' + E.Message;
    end;
  finally
    PostStream.Free;
  end;













end;

end.
