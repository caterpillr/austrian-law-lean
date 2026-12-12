#!/bin/bash
# Erzeugt die echten Ausgaben der Prüfungsseiten (Seite „Ausprobieren“): für jede Seite aus site/pruefungen.json
# führt Lean die Datei aus (`lake env lean <Datei>`, über tools/begrenzt.sh) und schreibt, was die `#eval`-Zeilen ausgeben,
# nach <Verzeichnis>/<name>.txt (bei einem Beispiel zum Ändern nach <Verzeichnis>/<name>-beispiel.txt).
#
#   tools/pruefungen_ausgaben.sh VERZEICHNIS [name ...]
#
# Ohne Namen werden alle Seiten erzeugt. Voraussetzung: `lake build AustrianLawLean` ist durch (die Dateien importieren
# die gebauten Module). Lokal und in der CI gleich benutzbar; `site/build.py --ausprobieren VERZEICHNIS` liest das Ergebnis,
# `verify/check_snapshots.sh` vergleicht es mit verify/snapshots/pruefungen/.
set -euo pipefail
cd "$(dirname "$0")/.."
[ $# -ge 1 ] || { echo "Aufruf: $0 VERZEICHNIS [name ...]" >&2; exit 2; }
ziel=$1; shift
command -v lake >/dev/null || { [ -f ~/scratch/lean/env.sh ] && source ~/scratch/lean/env.sh; }
mkdir -p "$ziel"
# Zeilen „name<TAB>Datei<TAB>Ausgabedatei“
liste=$(python3 - "$@" <<'PY'
import json, sys
seiten = json.load(open("site/pruefungen.json", encoding="utf-8"))["seiten"]
nur = set(sys.argv[1:])
unbekannt = nur - {s["name"] for s in seiten}
if unbekannt:
    sys.exit(f"unbekannte Seiten: {', '.join(sorted(unbekannt))}")
for s in seiten:
    if nur and s["name"] not in nur:
        continue
    print(f'{s["name"]}\t{s["datei"]}\t{s["name"]}.txt')
    if "beispiel" in s:
        print(f'{s["name"]}\t{s["beispiel"]["datei"]}\t{s["name"]}-beispiel.txt')
PY
)
while IFS=$'\t' read -r name datei aus; do
  [ -n "$name" ] || continue
  start=$(date +%s)
  if ! tools/begrenzt.sh lake env lean "$datei" > "$ziel/$aus.neu"; then
    echo "FEHLER: Lean bricht bei $datei ab (Seite $name); die letzten Zeilen der Ausgabe:" >&2
    tail -n 15 "$ziel/$aus.neu" >&2
    exit 1
  fi
  mv "$ziel/$aus.neu" "$ziel/$aus"
  echo "$aus: $(wc -l < "$ziel/$aus") Zeilen aus $datei ($(( $(date +%s) - start )) s)" >&2
done <<< "$liste"
