# PR #1259: Befristungen im Verkehrsrecht (SeilbG, GütbefG, SchFG) – Überarbeitung der Maintainer

Grundlage ist der Review-Bericht `reviews/2026-12-22-verkehr-befristungen-review.md`. Alle 13 Befunde tragen; keiner wurde
verworfen. Inoffiziell, keine Rechtsauskunft.

## Erledigung je Befund

1. **Monatsrechnung.** Alle drei Module rechnen mit `Datum`. Vorwärts `plusMonate`/`plusJahre`, rückwärts
   `monateZurueck`, Handlungsfristen (§ 27 Z 2 SeilbG, Generalrevision, § 5 Abs 1a GütbefG) mit `MaterielleFrist.inFrist`.
   Rückwärts gerechnete Termine sind an einem freien Tag zwischen dem Werktag davor und danach `offen`. Bloßer Zeitablauf
   rückt nicht. Monatszahlen als zweite Schnittstelle gibt es nicht mehr. Die sechs Zeilen der Tabelle des Befunds sind als
   Beispiele in den Modulen.
2. **Generalrevision.** § 4 Abs 2 und 3 SeilGV sind modelliert (`generalrevisionFaellig`), mit Eingaben für den Tag der
   Betriebsbewilligung und den Sonderfall (verlängert, erneuert, wiederaufgestellt, unbekannt). Das Beispiel aus
   LVwG-2026/15/0885-5 ergibt den 1. November 2028. Widersprechen sich Frist nach Abs 2 und wörtlich gelesene Z 2 des
   Abs 3, ist das Ergebnis `offen`. Die Revision ist laut Erkenntnis zugelassen; eine Entscheidung des VwGH wurde am
   22. Dezember 2026 nicht gefunden.
3. **Fünf- und Zehnjahresnachweis.** Stichtag 25. Juli 2025; davor alle fünf Jahre, vor dem 11. August 2001 `offen`. Für alte
   Konzessionen stehen beide Lesarten (ab Erteilung, ab dem letzten Fünfjahresnachweis) und `offen`, wo sie auseinandergehen.
4. **§ 125 Abs 2 SchFG.** ErlRV 1161 BlgNR 27. GP auf parlament.gv.at gelesen und zitiert. Die Materialien sprechen für den
   Neubeginn, entschieden ist nichts: bleibt `offen`. Befund und Frage angepasst; § 129 Abs 4 alt steht unter
   ‚Nicht modelliert‘.
5. **LVwG.** Beide Erkenntnisse gelesen und in die Köpfe aufgenommen; die Abfragen stehen in `stand/`.
6. **stand/.** Die fehlenden Bestimmungen nachgetragen, die SeilGV als eigene Datei.
7. **Themenzuordnung.** `GuetbefG`, `SeilbG`, `SchFG` in der Gruppe Verkehr.
8. **Jahrestag.** § 902 Abs 2 ABGB ist als nähere Lesart genannt, das Ergebnis am Jahrestag `offen`; die Antwort nennt den
   sicheren Tag davor.
9. **§ 3 Abs 2a GütbefG.** Die Abgabepflicht für überzählige Abschriften ist genannt.
10. **Stichtag der Novelle.** Genannt; das Modell wählt selbst nach dem Ausstellungstag.
11. **Schifferausweis.** Die Verlängerung führt nicht über die Frist hinaus; die Eingabe ist das Ende der
    Aufenthaltsberechtigung als Datum.
12. **Beginn der Aussetzung und verspäteter Antrag.** § 125 Abs 7 und 10 SchFG unter ‚Nicht modelliert‘; § 28 Abs 3 Satz 3
    SeilbG in Frage und Modulkopf.
13. **`inKraft`.** Gestrichen.

Zusätzlich: Gesetzesseiten für SeilbG 2003, GütbefG 1995 und SchFG.

## Prüfungen

Ohne Gate und ohne Vollbau (Vorgabe). Gebaut mit `--wfail`: die drei Module und `Fragen.Verkehrsrecht`.
`check_sources.sh --ohne-tests`, `stellen.py --streng`, `kernlogik.py`, `test_ris.py`, `test_gesetze.py`: in Ordnung;
`zitate_gate.py` und `hash_gate.py`: Rückgabe 0. `hinweise.py --nur-fehler` meldet zwei Fehler in
`ABGB/Bestandvertrag.lean` (Jahr in zwei ECLI); die Datei ist gegenüber `main` unverändert.

## Mutation

`tools/mutiere.py -j 1` für die drei Module (344 Mutanten). `SchFG/Befaehigung.lean`: 54 gültige, alle getötet. Die erste Runde
fand in den beiden anderen Modulen ungebundene Grenzen (Übergangsjahr 1986/1987, Ende des Übergangs 2031, Erneuerung,
Stichtag 1. November 2024, Karfreitag, letzter Fünfjahrestermin); dafür sind Sätze ergänzt. Nach der zweiten Runde:
`SeilbG/Konzession.lean` 151 von 163 getötet, `GuetbefG/Gueltigkeitsdauer.lean` 95 von 97. Die 14 Überlebenden sind
gleichwertig zum Original:

* `terminRueckwaerts` (6): die Regel `avg33` wertet weder den Karfreitag-Schalter noch die Wertung zur Notifikation aus. Darum
  hat die Definition keinen Killer, obwohl `termin_rueckwaerts_grenzen` ihre Ergebnisse an Freitag, Samstag, Karfreitag und
  24. Dezember festlegt.
* `einstellungsFolge`, `generalrevisionRechtzeitig` (je 1, Kalender `.ja` statt `.offen`): die Menge der Tage mit `nein` ist
  dieselbe.
* `ersteFristOhneUebergang` (1, `<` statt `≤`): bei Gleichstand sind beide Zweige derselbe Tag.
* `uebergang` (3, Grenze nach dem 1. November 2024): diese Tage fängt schon der Zweig für die ersten drei Jahre ab.
* `nachweisFaelligAm` (2, `+` statt `-`): der abgezogene Termin ist ein Vielfaches von fünf, modulo zehn macht das Vorzeichen
  keinen Unterschied.

## Offen

* Revision gegen LVwG-2026/15/0885-5: Ausgang unbekannt.
* Verordnung nach § 121 Abs 3 SeilbG nicht gesucht.
* Axiomprüfung und Gate stehen noch aus.

## Gate

Volles Gate am 22. 12. 2026 auf a0e20921 (main bis b64f29c5, zusammen mit PR #1261): alle 18 Prüfungen grün, samt Negativkontrollen.
