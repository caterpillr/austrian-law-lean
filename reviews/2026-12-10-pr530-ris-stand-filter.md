# Review PR #530 (pzauner): `tools/ris.py stand` mit `--norm`, `--gericht`, Auslöser-GZ, Datum und ECLI (#513)

Umfang: `tools/ris.py` und `verify/test_ris.py` (Werkzeug, kein Modell, keine Rechtsaussage). Gelesen als Diff gegen `main`, mit Blick auf
Nebenwirkungen eines Werkzeugs: Netzzugriffe, Schreibzugriffe, Unterprozesse, neue Abhängigkeiten.

## Befund

* **Nebenwirkungen:** keine. Der Diff enthält keine neuen Importe, keine Unterprozesse, kein `eval` oder `exec`, keine Dateischreibzugriffe und
  keine neuen Netzadressen; die Abfragen laufen über die vorhandenen RIS-Funktionen.
* **Tests:** `python3 -m py_compile tools/ris.py` und `python3 verify/test_ris.py` (19 Tests, vorher 6) laufen grün.
* **Funktion (von Hand):** `ris.py stand --norm "ABGB §6" --gericht Vwgh` meldet `ok` und `0 offen (2 RIS-Abfragen)` in unter einer Sekunde;
  `--norm "NAG 2005 §11"` ebenso (1 Abfrage); `--speichern` zusammen mit `--norm` bricht mit einer klaren Fehlermeldung ab, wie beschrieben.
  Der ungefilterte Lauf ist nicht neu gelaufen (über zehn Minuten); seine Abwärtskompatibilität stützt sich auf die Tests des PR.
* **Gate:** Das Werkzeug berührt kein Lean-Modul; `check_links.sh`, `check_sources.sh` und `Axioms.lean` sind unverändert.

## Funde

Keine. Anzumerken: Die Option `--norm` akzeptiert beliebige Schreibweisen der Norm (Normalisierung) und warnt bei nicht gefundenen
Einzelnormen. Das macht die gezielte Sichtung nach AGENTS.md Quelle A erst praktikabel.

Eingearbeitet vom Maintainer: ein Satz in AGENTS.md (Quelle A) zu den neuen Optionen.

## Rückmeldung für pzauner

Danke: Die Filter machen die Aktualisierungssichtung viel billiger (zwei Abfragen statt über zweitausend), und die Tests decken
Normalisierung, Filter, Fallback und die `--speichern`-Sperre ab. Für künftige Werkzeug-PRs: bitte im Text nennen, welche Netzadressen und
Dateien der Code berührt (hier: keine neuen).
