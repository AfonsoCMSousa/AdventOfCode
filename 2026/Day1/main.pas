Program Day1;

{$mode objfpc}{$H+}   // dialect + long strings
{$R+}{$Q+}            // range + overflow checl

Uses
    SysUtils, AocUtils;

Function GetMaxIndex(const hash: array of Int32): Int32;
Var 
    i, max_i: integer;
    max: Int32;
Begin
    max := 0;
    for i := 0 to 999 do 
    Begin
        if max < hash[i] then
        Begin
            max := hash[i];
            max_i := i;
        End;
    End;

    Result := max_i;
End;

Function GetMinIndex(const hash: array of Int32): Int32;
Var 
    i, min_i: integer;
    min: Int32;
Begin
    min := 999;
    for i := 0 to 999 do 
    Begin
        if (min > hash[i]) and (hash[i] <> 0) then
        Begin
            min := hash[i];
            min_i := i;
        End;
    End;

    Result := min_i;
End;


Var
    lines: TStrArray;
    line: string;
    nums: TInt64Array;
    HashNums: array[0..999] of Int32;
    x, total: Int64;
    ID: Int32;
    i: Integer;

Begin
    FillChar(HashNums, SizeOf(HashNums), 0);
    lines := ReadLines;
    total := 1;

    for line in lines do 
    Begin
        nums := ExtractInts(line);
    
        for x in nums do 
        Begin
            HashNums[x] := HashNums[x] + 1;
        End;
    End;

    for i := 0 to 999 do
    Begin
        if HashNums[i] = 0 then
            Continue;  
    End;    

    {$IFDEF PART2}
    // Part2    
    for i := 0 to 2 do 
    Begin
        ID := GetMinIndex(HashNums);
        WriteLn('ID: ', ID);
        HashNums[ID] := 999; // So that next tine the GetMaxIndex doesnt get the same number and instead get the 2nd biggest.
        total := total * ID;
    End;

    WriteLn('The total of the multiplication of the 3 least common IDs is: ', total); 
    {$ELSE}
    // Part1 
    for i := 0 to 2 do 
    Begin
        ID := GetMaxIndex(HashNums);
        WriteLn('ID: ', ID);
        HashNums[ID] := 0; // So that next tine the GetMaxIndex doesnt get the same number and instead get the 2nd biggest.
        total := total * ID;
    End;
      
    WriteLn('The total of the multiplication of the 3 most common IDs is: ', total); 
    {$ENDIF}
End.

