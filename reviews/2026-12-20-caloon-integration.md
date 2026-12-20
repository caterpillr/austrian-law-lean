# Integration der Steuer-PRs von caloon (20. Dezember 2026)

25 PRs (#1182, #1183, #1188 bis #1200, #1203 bis #1212) wurden im Zweig `caloon-int` zusammengeführt, in fünf Gruppen geprüft (Berichte `2026-12-20-caloon-review-a.md` bis `-e.md`) und in vier Fix-Zweigen behoben (Berichte `2026-12-20-caloon-fix-a.md`, `-b.md`, `-cd.md`, `-e.md`).

## Zusammenführung

- Konflikte in `PLAN.md`, `site/befunde.md` und `AustrianLawLean/Fragen.lean` zeilenweise gegen den gemeinsamen Stand aufgelöst (je Zeile die geänderte Seite); keine Zeile wurde von zwei Fixes zugleich geändert. Erzeugte Dateien mit `tools/module_erzeugen.py` neu.
- `verify/hash_bestand.json`: Bestand von 118 auf 117 gesenkt.
- Beim Integrationsreview: `EStG/EinkuenfteUndVermietung.erheblich` vergleicht die Bezugsgröße mit dem Doppelten der Abweichung (die frühere Hilfskonstante für 50 % entfällt; #1194).
- `verify/test_richtlinien.py` auf 109 Findok-Stellen (UStR Rz 2121, 2751, 4296, 4296a neu) und das neueste Abrufdatum nachgezogen.

## Gate (20. Dezember 2026)

Gate auf `caloon-int` (mit main): build=0 src=0 ax=0 ris=0 richtlinien=1 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=0 golden=0 karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0. Die eine rote Spalte war `verify/test_richtlinien.py` mit der alten Zahl der Findok-Stellen; nach der Anpassung des Tests sind `test_richtlinien.py` (46 Tests) und `richtlinien_gate.py` (109 Registereinträge, 0 Fehler) grün. Sonst wurde nach dem Gate nichts geändert.

## Folgearbeit

- `BAO/AufzeichnungenUndKasse.eintragungsende` (§ 131 Abs 1 Z 2 lit a BAO): Die Zählweise „ein Monat und 15 Tage nach Ablauf des Kalendermonats“ (Monat zuerst oder Tage zuerst; Monatsende-Regel) ist im Kopf als Lesart genannt, aber nicht als Eingabe gerechnet.
- Aus dem Fix-Bericht C/D: `EStG/Vermietung` rechnet noch mit festen 40 %; die Sätze in `Arbeitgeberleistungen` gegen die Sachbezugswerte-VO abgleichen; die GWG-Regel in `AbsetzungAbnutzung` auf die neue Lesart umstellen; `UStG.Vorsteuer` ruft `keinPkwFestgestellt` noch nicht auf.
- `zitate.py` meldet zwei vorbestehende Fehlzitate in `UStG/Vorsteuer.lean:74` (VwGH Ra 2023/15/0056).
