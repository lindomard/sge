unit EnviarPedidoAPI;

interface


uses
  IdHTTP, IdSSLOpenSSL, Classes, SysUtils;

function EnviarPedidoAPI(out AResposta: String): Boolean;
var
  LHttp: TIdHTTP;
  LSSLHandler: TIdSSLIOHandlerSocketOpenSSL;
  LJsonStream: TStringList;
  LUrl: String;
begin
  Result := False;
  LHttp := TIdHTTP.Create(nil);
  LSSLHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  LJsonStream := TStringList.Create;
  try
    // Configura o SSL para conexões HTTPS (certifique-se de ter as DLLs ssleay32.dll e libeay32.dll na pasta do sistema ou da aplicação)
    LHttp.IOHandler := LSSLHandler;
    LSSLHandler.SSLOptions.Method := sslvTLSv1_2; // Ou sslvTLSv1_1 dependendo do servidor

    // Configura os Headers HTTP necessários
    LHttp.Request.CustomHeaders.Clear;
    LHttp.Request.CustomHeaders.Add('Client-ID: 28c812c6f34e4904a05b1a5bd8fa3415');
    LHttp.Request.CustomHeaders.Add('merchant-id: 150910a0-a761-4c16-be32-418afd4e60aa');
    LHttp.Request.CustomHeaders.Add('access-token: 8442897BF90F498a82dF9Cbd48dF4877');
    LHttp.Request.CustomHeaders.Add('Authorization: Basic MjhjODEyYzZmMzRlNDkwNGEwNWIxYTViZDhmYTM0MTU6ODQ0Mjg5N0JGOTBGNDk4YTgyZEY5Q2JkNDhkRjQ4Nzc=');
    
    // Content-Type obrigatório para envio de JSON
    LHttp.Request.ContentType := 'application/json';
    LHttp.Request.Accept := 'application/json';

    // Monta o Corpo da Requisição (Payload JSON)
    LJsonStream.Text := 
      '{' +
      '  "number": "SGE-POSTMAN-20261111-001",' +
      '  "reference": "TESTE REAL SGE 10 CENTAVOS",' +
      '  "status": "ENTERED",' +
      '  "items": [' +
      '    {' +
      '      "sku": "TESTE-010",' +
      '      "name": "Teste integracao SGE",' +
      '      "unit_price": 10,' +
      '      "quantity": 1,' +
      '      "unit_of_measure": "EACH"' +
      '    }' +
      '  ],' +
      '  "transactions": [],' +
      '  "price": "10",' +
      '  "remaining": "10"' +
      '}';

    // URL do Endpoint da API (Substitua pela URL real do ambiente)
    LUrl := 'https://sua-api-endpoint.com/v1/orders'; // Substitua pelo link correto

    try
      // Executa o POST enviando o JSON
      AResposta := LHttp.Post(LUrl, LJsonStream);
      Result := True; // Sucesso na requisição HTTP (status 2xx)
    except
      on E: EIdHTTPProtocolException do
      begin
        // Captura erros HTTP retornados pela API (ex: 400, 401, 422, 500)
        AResposta := 'Erro HTTP (' + IntToStr(LHttp.ResponseCode) + '): ' + E.Message + ' - Retorno: ' + E.ErrorMessage;
      end;
      on E: Exception do
      begin
        // Outros erros de conexão ou SSL
        AResposta := 'Erro de conexão: ' + E.Message;
      end;
    end;

  finally
    LJsonStream.Free;
    LSSLHandler.Free;
    LHttp.Free;
  end;
end;
