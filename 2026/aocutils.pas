unit AocUtils;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, Classes, StrUtils;

type
  TStrArray   = array of string;
  TInt64Array = array of Int64;
  TGrid       = array of array of Char;

{ Input path:
    run.exe            -> input.txt
    run.exe e          -> example.txt   (also '-e' or 'example')
    run.exe other.txt  -> other.txt }
function InputPath: string;

{ True when running on example.txt — handy when the example
  uses different parameters (grid size, step count, ...) }
function IsExample: Boolean;

{ Whole file as one string (trailing newline trimmed) }
function ReadAll(const path: string = ''): string;

{ One entry per line; trailing empty lines dropped }
function ReadLines(const path: string = ''): TStrArray;

{ Lines as a 2D char grid: grid[row][col], both 0-indexed }
function ReadGrid(const path: string = ''): TGrid;

{ Split on any of the delimiter chars, skipping empty pieces }
function Split(const s: string; const delims: string = ' '): TStrArray;

{ Pull every integer (incl. negatives) out of a string: 'x=3, y=-12' -> [3, -12] }
function ExtractInts(const s: string): TInt64Array;

implementation

function InputPath: string;
var
  arg: string;
begin
  if ParamCount < 1 then
    Exit('input.txt');

  arg := LowerCase(ParamStr(1));
  if (arg = 'e') or (arg = '-e') or (arg = 'example') then
    Result := 'example.txt'
  else
    Result := ParamStr(1);     // any other arg = explicit file path
end;

function IsExample: Boolean;
begin
  Result := ExtractFileName(InputPath) = 'example.txt';
end;

function ResolvePath(const path: string): string;
begin
  if path = '' then
    Result := InputPath
  else
    Result := path;
end;

function ReadAll(const path: string): string;
var
  sl: TStringList;
begin
  sl := TStringList.Create;
  try
    sl.LoadFromFile(ResolvePath(path));
    Result := TrimRight(sl.Text);
  finally
    sl.Free;
  end;
end;

function ReadLines(const path: string): TStrArray;
var
  sl: TStringList;
  i, n: Integer;
begin
  sl := TStringList.Create;
  try
    sl.LoadFromFile(ResolvePath(path));
    Result := nil;
    n := sl.Count;
    while (n > 0) and (sl[n - 1] = '') do
      Dec(n);
    SetLength(Result, n);
    for i := 0 to n - 1 do
      Result[i] := sl[i];
  finally
    sl.Free;
  end;
end;

function ReadGrid(const path: string): TGrid;
var
  lines: TStrArray;
  r, c: Integer;
begin
  Result := nil;
  lines := ReadLines(path);
  SetLength(Result, Length(lines));
  for r := 0 to High(lines) do
  begin
    SetLength(Result[r], Length(lines[r]));
    for c := 1 to Length(lines[r]) do
      Result[r][c - 1] := lines[r][c];
  end;
end;

function Split(const s: string; const delims: string): TStrArray;
var
  i, n: Integer;
  ds: TSysCharSet;
begin
  Result := nil;
  ds := [];
  for i := 1 to Length(delims) do
    Include(ds, delims[i]);
  n := WordCount(s, ds);
  SetLength(Result, n);
  for i := 1 to n do
    Result[i - 1] := ExtractWord(i, s, ds);
end;

function ExtractInts(const s: string): TInt64Array;
var
  i, start: Integer;
begin
  Result := nil;
  i := 1;
  while i <= Length(s) do
  begin
    if (s[i] in ['0'..'9']) or
       ((s[i] = '-') and (i < Length(s)) and (s[i + 1] in ['0'..'9'])) then
    begin
      start := i;
      Inc(i);
      while (i <= Length(s)) and (s[i] in ['0'..'9']) do
        Inc(i);
      SetLength(Result, Length(Result) + 1);
      Result[High(Result)] := StrToInt64(Copy(s, start, i - start));
    end
    else
      Inc(i);
  end;
end;

end.
