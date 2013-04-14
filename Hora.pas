unit Hora;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls;

type
  TfrmTela = class(TForm)
    Label1: TLabel;
    Panel1: TPanel;
    lblTexto: TLabel;
    Timer1: TTimer;
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Panel1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTela: TfrmTela;
  vezes : integer;
implementation

{$R *.DFM}


procedure TfrmTela.Timer1Timer(Sender: TObject);
begin
     lbltexto.Left := lbltexto.Left - 10;
     if lbltexto.Left <= - lbltexto.Width then
     begin
        lbltexto.Left := frmtela.Width;
        vezes := vezes + 1;
     end;
     if vezes >= 3 then halt;
end;

procedure TfrmTela.FormCreate(Sender: TObject);
begin
     lbltexto.Left := frmtela.Width;
     case DayOfWeek(date) of
          1: halt;
          2:
            begin
                 label1.Caption := 'CADEIRAS DA FACULDADE DE HOJE SEGUNDA-FEIRA';
                 lbltexto.Caption := '1o. Tempo: ESTRUTURAS DE LINGUAGEM - 2o. Tempo: CONTRUÇÃO E ANÁLISE DE ALGORÍTIMO';
            end;
          3:
            begin
                 label1.Caption := 'CADEIRAS DA FACULDADE DE HOJE TERÇA-FEIRA';
                 lbltexto.Caption := '1o. Tempo: CONTRUÇÃO E ANÁLISE DE ALGORÍTIMO - 2o. Tempo: BANCO DE DADOS I';
            end;
          4:
            begin
                 label1.Caption := 'CADEIRAS DA FACULDADE DE HOJE QUARTA-FEIRA';
                 lbltexto.Caption := '1o. Tempo: BANCO DE DADOS I';
            end;
          5:
            begin
                 label1.Caption := 'CADEIRAS DA FACULDADE DE HOJE QUINTA-FEIRA';
                 lbltexto.Caption := '2o. Tempo: ESTRUTURAS DE LINGUAGEM';
            end;
          6:
            begin
                 label1.Caption := 'CADEIRAS DA FACULDADE DE HOJE SEXTA-FEIRA';
                 lbltexto.Caption := 'NÃO TEM AULA';
            end;
          7: halt;
     end;
end;

procedure TfrmTela.Panel1DblClick(Sender: TObject);
begin
     halt;
end;

end.
