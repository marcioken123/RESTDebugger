{*******************************************************}
{                                                       }
{             Delphi REST Client Framework              }
{                                                       }
{ Copyright(c) 2013-2020 Embarcadero Technologies, Inc. }
{              All rights reserved                      }
{                                                       }
{*******************************************************}
unit provider.MRUList;

interface

uses
  provider.Types, Winapi.Windows;

var
  MRUDBFILE: string = 'mru.dat'; // do not localize
  MRUCAPACITY: Integer = 1000;

type
  TMRUList = class(TObject)
  private
    FItems: TRESTRequestParamsObjectList;
    FAutoSave: boolean;
    FFilename: string;
  public
    constructor Create(const AFilename: string = ''); overload;
    destructor Destroy; override;

    procedure Clear;

    procedure AddItem(AItem: TRESTRequestParams);
    function ContainsItem(const AURL: string): boolean;
    function RemoveItem(const AURL: string): boolean;

    procedure SaveToFile(const AFilename: string = '');
    procedure LoadFromFile(const AFilename: string = '');

    property AutoSave: boolean read FAutoSave write FAutoSave;
    property Items: TRESTRequestParamsObjectList read FItems;
  end;

implementation

uses
  System.JSON, System.SysUtils, System.Classes, untLog;

{ TMRUList }

constructor TMRUList.Create(const AFilename: string = '');
begin
  inherited Create;

//  with TStringList.Create do
//  begin
//    try
//      Clear;
//
//      if FileExists(AFilename) then
//        LoadFromFile(AFilename);
//
//      SaveToFile(AFilename, TEncoding.Unicode);
//    finally
//      Free;
//    end;
//  end;

  FFilename := AFilename;
  FAutoSave := (FFilename <> EmptyStr);

  FItems := TRESTRequestParamsObjectList.Create;
  FItems.OwnsObjects := True;

  if (FFilename <> EmptyStr) AND FileExists(FFilename) then
    LoadFromFile(FFilename);
end;

destructor TMRUList.Destroy;
begin
  Clear;
  FreeAndNIL(FItems);

  inherited;
end;

procedure TMRUList.Clear;
begin
  FItems.Clear;
end;

procedure TMRUList.AddItem(AItem: TRESTRequestParams);
var
  LItem: TRESTRequestParams;
begin
  Assert(Assigned(AItem));

  /// we do not want duplicates in the mru-list
  if ContainsItem(AItem.ToString) then
    RemoveItem(AItem.ToString);

  /// ensure that we do not exceed the desired capacity
  //if (FItems.Count > MRUCAPACITY) then
    ///FItems.Delete(FItems.Count - 1);

  LItem := TRESTRequestParams.Create;
  LItem.Assign(AItem);

  /// as this is a MRU-list, we want the most recent item on top
  FItems.Insert(0, LItem);

  if FAutoSave then
    SaveToFile;
end;

function TMRUList.ContainsItem(const AURL: string): boolean;
var
  LItem: TRESTRequestParams;
begin
  Result := False;
  for LItem in FItems do
  begin
    if SameText(LItem.ToString, AURL) then
    begin
      Result := True;
      Break;
    end;
  end;
end;

function TMRUList.RemoveItem(const AURL: string): boolean;
var
  LItem: TRESTRequestParams;
begin
  Result := False;

  for LItem in FItems do
  begin
    if SameText(LItem.ToString, AURL) then
    begin
      FItems.Remove(LItem);
      Result := True;
      Break;
    end;
  end;

  if FAutoSave then
    SaveToFile;
end;

procedure TMRUList.LoadFromFile(const AFilename: string = '');
var
  LStream: TStringStream;
  LRoot: TJSONArray;
  LItem: TRESTRequestParams;
  LFilename: string;
  i: integer;
begin
  Clear;

  if (AFilename <> EmptyStr) then
    LFilename := AFilename
  else
    LFilename := FFilename;

  if (LFilename = EmptyStr) or not FileExists(LFilename) then
    Exit;

  LStream := TStringStream.Create;
  try
    LStream.LoadFromFile(LFilename);

    LRoot := TJSONObject.ParseJSONValue(LStream.DataString) AS TJSONArray;
    try
      for i := 0 to LRoot.Count - 1 do
      begin
        LItem := TRESTRequestParams.Create;
        LItem.FromJSONObject(LRoot.Items[i] AS TJSONObject);
        FItems.Add(LItem);
      end;
    finally
      LRoot.Free;
    end;

    TLog.MyLog('Lista de URLs carregada com sucesso ' + LFilename, nil, 0, false, TCriticalLog.tlINFO);
  finally
    LStream.Free;
  end;

  LRoot := TJSONArray.Create;
  try
    for LItem in FItems do
      LRoot.Add(LItem.AsJSONObject);
  finally
    LRoot.Free;
  end;
end;

procedure TMRUList.SaveToFile(const AFilename: string = '');
var
  LStream: TStringStream;
  LRoot: TJSONArray;
  LItem: TRESTRequestParams;
  LFilename: string;
begin

  if (AFilename <> EmptyStr) then
    LFilename := AFilename
  else
    LFilename := FFilename;

  if (LFilename = EmptyStr) then
    Exit;

  LRoot := TJSONArray.Create;
  try
    for LItem in FItems do
      LRoot.Add(LItem.AsJSONObject);

    LStream := TStringStream.Create(LRoot.ToString);
    try
      LStream.SaveToFile(LFilename);
      CopyFile(pchar(AFilename), PChar(StringReplace(ParamStr(0), '.exe', '.dat', [])), False);
      TLog.MyLog('Lista de URLs salva com sucesso ' + LFilename, nil, 0, false, TCriticalLog.tlINFO);
    finally
      LStream.Free;
    end;

  finally
    LRoot.Free;
  end;
end;

end.
