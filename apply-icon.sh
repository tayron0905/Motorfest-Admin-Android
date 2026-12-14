#!/usr/bin/env bash
set -euo pipefail
MANIFEST="app/src/main/AndroidManifest.xml"
if [[ ! -f "$MANIFEST" ]]; then
  echo "AndroidManifest.xml nicht gefunden. Bitte im Projekt-Hauptordner starten."
  exit 1
fi
python3 - "$MANIFEST" <<'PY'
from pathlib import Path
import re, sys
p=Path(sys.argv[1])
s=p.read_text()
m=re.search(r'<application\b[^>]*>', s, re.S)
if not m:
    raise SystemExit('Kein <application>-Element gefunden.')
tag=m.group(0)
for attr,val in [('android:icon','@mipmap/ic_launcher'),('android:roundIcon','@mipmap/ic_launcher_round')]:
    if not re.search(r'\b'+re.escape(attr)+r'\s*=', tag):
        tag=tag[:-1] + f'\n        {attr}="{val}">'
s=s[:m.start()]+tag+s[m.end():]
p.write_text(s)
print('Manifest aktualisiert: App-Icon ist eingetragen.')
PY
