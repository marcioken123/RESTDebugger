unit controller.UI;

interface

uses
  controller.MainForm,
  ufrmRestDebugger,
  provider.Types,
  System.JSON,
  REST.Client,
  provider.Consts;

procedure DoClearRequest;
procedure FillReponseContentMemo;
procedure ConfigureHTTPConnection;

implementation

uses
  System.Classes, System.SysUtils;

procedure DoClearRequest;
begin
  frmRestDebugger.EditRootElement.Text := EmptyStr;
  frmRestDebugger.FRESTParams.ResetToDefaults;
  frmRestDebugger.DoPushRequestParamsToControls;
end;

procedure FillReponseContentMemo;
begin
  // Json or not?
  TThread.Synchronize(nil, procedure
    procedure SetLabel(const AValue: string);
    begin
      frmRestDebugger.LabelJson.Text := AValue;
      frmRestDebugger.LabelJsonTab.Text := AValue;
    end;
  var
    LJson: TJSONValue;
    LIntf: IRESTResponseJSON;
    S: string;
  begin
    LJson := frmRestDebugger.RESTResponse.JSONValue;

    if Assigned(LJson) then
    begin
      // it's Json
      S := LJson.Format;
      if Length(S) > 200000 then
        S := Copy(S, 1, 200000) + ' ...';

      //memo_ResponseBody.Lines.Text := S;
      frmRestDebugger.memo_ResponseBody.Lines.Add(S);

      SetLabel(RSContentIsValidJSON);
    end
    else
    begin
      LIntf := frmRestDebugger.RESTREsponse;
      // pure text
      //memo_ResponseBody.Lines.Text := RESTResponse.Content;
      frmRestDebugger.memo_ResponseBody.Lines.Add(S);

      if LIntf.HasJSONResponse then
        SetLabel(RSInvalidRootElement)
      else
        SetLabel(RSContentIsNotJSON);
      // EditRootElement.Enabled := false;
      // ButtonRootElement.Enabled := false;
    end;

    frmRestDebugger.memo_ResponseBody.Repaint;
  end);
end;

procedure ConfigureHTTPConnection;
begin
  if frmRestDebugger.cbProxy.IsChecked then
  begin
    frmRestDebugger.RESTClient.ProxyServer   := frmRestDebugger.edt_ProxyServer.Text;
    frmRestDebugger.RESTClient.ProxyPort     := Trunc(frmRestDebugger.edt_ProxyPort.Value);
    frmRestDebugger.RESTClient.ProxyUsername := frmRestDebugger.edt_ProxyUser.Text;
    frmRestDebugger.RESTClient.ProxyPassword := frmRestDebugger.edt_ProxyPass.Text;
  end
  else
  begin
    frmRestDebugger.RESTClient.ProxyServer   := EmptyStr;
    frmRestDebugger.RESTClient.ProxyPort     := 0;
    frmRestDebugger.RESTClient.ProxyUsername := EmptyStr;
    frmRestDebugger.RESTClient.ProxyPassword := EmptyStr;
  end;

  if frmRestDebugger.cbTimeout.IsChecked then
    frmRestDebugger.RESTRequest.Timeout := Trunc(frmRestDebugger.edt_Timeout.Value)
  else
    frmRestDebugger.RESTRequest.Timeout := 0;
end;

end.
