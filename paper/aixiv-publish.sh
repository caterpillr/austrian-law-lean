#!/usr/bin/env bash
# Lädt das technische Paper auf aiXiv hoch. Nur nach Haralds Freigabe ausführen, aus einem Checkout des
# Tags `bericht-vN.M`. Braucht einen Login (`npx aixiv login`).
#
#   paper/aixiv-publish.sh                      # erste Version (neue aiXiv-Nummer)
#   paper/aixiv-publish.sh --new-version ID "v1.1: ..."   # weitere Version
#
# Vorsicht (Erfahrung aus math-convex-analysis): Die aixiv-CLI ignoriert --dry-run zusammen mit
# --new-version und veröffentlicht trotzdem. Dieses Skript lehnt --dry-run deshalb ab. Zum Testen:
# `npx aixiv publish --dry-run --source ARCHIV --category cs.LO` ohne --new-version.
#
# Das Archiv enthält austrian-law-in-lean4.tex, zahlen-en.tex, zahlen-hand.tex, haftungsausschluss-en.tex und fig/abgb-verzug.pdf
# (keine Bibliographiedatei, die Zitate stehen in den Fußnoten). Die Zusammenfassung geht als reiner Text mit, die
# Zahlenmakros werden dafür eingesetzt; sonst übernimmt aiXiv den LaTeX-Quelltext. Sitzungen werden nie angehängt.
set -euo pipefail
for a in "$@"; do
  if [ "$a" = --dry-run ]; then echo "--dry-run abgelehnt: aixiv würde trotzdem veröffentlichen" >&2; exit 2; fi
done
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/src/fig"
cp "$here/austrian-law-in-lean4.tex" "$here/zahlen-en.tex" "$here/zahlen-hand.tex" "$here/haftungsausschluss-en.tex" "$work/src/"
cp "$here/fig/abgb-verzug.pdf" "$work/src/fig/"
tar czf "$work/source.tar.gz" -C "$work/src" .
# Die Build-Pipeline von aiXiv schluckt unsere LaTeX-Pakete nicht zuverlässig. Deshalb geht ein lokal gebautes PDF mit;
# der Quelltext im Archiv bleibt der Quelltext dieses PDFs.
(cd "$work/src" && latexmk -pdf -interaction=nonstopmode -halt-on-error -quiet austrian-law-in-lean4.tex >/dev/null)
pdf="$work/src/austrian-law-in-lean4.pdf"
python3 - "$here/austrian-law-in-lean4.tex" "$here/zahlen-en.tex" > "$work/abstract.txt" <<'EOF'
import re, sys
s = open(sys.argv[1], encoding="utf-8").read()
z = dict(re.findall(r"\\newcommand\{\\(Zahl\w+)\}\{([^}]*)\}", open(sys.argv[2], encoding="utf-8").read()))
s = re.sub(r"\\(Zahl\w+)(\{\})?", lambda m: z.get(m.group(1), m.group(0)), s)
a = " ".join(s.split(r"\begin{abstract}")[1].split(r"\end{abstract}")[0].split())
a = re.sub(r"\\(emph|code|datei)\{([^}]*)\}", r"\2", a)
a = re.sub(r"\\enquote\{([^}]*)\}", r'"\1"', a)
print(a.replace("~", " ").replace("\\,", " ").replace("---", "—").replace("--", "–"), end="")
EOF
echo "Archiv: $(tar tzf "$work/source.tar.gz" | grep -v '^\./$' | tr '\n' ' ')"
if [ "${1:-}" = --new-version ]; then
  id=${2:?ID fehlt}; changelog=${3:?Changelog fehlt}; shift 3
  npx -y aixiv@latest publish --yes --new-version "$id" --changelog "$changelog" \
    --source "$work/source.tar.gz" --pdf "$pdf" --abstract "$(cat "$work/abstract.txt")" --no-sessions "$@"
else
  npx -y aixiv@latest publish --yes --category cs.LO \
    --source "$work/source.tar.gz" --pdf "$pdf" --abstract "$(cat "$work/abstract.txt")" --no-sessions "$@"
fi
