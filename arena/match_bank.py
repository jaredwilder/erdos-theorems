#!/usr/bin/env python3
"""Deterministic first-pass routing only: no match is a mathematical solution."""
import collections,hashlib,json,re,sys
from pathlib import Path
from oracle.sequitur.lean_slice import blocks
root=Path('/root/tree')
work=Path('/root/work/math-vault')
arena=work/'arena'
catalog=json.loads((arena/'data/catalog.json').read_text())['problems']
merged={p.stem for p in (arena/'proofs').glob('*.lean')}
bank=[json.loads(x) for x in (root/'oracle/mathhub/wins.jsonl').open()]
bank=[x for x in bank if x.get('status')=='KERNEL-PROVED']
files=collections.defaultdict(list)
for r in bank:
    fp=r.get('lean_file') or r.get('receipt',{}).get('file')
    if fp and str(fp).endswith('.lean'):
        p=root/str(fp)
        if p.is_file(): files[p].append(r['id'])
def signature(s):
    s=re.sub(r'^\s*(?:theorem|lemma)\s+[^\s:(\[{]+\s*','',s)
    s=s.split(':= by',1)[0].rstrip()
    return re.sub(r'\s+','',s)
idx=collections.defaultdict(list)
for p in catalog:
    sig=signature(p.get('lean') or '')
    if sig: idx[sig].append(p)
out=[]; ndecl=0
for f,ids in sorted(files.items()):
    s=f.read_text(errors='replace')
    for b in blocks(s):
        if b.get('kind')!='decl' or not re.match(r'^(?:private\s+)?(?:theorem|lemma)\s',b['text']): continue
        ndecl+=1
        if ':= by' not in b['text']: continue
        sig=signature(b['text'])
        for p in idx.get(sig,[]):
            out.append({'id':p['id'],'kind':p['kind'],'merged':p['id'] in merged,'file':str(f.relative_to(root)),'decl':b['name'],'sha256':hashlib.sha256(f.read_bytes()).hexdigest(),'bank_ids':sorted(set(ids)),'status':'TEXT_MATCH_REQUIRES_KERNEL_AND_CONTEXT'})
stats={'bank_rows':len(bank),'unique_bank_ids':len({x['id'] for x in bank}),'source_files_present':len(files),'source_declarations_inspected':ndecl,'base_catalog_targets':len(catalog),'matching_pairs':len(out),'distinct_target_matches':len({x['id'] for x in out}),'unmerged_targets':len({x['id'] for x in out if not x['merged']})}
(work/'exact_signature_matches.json').write_text(json.dumps({'stats':stats,'matches':out},indent=2))
print(json.dumps(stats));print(json.dumps(out[:30],ensure_ascii=False)[:8000])
