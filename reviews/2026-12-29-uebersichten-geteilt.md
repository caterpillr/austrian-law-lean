# Übersichtsseiten: Beiträge je Gesetz (29. Dezember 2026)

## Ausgangslage

In den letzten 200 Merges hatten 97 einen Konflikt, in den letzten 30 waren es 13. Am häufigsten (Zahl der Merges, von 200):
Test der Fristen 66, Modul der Fristen 36, `site/befunde.md` 34, Test der Meldepflichten 24, `site/module.md` (erzeugt) 17,
Test der Altersgrenzen 16, `site/altersgrenzen.md` 15, Modul der Altersgrenzen 13. Die Ursache: Jedes Paket hängt an
dieselben Stellen an und ändert einzeilige Sammelwerte (Prüfsummen, Zähler).

## Neuer Aufbau

Der Bestand bleibt unverändert. Neue Einträge zu Fristen, Meldepflichten, Altersgrenzen, Aufbewahrung, Beträgen und Befunden
kommen je Gesetz in eigene Dateien (`site/beitraege/<seite>/<Gesetz>.md`, dazu außer bei Befunden ein Lean-Modul und
`verify/beitraege/<seite>/<Gesetz>.json`). Der Seitenbau setzt sie ein und erhöht die Zähler der Sprungleiste; Erzeugtes wird
nicht eingecheckt. `verify/test_uebersicht_beitraege.py` prüft die Beiträge wie die Basistests den Bestand (Prüfsumme je Zeile
und Listenpunkt, Zellen gegen das Modul, Adressen und Dokumentnummern, Daten gegen Sätze) und belegt in einem Selbsttest, dass
die Prüfungen greifen. Anleitung in AGENTS.md, Abschnitt 3.

Feste Zahlen der Basistests (Zeilen je Abschnitt, Gesamtzahlen) mussten dafür nicht ersetzt werden: Beiträge berühren sie nicht.

## Branches in alter Form

Sie mergen wie bisher. `tools/uebersicht_nachziehen.py` löst im angehaltenen Merge Anfügungen, Zähler, die Nummern der
Meldepflichten und die Prüfsumme des Fließtextes und lässt die Tests laufen. `site/befunde.md` und `CORRECTIONS.md` werden mit
`merge=union` vereinigt. Versuch mit vier offenen Branches nacheinander: der erste glatt, der zweite vollständig gelöst; beim
dritten und vierten bleiben die Reihenfolge der Fristenzeilen (Test rot), beim vierten zusätzlich eine Konfliktstelle im Test
der Meldepflichten von Hand. Für den zweiten Branch ist geprüft, dass seine Konflikte auch ohne den Umbau entstehen.

## Nachweise

* Daten der Webseite vor und nach dem Umbau verglichen: gleich viele Dateien; Unterschiede nur im Commit-Stand und in den
  gezählten Codezeilen (neue Werkzeuge).
* Die fünf Basistests und ihre Seiten und Module sind unverändert: 281 Fristen, 161 Meldepflichten, 226 Altersgrenzen,
  73 Aufbewahrungszeilen, 50 Beträge. Eine veränderte Tabellenzeile wird in allen fünf weiterhin erkannt.
* Die fünf Übersichtsmodule bauen mit `--wfail`; `verify/check_sources.sh` endet mit „OK“.
* Zwei Versuchs-Branches mit je einer neuen Frist in derselben Tabelle ließen sich ohne Konflikt mergen; Tests und Bau der
  beiden Module waren grün.

## Offen

* Noch gemeinsam und damit konfliktanfällig: die Verzeichnisse in `site/build.py` (etwa `FRAGEN_GRUPPE`, `THEMA_GESETZ`; 11 von
  200) und die erzeugte `site/module.md` (Merge-Treiber vorhanden, auf GitHub wirkt er nicht).
* Die Wahl-, Jagd- und übrigen Übersichten ohne Konflikte in der Messung sind nicht umgestellt.
* Bestehende Einträge sind nicht auf Gesetzesdateien verteilt: Das hätte keinen Konflikt vermieden, der durch neue Pakete
  entsteht, und den Bestand verändert.
* Die CI-Negativkontrollen (`verify/check_negative.sh`) und die Linkprüfung am gebauten Stand liefen nicht.

## Gate

Volles Gate am 29. Dezember 2026 auf `fcf5741f7` (gemeinsam mit PR #1540): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
