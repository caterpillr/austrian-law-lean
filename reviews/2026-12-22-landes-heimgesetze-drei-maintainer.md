# Maintainer-Review PR #1245: Landes-Heimrecht (K-HG, THPG, WWPG) (22. 12. 2026)

## Kurzfassung

Acht Befunde aus `2026-12-22-landes-heimgesetze-drei-review.md`, alle am Normtext oder Code geprüft, alle getragen. Geänderte
Ergebnisse: THPG (Bestandsheime von vor dem 1. Juli 2005 sind ohne Meldung nach § 4 nicht mehr strafbar), WWPG (keine
Erlaubnis nach Fristablauf für Einstellung und Trägerwechsel). Die drei Gesetze sind neu und noch nicht veröffentlicht, daher
keine Zeile in `CORRECTIONS.md`. Gelesen: THPG § 4, § 49, § 53; WWPG §§ 22, 23, 31, 32, 33; K-HG § 16, § 22, Anlage 1.

## Erledigung je Befund

1. **THPG § 53:** `strafbarOhneMeldung` hat den Tag der Betriebsaufnahme und die Meldung nach § 53 Abs 2 als Eingabe. Grenze
   1. Juli 2005 (§ 53 Abs 1) beidseitig (`ohne_meldung_bestandsheim`). Bestandsheim mit Meldung: nein; ohne: offen (Lesart,
   Annahme 5). § 53 Abs 1 bis 3 zitiert, Abs 3 bis 10 unter „Nicht modelliert“. An § 14 Abs 4 und § 14 Abs 6 ändert § 53 nichts;
   die Anzeige nach § 4 setzt eine Aufnahme ab dem Inkrafttreten voraus (Annahme 6).
2. **WWPG § 22 Abs 7:** neuer Typ `Massnahme`; die Erlaubnis gibt es nur für Aufnahme, Erweiterung, wesentliche Einschränkung
   und sonstige wesentliche Änderung. Trägerwechsel: Untersagung nach § 23 Abs 2 oder nicht geregelt. Einstellung: nicht
   geregelt, weder § 22 Abs 5 noch Abs 6 noch § 23 Abs 2 nennt eine Untersagung. Neue Frage zum Trägerwechsel nach Fristablauf.
3. **Übergangsrecht:** K-HG § 22 Abs 2, 3 und Anlage 1 in beiden Modulköpfen (Annahme bzw. „Nicht modelliert“); kein Ergebnis
   hängt daran. WWPG §§ 32, 33 ebenso geprüft: kein Ergebnis hängt daran; § 32 Abs 9 als Annahme 5 genannt.
4. **Bindende Sätze:** `verlaesslich_grenze` (zwei Verletzungen), `abs10_auf_beide_merkmale`, Verlängerung mit gleichem Ende,
   `wwpg_hoechstbetraege`.
5. **Einordnung:** Thema 2 für `KtnHG`, `TirHPG`, `WrWWPG`, `Heimrecht`; Kürzel in `stand/` und Dateinamen „K-HG“, „THPG“,
   „WWPG“; Indizes geholt; Gesetzesseiten angelegt (`land/liste.json` und drei Dateien). §§ 22, Anlage 1 (K-HG) und § 53 (THPG)
   in `stand/` ergänzt.
6. **`monateZurueck`:** neues Modul `Grundlagen/DatumZurueck`; benutzt von `Heimrecht/Rueckfrist`, `ZPO/Aufkuendigung560` und
   `UGB/RechnungslegungFristen` (`monateFrueher` ist dieselbe Rechnung). `Grundlagen/Datum` unverändert.
7. **Befund-Satz:** umformuliert.
8. **Angaben:** `anzeige` ist der Tag des Einlangens (Annahme 3 in `Rueckfrist`); lit c nennt Leiter und Pflegedienstleitung; die
   Frage zur THPG-Anzeige sagt, dass das Ja nur der Frist gilt.

## Prüfungen

Geänderte Module und ihre direkten Aufrufer mit `--wfail` gebaut (den Rest baut das Gate); `check_sources.sh --ohne-tests`,
`zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py` grün.
Gate und Vollbau nicht gelaufen.

Mutation der geänderten Definitionen (`tools/mutiere.py … -j 1`): `strafbarOhneMeldung`/`inkrafttreten` 11/11 getötet,
`betriebDarf`/`betriebDarfAbs7`/`hoechstbetragEuro` 23/23 gültige getötet (2 ungültig), `verlaesslichkeit`, `mitAbs10`,
`keinGrundAbs10`, `verlaengerungZulaessig` 36/36, `monateZurueck` 18/18. `monateFrueher` ist nur noch der Aufruf von
`monateZurueck`; der einzige Mutant ist ungültig (Typfehler), die Beispiele in `UGB/RechnungslegungFristen` binden die Werte.
Kein Überlebender.

## Gate

Erstes Gate am 22. 12. 2026 auf b5146deb: 17 Prüfungen grün, `hinweise` rot wegen einer falschen Jahreszahl in der ECLI zu RS0020422 (`ABGB/Bestandvertrag`, schon vorher auf main; berichtigt in 0dc7c8e7). Volles Gate danach zusammen mit WGG Paket 6 auf 2fdcbca4 (main bis c039a5e2): alle 18 Prüfungen grün, darunter 31 Negativkontrollen; 508 s.
