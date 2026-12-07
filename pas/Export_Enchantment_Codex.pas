unit UserScript;
var
  EffectsCSV, EnchantsCSV: TStringList;

function Q(s: string): string;
begin
  Result := '"' + StringReplace(s, '"', '""', [rfReplaceAll]) + '"';
end;

function ID(e: IInterface): string;
begin
  Result := IntToHex(GetLoadOrderFormID(e), 8);
end;

procedure ExportGroup(f: IInterface; sig: string);
var
  g, r, effects, entry, m: IInterface;
  i, j: integer;
  base: string;
begin
  g := GroupBySignature(f, sig);
  if not Assigned(g) then Exit;
  for i := 0 to ElementCount(g) - 1 do begin
    r := ElementByIndex(g, i);
    if not IsWinningOverride(r) then Continue;
    if GetIsDeleted(r) then Continue;
    base := Q(ID(r)) + ',' + Q(EditorID(r)) + ',' +
      Q(GetElementEditValues(r, 'FULL')) + ',' +
      Q(GetFileName(GetFile(MasterOrSelf(r)))) + ',' + Q(GetFileName(GetFile(r)));
    if sig = 'MGEF' then begin
      EffectsCSV.Add(base + ',' + Q(GetElementEditValues(r, 'DNAM')) + ',' +
        Q(GetElementEditValues(r, 'Magic Effect Data\DATA\Archetype')) + ',' +
        Q(GetElementEditValues(r, 'Magic Effect Data\DATA\Casting Type')) + ',' +
        Q(GetElementEditValues(r, 'Magic Effect Data\DATA\Delivery')));
    end else begin
      effects := ElementByName(r, 'Effects');
      if not Assigned(effects) then Continue;
      for j := 0 to ElementCount(effects) - 1 do begin
        entry := ElementByIndex(effects, j);
        m := LinksTo(ElementBySignature(entry, 'EFID'));
        if not Assigned(m) then Continue;
        EnchantsCSV.Add(base + ',' + Q(ID(m)) + ',' +
          Q(GetElementEditValues(entry, 'EFIT\Magnitude')) + ',' +
          Q(GetElementEditValues(entry, 'EFIT\Area')) + ',' +
          Q(GetElementEditValues(entry, 'EFIT\Duration')));
      end;
    end;
  end;
end;

function Initialize: integer;
var i: integer; f: IInterface; folder: string;
begin
  Result := 0;
  EffectsCSV := TStringList.Create;
  EnchantsCSV := TStringList.Create;
  try
    EffectsCSV.Add('form_id,editor_id,name,source_plugin,winning_plugin,description,archetype,casting_type,delivery');
    EnchantsCSV.Add('enchantment_id,editor_id,name,source_plugin,winning_plugin,mgef_id,magnitude,area,duration');
    for i := 0 to FileCount - 1 do begin
      f := FileByIndex(i);
      ExportGroup(f, 'MGEF');
      ExportGroup(f, 'ENCH');
    end;
    folder := ProgramPath;
    EffectsCSV.SaveToFile(folder + 'Codex_MagicEffects.csv');
    EnchantsCSV.SaveToFile(folder + 'Codex_Enchantments.csv');
    AddMessage('Codex exported to: ' + folder);
    AddMessage('Magic effects: ' + IntToStr(EffectsCSV.Count - 1));
    AddMessage('Enchantment-effect links: ' + IntToStr(EnchantsCSV.Count - 1));
  finally
    EffectsCSV.Free;
    EnchantsCSV.Free;
  end;
end;

function Process(e: IInterface): integer;
begin
  Result := 0;
end;

end.
