Program Day1;

{$mode objfpc}{$H+}   // dialect + long strings
{$R+}{$Q+}            // range + overflow checl

Uses
    SysUtils, AocUtils;

Label
    redo;

Var
    grid: TGrid;
    r, c, rows, cols: Integer;
    i: Integer;
    x, total: Int64;
    corner_counter: Integer;

Begin
    grid := ReadGrid;
    rows := Length(grid);
    cols := Length(grid[0]);
    total := 0;
    corner_counter := 0;

    for r := 0 to rows - 1 do
    Begin
        for c := 0 to cols - 1 do
        Begin
            redo:
            if (grid[r][c] = '#') and (c + 1 <= cols - 1) then
            Begin
                Write('Found 1st corner at [', r ,'][', c, ']');

                // Find length of the cube
                for i := c + 1 + corner_counter to cols - 1 do 
                Begin
                    corner_counter := corner_counter + 1;
                    if (grid[r][i] = '#') then 
                        break;
                End;
                
                WriteLn(' -> [',r,'][',c + corner_counter, '] -> [', r + corner_counter, '][', c + corner_counter, ']');
                WriteLn('This square as a length of ', corner_counter);

                if (r + corner_counter <= rows - 1) and (c + corner_counter <= cols - 1) then 
                Begin
                    if (grid[r][c + corner_counter] = '#') and (grid[r + corner_counter][c + corner_counter] = '#') and (grid[r + corner_counter][c] = '#') then
                    Begin
                        WriteLn('Found a square +1');
                        total := total + 1;
                    End;
                End
                Else
                Begin
                    WriteLn('Invalid corner');
                End;
            End;
            corner_counter := 0;
        End;   
    End;

    {$IFDEF PART2}
    // Part2

    
    {$ELSE}
    // Part1 
    
    WriteLn('Found a total of ', total, ' squares');
    {$ENDIF}
End.

