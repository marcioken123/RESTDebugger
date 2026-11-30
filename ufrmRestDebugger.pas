{*******************************************************}
{                                                       }
{             Delphi REST Client Framework              }
{                                                       }
{ Copyright(c) 2013-2020 Embarcadero Technologies, Inc. }
{              All rights reserved                      }
{                                                       }
{*******************************************************}
unit ufrmRestDebugger;


interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Rtti, System.Classes, System.Variants, System.IniFiles,
  System.JSON, FMX.Types, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.ComboEdit, FMX.NumberBox, FMX.StdCtrls,
  FMX.Objects, FMX.Edit, FMX.ListBox, FMX.Layouts, FMX.Memo, FMX.TabControl, FMX.Grid, FMX.Bind.DBEngExt, FMX.Bind.Grid,
  REST.Authenticator.OAuth, REST.Authenticator.Basic, REST.Authenticator.Simple, REST.Response.Adapter, REST.Client,
  REST.Consts, REST.Types, Data.DB, //Data.DBJson, Data.Bind.EngExt, System.Bindings.Outputs, FMX.Bind.Editors, Data.Bind.Components,
  Data.Bind.Grid, Data.Bind.DBScope, System.Generics.Collections, ufrmWait, Data.Bind.ObjectScope, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, //FireDAC.Phys.Intf, FireDAC.DApt.Intftype, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Comp.DataSet, FireDAC.Comp.Client, FMX.EditBox, FMX.Controls.Presentation,
  System.Net.URLClient, FMX.ScrollBox, FMX.Grid.Style, FMX.Memo.Types, Winapi.Messages, Winapi.ShellAPI, FMX.Platform,
  WinApi.Windows, FMX.Platform.Win, FMX.Menus, FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.Bind.EngExt,
  System.Bindings.Outputs, Fmx.Bind.Editors, FireDAC.Stan.Param, Data.Bind.Components, provider.Types, provider.MRUList,
  provider.SettingsList;

type
  TfrmRestDebugger = class(TForm)
    pnl_Header: TLayout;
    lbl_MainTitle: TLabel;
    img_Logo: TImage;
    gb_Request: TGroupBox;
    gb_Response: TGroupBox;
    Splitter1: TSplitter;
    tc_Response: TTabControl;
    ti_Response_Headers: TTabItem;
    ti_Response_Body: TTabItem;
    rect_header: TRectangle;
    memo_ResponseHeader: TMemo;
    memo_ResponseBody: TMemo;
    lbl_LastRequestStats: TLabel;
    dlg_LoadRequestSettings: TOpenDialog;
    dlg_SaveRequestSettings: TSaveDialog;
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    RESTResponseDataSetAdapter: TRESTResponseDataSetAdapter;
    SimpleAuthenticator: TSimpleAuthenticator;
    HTTPBasicAuthenticator: THTTPBasicAuthenticator;
    OAuth1Authenticator: TOAuth1Authenticator;
    OAuth2Authenticator: TOAuth2Authenticator;
    ti_Response_TableView: TTabItem;
    StringGrid1: TGrid;
    BindSourceRESTResponse: TBindSourceDB;
    BindingsList1: TBindingsList;
    StatusBar: TStatusBar;
    lbl_ProxyState: TLabel;
    BindSourceDB1: TBindSourceDB;
    layout_Request: TLayout;
    lbl_LastRequestURL: TLabel;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    ToolBar1: TToolBar;
    LabelJson: TLabel;
    LabelRootElement: TLabel;
    ButtonRootElement: TButton;
    EditRootElement: TClearingEdit;
    Label15: TLabel;
    tc_Request: TTabControl;
    ti_Request_Basic: TTabItem;
    cmb_RequestMethod: TComboBox;
    lbl_RequestMethodCaption: TLabel;
    memo_RequestBody: TMemo;
    cmb_RequestURL: TComboEdit;
    lbl_RequestBodyCaption: TLabel;
    lbl_BaseURLCaption: TLabel;
    btn_ClearMRUList: TButton;
    edt_ContentType: TComboEdit;
    Label16: TLabel;
    ti_Request_Advanced: TTabItem;
    lb_CustomParameters: TListBox;
    btn_AddCustomParameter: TButton;
    btn_EditCustomParameter: TButton;
    btn_DeleteCustomParameter: TButton;
    edt_Resource: TEdit;
    Label10: TLabel;
    lbl_CustomHeadersCaption: TLabel;
    ti_Request_Auth: TTabItem;
    cmb_AuthMethod: TComboBox;
    Label5: TLabel;
    edt_AuthPassword: TEdit;
    Label4: TLabel;
    edt_AuthUsername: TEdit;
    Label1: TLabel;
    edt_AuthClientID: TEdit;
    Label2: TLabel;
    edt_AuthAccessToken: TEdit;
    Label3: TLabel;
    edt_AuthRequestToken: TEdit;
    Label6: TLabel;
    edt_AuthClientSecret: TEdit;
    Label7: TLabel;
    edt_AuthPasswordKey: TEdit;
    Label8: TLabel;
    edt_AuthUsernameKey: TEdit;
    Label9: TLabel;
    Connection: TTabItem;
    edt_ProxyServer: TEdit;
    lbl_ProxyServer: TLabel;
    edt_ProxyUser: TEdit;
    Label11: TLabel;
    edt_ProxyPass: TEdit;
    Label12: TLabel;
    cbProxy: TCheckBox;
    edt_ProxyPort: TNumberBox;
    Label13: TLabel;
    btn_OAuthAssistant: TButton;
    fmtHistorico: TFDMemTable;
    ToolBar2: TToolBar;
    LabelJSONTab: TLabel;
    LabelRootElementTab: TLabel;
    ButtonRootElementTab: TButton;
    EditRootElementTab: TClearingEdit;
    Layout1: TLayout;
    Layout2: TLayout;
    Layout3: TLayout;
    cbTimeout: TCheckBox;
    edt_Timeout: TNumberBox;
    Label17: TLabel;
    cb_NestedFields: TCheckBox;
    Label14: TLabel;
    cb_ViewAs: TComboBox;
    PopupMenu1: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    Panel1: TPanel;
    btn_CopyToClipboard: TButton;
    btn_SaveRequest: TButton;
    btn_Newrequest: TButton;
    btn_LoadRequest: TButton;
    btn_ExecuteRequest: TButton;
    Rectangle2: TRectangle;
    edt_Tentativas: TNumberBox;
    edt_Intervalo: TNumberBox;
    Label18: TLabel;
    Label19: TLabel;
    StyleBook1: TStyleBook;
    MainMenu1: TMainMenu;
    MenuItem3: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem6: TMenuItem;
    layout_historico: TLayout;
    fmtHistoricoID: TAutoIncField;
    fmtHistoricoDATAHORA: TDateTimeField;
    FDMemTable1: TFDMemTable;
    fmtHistoricoID_REQUEST: TIntegerField;
    GridHistorico: TGrid;
    LinkGridToDataSourceBindSourceDB12: TLinkGridToDataSource;
    fmtHistoricoSTATUSCODE: TIntegerField;
    fmtHistoricoRESPONSE: TStringField;
    fmtHistoricoHEADER: TStringField;
    Rectangle1: TRectangle;
    cbFiltroData: TComboBox;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    procedure cbFiltroDataChange(Sender: TObject);
    procedure fmtHistoricoFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure btn_ExecuteRequestClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_LoadRequestClick(Sender: TObject);
    procedure btn_SaveRequestClick(Sender: TObject);
    procedure btn_EditCustomParameterClick(Sender: TObject);
    procedure lb_CustomParametersDblClick(Sender: TObject);
    procedure btn_AddCustomParameterClick(Sender: TObject);
    procedure btn_DeleteCustomParameterClick(Sender: TObject);
    procedure cmb_AuthMethodChange(Sender: TObject);
    procedure cmb_RequestMethodChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tc_RequestChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btn_NewrequestClick(Sender: TObject);
    procedure btn_ClearMRUListClick(Sender: TObject);
    procedure ButtonRootElementClick(Sender: TObject);
    procedure cmb_RequestURLClosePopup(Sender: TObject);
    procedure edt_ResourceExit(Sender: TObject);
    procedure btn_OAuthAssistantClick(Sender: TObject);
    procedure lbl_BaseURLCaptionClick(Sender: TObject);
    procedure cmb_RequestURLChange(Sender: TObject);
    procedure EditRootElementChangeTracking(Sender: TObject);
    procedure EditRootElementTabChangeTracking(Sender: TObject);
    procedure EditRootElementTabKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
    procedure EditRootElementKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
    procedure ti_Response_BodyClick(Sender: TObject);
    procedure ti_Response_TableViewClick(Sender: TObject);
    procedure StringGrid1HeaderClick(Column: TColumn);
    procedure btn_CopyToClipboardClick(Sender: TObject);
    procedure RESTResponseDataSetAdapterBeforeOpenDataSet(Sender: TObject);
    procedure RESTClientValidateCertificate(const Sender: TObject; const ARequest: TURLRequest; const Certificate: TCertificate;
      var Accepted: Boolean);
    procedure RESTClientNeedClientCertificate(const Sender: TObject; const ARequest: TURLRequest;
      const ACertificateList: TCertificateList; var AnIndex: Integer);
    procedure cmb_RequestURLKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
    procedure cbProxyChange(Sender: TObject);
    procedure cbTimeoutChange(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tc_ResponseChange(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
    procedure MenuItem7Click(Sender: TObject);
  public
    { Private declarations }
    TrayWnd: HWND;
    TrayIconData: TNotifyIconData;
    TrayIconAdded: Boolean;

    FMRUList: TMRUList;
    FSettingsList: TSettingsList;
    FRESTParams: provider.Types.TRESTRequestParams;
    FProxyINI: string;
    FCurrentRootElement: string;

    FPopupClosed : boolean;

    procedure TrayWndProc(var Message: TMessage);

    { Public declarations }
    procedure KeyDown(var Key: Word; var KeyChar: Char; Shift: TShiftState); override;
  end;

var
  frmRestDebugger: TfrmRestDebugger;

implementation

uses
  controller.MainForm,
  controller.Historico,
{$IFDEF MSWINDOWS}
  System.Net.HttpClient.Win,
{$ENDIF}
  System.UIConsts,
  uComponentToClipboard,
  untLog,
  provider.Consts,
  controller.Settings,
  controller.RESTRequest,
  ufrmListaAPIs;

{$R *.fmx}

procedure TfrmRestDebugger.btn_AddCustomParameterClick(Sender: TObject);
begin
  DoAddCustomParameter;
end;

procedure TfrmRestDebugger.btn_ClearMRUListClick(Sender: TObject);
begin
  DoClearMRUList;
end;

procedure TfrmRestDebugger.btn_CopyToClipboardClick(Sender: TObject);
var
  LList: TList<TComponent>;
  LNames: string;
  LComponent: TComponent;
  LDataSetActive: Boolean;
begin
  RESTClient.ResetToDefaults;
  DoFetchRequestParamsFromControls;
  ConfigureHTTPConnection;

  LDataSetActive := False;
  LList := TList<TComponent>.Create;
  RESTClient.OnValidateCertificate := nil;
  RESTClient.OnNeedClientCertificate := nil;
  try
    LList.AddRange([RESTClient, RESTRequest, RESTResponse]);
    if Self.tc_Response.ActiveTab = ti_Response_TableView then
    begin
      LDataSetActive := RESTResponseDataSetAdapter.Active;
      SaveGridColumnWidths;
      RESTResponseDataSetAdapter.Active := False;
      FDMemTable1.StoreDefs := False; // don't copy field defs to clipboard
      LList.AddRange([RESTResponseDataSetAdapter, FDMemTable1]);
    end;

    RESTRequest.ResetToDefaults;
    RESTResponse.ResetToDefaults;
    UpdateComponentProperties(True);

    if RESTClient.Authenticator <> nil then
      LList.Add(RESTClient.Authenticator);

    StreamToClipboard(LList.ToArray);

    if LDataSetActive then
    begin
      RESTResponseDataSetAdapter.Active := True;
      RestoreGridColumnWidths;
    end;
    for LComponent in LList do
    begin
      if LNames <> EmptyStr then
        LNames := LNames + ', ';
      LNames := LNames + LComponent.ClassName;
    end;
    MessageDlg(Format(RSComponentsCopied, [LNames]), TMsgDlgType.mtInformation, [TMsgDlgBtn.mbOK], 0);
  finally
    RESTClient.OnValidateCertificate := RESTClientValidateCertificate;
    RESTClient.OnNeedClientCertificate := RESTClientNeedClientCertificate;
    LList.Free;
  end;
end;

procedure TfrmRestDebugger.btn_DeleteCustomParameterClick(Sender: TObject);
begin
  DoDeleteCustomParameter;
end;

procedure TfrmRestDebugger.btn_EditCustomParameterClick(Sender: TObject);
begin
  DoEditCustomParameter;
end;

procedure TfrmRestDebugger.btn_ExecuteRequestClick(Sender: TObject);
begin
  //TWait.Start;
  try
    TLog.MyLogTemp('Consumindo API ' + frmRestDebugger.RESTClient.BaseURL, nil, 0, False, TCriticalLog.tlINFO);

    TWait.Start;
    frmRestDebugger.RESTClient.ResetToDefaults;
    frmRestDebugger.DoFetchRequestParamsFromControls;
    ConfigureHTTPConnection;

    // Fielddefs are recreated with every request. If FieldDefs already exist,
    // then RestResponseDatasetadpater will try to re-use them - which means that
    // we would end up with no-matching Responses and FieldDefs for different requests
    frmRestDebugger.SaveGridColumnWidths;
    frmRestDebugger.RESTResponseDataSetAdapter.FieldDefs.Clear;

    frmRestDebugger.RESTRequest.ResetToDefaults;
    frmRestDebugger.RESTResponse.ResetToDefaults;
    frmRestDebugger.UpdateComponentProperties(False);

    if Trim(frmRestDebugger.RESTClient.BaseURL) = EmptyStr then
    begin
      TWait.Done;
      MessageDlg(sRESTErrorEmptyURL, TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
      exit;
    end;

    frmRestDebugger.memo_ResponseHeader.Lines.Clear;
    frmRestDebugger.memo_ResponseBody.Lines.Clear;

    DoExecuteRequest(frmRestDebugger.RESTRequest);
  finally
    //TWait.Done;
  end;
end;

procedure TfrmRestDebugger.btn_LoadRequestClick(Sender: TObject);
begin
  DoLoadRequestSettings;
end;

procedure TfrmRestDebugger.btn_NewrequestClick(Sender: TObject);
begin
  DoClearRequest;
end;

procedure TfrmRestDebugger.btn_OAuthAssistantClick(Sender: TObject);
begin
  DoCallOAuthAssistant;
end;

procedure TfrmRestDebugger.btn_SaveRequestClick(Sender: TObject);
begin
  DoSaveRequestSettings;
end;

procedure TfrmRestDebugger.ButtonRootElementClick(Sender: TObject);
begin
  UpdateRootElement;
end;

procedure TfrmRestDebugger.cbProxyChange(Sender: TObject);
begin
  edt_ProxyServer.Enabled := cbProxy.IsChecked;
  edt_ProxyPort.Enabled := cbProxy.IsChecked;
  edt_ProxyUser.Enabled := cbProxy.IsChecked;
  edt_ProxyPass.Enabled := cbProxy.IsChecked;
end;

procedure TfrmRestDebugger.cbTimeoutChange(Sender: TObject);
begin
  edt_Timeout.Enabled := cbTimeout.IsChecked;
end;

procedure TfrmRestDebugger.cmb_AuthMethodChange(Sender: TObject);
begin
  DoUpdateAuthEditFields;
end;

procedure TfrmRestDebugger.cmb_RequestMethodChange(Sender: TObject);
var
  LMethod: TRESTRequestMethod;
begin
  if (cmb_RequestMethod.ItemIndex > -1) then
  begin
    LMethod := RESTRequestMethodFromString(cmb_RequestMethod.Items[cmb_RequestMethod.ItemIndex]);
    memo_RequestBody.Enabled := LMethod in [TRESTRequestMethod.rmPOST, TRESTRequestMethod.rmPUT];
  end
  else
    memo_RequestBody.Enabled := false;
end;

procedure TfrmRestDebugger.cmb_RequestURLChange(Sender: TObject);
var
  LItem: TRESTRequestParams;
begin
  if (FPopupClosed) then
  begin
    FPopupClosed:= FALSE;

    if (cmb_RequestURL.ItemIndex > -1) then
    begin
      LItem := (cmb_RequestURL.Items.Objects[cmb_RequestURL.ItemIndex] AS TRESTRequestParams);
      FRESTParams.Assign(LItem);

      DoPushRequestParamsToControls;
    end;
  end;
end;

procedure TfrmRestDebugger.cmb_RequestURLClosePopup(Sender: TObject);
begin
  FPopupClosed:= TRUE;

  /// this is not optimal, we have to invoke the onchange-event again
  cmb_RequestURLChange( Sender );
end;

procedure TfrmRestDebugger.cmb_RequestURLKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
begin
  if TComboEdit(Sender).Items.Count > 0 then
    if Key = vkReturn then
      btn_ExecuteRequestClick(nil);
end;

procedure TfrmRestDebugger.EditRootElementChangeTracking(Sender: TObject);
begin
  EditRootElementTab.Text := EditRootElement.Text;
end;

procedure TfrmRestDebugger.EditRootElementKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
begin
  if (KeyChar = #0) and (Key = 13) and (Shift = []) then
    UpdateRootElement;
end;

procedure TfrmRestDebugger.EditRootElementTabChangeTracking(Sender: TObject);
begin
  EditRootElement.Text := EditRootElementTab.Text;
end;

procedure TfrmRestDebugger.TrayWndProc(var Message: TMessage);
var
  P: TPoint;
begin
  if Message.MSG=WM_ICONTRAY then
  begin
     case Message.LParam of
       WM_RBUTTONDOWN:
       begin
         GetCursorPos(P);
         PopupMenu1.Popup(P.X,P.Y);
       end;
       WM_LBUTTONDOWN:
       begin
         Self.Show;
       end;
     else
       Message.Result:=DefWindowProc(TrayWnd, Message.MSG, Message.WParam, Message.LParam);
     end;
  end
  else
    Message.Result:=DefWindowProc(TrayWnd, Message.MSG, Message.WParam, Message.LParam);
end;

procedure TfrmRestDebugger.EditRootElementTabKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
begin
  if (KeyChar = #0) and (Key = 13) and (Shift = []) then
    UpdateRootElement;
end;

procedure TfrmRestDebugger.edt_ResourceExit(Sender: TObject);
begin
  DoFetchRequestParamsFromControls;
  //FRESTParams.CustomParams.FromString(EmptyStr, edt_Resource.Text);
  FRESTParams.CustomParams.CreateURLSegmentsFromString(edt_Resource.Text);
  DoPushRequestParamsToControls;
end;

procedure TfrmRestDebugger.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Hide;
  Action := TCloseAction.caNone;
end;

procedure TfrmRestDebugger.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := true;
end;

procedure TfrmRestDebugger.FormCreate(Sender: TObject);
begin
  TrayWnd := AllocateHWnd(TrayWndProc);
  with TrayIconData do
  begin
    cbSize := SizeOf();
    Wnd    := TrayWnd; // was before Wnd:= FmxHandleToHWND(self.Handle);
    uID    := 0;
    uFlags := NIF_MESSAGE + NIF_ICON + NIF_TIP;
    uCallbackMessage:= WM_ICONTRAY;
    hIcon  := GetClassLong(FmxHandleToHWND(self.Handle), GCL_HICONSM);
    szTip  := 'Hearthspinner';
  end;

  if not TrayIconAdded then
    TrayIconAdded := Shell_NotifyIcon(NIM_ADD, @TrayIconData);
  /// init the form
  tc_Request.ActiveTab  := ti_Request_Basic;
  tc_Response.ActiveTab := ti_Response_Headers;

  InitRequestMethodCombo;
  InitAuthMethodCombo;
  DoResetControls;

  FPopupClosed := False;

  DefaultStorageFolder := ExtractFilePath(ParamStr(0));

  dlg_LoadRequestSettings.InitialDir := DefaultStorageFolder;
  dlg_SaveRequestSettings.InitialDir := DefaultStorageFolder;

//  TWait.Start;

//  TThread.CreateAnonymousThread(
//  procedure
//  begin
    try
      FRESTParams := TRESTRequestParams.Create;
      FMRUList := TMRUList.Create(DefaultStorageFolder + MRUDBFILE);
      FSettingsList := TSettingsList.Create(DefaultStorageFolder + SETTINGSDBFILE);
      FSettingsList.LoadFromFile;

      FProxyINI := DefaultStorageFolder + PROXYDBFILE;
      LoadProxySettings(FProxyINI);
    finally
//      TThread.Synchronize(nil,
//      procedure
//      begin
        DoUpdateMRUList;
        DoPushRequestParamsToControls;
//        TWait.Done;
//      end);
    end;
//  end).Start;
  fmtHistorico.CreateDataSet;

  CarregarHistorico;
  cbFiltroDataChange(Self);
end;

procedure TfrmRestDebugger.FormDestroy(Sender: TObject);
begin
  if TrayIconAdded then
    Shell_NotifyIcon(NIM_DELETE, @TrayIconData);

  DeallocateHWnd(TrayWnd);

  SaveProxySettings(FProxyINI);
  FSettingsList.SaveToFile;

  FreeAndNil(FRESTParams);
  FreeAndNil(FMRUList);
  FreeAndNil(FSettingsList);
end;

procedure TfrmRestDebugger.FormHide(Sender: TObject);
var
  appHandle: HWND;
  pid, current_pid: DWORD;
  name: String;
begin
  name := ChangeFileExt(ExtractFileName(ParamStr(0)), EmptyStr);

  appHandle := 0;
  pid := 0;
  current_pid := GetCurrentProcessId();
  repeat
  begin
    //appHandle := FindWindowExA(0, appHandle, 'TFMAppClass', nil);
    appHandle := FindWindowExA(0, appHandle, 'TFMAppClass', PAnsiChar(AnsiString(name)));
    if (appHandle>0) then
    begin
      GetWindowThreadProcessId(appHandle, pid);
      if (current_pid = pid) then break;
    end;
  end
  until (appHandle>0);

  //SetParent(FmxHandleToHWND(Handle), nil);
  ShowWindow(appHandle, SW_HIDE);
  Shell_NotifyIcon(NIM_ADD, @TrayIconData);
end;

procedure TfrmRestDebugger.FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char; Shift: TShiftState);
begin
  if (Key = VK_DELETE) and (GridHistorico.IsFocused) then
    if MessageBox(0, 'Deseja realmente apagar o registro?', PChar(Self.Caption), MB_YESNO) = mrYes then
    begin
      fmtHistorico.Delete;
      SalvarHistorico;
    end;
end;

procedure TfrmRestDebugger.FormShow(Sender: TObject);
var
  appHandle: HWND;
  pid, current_pid: DWORD;
  name: String;
begin
  //ShowWindow(FindWindowA('TFMAppClass', nil), SW_HIDE);

  name := ChangeFileExt(ExtractFileName(ParamStr(0)), EmptyStr);

  appHandle := 0;
  pid := 0;
  current_pid := GetCurrentProcessId();
  repeat
  begin
    //appHandle := FindWindowExA(0, appHandle, 'TFMAppClass', nil);
    appHandle := FindWindowExA(0, appHandle, 'TFMAppClass', PAnsiChar(AnsiString(name)));
    if (appHandle>0) then
    begin
      GetWindowThreadProcessId(appHandle, pid);
      if (current_pid = pid) then break;
    end;
  end
  until (appHandle>0);

  //SetParent(FmxHandleToHWND(Handle), nil);
  ShowWindow(appHandle, SW_SHOW);
end;

procedure TfrmRestDebugger.KeyDown(var Key: Word; var KeyChar: Char; Shift: TShiftState);
begin
  if (Key = vkF9) then
  begin
    Key := 0;
    DoExecuteRequest(RESTRequest);
  end;

  inherited;
end;

procedure TfrmRestDebugger.lbl_BaseURLCaptionClick(Sender: TObject);
begin
  DoFetchRequestParamsFromControls;
  DoAddToMRUList(FRESTParams);
end;

procedure TfrmRestDebugger.lb_CustomParametersDblClick(Sender: TObject);
begin
  DoEditCustomParameter;
end;

procedure TfrmRestDebugger.MenuItem1Click(Sender: TObject);
begin
  Self.Show;
end;

procedure TfrmRestDebugger.MenuItem2Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmRestDebugger.MenuItem5Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmRestDebugger.MenuItem7Click(Sender: TObject);
begin
  try
    Application.CreateForm(TfrmListaAPIs, frmListaAPIs);
    frmListaAPIs.ShowModal;
  finally
     frmListaAPIs.Free;
  end;
end;

procedure TfrmRestDebugger.RESTClientNeedClientCertificate(const Sender: TObject;
  const ARequest: TURLRequest; const ACertificateList: TCertificateList;
  var AnIndex: Integer);
{$IFDEF MSWINDOWS}
var
  LCert: TCertificate;
  I: Integer;
{$ENDIF}
begin
{$IFDEF MSWINDOWS}
  if ShowSelectCertificateDialog(GetForegroundWindow(), Caption, RSSelectClientCertificate, LCert) then
    for I := 0 to ACertificateList.Count - 1 do
      if LCert.SerialNum = ACertificateList[I].SerialNum then
      begin
        AnIndex := I;
        Exit;
      end;
{$ENDIF}
end;

procedure TfrmRestDebugger.RESTClientValidateCertificate(const Sender: TObject;
  const ARequest: TURLRequest; const Certificate: TCertificate;
  var Accepted: Boolean);
begin
  if not Accepted then
    if MessageDlg(RSUnableToValidateCertifcate, TMsgDlgType.mtError, [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo], 0) = mrYes then
      Accepted := True;
end;

procedure TfrmRestDebugger.RESTResponseDataSetAdapterBeforeOpenDataSet(Sender: TObject);
begin
  FCurrentRootElement := RESTResponse.RootElement;
end;

procedure TfrmRestDebugger.StringGrid1HeaderClick(Column: TColumn);
var
  LPath: string;
begin
  if (Column <> nil) and (not Column.Header.StartsWith('TJSON')) then
  begin
    LPath := FCurrentRootElement;
    if RESTResponse.JSONValue is TJSONArray then
    begin
      if TJSONArray(RESTResponse.JSONValue).Count > 0 then
        LPath := LPath + '[0].' + Column.Header;
    end
    else
    begin
      if LPath <> EmptyStr then
        LPath := LPath + '.';
      LPath := LPath + Column.Header;
    end;
  end;
  if LPath <> EmptyStr then
    EditRootElementTab.Text := LPath;
end;

procedure TfrmRestDebugger.tc_RequestChange(Sender: TObject);
begin
  DoFetchRequestParamsFromControls;
end;

procedure TfrmRestDebugger.tc_ResponseChange(Sender: TObject);
begin
  TLog.MyLog('Mudando TAB' + tc_Response.ActiveTab.Name, nil, 0, false, TCriticalLog.tlINFO);
end;

procedure TfrmRestDebugger.ti_Response_BodyClick(Sender: TObject);
begin
  SynchEditCaret(EditRootElementTab, EditRootElement);
end;

procedure TfrmRestDebugger.ti_Response_TableViewClick(Sender: TObject);
begin
  SynchEditCaret(EditRootElement, EditRootElementTab);
end;

procedure TfrmRestDebugger.fmtHistoricoFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  if not DataSet.FieldByName('DATAHORA').IsNull then
    Accept := Trunc(DataSet.FieldByName('DATAHORA').AsDateTime) = Trunc(Now);
end;

procedure TfrmRestDebugger.cbFiltroDataChange(Sender: TObject);
begin
  if cbFiltroData.ItemIndex = 0 then
  begin
    fmtHistorico.OnFilterRecord := fmtHistoricoFilterRecord;
    fmtHistorico.Filtered := True;
  end
  else
  begin
    fmtHistorico.Filtered := False;
    fmtHistorico.OnFilterRecord := nil;
  end;
end;

end.
