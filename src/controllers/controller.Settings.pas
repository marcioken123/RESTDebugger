unit controller.Settings;

interface

procedure DoLoadRequestSettings;
procedure DoSaveRequestSettings;
procedure LoadProxySettings(const AFilename: string);
procedure SaveProxySettings(const AFilename: string);

implementation

uses
  controller.MainForm,
  ufrmRestDebugger,
  untLog,
  System.IniFiles,
  provider.Types,
  provider.Consts,
  System.SysUtils,
  System.IOUtils,
  provider.MRUList,
  provider.SettingsList,
  Winapi.Windows;

procedure DoLoadRequestSettings;
begin
  try
    if frmRestDebugger.dlg_LoadRequestSettings.Execute then
    begin
      frmRestDebugger.FRESTParams.LoadFromFile(frmRestDebugger.dlg_LoadRequestSettings.FileName);
      frmRestDebugger.DoPushRequestParamsToControls;
    end;

    TLog.MyLog('Lista de URLs carregada com sucesso ' + frmRestDebugger.dlg_LoadRequestSettings.FileName, nil, 0, false);
  finally
    frmRestDebugger.dlg_LoadRequestSettings.InitialDir := '';
    frmRestDebugger.dlg_SaveRequestSettings.InitialDir := '';
  end;
end;

procedure DoSaveRequestSettings;
begin
  try
    frmRestDebugger.DoFetchRequestParamsFromControls;
    if frmRestDebugger.dlg_SaveRequestSettings.Execute then
    begin
      frmRestDebugger.FRESTParams.SaveToFile(frmRestDebugger.dlg_SaveRequestSettings.FileName);
      TLog.MyLog('Lista de URLs salva com sucesso ' + frmRestDebugger.dlg_SaveRequestSettings.FileName, nil, 0, false);
    end;
  finally
    frmRestDebugger.dlg_LoadRequestSettings.InitialDir := '';
    frmRestDebugger.dlg_SaveRequestSettings.InitialDir := '';
  end;
end;

procedure LoadProxySettings(const AFilename: string);
var
  LINI: TMemIniFile;
begin
  LINI := TMemIniFile.Create(AFilename);
  try
    frmRestDebugger.cbProxy.IsChecked    := LINI.ReadBool    ('proxy'           , 'enabled', false);
    frmRestDebugger.edt_ProxyServer.Text := LINI.ReadString  ('proxy'           , 'server'     , '');
    frmRestDebugger.edt_ProxyPort.Value  := LINI.ReadInteger ('proxy'           , 'port'       , 0);
    frmRestDebugger.edt_ProxyUser.Text   := SimpleDecryptStr (LINI.ReadString('proxy', 'username', SimpleEncryptStr('', AUTH_CRYPTO_VALUE)), AUTH_CRYPTO_VALUE);
    frmRestDebugger.edt_ProxyPass.Text   := SimpleDecryptStr (LINI.ReadString('proxy', 'password', SimpleEncryptStr('', AUTH_CRYPTO_VALUE)), AUTH_CRYPTO_VALUE);

    DefaultStorageFolder := LINI.ReadString  ('FileInformation' , 'DefaultStorageFolder', IncludeTrailingPathDelimiter(System.IOUtils.TPath.GetDocumentsPath) + 'RESTDebugger' + PathDelim);

    //DefaultStorageFolder := IncludeTrailingPathDelimiter(System.IOUtils.TPath.GetDocumentsPath) + 'RESTDebugger' + PathDelim;

    if not TDirectory.Exists(DefaultStorageFolder) then
      TDirectory.CreateDirectory(DefaultStorageFolder);

    MRUDBFILE            := LINI.ReadString  ('FileInformation' , 'MruDbFile'           , MRUDBFILE);
    SETTINGSDBFILE       := LINI.ReadString  ('FileInformation' , 'SettingsDbFile'      , SETTINGSDBFILE);
    PROXYDBFILE          := LINI.ReadString  ('FileInformation' , 'ProxyDbFile'         , PROXYDBFILE);

    frmRestDebugger.cbTimeout.IsChecked  := LINI.ReadBool    ('timeout', 'enabled', True);
    frmRestDebugger.edt_Timeout.Value    := LINI.ReadInteger ('timeout', 'value', 30000);
  finally
    FreeAndNil(LINI);
  end;

  frmRestDebugger.cbProxyChange(nil);
  frmRestDebugger.cbTimeoutChange(nil);
end;

procedure SaveProxySettings(const AFilename: string);
var
  LINI: TMemIniFile;
begin
  TLog.MyLogTemp('Carregando arquivo de configura��o: ' + AFilename, nil, 0, False, TCriticalLog.tlINFO);

  LINI := TMemIniFile.Create(AFilename);
  try
    LINI.WriteBool    ('proxy'           , 'enabled'             , frmRestDebugger.cbProxy.IsChecked);
    LINI.WriteString  ('proxy'           , 'server'              , frmRestDebugger.edt_ProxyServer.Text);
    LINI.WriteInteger ('proxy'           , 'port'                , Trunc(frmRestDebugger.edt_ProxyPort.Value));
    LINI.WriteString  ('proxy'           , 'username'            , SimpleEncryptStr(frmRestDebugger.edt_ProxyUser.Text, AUTH_CRYPTO_VALUE));
    LINI.WriteString  ('proxy'           , 'password'            , SimpleEncryptStr(frmRestDebugger.edt_ProxyPass.Text, AUTH_CRYPTO_VALUE));

    LINI.WriteBool    ('timeout'         , 'enabled'             , frmRestDebugger.cbTimeout.IsChecked);
    LINI.WriteInteger ('timeout'         , 'value'               , Trunc(frmRestDebugger.edt_Timeout.Value));

    LINI.WriteString  ('FileInformation' , 'DefaultStorageFolder', DefaultStorageFolder);
    LINI.WriteString  ('FileInformation' , 'MruDbFile'           , MRUDBFILE);
    LINI.WriteString  ('FileInformation' , 'SettingsDbFile'      , SETTINGSDBFILE);
    LINI.WriteString  ('FileInformation' , 'ProxyDbFile'         , PROXYDBFILE);

    LINI.UpdateFile;

    CopyFile(pchar(AFilename), PChar(StringReplace(ParamStr(0), '.exe', '.ini', [])), False);
  finally
    FreeAndNil(LINI);
  end;
end;

end.
