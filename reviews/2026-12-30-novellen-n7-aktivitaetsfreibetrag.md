# Paket N7: Aktivitätsfreibetrag (§ 105a EStG 1988)

Stand 30. Dezember 2026. Grundlage: RIS, Fassung vom 1. Jänner 2027: § 105a (`NOR40282714`), § 124b Z 500 und 514 (`NOR40282710`), BGBl. I
Nr. 88/2026 und 129/2026; Erläuterungen zur Regierungsvorlage 592 BlgNR XXVIII. GP, zu Art. 7 (nur zu BGBl. I Nr. 88/2026).

| Gesetz | Stelle | gilt ab | was sich ändert | angepasst |
|---|---|---|---|---|
| EStG | § 105a Abs 1 bis 7 | Einkünfte ab 1. 1. 2027 | neuer Freibetrag bis 1 250 € je Monat | neues Modul `EStG/Aktivitaetsfreibetrag.lean` |
| EStG | § 124b Z 500 | 1. 1. 2027 | Beginn, abweichendes Wirtschaftsjahr, Antritt vor 1. 7. 2026 ohne Sechsmonatsgrenze | im Modul |
| EStG | § 124b Z 514 | 1. 1. 2027 | Nachholen (Z 2 Satz 4 und 5) nur bei Antritt nach dem 30. 6. 2026 | im Modul |
| EStG | § 41 Abs 1 Z 2 und Z 12 lit m | Veranlagung ab 2027 | Z 2 nur bei Einkünften über dem Freibetrag; neuer Pflichtveranlagungsgrund | `pflichtveranlagung`, `zuUnrechtBeruecksichtigt`; Kopf von `Veranlagung` |
| EStG | § 62 Z 12 | 2027 | Freibetrag bei der Lohnverrechnung mit Erklärung und Nachweisen | `lohnabzugCent`; Kopf von `LohnsteuerAbzugsposten` |
| EStG | § 102 Abs 1 Z 2 lit b | 2027 | neuer Spiegelstrich | `zuUnrechtBeruecksichtigt`; Kopf von `Abzugsteuer` |
| EStG | § 2 Abs 2 | 2027 | Freibetrag wird vom Gesamtbetrag abgezogen | Abzug und Deckel in `veranlagungCent`; keine Berechnung des Einkommens |

## Entscheidungen zum Wortlaut

* **Welches Jahr bestimmt die Zahl der Frauen?** Das des Pensionsantritts („im Zeitpunkt des Pensionsantritts“, ebenso die Erläuterungen),
  nach Aufschub das Erreichen des Regelpensionsalters.
* **Aufschub** (Z 1) verlangt keine Versicherungsmonate; der Satz zum Aufschub steht in Z 2 (Erläuterungen: erst aufschieben, dann beziehen).
* **Nachholen:** „überschreitet“: bei n fehlenden Monaten ab dem Monat n + 1.

## Offen

* Verkehrsabsetzbetrag ohne ganzjährige Pension: Wortlaut und Erläuterungen weichen ab; Ergebnis offen.
* Abweichendes Wirtschaftsjahr: „jeden Monat im Kalenderjahr 2027“ gegen die Erläuterungen (nur Monate des Wirtschaftsjahrs); offen, wenn
  die Beträge auseinandergehen.
* Ob der Pensionistenabsetzbetrag an die Stelle des Verkehrsabsetzbetrags tritt (§ 33 Abs 6).

## Übersichten, Fragen, Änderungstest

* Beträge: 1 250 € je Monat (neu `Betraege/EStG.lean`). Altersgrenzen: Zeile bei 65 mit Verweis auf die Tabelle der Frauen.
* Sozialversicherung: ein Hinweissatz auf der Seite der Entscheidungsbäume. Die Pensions-Bäume (Reha oder Pension, Witwenpension) betreffen
  keine Alterspension neben Arbeit; dort nichts. Kein neuer Baum.
* Fristen, Meldepflichten, Aufbewahrung: nichts, der Text nennt keine Frist für Steuerpflichtige.
* Fragen: `Fragen/Aktivitaetsfreibetrag.lean` (zwei Fragen). Änderungstest `test_estg105a_2027`.
* Kein Ergebnis eines veröffentlichten Moduls ändert sich (keine Zeile in `CORRECTIONS.md`).

## Prüfungen

Vollbau mit `--wfail`, `check_sources.sh`, `zitate_gate.py`, `kernlogik.py`, `hash_gate.py`, Tests zu RIS, Gesetzen, Rechtsprechung und
Übersichten, `stellen.py` (0 Fehler; neue Module streng ohne Warnung), `hinweise.py`, Seitenprüfung: grün. Mutation des neuen Moduls: 179
Mutanten, 163 gültig; nach Ergänzung von `afb_raender` überleben nur 2 gleichwertige.
`vorpruefung.py`: Hinweise nur zu älteren Satznamen und `mindestbefristungVor2026` (nicht aus diesem Paket). Kein Gate, kein Push.

## Nicht geprüft

* Rechtsprechung (nicht abgefragt), Materialien zu BGBl. I Nr. 129/2026.
* Vollendung des Lebensjahres bei Geburt am Monatsersten (Modell rechnet mit dem Geburtsmonat).
