unit CalculadoraDeMedia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    edtNota1: TEdit;
    lblNota1: TLabel;
    edtNota2: TEdit;
    lblNota2: TLabel;
    edtNota3: TEdit;
    lblNota3: TLabel;
    lblMedia: TLabel;
    btnCalcular: TButton;
    lblResultado: TLabel;
    lblMediaResultado: TLabel;
    btnLimpar: TButton;
    procedure btnCalcularClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    function ValidarNota(Edit: TEdit; const NomeCampo: string;
      out Valor: Double): Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormKeyPress(Sender: TObject; var Key: Char);
begin
  // Permite Backspace
  if Key = #8 then Exit;

  // Permite números de 0 a 9
  if CharInSet(Key, ['0'..'9']) then Exit;

  // Permite vírgula OU ponto como separador decimal
  if (Key = ',') or (Key = '.') then
  begin
    Key := FormatSettings.DecimalSeparator; // normaliza para o separador do Windows
    Exit;
  end;

  // Bloqueia todo o resto
  Key := #0;
end;

procedure TForm1.btnCalcularClick(Sender: TObject);
var
  n1, n2, n3, media: Double;
begin
  //VALIDA A NOTA 1
  if not TryStrToFloat(edtNota1.Text, n1) then
  begin
    ShowMessage('Digite um número válido entre 0 e 10 na Nota 1');
    edtNota1.SetFocus;
    Exit;
  end;

  //VALIDA A NOTA 2
  if not TryStrToFloat(edtNota2.Text, n2) then
  begin
    ShowMessage('Digite um número válido entre 0 e 10 na Nota 2');
    edtNota2.SetFocus;
    Exit;
  end;

  //VALIDA A NOTA 3
  if not TryStrToFloat(edtNota3.Text, n3) then
  begin
    ShowMessage('Digite um número válido entre 0 e 10 na Nota 3');
    edtNota3.SetFocus;
    Exit;
  end;

  if (n1 < 0) or (n1 > 10) or
     (n2 < 0) or (n2 > 10) or
     (n3 < 0) or (n3 > 10) then
  begin
    ShowMessage('Todas as notas devem estar entre 0 e 10.');
    Exit;
  end;

  //CÁLCULA A MÉDIA
  media := (n1 + n2 + n3) / 3;

  lblMediaResultado.Caption := FormatFloat('0.0', media);
  lblMediaResultado.Font.Style := [fsBold];

  if media >= 7.0 then
  begin
    lblResultado.Caption := 'Aprovado';
    lblResultado.Font.Color := RGB(0,128,0);
    lblResultado.Font.Style := [fsBold];
  end
  else if media >= 5.0 then
  begin
    lblResultado.Caption := 'Recuperação';
    lblResultado.Font.Color := RGB(255,165,0);
    lblResultado.Font.Style := [fsBold];
  end
  else
  begin
    lblResultado.Caption := 'Reprovado';
    lblResultado.Font.Color := RGB(255,0,0);
    lblResultado.Font.Style := [fsBold];
  end;
end;

//BOTÃO PARA LIMPAR OS CAMPOS
procedure TForm1.btnLimparClick(Sender: TObject);
begin
  edtNota1.Clear;
  edtNota2.Clear;
  edtNota3.Clear;

  lblMediaResultado.Caption := '';
  lblResultado.Caption := '';

  edtNota1.SetFocus; //RETORNA O CURSOR PARA A PRIMEIRA NOTA
end;

//RECURSO PARA VERIFICAR SE O CAMPO ESTÁ VAZIO
//SE ESTIVER O USUÁRIO RETORNA AO CAMPO ATÉ PREENCHER
function TForm1.ValidarNota(Edit: TEdit; const NomeCampo: string; out Valor: Double): Boolean;
begin
  Result := False;

  //VERIFICA SE ESTÁ VAZIO
  if Trim(Edit.Text) = '' then
  begin
    ShowMessage('Preencha o campo ' + NomeCampo);
    Edit.SetFocus;
    Exit;
  end;

  //TENTAR CONVERTER EM NÚMERO
  if not TryStrToFloat(Edit.Text, Valor) then
  begin
    ShowMessage('Digite apenas números no campo ' + NomeCampo);
    Edit.SetFocus;
    Exit;
  end;

  //VERIFICA A FAIXA
  if (Valor < 0) or (Valor > 10) then
  begin
    ShowMessage(NomeCampo + ' deve estar entre 0 e 10');
    Edit.SetFocus;
    Exit;
  end;

  Result := True;
end;

end.
