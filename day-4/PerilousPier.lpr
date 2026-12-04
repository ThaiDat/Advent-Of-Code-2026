program PerilousPier;

{$mode objfpc}{$H+}

const
  CUnknown: Char = '?';

function Min(constref AX, AY: UInt32): UInt32; inline;
begin
  if AX < AY then
    Result := AX
  else
    Result := AY;
end;

function MinInstructions(const ABarcode: String): UInt32;
var
  len, p, i, j: UInt32;
  valid: Boolean;
  reference: Char;
begin
  len := Length(ABarcode);
  for p := 1 to len - 1 do
  begin
    valid := True;
    for i := 1 to Min(p, len - p) do
    begin
      reference := CUnknown;
      j := i;
      while j <= len do
      begin
        if ABarcode[j] <> CUnknown then
        begin
          if reference = CUnknown then
            reference := ABarcode[j]
          else if reference <> ABarcode[j] then
          begin
            valid := False;
            Break;
          end;
        end;
        Inc(j, p);
      end;
      if not valid then
        Break;
    end;
    if valid then
      Exit(p);
  end;
  Result := len;
end;

var
  inputFile: TextFile;
  fileName, barcode, finalBarCode: String;
  totalInstructions: UInt32;

begin
  fileName := ParamStr(1);
  totalInstructions := 0;
  finalBarCode := '';
  Assign(inputFile, fileName);
  Reset(inputFile);
  while not Eof(inputFile) do
  begin
    ReadLn(inputFile, barcode);
    finalBarCode += barCode;
    totalInstructions += MinInstructions(barcode);
  end;
  Close(inputFile);

  WriteLn('Total Instructions: ', totalInstructions);
  WriteLn('Total Instructions for single bar code: ', MinInstructions(finalBarCode));
end.
