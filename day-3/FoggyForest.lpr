program FoggyForest;

{$mode objfpc}{$H+}

uses
  Generics.Collections;

type
  TTreePosition = record
    row: UInt32;
    col: UInt32;
  end;

  TTreePositionList = specialize TList<TTreePosition>;

const
  CMaxMapSize = 256;
  CCharTree: Char = '#';

function MakeTreePosition(const ARow, ACol: UInt32): TTreePosition; inline;
begin
  Result.row := ARow;
  Result.col := ACol;
end;

var
  fileName: String;
  inputFile: TextFile;
  map: array[1..CMaxMapSize] of String;
  trees: TTreePositionList;
  mapSize, i, j, treesHigh, rotation, squareSize: UInt32;
  countSquare, countSquareNoRotate: UInt32;

begin
  fileName := ParamStr(1);
  mapSize := 0;
  Assign(inputFile, fileName);
  Reset(inputFile);
  while not Eof(inputFile) do
  begin
    Inc(mapSize);
    ReadLn(inputFile, map[mapSize]);
  end;
  Close(inputFile);

  trees := TTreePositionList.Create;
  for i := 1 to mapSize do
  begin
    for j := 1 to mapSize do
    begin
      if map[i][j] = CCharTree then
        trees.Add(MakeTreePosition(i, j));
    end;
  end;

  countSquare := 0;
  countSquareNoRotate := 0;
  treesHigh := trees.Count-1;
  for i := 0 to treesHigh do
  begin
    for j := i+1 to treesHigh do
    begin
      // Top-left = trees[i], top-right = trees[j]
      // If we rotate clock-wise, top-right must satisfy below condition, so that top-left remain top-left
      if (trees[j].row < trees[i].row) or (trees[j].col <= trees[i].col) then
        Continue;
      rotation := trees[j].row - trees[i].row;
      squareSize := trees[j].col - trees[i].col;
      if (trees[j].row + squareSize <= mapSize) and (trees[i].col - rotation > 0)
        and (map[trees[i].row + squareSize][trees[i].col - rotation] = CCharTree)
        and (map[trees[j].row + squareSize][trees[j].col - rotation] = CCharTree)
      then
      begin
        Inc(countSquare);
        if rotation = 0 then
          Inc(countSquareNoRotate);
      end
    end;
  end;
  trees.Free;
  WriteLn('Number of Squares: ', countSquare);
  WriteLn('Number of Squares (No Rotation): ', countSquareNoRotate);
end.
