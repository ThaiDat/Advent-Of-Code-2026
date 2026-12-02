program FulminatingFarmland;

{$mode objfpc}{$H+}

type
  TInstruction = Char;

const
  CNumInstructions = 6;
  CInstructionRed = 'r';
  CInstructionOrange = 'o';
  CInstructionYellow = 'y';
  CInstructionGreen = 'g';
  CInstructionBlue = 'b';
  CInstructionViolet = 'v';


function DistanceFromRed(const AInstruction: TInstruction): UInt32; inline;
begin
  case AInstruction of
    CInstructionRed: Result := 0;
    CInstructionOrange: Result := 1;
    CInstructionYellow: Result := 2;
    CInstructionGreen: Result := 3;
    CInstructionBlue: Result := 4;
    CInstructionViolet: Result := 5;
  else
    // Should never happen if input is correct
    Result := 0;
  end;
end;

var
  inputFile: TextFile;
  fileName, robotProgram: String;
  curInstruction: TInstruction;
  curDistFromRed, nxtDistFromRed, totalDistance: UInt32;
  i, skip: UInt32;
  buckets: array [0..CNumInstructions-1] of UInt32 = (0, 0, 0, 0, 0, 0);

begin
  fileName := ParamStr(1);
  Assign(inputFile, fileName);
  Reset(inputFile);
  ReadLn(inputFile, robotProgram);
  Close(inputFile);

  curDistFromRed := 0;
  totalDistance := 0;
  for curInstruction in robotProgram do
  begin
    nxtDistFromRed := DistanceFromRed(curInstruction);
    if nxtDistFromRed > curDistFromRed then
      totalDistance += nxtDistFromRed - curDistFromRed
    else
      // Go to next red then go to next instruction
      totalDistance += CNumInstructions - curDistFromRed + nxtDistFromRed;

    curDistFromRed := nxtDistFromRed;
    Inc(buckets[curDistFromRed]);
  end;

  WriteLn('Total Distance: ', totalDistance);

  // Rearrange basically means r..rv..vb..bg..gy..yo..o
  // Each red will add 6 distance
  if buckets[0] > 0 then
  begin
    totalDistance := buckets[0] * 6;
    skip := 0;
  end
  else
  begin
    totalDistance := 0;
    skip := 1;
  end;

  // First next color (if any) will add 5 distance, the rest of the same color will add 6 distance
  // If the next color is skipped r -> v (skip) -> b, first b only adds 4 = 5 - skip
  for i := CNumInstructions - 1 downto 1 do
  begin
    if buckets[i] > 0 then
    begin
      totalDistance += CNumInstructions - 1 - skip + (buckets[i] - 1) * 6;
      skip := 0;
    end
    else
    begin
      Inc(skip);
    end;
  end;

  WriteLn('Max Distance: ', totalDistance);
end.
