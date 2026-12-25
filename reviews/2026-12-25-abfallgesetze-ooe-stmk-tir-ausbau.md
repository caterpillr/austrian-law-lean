# Review: Abfallgesetze Oberösterreich, Steiermark, Tirol (Ausbau)

## Schritt 1: eigene Antworten vor Sichtung des Modells

1. Oö, 400 Personen, Pappbecher: Nein (§ 4a Abs 1 Z 2; Abs 2 nur Speisen); ja nur bei Sicherheitsverbot (Abs 3). Schwelle: 300 nein, 301 ja.
2. Oö, 3 000, Halle mit Betriebsanlagen-AWK: kein eigenes Konzept (Abs 4 Satz 2). 2 500 nein, 2 501 ja. Ob Abs 4 auch ohne Speisen/Getränke gilt, ist offen.
3. Oö, 80 t: keine Meldung (§ 21 Abs 2: mehr als 100 t; vor LGBl 86/2021 jede Menge).
4. Stmk, Tonne zurückgeschickt: bleibt angeschlossen (§ 8; Entbindung nur § 6 Abs 3, nicht für Haushalte).
5. Stmk, doppelter Ertrag: zulässig (§ 13 Abs 5 „nicht übersteigt“); die Grenze galt schon vor 2017.
6. Stmk, Einspruch 2026: nein (§ 13 Abs 6 seit 1. 1. 2024 ohne Zahlungsaufforderung); Abgabenverfahren läuft nach BAO.
7. Stmk, Gebührenbescheid nicht bezahlt: keine Übertretung nach § 18 (Z 7).
8. Tirol, Auflage 1. 5. 2024: Bausperre endet fünf Jahre nach Beginn der Auflegung (1. 5. 2029); 2030 keine Versagung darauf gestützt.
9. Tirol, Einlösung 2026: Zustimmung gilt nach einem Jahr als gegeben (Voraussetzung: § 5 Abs 4 lit c, drei Jahre, schriftlich).
10. Tirol, Tarif zwölf Jahre: nein (höchstens zehn; früher fünf).
11. Tirol, Kompost: nein (§ 11 Abs 2 lit c). Bei Ausnahme nach § 14 Abs 4 nennt § 11 Abs 5 die Kompostierung nicht (offen); Abs 5 fehlt in der Strafdrohung § 20 Abs 2 lit b.

## Schritt 2: Vergleich mit den Modulen

Geprüft: die neuen Module unter `OoeAWG`, `StmkAWG`, `TirAWG` und `Fragen/AbfallGemeinden.lean`. Die Antworten der elf Fragen stimmen im Ergebnis mit den eigenen überein; Einschränkungen unten.

### Klasse 1 (falsches Ergebnis)

1. `TirAWG.Einloesung.anlageZulaessig`: Außerhalb der ausgewiesenen Grundflächen gibt die Funktion `.ja` (auch bei entgegenstehender Nutzung: `anlageZulaessig false .ja = .ja`, so auch in `anlage_beispiele`). § 6 Abs 6 sagt dazu nichts; das Schweigen wird zu „zulässig“. Vorschlag: nicht geregelt (`none` oder `.offen`).
2. `TirAWG.Sammlung.strafrahmenBesitzer` mit `bioabfallRichtig`: `ausgenommen` fasst § 11 Abs 3 und Abs 5 zusammen. § 20 Abs 2 lit b nennt nur „§ 11 Abs. 2 und 3 und § 13 Abs. 3“, nicht Abs 5. Wer in einer nach § 14 Abs 4 ausgenommenen Gemeinde den Bioabfall nicht zur Sammelstelle bringt, bekommt im Modell 3 600 Euro (`bioabfallRichtig true true false false false false = .nein`). Vorschlag: die beiden Ausnahmen trennen; für Abs 5 keine Strafdrohung aus lit b.

### Klasse 2 (sachlicher Widerspruch, falsche sichere Antwort im Randfall)

3. `TirAWG.Einloesung.zustimmungGilt`, `Fragen.AbfallGemeinden.frage_tir_einloesung`: Die Fiktion hängt an keinem wirksamen Antrag (drei Jahre seit Inkrafttreten, schriftlich, Ausweisung nach § 5 Abs 4 lit c); ein verfrühter oder mündlicher Antrag ergibt `some true`. Frage und Antwort nennen die Dreijahresfrist nicht und antworten unbedingt „Nein“.
4. `TirAWG.Tarif.amtswegigeFestsetzung`: `antragEingebracht` trägt keinen Zeitpunkt; ein erst nach Fristablauf eingebrachter Antrag ergibt `.nein` (so der dritte Fall in `aufforderung_ende`, Stichtag 28. 4.). § 17 Abs 6 knüpft an das ungenützte Verstreichen der Frist und verlangt Antrag samt Unterlagen. Vorschlag: Tag des Antrags als Eingabe.
5. `StmkAWG.Gebuehr.einspruch`: Die Funktion rechnet nur 2017 bis 2023, `einspruch_entfallen` und die Frage verwenden aber `kalender2026`, der die Feiertage dieser Jahre nicht kennt. Zustellung 12. 10. 2023, Einspruch 27. 10. 2023: Ergebnis `verspaetet`, richtig rechtzeitig (26. 10. Nationalfeiertag, § 108 Abs 3 BAO). Auch `argKalender.toKalender` liefert `verspaetet` (nachgerechnet). Vorschlag: Kalender mit den Feiertagen der Jahre 2017 bis 2024 oder ein Kalender aus `ARG.Feiertage`.
6. `OoeAWG.Gemeinde.gebuehrBeginn`: Tritt die Abfallordnung an einem Monatsersten in Kraft und beginnt die Sammlung im selben Monat, liefert die Funktion sicher `.ab inkraft`. Die Lesart „Anfang des Monats nach Inkrafttreten“ führt erst zum Folgemonat; der Befund selbst nennt zwei Lesarten. Vorschlag: auch hier `.offen`.
7. `TirAWG.Einloesung`, Befunde: „Am dritten Jahrestag ist der Anspruch noch nicht entstanden“, `einloesung_ab_grenze` und `einloesungAnspruch` geben dort `.offen`. Ebenso sagt Annahme (2), der Jahrestag nach § 7 sei offen, `zustimmungGilt` und `verguetungsAntrag` geben dort aber sicher `false`.

### Klasse 3 (überzogen, fehlende Voraussetzung, Schweigen als Nein oder Ja)

8. `StmkAWG.Anschluss.entbindung_ausgeschlossen`: Der Docstring sagt „Fehlt eine Voraussetzung“, der Satz beweist nur `privatHaushalt = true`. Fehlende Konzeptpflicht und fehlende Vorlage sind nur an Beispielen gezeigt.
9. `OoeAWG.Tatbestaende.konzept_strafbar_nur_bei_pflicht`: „Wer kein Konzept braucht“, bewiesen nur für `personen ≤ 2500`, nicht für die Anlage mit eigenem Konzept (`anlageMitKonzept`).
10. `StmkAWG.Gebuehr.gebuehrPflicht`: `.ja` allein aus Anschlusspflicht und Beistellung. § 13 Abs 1 ermächtigt die Gemeinde nur; ohne Festsetzung nach der Abfuhrordnung (Abs 4 und 6) gibt es keine Gebühr. Voraussetzung als Annahme ausweisen.
11. `StmkAWG.Gebuehr.einspruch`, Annahme (2): Der Text nennt die vor 2024 zugestellte, noch offene Aufforderung „nicht geregelt“, das Modell gibt trotzdem `rechtzeitig` oder `verspaetet`. Entweder `.offen` oder als Lesart mit Gegenlesart benennen.
12. `StmkAWG.Anschluss.anschlusspflichtBesteht`: Ein nach § 6 Abs 3 entbundener Betrieb bleibt `some true`; die Entbindung ist weder Eingabe noch unter Annahmen oder „Nicht modelliert“ genannt.
13. `TirAWG.Einloesung.bausperre`: Die Voraussetzungen des § 6 Abs 4 (Entwurf mit Festlegungen nach § 5 Abs 4 lit b, für die Anlage vorgesehenes Grundstück, widersprechendes Vorhaben) sind weder Eingabe noch Annahme; ein beliebiger Entwurf ergibt `.ja`.
14. `TirAWG.Einloesung.verguetungsAntrag`: Ist die Einlösung vereinbart, die Vergütung aber offen, gibt die Funktion sicher `false`; § 7 regelt diesen Fall nicht ausdrücklich. Ebenso hat `vereinbart` in `zustimmungGilt` keinen Zeitpunkt (nur eine Vereinbarung innerhalb des Jahres hindert die Fiktion).

### Klasse 4 (Prosa)

15. `frage_tir_bausperre`: „seit dem Vorjahr“ passt nicht zur Auflegung am 1. Mai 2024 (heute 2026).
16. `frage_ooe_halle`: „Halle mit Betriebsanlagen-Abfallkonzept“; maßgeblich ist, dass eines „zu erstellen ist“.
17. `frage_stmk_tonne`: „Ist er nicht mehr angeschlossen? Nein“ ist doppelt verneint; die Frage positiv stellen.
18. `frage_tir_kompost`: Der Satz belegt nur den angeschlossenen Fall, der zweite Teil der Antwort (ohne Abholung offen) steht nur in `TirAWG.Sammlung.bio_ausgenommen`.
19. `StmkAWG.Anschluss`, Befund zu `antrag_ende_februar`: „Am Monatsende endet die Frist am letzten Tag des Folgemonats“ gilt nicht allgemein (Zustellung 28. 2.: Ende 28. 3. vor Verschiebung); gemeint ist: fehlt der gleich bezifferte Tag.
20. `OoeAWG.Veranstaltung.mehrwegPflicht`: Docstring ohne den Vorbehalt „soweit sich aus Abs. 3 nichts anderes ergibt“.
21. `StmkAWG.Tatbestaende.haftung_nur_grob`: „nur“ steht nicht in § 12 Abs 4; `Stand.anAnlageUebergeben` sagt nicht, dass die Anlage genehmigt sein muss.
22. `OoeAWG.Gemeinde`, „Nicht modelliert“: § 6 Abs 7 fehlt, obwohl er zur modellierten Genehmigung Fristen enthält (höchstens fünf Jahre; Verlängerungsantrag sechs Monate vor Ablauf). Rechtsprechung: Zu § 18 wurde nicht gesucht; die Suche nach ‚AWG OÖ 2009 §18‘ (VwGH) ergibt 1 Rechtssatz (Ra 2018/16/0011: Die Gebühr stellt nicht auf die tatsächliche Inanspruchnahme ab). Er widerspricht dem Modell nicht und kann in den Kopf.

## Prüfblatt-Stichproben

- Neu gelesen: Oö § 6 (Abs 7 siehe Fund 22), Stmk § 9 (Anpassung von Behältervolumen und Abfuhr auf Antrag; keine Frist), Tirol § 13 (Aufträge und Auskunft; keine Frist). Außer Fund 22 ändert sich kein modelliertes Ergebnis.
- Rechtsprechung wiederholt: ‚AWG Stmk 2004 §13‘ (VwGH) 5 Treffer, wie vermerkt. Die zitierten Stellen aus Ra 2021/13/0116, LVwG 61.37-1831/2023 und Ro 2018/05/0005 stimmen mit den abgelegten Rechtssätzen überein.
- Die wörtlichen Gesetzeszitate, die stichprobenweise verglichen wurden, stimmen mit den RIS-Texten überein.

## Erledigung

Jeder Fund wurde gegen Code und Text geprüft und übernommen.

| Fund | Änderung |
| --- | --- |
| 1 | `anlageZulaessig` gibt `Option Wertung`, außerhalb der ausgewiesenen Flächen `none`. |
| 2 | Neuer Typ `Ausnahme` (keine, Grundstück, Gemeinde); `strafrahmenBesitzer` gibt für die ausgenommene Gemeinde `none`. |
| 3 | `zustimmungGilt` verlangt den wirksamen Antrag (`einloesungAnspruch`) und gibt eine `Wertung`; die Frage nennt die Voraussetzungen. |
| 4 | `amtswegigeFestsetzung` nimmt den Tag des Antrags; ein verspäteter Antrag ändert nichts (als Annahme ausgewiesen). |
| 5 | `einspruch` nimmt einen `Fristkalender`; Sätze und Frage rechnen mit `argKalender`, mit dem Beispiel 12. 10. 2023. |
| 6 | Sammlung im Monat des Inkrafttretens ist immer `offen`. |
| 7 | Befund und Annahme (2) berichtigt. |
| 8 | `entbindung_ausgeschlossen` gilt für jede der drei fehlenden Voraussetzungen. |
| 9 | Der Satz deckt auch die Anlage mit eigenem Konzept. |
| 10 | Als Annahme (3) und im Docstring ausgewiesen. |
| 11 | Ein Einspruch ab 2024 innerhalb der Frist ist `offen`; ein noch 2023 aufgegebener bleibt `rechtzeitig`. |
| 12 | Als Annahme (3) ausgewiesen. |
| 13 | Voraussetzungen im Docstring ausgewiesen. |
| 14 | `verguetungsAntrag` gibt bei vereinbarter Einlösung ohne Vergütung `offen`; `vereinbart` heißt nun innerhalb des Jahres. |
| 15 | „seit dem Vorjahr“ gestrichen. |
| 16 | Wortlaut „zu erstellen ist“ übernommen. |
| 17 | Frage positiv gestellt. |
| 18 | Der Satz belegt beide Teile. |
| 19 | Befundtitel eingeschränkt. |
| 20 | Vorbehalt des Abs 3 ergänzt. |
| 21 | Satz heißt `haftung_grob`, Lesart im Docstring; „genehmigte Anlage“ ergänzt. |
| 22 | § 6 Abs 7 unter „Nicht modelliert“, Ra 2018/16/0011 im Kopf. |

Außerdem: die in den Köpfen zitierten früheren Fassungen stehen nun als `historisch` in `stand/`.
