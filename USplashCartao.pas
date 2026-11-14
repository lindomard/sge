unit USplashCartao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons;

type
  TFormSplashCartao = class(TForm)
    PanelFundo: TPanel;
    LblTitulo: TLabel;
    LblStatus: TLabel;
    LblTempoRestante: TLabel;
    ProgressBarTempo: TProgressBar;
    BtnCancelar: TBitBtn;
    TimerContagem: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure TimerContagemTimer(Sender: TObject);
    procedure BtnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FSegundosRestantes: Integer;
    FTempoLimiteSegundos: Integer;
    FCanceladoPeloUsuario: Boolean;
    FTempoEsgotado: Boolean;
    procedure AtualizarDisplayTempo;
  public
    property CanceladoPeloUsuario: Boolean read FCanceladoPeloUsuario;
    property TempoEsgotado: Boolean read FTempoEsgotado;
    
    // M√©todo para atualiz]r a mensagem na tela externamente (ex: "Insira a senha...", "Processando...")
    procedure AtualizarMensagem(const NovaMensagem: string);
  end;

var
  FormSplashCartao: TFormSplashCartao;

implementation

{$R *.dfm}

procedure TFormSplashCartao.FormCreate(Sender: TObject);
begin
  // Configura√ß√µes visuais de janela Splash / Notifica√ß√£o
  BorderStyle := bsNone;
  Position := poScreenCenter;
  FormStyle := fsStayOnTop;

  // 20 minutos = 20 * 60 = 1200 segundos
  FTempoLimiteSegundos := 20 * 60;
  FSegundosRestantes := FTempoLimiteSegundos;

  FCanceladoPeloUsuario := False;
  FTempoEsgotado := False;

  ProgressBarTempo.Min := 0;
  ProgressBarTempo.Max := FTempoLimiteSegundos;
  ProgressBarTempo.Position := FTempoLimiteSegundos;

  TimerContagem.Interval := 1000; // 1 segundo
  TimerContagem.Enabled := False;
end;

procedure TFormSplashCartao.FormShow(Sender: TObject);
begin
  AtualizarDisplayTempo;
  TimerContagem.Enabled := True;
end;

procedure TFormSplashCartao.AtualizarDisplayTempo;
var
  Minutos, Segundos: Integer;
begin
  Minutos := FSegundosRestantes div 60;
  Segundos := FSegundosRestantes mod 60;

  LblTempoRestante.Caption := Format('Tempo restante: %.2d:%.2d', [Minutos, Segundos]);
  ProgressBarTempo.Position := FSegundosRestantes;
end;

procedure TFormSplashCartao.TimerContagemTimer(Sender: TObject);
begin
  Dec(FSegundosRestantes);
  AtualizarDisplayTempo;

  // Verifica se atingiu o limite de 20 minutos
  if FSegundosRestantes <= 0 then
  begin
    TimerContagem.Enabled := False;
    FTempoEsgotado := True;
    ModalResult := mrAbort; // Fecha o form sinalizando timeout
  end;
end;

procedure TFormSplashCartao.BtnCancelarClick(Sender: TObject);
begin
if MessageBox(
     Self.Handle, 
     'Deseja realmente cancelar a operaÁ„o no cart„o?', 
     PChar(Application.Title), 
     MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2
   ) = IDYES then
  begin
    TimerContagem.Enabled := False;
    FCanceladoPeloUsuario := True;
    ModalResult := mrCancel;
  end;
end;

procedure TFormSplashCartao.AtualizarMensagem(const NovaMensagem: string);
begin
  LblStatus.Caption := NovaMensagem;
  Application.ProcessMessages;
end;

end.