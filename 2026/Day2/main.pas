Program Day1;

{$mode objfpc}{$H+}   // dialect + long strings
{$R+}{$Q+}            // range + overflow checl

Uses
    SysUtils, AocUtils;

Var
    RobotPositionIndex: Integer;
    RobotProgramIndex: Integer;
    RobotProgram: String;
Const
    RobotPosition: array[0..5] of Char  = ('r', 'o', 'y', 'g', 'b', 'v');

Function GetCurrentPosition(): Char;
Begin
    Result := RobotPosition[RobotPositionIndex]; 
End;

Function GetCurrentProgram(): Char;
Begin
    Result := RobotProgram[RobotProgramIndex]; 
End;
   
Procedure MoveRobotForward;
Begin
    RobotPositionIndex := (RobotPositionIndex + 1) mod Length(RobotPosition);
End;

Var
    total: Int64;
    i: Integer;
Begin
    RobotProgram := ReadAll;
    RobotProgramIndex := 0;
    RobotPositionIndex := 0;
    total := 0;

    {$IFDEF PART2}
    // Part2  
    // Left TODO
    for i := 1 to Length(RobotProgram) do 
    Begin
        Repeat
            total := total + 1;
            MoveRobotForward();
        Until GetCurrentPosition() = RobotProgram[i];
        Continue;
    End; 


    WriteLn('The total of the multiplication of the 3 least common IDs is: ', total); 
    {$ELSE}
    // Part1 
    
    for i := 1 to Length(RobotProgram) do 
    Begin
        Repeat
            total := total + 1;
            MoveRobotForward();
        Until GetCurrentPosition() = RobotProgram[i];
        Continue;
    End;

      
    WriteLn('The total distance is: ', total); 
    {$ENDIF}
End.

