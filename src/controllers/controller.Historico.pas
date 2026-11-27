unit controller.Historico;

interface

function CarregarHistorico: Boolean;
function SalvarHistorico: Boolean; overload;
function SalvarHistorico(ID: Integer; Header, Response: string; StatusCode: Integer): Boolean; overload;

implementation

uses
  untLog,
  System.SysUtils,
  ufrmRestDebugger,
  FireDAC.Stan.Intf;

function CarregarHistorico: Boolean;
begin
  try
    try
      if FileExists(StringReplace(ParamStr(0), '.exe', '.history.log', [])) then
        frmRestDebugger.fmtHistorico.LoadFromFile(StringReplace(ParamStr(0), '.exe', '.history.log', []), sfJSON);

      TLog.MyLog('Hist�rico carregado com sucesso.', nil, 0, False, TCriticalLog.tlINFO);
    except
      on E: Exception do
        TLog.MyLog('Erro ao carregar hist�rico.' + E.Message, nil, 0, False, TCriticalLog.tlERROR);
    end;
  finally

  end;
end;

function SalvarHistorico: Boolean;
begin
  try
    try
      frmRestDebugger.fmtHistorico.SaveToFile(StringReplace(ParamStr(0), '.exe', '.history.log', []), sfJSON);

      TLog.MyLog('Hist�rico salvo com sucesso.', nil, 0, False, TCriticalLog.tlINFO);
    except
      on E: Exception do
        TLog.MyLog('Erro ao salvar hist�rico.' + E.Message, nil, 0, False, TCriticalLog.tlERROR);
    end;
  finally

  end;
end;

function SalvarHistorico(ID: Integer; Header, Response: string; StatusCode: Integer): Boolean;
begin
  try
    try
      if FileExists(StringReplace(ParamStr(0), '.exe', '.history.log', [])) then
        frmRestDebugger.fmtHistorico.LoadFromFile(StringReplace(ParamStr(0), '.exe', '.history.log', []), sfJSON);

      frmRestDebugger.fmtHistorico.Append;
      frmRestDebugger.fmtHistoricoDATAHORA.AsDateTime := Now;
      frmRestDebugger.fmtHistoricoID_REQUEST.AsInteger := ID;
      frmRestDebugger.fmtHistoricoHEADER.AsString := Header;
      frmRestDebugger.fmtHistoricoRESPONSE.AsString := Response;
      frmRestDebugger.fmtHistoricoSTATUSCODE.AsInteger := StatusCode;
      frmRestDebugger.fmtHistorico.Post;
      frmRestDebugger.fmtHistorico.SaveToFile(StringReplace(ParamStr(0), '.exe', '.history.log', []), sfJSON);

      TLog.MyLog('Hist�rico salvo com sucesso.', nil, 0, False, TCriticalLog.tlINFO);
    except
      on E: Exception do
        TLog.MyLog('Erro ao salvar hist�rico.' + E.Message, nil, 0, False, TCriticalLog.tlERROR);
    end;
  finally

  end;
end;

end.
