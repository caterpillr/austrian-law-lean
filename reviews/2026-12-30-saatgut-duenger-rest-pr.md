# Review vor dem PR: Saatgutgesetz 1997 und Düngemittelgesetz 2021 (saatgut-duenger-rest)

Geprüft: `SaatG/Sortenzulassung.lean`, `SaatG/Strafen.lean`, `DuengMG/Zulassung.lean`, `Fragen/SaatgutDuenger.lean`, Befund-Zeile.
Grundlage: die lokal gespeicherten Gesetzestexte und RIS-Seiten, keine neue RIS-Abfrage. Die Randfälle zu Befund 1 sind mit `#eval` nachgerechnet.

## Schritt 1: eigene Antworten (vor dem Lesen des Codes) gegen das Modell

| Frage | Eigene Antwort | Modell | Abgleich |
| --- | --- | --- | --- |
| a) Antrag, Ablauf Ende 2036 | 31. 12. 2034 rechtzeitig (außer man verschiebt rückwärts); 2. 1. 2035 offen (§ 33 Abs 2 AVG); 3. 1. 2035 verspätet, vorbehaltlich Postlauf | offen / offen / verspätet | vertretbar; Postlauf siehe 7 |
| b) Zulassung 2026 | bis 31. 12. 2036, wenn nicht verlängert oder vorzeitig beendet | ebenso | gleich |
| c) Z 1, Wiederholung | 21 800 €, vorbehaltlich Subsidiarität | 21 800 € | gleich; siehe 9 |
| d) Verkauf ab 2. 3. 2026, Meldung am selben Tag | hängt an der Reihenfolge am Tag; Ausnahmen des § 1 Abs 5 DMG | offen | Ausnahmen fehlen, siehe 2 |
| e) Befristung zwölf Jahre | nein | nein | gleich |
| f) Veröffentlichung 14. 8. 2027 / 31. 8. 2027 / 15. 1. 2020 | 15. 11. 2027 / 30. 11. 2027 / 15. 4. 2020 oder später (COVID) | gleich; 15. 11. offen; nach 15. 4. 2020 offen | gleich; Karfreitag und 24. 12. siehe 1 |
| f) § 22 Abs 2 und 3 | 1. 1. 2025 und 15. 7. 2022 eingeschlossen | ebenso | gleich |

## Befunde

### Klasse 1 (falsches rechtliches Ergebnis)

1. **`SaatG/Sortenzulassung.lean`, `nichtWerktag` (damit `naechsterWerktag`, `ausgang`, `einwendungAusgang`, `covidBeruehrt`).**
   Als frei gelten nur Samstag, Sonntag und die Feiertage des ARG. § 33 Abs 2 AVG, den der Kopf selbst als mögliche Lesart nennt, erfasst auch
   Karfreitag und 24. Dezember (Wortlaut im Kopf von `Grundlagen/Fristende.lean`).
   Beleg: `einwendungAusgang ⟨2027,9,24⟩ ⟨2027,12,27⟩ = .verspaetet` (Fristende Freitag, 24. 12. 2027) und
   `einwendungAusgang ⟨2026,12,26⟩ ⟨2027,3,30⟩ = .verspaetet` (Fristende Karfreitag, 26. 3. 2027). Beides muss mindestens `offen` sein.
   Fix: die Regel `avg33` aus `Grundlagen/Fristende.lean` verwenden (AGENTS.md: Fristen nicht von Hand) und beide Fälle als Sätze festhalten.

2. **`DuengMG/Zulassung.lean`, `meldungVorAufnahme`/`meldungStrafbar`, `zulassungPflicht`; Kopf.**
   § 1 Abs 5 DMG 2021: Das Gesetz ist nicht anzuwenden auf Pflanzenschutzmittel, Düngeprodukte für nachweisliche Forschungs- oder
   Versuchszwecke, nachweisliche Rohstofflieferungen zur Weiterverarbeitung und Produkte ausschließlich für Zierwasserpflanzen. Das Modell hat
   dafür keine Eingabe und der Kopf nennt die Ausnahme nicht. Gegenfall: Wer ausschließlich Dünger für Zierwasserpflanzen ohne Meldung verkauft,
   bekommt `meldungStrafbar … none = .ja`; nach dem Gesetz ist § 16 nicht anzuwenden.
   Fix: Pflichtfeld oder Parameter „Ausnahme nach § 1 Abs 5“ (dann nicht strafbar nach diesem Gesetz), mindestens eine ausgewiesene Annahme im
   Kopf, in den Docstrings und in `frage_duenger_meldung`.

### Klasse 2 (falsche oder nicht gedeckte Aussage)

3. **`SaatG/Sortenzulassung.lean`, Kopf, „Übergangsrecht“.** „Das Gesetz enthält keine Übergangsregel für bestehende Sortenzulassungen; § 73
   betrifft nur das Zuchtbuch“. Das Inhaltsverzeichnis der gespeicherten Gesamtfassung führt **§ 74 „Zugelassene Sorten nach dem
   Pflanzenzuchtgesetz und dem Saatgutgesetz 1937“**, § 75 (anhängige Verfahren) und § 76 (sonstige Übergangsbestimmungen). Ihr Text fehlt dort
   und wurde nicht gelesen (ob aufgehoben oder gegenstandslos, ist offen). Außerdem rechnen `endeOhneVerlaengerung` und `letzteAbgabe` ohne
   Stichtag: `endeOhneVerlaengerung 1985 = 31. 12. 1995`, für eine Zeit vor dem Gesetz.
   Fix: Satz ersetzen durch „§§ 74 bis 76 (Übergang, darunter alte Sortenzulassungen) sind nicht gelesen“ und unter „Nicht modelliert“ führen;
   für Zulassungsjahre vor 1998 keine Aussage (`none`).

4. **`SaatG/Strafen.lean`, „Rechtsprechung“.** „VwGH 1999/07/0083 und 1999/07/0086 wenden § 71 in der Fassung 2000 an (Beträge in Schilling)“.
   Die Entscheidungen sind vom 15. 7. und 16. 9. 1999; die Fassung 2000 gilt erst ab 8. 7. 2000. 99/07/0083 ist ein Zurückweisungsbeschluss über
   eine Säumnisbeschwerde (Beschlagnahme) und wendet § 71 nicht an; er beschreibt ihn nur. Keine der beiden nennt Strafbeträge des § 71
   (die Schilling-Beträge in 99/07/0086 sind Kosten und Aufwandersatz).
   Fix: „VwGH 16. 9. 1999, 99/07/0086, wendet § 71 Abs 1 Z 1 lit a und Z 2 lit c in der Stammfassung an; zu den Strafbeträgen sagt er nichts.
   VwGH 15. 7. 1999, 99/07/0083, erwähnt § 71 bei der Einordnung des Verfalls.“

5. **Beide SaatG-Köpfe, frühere Fassungen.** `Strafen.lean` sagt zweimal „Frühere Fassungen (2002, 2000, 1997) sind nicht gelesen“, führt aber
   unter „Rechtsprechung“ an, der Wortlaut der Beträge 2002 und heute sei gleich. Die Fassungen 2000 und 2002 sind gespeichert und weichen in den
   Tatbeständen ab: Z 1 lit l lautete „gentechnisch verändertes Saatgut kennzeichnet“ (heute „in Verkehr bringt“), Z 2 lit f „§ 27
   Saatgutmischungen ins Inland verbringt“ (heute § 14). `Sortenzulassung.lean` sagt „Die Fassung 1997 ist gelesen“ (§ 55, § 60) und darunter
   „Die Fassungen von § 55 und § 60 vor 20. Juli 2002 sind nicht gelesen“.
   Fix: „gelesen, nicht modelliert“, mit den zwei Unterschieden bei § 71 (Fassung 1997 des § 71 nicht gelesen).

6. **`SaatG/Sortenzulassung.lean`, COVID-19.** „COVID-19-VwBG §§ 1 und 2: Fristen … wurden gehemmt“. Der Text dieses Gesetzes liegt nicht vor und
   ist nicht zitiert. Nach der Regelungsstruktur, die `Grundlagen/HemmungFruehjahr2020.lean` für das Gegenstück bei Gericht beschreibt, ist § 1
   eine Unterbrechung (Neubeginn am 1. Mai) und nur § 2 eine Nichteinrechnung; das gehört für das VwBG am Text geprüft. Das Ergebnis `offen`
   bleibt richtig.
   Fix: „ob §§ 1 (Unterbrechung) oder 2 (Nichteinrechnung) die Frist erfassen, ist nicht geprüft; nach dem Ende `offen`“, „gehemmt“ und „um die
   gehemmten Tage“ streichen.

7. **`antragAusgang`, `frage_saatgut_verlaengerung`, Postlauf.** Der Kopf nennt den Postlauf nur für § 55 und nur als „nicht geregelt“. Für § 60
   Abs 3 fehlt jeder Vorbehalt, die Frage sagt ohne Einschränkung „Am 3. Jänner 2035 ist der Antrag zu spät“. § 33 Abs 3 AVG regelt den Postlauf;
   ob er auf diese Fristen anzuwenden ist, ist nicht geprüft (Kenntnis des Prüfers, Text hier nicht vorliegend).
   Fix: Annahme „der Antrag geht an diesem Tag ein; ob eine rechtzeitige Aufgabe zur Post genügt (§ 33 Abs 3 AVG), ist offen“ für §§ 55 und 60,
   auch in der Antwort.

8. **`DuengMG/Zulassung.lean`, § 19 Abs 2.** Modultabelle und `site/module.md` nennen „§ 19 Abs 1 und 2“; Abs 2 („Der Versuch ist strafbar“) ist
   weder modelliert noch als ausgelassen genannt.
   Fix: „§ 19 Abs 1“ und eine Zeile unter „Nicht modelliert“.

9. **`SaatG/Strafen.lean`, `Gruppe.hoechstbetrag`, und `frage_saatgut_strafe`.** Der Docstring setzt „Wiederholungsfall“ mit „schon einmal
   bestraft“ gleich, ohne das als Lesart zu nennen; die Frage setzt ihn mit „das zweite Mal … in Verkehr bringen“ gleich. Nach der eigenen
   Definition gilt beim zweiten Mal ohne frühere Bestrafung 14 530 €.
   Fix: Lesart ausweisen; Frage: „nachdem man dafür schon einmal bestraft wurde“.

10. **`DuengMG/Zulassung.lean`, `altzulassungInVerkehr`, `.nein`.** Nach dem 1. 1. 2025 endet nur die Übergangserlaubnis des § 22 Abs 2. Dasselbe
    Produkt darf nach § 3 Abs 1 vertrieben werden (Typ, neuer Bescheid, EU-Düngeprodukt). Die Annahme „keine andere Grundlage“ steht nirgends;
    `.nein` liest sich als Verkaufsverbot.
    Fix: im Docstring „`nein`: nicht mehr aufgrund der Altzulassung; § 3 Abs 1 bleibt ungeprüft“.

11. **`site/beitraege/befunde/APneu.md`, neue Zeile.** „Die Sortenzulassung gilt zehn Kalenderjahre“ verkürzt „bis zum Ende des zehnten auf die
    Zulassung folgenden Kalenderjahres“. „ist ein Antrag am Sonntag offen und nicht nach vorn verschoben“ ist unverständlich und passt nicht zum
    Modell, das auch den 2. Jänner offen lässt. Die Zeile verlinkt kein Modul und landet damit unter „Übergreifend“.
    Fix: „… bis Ende des zehnten Folgejahres. Fällt das Ende der rückwärts gezählten Antragsfrist auf einen Sonntag, lässt das Modell offen, ob
    davor oder danach noch genügt.“ und Modulbezug ergänzen.

12. **Drei Köpfe, „Rechtsprechung“: Verweis auf `RIS-WEB.md` und „den Reader“.** Die Datei gibt es im Repository nicht; Leser können nichts
    nachprüfen, und der Name in Code-Schrift ist keine Deklaration (Link-Prüfung; hier nicht gebaut).
    Fix: Verweis streichen, Abfrage mit Datum und Suchbegriff nennen.

### Klasse 3 (kleiner)

13. **ECLI fehlt.** BVwG W127 2304544-1 (23. 6. 2025): `ECLI:AT:BVWG:2025:W127.2304544.1.00`; LVwG NÖ LVwG-S-2079/001-2025 (13. 2. 2026):
    `ECLI:AT:LVWGNI:2026:LVwG.S.2079.001.2025`. Die gespeicherten Seiten zu VwGH 99/07/0083 und 99/07/0086 zeigen keine ECLI; dort Datum angeben.
14. **`Sortenzulassung.lean`, „Rechtsprechung“.** „enthalten keine Entscheidung“ sagt mehr als die Suche: richtig ist „die Norm-Suche fand keine
    Entscheidung, die §§ 55, 59, 60 auslegt“. BVwG W147 2147175-1 (29. 1. 2018, `ECLI:AT:BVWG:2018:W147.2147175.1.00`) gibt den Wortlaut wieder
    und betrifft §§ 46 bis 50 (Sortenzulassung), nicht nur die genannten §§ 42, 71, 72. „Materialien und Fassungen“: Materialien wurden nicht
    gelesen.
15. **`DuengMG/Zulassung.lean`.** § 16 Satz 2 („Änderungen sind der Behörde bekanntzugeben“) fehlt unter „Nicht modelliert“.
16. **`Strafen.lean`, Kopf.** „Nicht modelliert“ steht doppelt (Absatz und Abschnitt); vor „## Geltungsbeginn“ fehlt die Leerzeile.
17. **`Sortenzulassung.lean`, Monatsrechnung.** Als Stütze steht § 902 Abs 2 ABGB; für eine Frist vor dem Bundesamt liegt § 32 Abs 2 AVG näher
    (ebenfalls als Lesart).

## Drei als „ohne Wirkung“ eingeordnete Abschnitte nachgelesen
- DMG §§ 0 bis 4: **nicht** ohne Wirkung (§ 1 Abs 5, Befund 2).
- SaatG §§ 65 bis 68: keine Frist, die die Rechnung ändert (§ 65 Abs 2 Z 4 nennt nur die Eintragung von Beendigung und Erstreckungsfrist). Bestätigt.
- DMG § 12 (aus §§ 10 bis 15): Anordnungen nach Abs 5, Tatbestand des § 19 Abs 1 Z 1 lit b, nur Höchstbetrag modelliert. Bestätigt.

## Gegengeprüft, in Ordnung
- § 71: alle vier Beträge, Zuordnung der 24 Buchstaben, Subsidiarität mit beiden Alternativen („oder“).
- § 59 Abs 1 bis 3, § 60 Abs 1 (höchstens zehn) und Abs 3; Fassungen § 60 Abs 3 (1997 „ein Jahr“, ab 8. 7. 2000 „zwei Jahre“).
- § 9 Abs 2 und 5, § 16, § 19 Abs 1 Z 2, § 22 Abs 2 und 3 samt Grenztagen.
- Wortlautzitate (`tools/zitate.py`: OK). Kein vollständiger Gate-Lauf.

## Erledigung

| Nr | Was geschah |
| --- | --- |
| 1 | Behoben: `nichtWerktag` erfasst Karfreitag und 24. Dezember; Satz `einwendung_karfreitag_heiligabend`. |
| 2 | Behoben: § 1 Abs 5 im Kopf; `meldungStrafbar` hat die Eingabe `ausgenommen`; die übrigen Funktionen setzen als genannte Annahme voraus, dass keine Ausnahme vorliegt. |
| 3 | Behoben: §§ 74 bis 76 als nicht gelesen genannt; `endeOhneVerlaengerung` gibt für Zulassungsjahre vor 1998 `none`. |
| 4, 5, 14 | Behoben: Rechtsprechung und frühere Fassungen neu gefasst. |
| 6 | Behoben: keine Aussage mehr zu Hemmung oder Unterbrechung; Ausgang bleibt `offen`. |
| 7 | Behoben: Postlauf als nicht geprüft in Kopf und Frage. |
| 8, 15 | Behoben: Modultabelle und „Nicht modelliert“. |
| 9, 10, 11, 12, 13, 16, 17 | Behoben (Docstrings, Frage, Befund-Zeile, Köpfe, ECLI). |

Aus einer zweiten Durchsicht nur der Lean-Aussagen: `zulassungsEnde` hat einen eigenen Ergebnistyp (`Befristung`), null Jahre sind weder
Befristung noch Verlängerung, Beispielsätze sind als „Beispiel zur Definition“ gekennzeichnet, die Fragen belegen ihre Antworten mit
dem Satz, § 9 Abs 5 „spätestens jedoch nach zehn Jahren“ ist Satz 3 und nicht mehr als offene Frage geführt. Alle modellierten
Paragraphen haben Stellen-Schlüssel (`tools/stellen.py` ohne Befund für diese Module).

## Schlussdurchsicht vor dem PR

Eine weitere frische KI-Instanz hat alle Definitionen und Satzaussagen nach den Korrekturen mit dem Gesetzestext verglichen.
Kein falsches Ergebnis. Geändert sind nur Texte: Der DMG-Kopf nannte für `zulassungsEnde` noch `none` statt `vorFassung`; im
Docstring von `letzteAbgabe` stand eine Wendung in Anführungszeichen, die nicht im Gesetz steht, und die Annahme zum
Zeitpunkt des Erlöschens fehlte; im Kopf von `SaatG/Strafen.lean` fehlte der Grund der Aufhebung in VwGH 99/07/0086
(Konsumtion).
