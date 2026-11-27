{*******************************************************}
{                                                       }
{             Delphi REST Client Framework              }
{                                                       }
{ Copyright(c) 2013-2020 Embarcadero Technologies, Inc. }
{              All rights reserved                      }
{                                                       }
{*******************************************************}
program RESTDebugger;

uses
  FMX.Forms,
  ufrmRestDebugger in 'ufrmRestDebugger.pas' {frmRestDebugger},
  ufrmRequestParams in 'src\ufrmRequestParams.pas' {frmRequestParams},
  provider.Types in 'src\providers\provider.Types.pas',
  provider.MRUList in 'src\providers\provider.MRUList.pas',
  ufrmWait in 'src\ufrmWait.pas' {frmWait},
  ufrmoauth2 in 'src\ufrmoauth2.pas' {frm_OAuth2},
  provider.OSUtils in 'src\providers\provider.OSUtils.pas',
  ufrmoauth1 in 'src\ufrmoauth1.pas' {frm_OAuth1},
  uComponentToClipboard in 'src\providers\uComponentToClipboard.pas',
  provider.SettingsList in 'src\providers\provider.SettingsList.pas',
  provider.Consts in 'src\providers\provider.Consts.pas',
  untLog in 'src\providers\untLog.pas',
  provider.AspJson in 'src\providers\provider.AspJson.pas',
  ufrmListaAPIs in 'src\ufrmListaAPIs.pas' {frmListaAPIs},
  controller.MainForm in 'src\controllers\controller.MainForm.pas',
  controller.UI in 'src\controllers\controller.UI.pas',
  controller.Settings in 'src\controllers\controller.Settings.pas',
  controller.RESTRequest in 'src\controllers\controller.RESTRequest.pas',
  udmRESTDebugger in 'src\dao\udmRESTDebugger.pas' {dmRestDebugger: TDataModule},
  System.SysUtils {dmRestDebugger: TDataModule},
  controller.Historico in 'src\controllers\controller.Historico.pas';

{$R *.res}

begin
  TLog.MyLogTemp(EmptyStr, nil, 0, False, TCriticalLog.tlINFO);
  TLog.MyLogTemp(EmptyStr, nil, 0, False, TCriticalLog.tlINFO);
  TLog.MyLogTemp('***********************************************', nil, 0, False, TCriticalLog.tlINFO);
  TLog.MyLogTemp('Inicializa��o do REST Debugger', nil, 0, False, TCriticalLog.tlINFO);

  Application.Initialize;

  Application.OnException := tLog.MyException;
  Application.CreateForm(TfrmRestDebugger, frmRestDebugger);
  Application.CreateForm(TdmRestDebugger, dmRestDebugger);
  Application.Run;
end.
