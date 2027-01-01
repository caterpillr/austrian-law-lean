# Werkzeuge: Landesdokumente und Module ohne Stellen-Tags

Anlass: Review zu PR #1650. Keine rechtlichen Aussagen geändert.

* `tools/saetze.py`: Fehlte der Text eines Landesdokuments im Zwischenspeicher, nahm das Werkzeug die Gesamtfassung mit derselben
  Gesetzesnummer. Diese ist immer Bundesrecht, die Nummern sind aber je Land und im Bund mehrfach vergeben. Jetzt meldet es den fehlenden Text
  (Satzgliederung und Zitatprüfung).
* `tools/vorpruefung.py`: neuer Hinweis `stellen` für Module mit Fassungszeile, aber ohne jedes `@key` und `@nicht-modelliert`. `tools/stellen.py`
  prüft solche Module nicht.
* Tests zu beiden ergänzt.

Nicht geändert: `tools/stellen.py` liest aus der Fassungszeile nur Bundesdokumente (`NOR…`). Nähme es auch Landesdokumente, kämen 439 nicht
zugeordnete Stellen in 99 Gruppen älterer Landesmodule dazu. Diese Lücken sind ein eigenes Paket; erst danach wird die Erkennung erweitert.

Geprüft: beide Testdateien, `tools/stellen.py` (0 Fehler, 192 Warnungen wie vorher), `verify/zitate_gate.py` ohne Befund.

## Gate

Volles Gate am 1. Jänner 2027 auf `6592879ae` (gemeinsam mit BDG Paket 5 (§§ 136 bis 200l), BDG Paket 6 (§§ 201 bis 231c)): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
