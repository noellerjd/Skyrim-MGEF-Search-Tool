from pathlib import Path
import csv, json, argparse

ROOT = Path(__file__).resolve().parent

def read_csv(path):
    for encoding in ('utf-8-sig', 'cp1252', 'latin-1'):
        try:
            with path.open(encoding=encoding, newline='') as f:
                return list(csv.DictReader(f))
        except UnicodeDecodeError:
            continue

def generate(source, output):
    effects = read_csv(source / 'Codex_MagicEffects.csv')
    enchantments = read_csv(source / 'Codex_Enchantments.csv')
    for rows, required in [(effects, {'form_id','editor_id','name','source_plugin','winning_plugin','description','casting_type','delivery'}), (enchantments, {'enchantment_id','mgef_id','name','magnitude','duration','area'})]:
        if not rows or not required.issubset(rows[0]):
            raise ValueError('Missing required CSV columns or empty export')
    data = json.dumps({'effects':effects,'enchantments':enchantments}, ensure_ascii=True, separators=(',',':')).replace('<','\\u003c')
    template = (ROOT / 'wiki_template.html').read_text(encoding='utf-8')
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(template.replace('__CODEX_DATA__',data),encoding='utf-8')
    (output.parent / '.nojekyll').touch()
    print(f'Generated {output}: {len(effects):,} effect rows, {len(enchantments):,} enchantment rows')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Generate an offline Skyrim enchantment wiki')
    parser.add_argument('--source', type=Path, default=ROOT/'Codex')
    parser.add_argument('--output', type=Path, default=ROOT/'docs'/'index.html')
    args = parser.parse_args()
    generate(args.source,args.output)
