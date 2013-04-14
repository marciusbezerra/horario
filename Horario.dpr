program Horario;

uses
  Forms,
  Hora in 'Hora.pas' {frmTela};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmTela, frmTela);
  Application.Run;
end.
