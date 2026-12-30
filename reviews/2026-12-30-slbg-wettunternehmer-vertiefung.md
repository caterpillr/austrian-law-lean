# Review: Salzburger Wettunternehmergesetz vertieft (§§ 7, 10-14, 15, 16 Abs 4, 18 Abs 1, 20, 21, 24c, 24l, 32b)

Datum: 2026-12-30. Gutachter: ein zweiter Claude-Agent (Sonnet), in zwei Schritten: zuerst nur Gesetzestext, Signaturen und Fragen
ohne Antworten (eigene Antworten und eigene Grenztage), dann Vergleich mit dem Modell und dem Prüfblatt. Keine Rechtsauskunft.

## Ergebnis

Kein Fehler der Klasse 1 für die von den Typen richtig beschriebenen Eingaben. Die Grenztage des Gutachters stimmen mit dem Modell
überein außer bei § 12 Abs 2 (siehe 3.1). Die fünf Antworten auf die Fragen stimmen.

## Funde

| Nr. | Klasse | Fund |
|---|---|---|
| 2.1 | 2 | § 7: nur eine Verurteilung bzw. Bestrafung je Art eingebbar; eine getilgte konnte eine ungetilgte verdecken (falsches `nein`). |
| 2.2 | 2 | § 7 Abs 1 Z 5: die Eingabe nannte das Glücksspielgesetz nicht. |
| 2.3 | 2 | § 21 Abs 8: die Zustimmungsfiktion fragte nicht, ob die Mitteilung vollständig war. |
| 2.4 | 2 | § 32b: keine Voraussetzungen und keine Unterscheidung Übersendung/Kundmachung; Z 2 nicht zitiert. |
| 2.5 | 2 | `Wettkunden`, Rechtsprechung: die Angabe, es sei nur eine Entscheidung bekannt, war falsch (auch Ra 2024/02/0017). |
| 3.1 | 3 | § 12 Abs 2: am letzten Tag der sechs Monate (Werktag) `offen` statt erlaubt. |
| 3.2 | 3 | § 24l: eine laufende Geschäftsbeziehung nicht eingebbar. |
| 3.3 | 3 | § 7 Abs 2: Zusammenzählen ausländischer und inländischer Bestrafungen ungeklärt und nicht ausgewiesen. |
| 3.4 | 3 | § 7 Abs 1 Z 1: beide Strafarten unter den Grenzen geben `offen`. |
| 3.5 | 3 | § 15 Z 3: „gröblich“ fehlte in der Feldbeschreibung. |
| 4 | 4 | Prosa und Belege: „nie“ nur an einem Beispiel, Befund zu § 7 Z 1, Betriebsleiter nur bei juristischen Personen, § 13 Abs 1 Z 3 (Ende des Bestehens), § 24m Abs 3; Prüfblatt-Zeilen zu § 4 und § 34b. |

## Erledigung

* 2.1: Verurteilungen und Bestrafungen sind Listen; Satz `slbg_zuverlaessigkeit_getilgt_verdeckt_nicht`.
* 2.2: Feld und Dokumentation nennen beide Rechtsgebiete.
* 2.3: Eingabe `vollstaendig`; sonst `offen`. Frage angepasst.
* 2.4: `zustellungFingiert` mit Art, Voraussetzungen und beiden Grenztagen.
* 2.5: beide Entscheidungen genannt.
* 3.1: letzter Tag ist erlaubt; an einem Samstag, Sonntag oder Feiertag bis zum Werktag `offen`.
* 3.2: `aufbewahrenNoetig` nimmt die Geschäftsbeziehung.
* 3.3: als Lesart ausgewiesen.
* 3.4: unverändert; der Text nennt die Zusammenrechnung nicht (Lesart im Modulkopf).
* 3.5 und 4: Texte ergänzt.
