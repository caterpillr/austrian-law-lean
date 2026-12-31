# Gegenprüfung: AWEG 2010 und Arzneibuchgesetz 2012 (31. 12. 2026)

Kurz: Beträge und Wochenzahlen stimmen; Fehler liegen bei Reichweite (Ausnahmen, Geltungsbeginn), Untersagung nach Fristablauf, § 5 Abs 5 und Prosa. Funde: 7 der Klasse 1, 9 der Klasse 2, 6 der Klasse 3, 1 der Klasse 4. Ohne RIS und `lake` geprüft.

## Klasse 1 (falsches Ergebnis oder falsche Gesetzeslesung)

1. `AWEG/Meldung.lean:116` (Fragen:33). § 7 Abs 4: „innerhalb von drei Wochen … keine Untersagung“. `bewilligt … .ja` gibt an jedem Tag `.nein`, auch wenn die Untersagung erst nach Fristende erging. Fix: Untersagungsdatum als Eingabe; nach dem Ende ergangen ändert die Fiktion nicht (bzw. Eingabe als „fristgerecht untersagt“ fassen und Beispiel anpassen).
2. `Fragen/Arzneiwaren.lean:17`. § 11 Abs 1 Z 1: §§ 3 bis 10 gelten nicht für nachweislich nach § 7 AMG bzw. VO 726/2004 zugelassene (u. a.) Arzneispezialitäten; § 11 Abs 2 sperrt nur Z 6. Die Antwort „Nein“ zu vier Packungen aus Italien ist daher so allgemein falsch. Fix: Frage auf „ohne eine andere Ausnahme, insbesondere nicht in Österreich oder zentral zugelassen“ einschränken.
3. `Fragen/Arzneiwaren.lean:25,33`. Dieselbe Ausnahme: Ein „in der EU zugelassener“ Impfstoff kann zentral zugelassen sein, dann gilt § 7 nicht. „Ja, spätestens am 20. Jänner“ ist dann falsch. Fix: „nur in einem anderen EWR-Staat zugelassen, keine Ausnahme nach § 11 Abs 1“; in Frage 33 § 7 nennen.
4. `AWEG/Einfuhr.lean:49-50`. § 11 Abs 2 nimmt nur Inlandswohnsitz mit im Ausland erworbener Ware von Z 6 aus. Der Befund sagt „Sie [die Reiseausnahme] gilt nur für Reisende mit Wohnsitz im Inland und für im Ausland erworbene Ware“, also das Gegenteil. Fix: „Die Gegenausnahme gilt nur für …“.
5. `AWEG/Einfuhr.lean:85`. § 5 Abs 5: Fehlen Voraussetzungen nach Abs 1 bis 4, ist abzuweisen „oder erforderlichenfalls unter Vorschreibung solcher Auflagen zu erteilen“. `bescheinigungMoeglich _ .nein = .nein` (Befund, `bedenken_schliesst_aus`) schließt das aus. Fix: Ausgang „nur mit Auflagen“ bzw. `.offen`; „Nicht modelliert“ allein deckt ein `.nein` nicht.
6. `AWEG/Einfuhr.lean:73`, `Meldung.lean:79`, `Strafen.lean`, `Pflichten.lean` (je `inGeltung`). Die Köpfe sagen „Vor dem Geltungsbeginn gibt das Modell `offen`“, aber keine Funktion liest `inGeltung`: `vorlauf`, `bewilligt`, `meldefrist6a`, `reiseAusnahmeAusgeschlossen`, `hoechstbetragCent` liefern auch für 2023 Ergebnisse (§ 26 Abs 8 AWEG, § 8 Abs 3 ArzneibuchG). Fix: Tag in die Ergebnisfunktionen einbauen oder die Behauptung streichen und als Annahme „nur für Sachverhalte ab …“ führen.
7. `AWEG/Meldung.lean:75`, `Strafen.lean:37`. § 26 Abs 9: § 6a und § 21 Abs 1 Z 2 (Fassung BGBl. I Nr. 194/2023) gelten ab „dem der Kundmachung folgenden Tag“, nicht ab 1. 1. 2024. `geltungsbeginn = 2024-01-01` nennt dafür § 26 Abs 9 als Beleg. Fix: eigenes Datum mit BGBl.-Beleg oder offen ausweisen.

## Klasse 2 (Prosa behauptet mehr als der Satz, fehlende Ausnahme)

8. `AWEG/Meldung.lean:19` und Modultabelle. § 14 Abs 7 („spätestens zwei Monate nach dem Verbringen“) wird zitiert, hat aber keine Definition; `meldefrist6` hängt an der Verordnung nach § 26 Abs 2, die nur § 6 Abs 3 betrifft. Fix: `meldefrist14Abs7` ohne Verordnungsbedingung, mit Beispiel (10. 2. 2027 → 12. 4. 2027).
9. `AWEG/Strafen.lean:65`. § 21 Abs 1 verlangt einen Tatbestand Z 1 bis 7. `verwaltungsuebertretung .nein = .ja` erklärt auch rechtmäßiges Handeln zur Übertretung. Fix: Tatbestand als zweite Eingabe (oder Name „nicht subsidiär verdrängt“).
10. `AWEG/Strafen.lean:43` (Modultabelle „§ 21 Abs 1 und 2“), `Pflichten.lean`. Der Versuch (§ 21 Abs 2, § 7 Abs 2) wird nur zitiert. Fix: unter „Nicht modelliert“ führen und Tabellenzeile anpassen.
11. `AWEG/Einfuhr.lean:90` und „Nicht modelliert“. § 11 Abs 2 Z 2 (Tierarznei über dem Bedarf des mitreisenden Tieres) fehlt ohne Hinweis. Fix: modellieren oder nennen.
12. `AWEG/Meldung.lean:48-54`, `Einfuhr.lean:46-51`, `Strafen.lean`. Reichweite fehlt: § 1 Abs 2 (Medizinprodukte ausgenommen), § 11 Abs 1 (Ausnahme von §§ 3 bis 10, also auch von allen Meldungen), § 16 (Blutprodukte, §§ 12 bis 15), § 6 Abs 6, § 8 Abs 7; § 23 nur in Einfuhr. Auch §§ 10, 12, 13, 15, 17 bis 20 stehen nirgends als nicht modelliert. Fix: ergänzen.
13. `AWEG/Meldung.lean:33-34,45`. § 26 Abs 2 Satz 2: Bis zur Verordnung gilt § 2 Abs 6 AWEG 2002 weiter. „keine Zwei-Monats-Frist“ verschweigt das; `none` kann als „keine Frist“ gelesen werden. Fix: Satz ergänzen, Inhalt der Altregel als nicht geprüft.
14. `Pflichten.lean:34`. § 5 Abs 1 erfasst „herstellt oder prüft“. „Stellt der Betrieb nicht her, besteht keine Pflicht“ ist falsch für reine Prüfbetriebe (der Satz meint `herstellt` = herstellt oder prüft); „eine fehlende Herstellung nicht“ im Titel ist unverständlich. Fix: „Wer weder herstellt noch prüft …“.
15. `Pflichten.lean:38,114`. „die letzte Unterschrift … nicht die erste“ und „Mit einer späteren Unterschrift verschiebt sich das Ende“: `aufbewahrungBis` kennt nur ein Datum, kein Beispiel hat eine erste Unterschrift. Fix: zwei Beispiele mit zwei Daten oder Prosa kürzen.
16. `Fragen/Arzneiwaren.lean:33`. „Eine Untersagung nach dem 25. Jänner ist nicht mehr möglich“ beweist der Satz nicht; das Modell gibt für jede `.ja`-Untersagung `.nein` (Fund 1). Fix: mit Fund 1 einen Satz dazu oder streichen.

## Klasse 3 (Lesart nicht markiert, Wortlaut)

17. `AWEG/Meldung.lean:29-30`, `:116`; `Fragen/Arzneiwaren.lean:9,33`. `endeTage` verschiebt immer (§ 33 Abs 2 AVG/Art 5), auch bei der Frist des Bundesamts; die Lesart ohne Verschiebung fehlt, obwohl der Kopf „bleibt offen“ sagt. Fragen sagt „Fristen ohne Verschiebung“ und „(Lesart: keine Verschiebung)“. Fix: `rechtzeitigMitOderOhneVerschiebung` o. ä. und Texte berichtigen.
18. `AWEG/Meldung.lean:84`. Der Vorlauf nimmt als frühen Rand § 903 ABGB (Samstag ist Werktag), vorwärts aber AVG/Art 5. Fällt der Tag auf einen Samstag, sagt das Modell sicher `.ja`; die AVG-Spiegelung (`vorangehenderTagAvg`) ergäbe Freitag. Fix: beide Lesarten rechnen oder Wahl begründen.
19. `Strafen.lean:25-26`. 7 260 und 7 200 Euro stehen in zwei verschiedenen Gesetzen; das ist kein Widerspruch. „Absicht oder Fehler“ ist Spekulation. Fix: nur den Unterschied nennen.
20. `Pflichten.lean:36`, `Fragen:41`. „Arzneiwaren“ ist der AWEG-Begriff; § 5 Abs 3 spricht von Arzneimitteln und Tierarzneimitteln. „Die Aufzeichnungspflicht bleibt davon unberührt“ ist missverständlich: Abs 4 betrifft nur durchgeführte Prüfungen. Fix: Wortlaut verwenden, Satz streichen oder präzisieren.
21. `Pflichten.lean` (`aufbewahrungBis`). „mindestens fünf Jahre“: das Datum ist das früheste Ende der Aufbewahrung, der Docstring sagt „mindestens“ nicht. Fix: ergänzen.
22. `AWEG/Meldung.lean:26,33-34,38-39,58-59`. „Kalenderwochen“ (gemeint: 7 Kalendertage); der Satz „Voreinstellung `offen` ist nicht gesetzt“ und „siehe Modultabelle der Gruppe“ sind unverständlich; „§ 7 Abs 1 (Eingangssatz und Abs 5 Z 1)“ ist verdreht (§ 7 Abs 1 Einleitungssatz, Abs 5 Z 1). Fix: umformulieren.

## Klasse 4 (Stil)

23. `Einfuhr.lean:35`, `Meldung.lean:26,34,61`. „…“ steht für Eigenes („ArzneiwareneinfuhrG 1970“, „Zwei Monate“, „zu spät“, „Nicht modelliert“); Hausstil ist ‚…‘.

## Ohne Fund

Die übrigen „…“-Zitate stehen (Leerraum normalisiert) im Gesetzestext. Beträge 3 600/7 260/7 200, Fristlängen (§ 8 Abs 6 eingeschlossen), § 11 Abs 2 Z 1 (`3 < packungen`) und die nachgerechneten Daten stimmen. Kein Rechtssatz wird zugeschrieben; „keine Entscheidung gefunden“ war ohne RIS nicht prüfbar.

## Erledigung

1. Eingabe `untersagt` ist jetzt als „innerhalb der Frist ergangen“ dokumentiert; die Funktion selbst ist unverändert.
2. Fragen: Antwort nennt § 11 Abs 1 Z 1 (zugelassene Spezialitäten), Nicht-modelliert-Liste ergänzt.
3. Impfstoff-Frage auf nur national-EWR-zugelassene Mittel eingegrenzt; Antwort nennt § 11 Abs 1 Z 1.
4. Befund in `Einfuhr.lean` umformuliert (Gegenausnahme Abs 2 Z 1 gilt für Inlandswohnsitz und Auslandskauf).
5. `bedenken_schliesst_aus` und Befund: ohne Auflagen nach Abs 5 (Auflagen nicht modelliert).
6. Köpfe: `inGeltung` wird nur angezeigt, die Funktionen rufen es nicht auf (Text geändert, Code nicht).
7. Geltungsbeginn-Abschnitte nennen § 6a und § 21 Abs 1 Z 2 ab dem Tag nach der Kundmachung; das Datum ist nicht gelesen (offen).
8. `meldefrist14Abs7` ergänzt, mit Beispiel (10. 2. 2027 bis 12. 4. 2027).
9. `verwaltungsuebertretung` umbenannt in `nichtGerichtlich`; der Tatbestand Z 1 bis 7 ist nicht modelliert (offen).
10. Versuch in „Nicht modelliert“ (Strafen, ArzneibuchG).
11. § 11 Abs 2 Z 2 in „Nicht modelliert“.
12. Teilweise: § 11 Abs 1, § 1 Abs 2, § 6 Abs 6, § 8 Abs 7, § 16 genannt; §§ 10, 12, 13, 15, 17 bis 20 noch offen.
13. § 26 Abs 2 Satz 2 (Altregel § 2 Abs 6 AWEG 2002) in „Nicht modelliert“.
14. Befund zur Prüfpflicht umformuliert (herstellt = herstellt oder prüft).
15. Aufbewahrung: Befund und Beispiel ohne Behauptung über die erste Unterschrift; früheste Ende im Docstring.
16. Fragen F3: Satz zur Untersagung als Lesart gekennzeichnet.
17. Teilweise: die Lesart ohne Verschiebung ist nicht als eigene Funktion gerechnet; Texte nennen die Lesart. Offen.
18. Frühe Rand des Vorlaufs: Lesart im Docstring genannt (AVG-Spiegelung nicht gerechnet). Offen.
19. Absicht-oder-Fehler-Satz gestrichen; nur der Unterschied bleibt.
20. Wortlaut „Arzneimittel“ für § 5 Abs 3; Aufzeichnungssatz gestrichen.
21. `aufbewahrungBis`: früheste Ende im Docstring.
22. Kalenderwochen, verdrehte Verweise und unklare Sätze umformuliert.
23. Eigene Wörter in ‚…‘ statt „…“ gesetzt.

Gegenprüfung abgeschlossen.
