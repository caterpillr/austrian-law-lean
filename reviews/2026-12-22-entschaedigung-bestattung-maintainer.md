# Review-Commit zu PR #1250: KGEG, PolBEG, VOEG, Wiener Leichen- und Bestattungsgesetz

22. 12. 2026. Befunde: `reviews/2026-12-22-entschaedigung-bestattung-review.md`.

## Kurzfassung

Alle neun Befunde trugen der Nachprüfung stand. Geänderte Ergebnisse: VOEG § 4 Abs 1 Z 4 sagt bei bestrittener Deckung wegen
Vorsatzes jetzt ‚ja‘ statt ‚nein‘, PolBEG § 2 gibt ohne gewählte Lesart bei abweichenden Rechnungen ‚offen‘ statt eines Betrags,
KGEG rechnet die Übergangsfristen. Keine Zeile in CORRECTIONS.md, weil die Module noch nicht veröffentlicht sind.

## Erledigung je Befund

1. **VOEG § 4 Abs 1 Z 4 (K1).** 2 Ob 185/12p, RS0128776, RS0122848 und RS0122849 im Volltext gelesen. Neue Eingabe
   `deckungBestritten` (Ablehnung wegen vorsätzlicher Herbeiführung): Z 4 trifft dann zu (`bestritten_genuegt`), der Anlassfall
   steht als Beispiel. Sonst strittige Deckung (`deckungStrittig`, auch Z 1) ergibt `offen`: RS0122849 (zum VerkOG) nennt eine
   Vorleistung des Fachverbands, ordnet sie aber keiner Ziffer zu. Kopf, ‚Nicht modelliert‘, Frage und Befund nachgezogen.
2. **KGEG §§ 21, 21a (K2).** `beginnMonat` rechnet den Leistungsbeginn, `gebuehrtIm` und `bezug_genau` verwenden ihn
   (`uebergang_grenzen`, `beginn_spaeter_antrag`). Geltung der Beträge (ab 1. 1. 2017) im Kopf und in der Frage. §§ 21, 21a im
   Rechtsstand ergänzt.
3. **PolBEG § 2 (K2).** Lesart als Eingabe (`Reihenfolge`, drei Rechnungen). Ohne Wahl ein Betrag nur, wenn alle dasselbe ergeben,
   sonst `offen` (`ohne_lesart_offen`); `keinRest` folgt dem. Frage und Befund ergänzt.
4. **Themen (K3).** KGEG unter 2, PolBEG unter 7, VOEG unter 4.
5. **Gesetzesseiten (K3).** KGEG, PolBEG, VOEG und das Wiener Gesetz angelegt. Dessen Kürzel ist laut RIS `WLBG` (vorher
   ‚Wr LBG‘); Stand-Datei umbenannt.
6. **Zitatform (K3).** ‚…‘ in vier Dateien.
7. **Mutanten (K3).** Vier Beispiele ergänzt (Betreuung und Beherbergung, Fristende am Freitag, Enterdigung am Todestag, Monat vor
   Februar). Mutation (`-j 1`): KGEG (beide Module), VOEG (beide Module) und die betroffenen
   Definitionen in Totenbeschau, Bestattung und Urne ohne Überlebende. PolBEG/Anspruch hatte sechs Überlebende; drei Lücken sind mit
   Beispielen geschlossen (101 Prozent, rechtswidrig ausgelöster Zwang, genau gedeckter Körperschaden bei bejahtem Interesse). Die
   drei übrigen in `ersatzHundertstel` sind äquivalent: Wo erste und dritte Lesart übereinstimmen, stimmt auch die zweite überein.
8. **Fall (K4).** ‚unverzüglich‘ (§ 2 Abs 1) genannt; die Einordnung des Lebensgefährten als Mitbewohner als Annahme ausgewiesen.
9. **VwGH-Befund (K4).** Fassung LGBl. Nr. 50/2018 und Übertragung genannt. RS0119500 steht am Feld `festgenommenZ2`.

Zusätzlich: Die VOEG-Fragen und der Befund sagen, dass die Antworten für Unfälle ab 1. 7. 2007 gelten (§ 19).

## Geprüft

Geänderte Module samt Aufrufern mit `--wfail` gebaut; `module_erzeugen.py --pruefen`, `check_sources.sh --ohne-tests`,
`zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`
und `gesetze_gliederung.py pruefen` (ohne Hinweis zu den vier Gesetzen) ohne Fehler.
Beim letzten Lauf meldete `hinweise.py` einen Fehler außerhalb dieses PR (`BTVG/Ratenplan.lean`, Angaben zu RS0135237).
Beim Schreiben ohne Gate, Vollbau und Webseitenbau; das Gate steht am Ende.

## Gate

Volles Gate am 22. 12. 2026 auf 68b7f559 (main bis e9af8790 eingemischt): alle 18 Prüfungen grün, samt Negativkontrollen.
