unit controller.RESTRequest;

interface

uses
  REST.Client, FMX.Dialogs, System.UITypes,
  System.SysUtils, System.Classes, MMSystem,
  controller.MainForm;

procedure DoExecuteRequest(RESTRequest: tRESTRequest);

implementation

uses
  controller.Historico,
  untLog,
  ufrmWait,
  ufrmRestDebugger,
  FireDAC.Stan.Intf;

procedure DoExecuteRequest(RESTRequest: tRESTRequest);
begin
  TThread.CreateAnonymousThread(
  procedure
  var
    LCont: Integer;
  begin
    for LCont := 0 to Trunc(frmRestDebugger.edt_Tentativas.Value) do
    begin
      TThread.Synchronize(nil,
      procedure
      begin
        TLog.MyLogTemp('IntegracaoAPI (Enviando). ' +
                       'Tentativa: "' + IntToStr(1) + '" | ' +
                       'Url: "'       + frmRestDebugger.RESTClient.BaseURL + '" | ' +
                       'Metodo: "'    + frmRestDebugger.cmb_RequestMethod.Selected.Text + '"'+
                       'ConteudoEnviado: "' + frmRestDebugger.memo_RequestBody.Text + '"',
                       nil, 0, False, TCriticalLog.tlINFO);
      end);

      try
        try
          RESTRequest.Execute;

          TThread.Synchronize(nil,
          procedure
          begin
            TLog.MyLogTemp('IntegracaoAPI (Resultado Ok). ' +
                           'Tentativa: "'        + IntToStr(1) + '" | ' +
                           'Url: "'              + frmRestDebugger.cmb_RequestURL.Text       + '" | ' +
                           'Metodo: "'           + frmRestDebugger.cmb_RequestMethod.Selected.Text + '" | ' +
                           'ConteudoRecebido: "' + frmRestDebugger.memo_ResponseBody.Text    + '" | ' ,
                           //'HttpStatusCode: "'   + LStatusCode               + '" | ' +
                           //'TempoDecorrido: "'   + LTempoDecorrido.ToString  + '"',
                           nil, 0, False, TCriticalLog.tlINFO);
          end);
          //frmRestDebugger.DoDisplayHTTPResponse(RESTRequest, frmRestDebugger.RESTClient, frmRestDebugger.RESTResponse);

          /// add the current request to the MRU-list
          frmRestDebugger.DoAddToMRUList(frmRestDebugger.FRESTParams);
          frmRestDebugger.RestoreGridColumnWidths;
        except
//          on E: TRESTResponseDataSetAdapter.EJSONValueError do
//          begin
//            // Ignore
//          end;
//          on E: TRESTResponse.EJSONValueError do
//          begin
//            // Ignore
//          end;
          on E: Exception do
          begin
            TThread.Synchronize(nil,
            procedure
            begin
              frmRestDebugger.memo_ResponseBody.Text := E.Message;
              TWait.Done;
              frmRestDebugger.tc_Response.ActiveTab := frmRestDebugger.ti_Response_Body;
            end);
          end;
        end;
      finally
        TThread.Synchronize(nil,
        procedure
        begin
          PlaySound('notification', 0, SND_ASYNC);
          TWait.Done;
          frmRestDebugger.tc_Response.ActiveTab := frmRestDebugger.ti_Response_Body;
          frmRestDebugger.DoDisplayHTTPResponse(RESTRequest, frmRestDebugger.RESTClient, frmRestDebugger.RESTResponse);
          SalvarHistorico(frmRestDebugger.FRESTParams.Id,
                          frmRestDebugger.memo_ResponseHeader.Text,
                          frmRestDebugger.memo_ResponseBody.Text,
                          frmRestDebugger.RESTResponse.StatusCode);
       end);
      end;
    end;
  end).Start;
end;

end.
