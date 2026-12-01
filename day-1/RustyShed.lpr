program RustyShed;

{$mode objfpc}{$H+}

uses
  Generics.Collections;

const CInfinity: UInt32 = 4294967295;

var
  buckets: specialize TDictionary<UInt32, UInt32>;
  pair, top1, top2, top3, bot1, bot2, bot3: specialize TPair<UInt32, UInt32>;
  fileName: String;
  inputFile: TextFile;
  id, count: UInt32;

begin
  fileName := ParamStr(1);

  Assign(inputFile, fileName);
  Reset(inputFile);
  buckets := specialize TDictionary<UInt32, UInt32>.Create;
  while not EOF(inputFile) do
  begin
    ReadLn(inputFile, id);
    if buckets.TryGetValue(id, count) then
      buckets[id] := count + 1
    else
      buckets.Add(id, 1);
  end;
  Close(inputFile);

  top1.Value := 0;
  top2.Value := 0;
  top3.Value := 0;
  bot1.Value := CInfinity;
  bot2.Value := CInfinity;
  bot3.Value := CInfinity;
  for pair in buckets do
  begin
    if pair.Value > top1.Value then
    begin
      top3 := top2;
      top2 := top1;
      top1 := pair;
    end
    else if pair.Value > top2.Value then
    begin
      top3 := top2;
      top2 := pair;
    end
    else if pair.Value > top3.Value then
    begin
      top3 := pair;
    end;

    if pair.Value < bot1.Value then
    begin
      bot3 := bot2;
      bot2 := bot1;
      bot1 := pair;
    end
    else if pair.Value < bot2.Value then
    begin
      bot3 := bot2;
      bot2 := pair;
    end
    else if pair.Value < bot3.Value then
    begin
      bot3 := pair;
    end;
  end;

  WriteLn('Top 3 IDs product: ', top1.Key * top2.Key * top3.Key);
  WriteLn('Bottom 3 IDs product: ', bot1.Key * bot2.Key * bot3.Key);
  buckets.Free;
end.
