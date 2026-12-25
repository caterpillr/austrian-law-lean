# Review GewO 1994, Paket 2 (§§ 42 bis 71b)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nach kleinem Fix**. Klasse 1: 5, Klasse 2: 9, Klasse 3: 3, Klasse 4: 6.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 44 Satz 3 mit § 43 Abs 3** (`p44/t1/satz3`), GewO/FortbetriebDauer42.lean:324. `masse44` prüft beim Verzicht nur Behörde und Frist; `wer` wird nicht gelesen. Verzichtet ein beliebiger Dritter (`wer := .anderer`), kommt `nieEntstanden`. Richtig: nur der Insolvenzverwalter („Er kann auch …“), sonst `nein` bzw. `offen`; Test dazu.
2. **§ 57 Abs 5** (`p57/abs5/satz1`), GewO/Bestellungen54.lean:297. `anzeigeRechtzeitig` sieht nicht darauf, ob die Veranstaltung vor dem 30. Oktober 2026 lag. Beispiel: Veranstaltung 10. März 2025, Anzeige 3. Februar 2025 (fünf Wochen vorher) gibt `offen`. Richtig: `nein`, damals galten eindeutig sechs Wochen; `offen` nur, wenn der Stichtag ab 30. Oktober 2026 liegt. (BGBl. I Nr. 100/2026: in Kraft mit Ablauf des Kundmachungstages, keine Übergangsregel.)
3. **§ 57 Abs 8** (`p57/abs8`), GewO/Bestellungen54.lean:341–363. „Die Bestimmungen der Abs. 5 bis 7 gelten nicht“ im Privathaushalt, das rechnet nur `anzeigepflichtig`. `zusendungVollstaendig`, `mussUntersagen` und `darfDennochStattfinden` (auch `inhaltVollstaendig`, `anzeigeRechtzeitig`) kennen den Privathaushalt nicht; `mussUntersagen` verlangt also auch bei der Party zu Hause die Untersagung. Richtig: Eingabe `imPrivathaushalt` oder `Veranstaltung` durchreichen.
4. **§ 68 Abs 1 Satz 2** (`p68/abs1/satz2`), GewO/Bezeichnung63.lean:277. `rechtBleibt` gibt ohne jede Änderung `false` („Recht bleibt nicht“); der Satz `wappen_ohne_auszeichnung` schreibt das fest. Richtig: die Änderungen dürfen auf das Ergebnis keinen Einfluss haben (`v ≠ .keine`).
5. **Frage „Brot von Haus zu Haus“**, Fragen/Gewerbe. „Andere brauchen dafür eine Anmeldung oder eine Bewilligung der Gemeinde“ ist falsch: Die Anmeldung nach § 53 Abs 1 Z 1 erfasst Brot nicht. Richtig etwa: ‚Andere dürfen Brot so nur mit einer Bewilligung der Gemeinde anbieten, und die gibt es nur für kleine Betriebe mit eigenen Erzeugnissen.‘

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

6. **§ 50 Abs 2, Unionsrecht fehlt** (`p50/abs2/satz1`), GewO/AusserHaus50.lean:246. VwGH 2001/04/0213 (Rechtssätze X01, X02, gelesen) gibt EuGH C-322/01 wieder: Ein absolutes Versandverbot für nicht verschreibungspflichtige Arzneimittel ist nach Art 30 EG nicht zu rechtfertigen; und C-497/03: das frühere Versandverbot für Nahrungsergänzungsmittel in § 50 Abs 2 verstieß gegen Art 28 EG. Modul und Befund sagen ohne Vorbehalt `unzulaessig`; der Kopf zitiert dazu nur VfGH G74/01 (‚nicht beanstandet‘). Richtig: Spannung mit **Art:** Unionsrecht, Hinweis bei G74/01 und eigener Ausgang für Versand rezeptfreier Arzneimittel aus der EU.
7. **§ 53 Abs 1 Z 2, Verweis auf § 189 Abs 1 Z 2 UGB** (`p53/abs1/z2`), GewO/Feilbieten53.lean:93. Bis 19. Juli 2015 war Z 2 die Umsatzschwelle von 700 000 Euro (`NOR40114059`, nachgesehen); heute ist Z 2 die Personengesellschaft ohne natürlichen Vollhafter, die Schwelle steht in Z 3. Das Modul merkt das nicht, die Eingabe `buchfuehrungspflichtNachUgb` lässt beide Lesarten zu. Richtig: Spannung (Art: Novelle), Lesart benennen, Fehlerseite erwägen.
8. **§ 63 Abs 4** (`p63/abs4`), GewO/Bezeichnung63.lean:201. `namensaenderungRechtzeitig` sagt `nein`, sobald die Anzeige nach Fristende einlangt, auch wenn sie in der Frist zur Post ging (§ 33 Abs 3 AVG). `rechtzeitigVerzicht` behandelt das als `offen`. Richtig: Postaufgabe als Eingabe, sonst `offen`.
9. **§ 70 Abs 1 und 2** (`p70/abs1/satz3`, `p70/abs2`), GewO/Schutz69.lean:212. `darfArbeitAusfuehren` kennt die Lehrlingsausbildung nicht: Ein nicht befähigter Lehrling bekommt `nein`, obwohl Abs 1 der Ausbildung nicht entgegensteht. Ohne Verordnung kommt `ja`, obwohl dort nichts geregelt ist. Richtig: Abs 2 einrechnen, sonst `offen` bzw. eigener Ausgang.
10. **§ 71 Abs 1, § 70 Abs 3**, GewO/Schutz69.lean:224 und :258. ‚Nicht verboten‘ wird `ja`: `darfMaschine` für ungefährliche Maschinen, mit Erklärung oder in den Ausnahmen; `verordnungZulaessig`, sobald der Arbeitnehmerschutz den Zweck nicht erreicht. Der Text nennt nur eine notwendige Bedingung. Richtig: Ergebnistyp ‚nach diesem Absatz nicht verboten‘.
11. **§ 46 gegen § 52 Abs 1** (`p52/abs1/satz1`), GewO/Betriebsstaetten46.lean:185. `anzeigepflichtig` gibt für `.sonstiger` `ja`; Automaten unterliegen aber „nicht dem § 46 Abs. 1 bis 3“. Weder Ort noch Kopf kennen die Ausnahme. Richtig: Ausnahme oder Verweis auf `automatAnzeigePflichtig`.
12. **§ 57 Abs 5, Veranstaltungen nicht an Privatpersonen** (`p57/abs5/satz1`), GewO/Bestellungen54.lean:277. Abs 5 nennt die Privatpersonen als Voraussetzung nicht ausdrücklich (nur Z 4 setzt sie voraus); das Modell sagt fest `nein`. Richtig: `offen` oder als Lesart in Kopf und Docstring begründen.
13. **§ 57 Abs 7 Satz 2** (`p57/abs7/satz2`), GewO/Bestellungen54.lean:356. `darfDennochStattfinden` kennt die Ware nicht: Eine nach Abs 4 verbotene Waffen-Party, angezeigt und ohne Bescheid, ‚darf stattfinden‘. Richtig: Verbot nach Abs 4 vorschalten.
14. **Nicht modelliert, Grund trägt nicht:** § 47 Abs 3 Satz 1 (Pflicht, Bestellung **und Ausscheiden** anzuzeigen; der Grund ‚Wirkung steht in Abs 4‘ deckt das Ausscheiden nicht); § 62 Abs 1 Satz 4 (Identitätsnachweis ist Voraussetzung des Antrags, `anspruchAufLegitimation` fragt ihn nicht); § 68 Abs 3 (zwei Monate Frist für das Gutachten).

### Klasse 3 (schwacher Satz oder Test)

15. Funktionen, die nur die Eingabe zurückgeben oder nachsprechen: `zeichenErforderlich`, `lehrlingAusbildungSteht` (bei `false` kommt ‚nein‘, obwohl Abs 2 dazu schweigt), `ecgPflichtenDaneben`, `legitimationMitzufuehren`, `legitimation53`, `p57Anwendbar`, `daten`. `@key p69/abs1/satz6` (ab 1996) wird nirgends gerechnet.
16. § 62 Abs 4 Satz 2: `freiheitsstrafeMonate : Nat` kann drei Monate und einige Tage nicht darstellen, obwohl das „drei Monate übersteigenden“ erfüllt.
17. Fehlende Grenztests: Verzicht der Masse durch Unbefugte; § 57-Anzeige zu Veranstaltungen vor dem 30. Oktober 2026; Privathaushalt bei Abs 6 und 7; Lehrling ohne Befähigung.

### Klasse 4 (Prosa, Form)

18. GewO/Feilbieten53.lean:31: ‚§ 53a: keine Treffer‘ stimmt nicht. VwGH 2011/04/0049 (X01, gelesen) betrifft § 53a: Ausübungsvorschrift; das allgemeine Handelsgewerbe berechtigt auch zum Feilbieten von Lebensmitteln. Ergebnisse ändert er nicht.
19. § 47 Abs 4: ‚Nur wer … ist befreit‘ (Befund, Docstring): Der Text sagt „ist … befreit, wenn“ ohne ‚nur‘.
20. Fragen Werbefahrt und Vertreter: Bei der Werbefahrt fehlt ‚bei Waren‘ (§ 59 gilt nicht für Dienstleistungen, etwa Reisebuchungen). Wer schon unterschrieben hat, erfährt nichts vom Rücktritt nach KSchG oder FAGG (14 Tage; Voraussetzungen in den Modulen).
21. Doppelt zu Paket 1: `seit` siebenmal neu statt `GewO.Ausnahmen3.seit`; der Typ `Befreiung` neben `Geschaeftsfuehrer39.Befreiung` mit anderen Konstruktoren; die Wohnsitzausnahme des § 47 ist freie Wertung, obwohl `Geschaeftsfuehrer39.wohnsitzGenuegt` sie rechnet. `Fortbetrieb41` sagt noch, §§ 42 ff seien nicht modelliert. Widersprüche in Ergebnissen: keine gefunden.
22. Die Köpfe sagen ‚vor der Fassung keine Antwort‘, aber `rechtzeitigVerzicht`, `befugt43`, `verzicht43`, `widerrufWirksam`, `zustehen43`, `anzeigender`, `anzeigeInOrdnung`, `verstaendigen`, `einvernehmen50`, `gemeindeGrundlage`, `daten` antworten ohne Datum. `ruecktritt54alt` beginnt willkürlich 2000.
23. Kleines: `legitimationMitzufuehren` ist auch für Druckwerke erst ab 30. Oktober 2026 (§ 58 gilt seit 2025); Modultabelle Feilbieten nennt `gemeindeGrundlage` als Satz; Tippfehler `ablaufSteltBevor`; `zuEntziehen` zählt den Zustelltag als ‚nach Zustellung‘; Schutz69 hat keinen Abschnitt Rechtsprechung; `masse44` nutzt nach der Aufhebung `nichtBerechtigt` (‚nach § 41 nicht berechtigt‘).

## Werkzeuge

* stellen `--streng`: 113/113 Absätze, 286/286 Sätze; 0 Fehler, 0 Warnungen.
* hinweise (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 19 Rechtssatz-Zitate geprüft.
* zitate_gate: keine Fehlzitate in den sieben Modulen und in Fragen/Gewerbe (Gesamtbestand 1512, gedeckelt 1581).
* kernlogik: 0 harte Verstöße; 7 Warnungen, keine in den neuen Modulen.
* doppelte Sätze: nur Namensgleichheit (`fassungsgrenzen`; `anzeige_vier_wochen` auch in VbgVAG, `anzeige_wochenende` auch in KHVG), andere Namensräume. Spannungsnamen: keine Meldung. Beide Spannungen tragen die gültige Art ‚Novelle‘.
* Mutation: nicht gelaufen (Auftrag). Laut Paketbericht 55 Überlebende, nicht nachgeprüft.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `standZwischen`, `frueher`, `ende42`, `verlassenschaft42` | § 42 | stimmt (sechs Gründe, frühester; Z 6 auch teilweise) |
| `rechtzeitigVerzicht` | § 43 Abs 3 S 1 | stimmt (Monat, AVG/Übereinkommen offen) |
| `befugt43`, `verzicht43` | § 43 Abs 3 | stimmt |
| `widerrufWirksam` | § 43 Abs 3 S 2 | stimmt |
| `zustehen43`, `angehoerige43` | § 43 Abs 1, 2 | stimmt; Alter 24 ist Eingabe |
| `anzeigender`, `anzeigeInOrdnung` | §§ 42–45 | stimmt |
| `masse44` | § 44 | Abweichung (1) |
| `zwang45` | § 45 | stimmt |
| `namenspflicht65`, `erfuellt65` | § 65 | stimmt (Zwangspächter fehlt im Text) |
| `berechtigt46`, `massgeblicherTag`, `anzeigeRechtzeitig`, `anzeigestand`, `verstaendigen` | § 46 | stimmt |
| `anzeigepflichtig` (46) | § 46 Abs 3 | Abweichung (11) |
| `entspricht47`, `befreiung47` | § 47 Abs 2, 4 | stimmt; Prosa (19) |
| `recht48` | § 48 | stimmt (Z 18, 55, 65, 80; Einlangen) |
| `erlaubt50` | § 50 Abs 1 | stimmt, alle elf Ziffern |
| `versand50` | § 50 Abs 2–4 | Wortlaut stimmt; Unionsrecht (6) |
| `einvernehmen50` | § 50 Abs 3 | stimmt |
| `automatAnzeigePflichtig`, `zapfstelleIstBetriebsstaette`, `automatVerboten` | § 52 Abs 1–3 | stimmt |
| `gemeindeDarfUntersagen` | § 52 Abs 4 | stimmt |
| `z1Erfuellt`, `ausland51` | § 51 Abs 1, 2 S 1 | stimmt (befugte Ausübung in Abs 1 und 2 zusammengezogen) |
| `gleichstellung51`, `verbotNachAbs3`, `zuwiderhandlungStrafbar` | § 51 Abs 2, 3 | stimmt |
| `darf51a` | § 51a | stimmt |
| `bestellungenAusland` | § 62 Abs 8 | stimmt |
| `freiGewerbeWare`, `landwirtWare`, `darfAnbieten` | §§ 53, 53a | stimmt |
| `bewilligungZuErteilen` | § 53 Abs 1 Z 2 | Verweis (7); Anhörung der Kammer wirkt als Voraussetzung |
| `gemeindeGrundlage`, `gemeindeDarfBeschraenken`, `mitzufuehren`, `legitimation53` | § 53 Abs 2–5 | stimmt |
| `aufsuchenDienstleistung`, `entgegennahmeDienstleistung` | § 54 | stimmt |
| `ruecktritt54alt` | § 54 Abs 3 alt | stimmt (Woche, schriftlich, Absendung) |
| `warenVerbot`, `aufsuchenWare` | § 57 Abs 1–3 | stimmt, alle Warengruppen |
| `veranstaltungVerboten` | § 57 Abs 4 | stimmt |
| `anzeigepflichtig` (57) | § 57 Abs 5, 8 | Abweichung (12) |
| `behoerdenort`, `inhaltVollstaendig` | § 57 Abs 5 | stimmt, Privathaushalt (3) |
| `anzeigeRechtzeitig` (57) | § 57 Abs 5 | Abweichung (2) |
| `zusendungVollstaendig`, `mussUntersagen` | § 57 Abs 6, 7, 7a | Abweichung (3) |
| `darfDennochStattfinden` | § 57 Abs 7, 7a | Abweichung (3, 13); „zwei Wochen“ stimmt |
| `legitimationMitzufuehren`, `sammelnDruckwerke`, `p57Anwendbar` | § 58 | stimmt (15, 23) |
| `p57bis59Anwendbar`, `entgegennahme`, `bestellscheineDurchDritte` | §§ 59, 61 | stimmt |
| `anspruchAufLegitimation` | § 62 Abs 1 | Identitätsnachweis fehlt (14) |
| `zuVersagen`, `zuEntziehen` | § 62 Abs 4 | „mehr als 180“ stimmt; (16, 23) |
| `bestaetigungGilt`, `ablauf`, `neuerAntragMoeglich`, `gueltig` | § 62 Abs 3, 5, 6 | stimmt (zwei Monate, zehn Jahre, sechs Monate) |
| `daten`, `loeschfristen` | §§ 62 Abs 2, 62a | stimmt (10 und 11 Angaben; 6 Monate, 2 Jahre) |
| `namensregel`, `angaben`, `kennzeichnet`, `ausdruckZulaessig`, `zusatzZulaessig` | §§ 63, 64 | stimmt |
| `namensaenderungAnzeigepflichtig` | § 63 Abs 4 | stimmt |
| `namensaenderungRechtzeitig` | § 63 Abs 4 | Abweichung (8) |
| `bezeichnungErfuellt` | § 66 | stimmt |
| `darfVerliehenWerden`, `darfWappenFuehren`, `zuWiderrufen` | § 68, § 376 Z 10 | stimmt |
| `rechtBleibt` | § 68 Abs 1 S 2 | Abweichung (4) |
| `fachkraftPflicht`, `fachkundig`, `anstellungGenuegt` | § 69 Abs 1 | stimmt, alle zehn Gewerbe |
| `abs1und2Gelten`, `darfAuftragen`, `darfAbweichungZulassen`, `zustaendig` | § 69 Abs 3–6 | stimmt |
| `jedenfallsUmweltbelastung` | § 69a | stimmt |
| `darfArbeitAusfuehren`, `lehrlingAusbildungSteht`, `verordnungZulaessig` | § 70 | Abweichung (9, 10, 15) |
| `giltAlsInverkehrbringen`, `zeichenErforderlich`, `hinweispflichtGebraucht` | § 71 Abs 2, 6, 7 | stimmt (15) |
| `darfMaschine` | § 71 Abs 1 | Umkehrschluss (10) |
| `standDerTechnik`, `istIppcAnlage`, `istUmweltverschmutzung`, `istCo2Strom` | §§ 71a, 71b | stimmt |

## Zusatzfragen

1. **Nicht modelliert** (§§ 46–48, 50–52, 54–62a): § 47 Abs 1 trägt (Definition, ‚kann‘). § 47 Abs 3 S 1 trägt nur halb, S 2 trägt. § 51 Abs 4 trägt. § 52 Abs 3, § 54 Abs 2 S 2, § 57 Abs 2, § 62 Abs 1 S 5, Abs 2 S 3, Abs 3 S 2, Abs 7, Abs 8 S 3, § 62a Abs 3 und 5 tragen; § 62 Abs 1 S 4 nicht (14). § 71a Abs 1: ‚Paket 3‘ ist ein Aufschub, kein inhaltlicher Grund; der Abs enthält Kriterien, keine Frist. § 71b Z 2–9: Begriffe, trägt.
2. **§§ 42–45:** Beginn und alle Endgründe stimmen (Verlassenschaft sechs; Masse Aufhebung; Zwangsverwalter Einstellung; Pächter Pachtende). Ehegatte und Kinder haben im Text hier kein Ende; das Alter 24 ist Eingabe. Verzicht: Frist, Behörde, Vertretung, Gericht, Unwiderruflichkeit stimmen; bei der Masse fehlt die Person (1). Zu Paket 1 siehe 21; Filialgeschäftsführer und § 39 widersprechen einander nicht.
3. **§§ 46–48:** Tag der Aufnahme, Einlangen, freier Tag (`offen` bis zum nächsten Werktag), beide Ausnahmen, Verlegung stimmen; Automaten-Ausnahme fehlt (11).
4. **§§ 50–52:** Alle Waren und die Ausnahme Kontaktlinsen stimmen, beim Automaten richtig ohne Ausnahme; Gemeindeverordnung (Umkreis nur bei Schulen und Plätzen, Aufnahmestellen ohne Umkreis, Unmündige) stimmt. Unionsrecht fehlt (6). Beide Fehlerseiten am RIS-Text nachgeprüft (`NOR12082310`, `NOR12082299`; § 55 steht nicht in der geltenden Fassung): Befund und Folge stimmen, Ton verständlich.
5. **§§ 53, 53a:** wer, Bewilligung, Waren, Gemeinde stimmen; UGB-Verweis (7), Rechtsprechung (18).
6. **§§ 54, 57, 59:** Verbote, Waren und Veranstaltungen stimmen. An beiden RIS-Fassungen (`NOR40247747`, `NOR12082309`) und am BGBl. I Nr. 100/2026 nachgeprüft: sechs statt vier Wochen, § 54 Abs 3 entfallen, in Kraft mit Ablauf des Kundmachungstages (Fassung ab 30. Oktober 2026). Karfreitag und 24. Dezember über `Grundlagen.Fristende`. Fehler 2, 3, 12, 13. Ersatz des Rücktritts: § 3 KSchG (dort auch bei Verstoß gegen §§ 54, 57, 59) oder FAGG; im Kopf steht nur das KSchG im Befund.
7. **§§ 62, 62a:** Schwellen, Tilgung, Befürchtung, Gültigkeit, neuer Antrag, Fristenden stimmen (letzter Tag zählt); 14, 16, 23. `gueltig` kennt die Entziehung nach Abs 4 S 3 nicht.
8. **§§ 63–71b:** Name, Kapitalgesellschaft (über Firmenbuch/juristische Person), Zusatz beim Fortbetrieb, Wappen, Fachkraft, Maschinen stimmen bis auf 4, 8–10.
9. **Vier Fragen:** Alle haben Frage, Antwort, klare Antwort am Anfang, drei bis vier kurze Sätze, ‚Sie‘, keine Sätze über das Modell. Die Lean-Sätze tragen jeweils den Kern, nicht die Nebensätze (Waffen, Grabsteine, Automatenraum, Geschäft). Brot ist falsch (5), Werbefahrt unvollständig (20). Eine Frist versäumen kann man durch die Antworten selbst nicht, wohl aber den Rücktritt übersehen.
10. **Rechenprobe:** Verzicht ab 24. November 2026: AVG bis 28. Dezember, sonst 24. (stimmt). Betriebsstätte Samstag 3. Oktober: 5. `offen`, 6. `nein` (stimmt). § 51: WTO-Bürger ohne Marktzutritt `nichtNachDiesenAbsaetzen` (stimmt). Bewilligung mit Buchführungspflicht `nein` (stimmt). Untersagung: 10. Dezember minus 14 Tage = 26. November (stimmt); Legitimation 2. März 2025: Ende 2. März 2035, Antrag ab 2. September 2034 (stimmt). Namensänderung 2. März + 28 = 30. März (stimmt). Maschine, Gefahr offen mit Erklärung `ja` (stimmt nach Modell, siehe 10).
11. **Nicht modelliert, alle Module:** §§ 42–45 ohne Auslassung; die zwei Prosapunkte tragen. §§ 63–68: § 67 und § 68 Abs 1 S 1 tragen, § 68 Abs 3 nicht (14). §§ 69–71b: Verordnungsermächtigungen und beispielhafte Inhalte tragen; § 71 Abs 5 S 1 (Akkreditierungsstelle ist heranzuziehen) ist eine Pflicht ohne Folge im Text, vertretbar. Sonst siehe 1.
12. Siehe 4, 9, 10, 12, 15, 19. `Bool` statt Wertung an keiner Stelle ergebnisändernd gefunden. Toter Parameter: `wer`, `eigenberechtigt`, `zustimmungGericht` in `masse44` (1). Sätze ohne Rechtsgehalt: `daten_anzahl`, `ziffern_p48_in_p94` (Konsistenzprobe), `fassungsgrenzen`.
13. **@key:** im Wesentlichen wird gerechnet. Nur zugeordnet: `p69/abs1/satz6`; `p50/abs4` (die Einstufung ist Eingabe, vertretbar); `p62a/...` nur als Liste in `daten`.
14. **Schnittstellen und Rechtsprechung:** siehe 9, 21 und Tabelle unten.
15. **Übergang:** vor der jeweiligen Fassung `none` (Ausnahmen: 22). § 54 und § 57 geben vor dem 30. Oktober 2026 `none`, obwohl Abs 1–4 des § 57 gleich waren: ehrlich. Keine Bestimmung der §§ 376 ff mit Einfluss gefunden außer § 376 Z 10 (gerechnet).

## Rechtsprechung

Abfragen VwGH zu §§ 43, 46, 50, 52, 53, 57, 62 (1, 28, 19, 40, 0, 6, 1 Treffer), dazu §§ 47, 53a, 54, 59, 63 (4, 1, 0, 7, 1); 15 Rechtssätze frisch abgerufen, die zitierten aus dem Zwischenspeicher gelesen (nur Rechtssätze, keine Volltexte).

| Nummer | passt |
|---|---|
| VwGH 2010/03/0084 X01 | ja |
| VwGH Ra 2018/04/0146 L02, L04 | ja |
| VwGH Ra 2020/11/0077 L06 | ja |
| VwGH 2003/10/0131 X01 | ja |
| VwGH Ra 2016/04/0128 L01 | ja |
| VfGH G74/01 | ja, aber ohne den Hinweis auf EuGH C-497/03 (6) |
| VwGH Ra 2026/04/0008 L09, L11 | ja |
| VwGH Ra 2026/04/0110 L04 | ja |
| VfGH V106/95, V34/11 | ja |
| VwGH 2009/04/0213 X01 | ja |
| VwGH 2000/04/0210 X01, X04 | ja |
| VwGH 2001/04/0074 X01 | ja |
| OGH RS0060157 | ja |
| VwGH 2000/04/0147 X01 | ja |
| VwGH 96/04/0111 X01 | ja |

Weitere gelesene Treffer: Ra 2026/04/0102 L01 (Betriebsraum) und Ra 2026/04/0110 L04 stützen das Modell; Ra 2024/11/0033 (enger Automatenbegriff), Ro 2018/04/0010 (Stromtankstellen), Ra 2018/04/0146 Rechtssatz 9 (Kühlcontainer für Leichen ist nicht nach § 46 Abs 3 Z 2 ausgenommen), 2007/04/0178 (Legitimation, Befürchtung) ändern kein Ergebnis. 2001/04/0213 und 2011/04/0049: Befunde 6 und 18.

## Satz für Satz

In Ordnung: §§ 42, 43, 45, 48, 51, 51a, 53a, 54, 58, 59, 61, 62a, 64–67, 69, 69a, 71a, 71b. Befunde: § 44 (1), § 46 (11), § 47 (14, 19), § 50 (6), § 52 (11), § 53 (7), § 57 (2, 3, 12, 13), § 62 (14, 16), § 63 (8), § 68 (4, 14), § 70 (9, 10), § 71 (10).

RIS-Schreibfehler (nur genannt): ‚Pachverhältnisses‘ (§ 45), ‚Repulik‘ (§ 68), ‚WTO-Abkommes‘ (§ 51), fehlender Punkt nach ‚speichern‘ (§ 62a Abs 4), Verweise in § 50 Abs 1 Z 5, § 52 Abs 1 und § 53 Abs 1 Z 2.

## Eigene Mutanten

Keine (Auftrag). Nichts gebaut; die Befunde sind aus dem Code gelesen.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kompilieren und Beweise; Mutation; Verordnungen; Volltexte der Entscheidungen; Materialien; die CLP-Einstufung zu § 50 Abs 4; die EuGH-Urteile selbst (nur wie vom VwGH wiedergegeben); Rechtsprechung zu §§ 66, 68, 69–71b über das Zitierte hinaus.

## Erledigung

Alle 23 Befunde am Normtext nachgeprüft; alle tragen. Nummern wie oben.

1. `masse44` hat eine eigene Erklärung (`VerzichtMasse`); `befugt44`: Insolvenzverwalter ja, Schuldner offen, Dritter nein (`verzicht_der_masse_nur_verwalter`). Die übrigen Stellen (`befugt43`, `verzicht43`) lesen `wer`; `zwang45` kennt keinen Verzicht.
2. `anzeigeRechtzeitig`: Veranstaltungen vor dem 30. Oktober 2026 nach sechs Wochen (`anzeige_alte_veranstaltung`).
3. Alle Funktionen zu § 57 Abs 5 bis 7a nehmen die `Veranstaltung`; im Privathaushalt `nichtAnwendbar`.
4. `rechtBleibt` fragt die Art der Änderung; Rechtsform- und Inhaberwechsel lassen das Recht unberührt.
5. Brot: Antwort und Satz neu (Anmeldung genügt nicht, Bewilligung nur für kleine Betriebe mit eigenen Erzeugnissen).
6. Spannung (Unionsrecht) und eigener Ausgang `unionsrecht`; Hinweis bei G74/01. C-322/01 selbst gelesen; C-497/03 bei CELLAR nicht abrufbar (HTTP 404), dafür die Wiedergabe in VwGH 2001/04/0213 X02. Nahrungsergänzungsmittel stehen nicht mehr in § 50 Abs 2 und waren schon vorher nicht verboten.
7. Spannung (Novelle), `ausschlussBuchfuehrung` rechnet beide Lesarten, Fehlerseite.
8. Gemeinsame Funktion `mitPostaufgabe` für § 43 Abs 3 und § 63 Abs 4.
9. `darfArbeitAusfuehren` rechnet Abs 2 ein; ohne Verordnung `nichtBezeichnet`.
10. Ergebnistyp `Verbotsstand` für `darfMaschine` und `verordnungZulaessig`.
11. `Ort46.selbstbedienungsautomat`: keine Anzeige nach § 46.
12. Nicht an Privatpersonen: `offen`, begründet in Kopf und Docstring.
13. `darfDennochStattfinden` gibt bei verbotener Ware `verbotenNachAbs4` (`verbotene_darf_nie`).
14. Gerechnet: `ausstehendeAnzeigen47` (auch Ausscheiden; `befreiung47` endet damit), Identitätsnachweis und Daten in `anspruchAufLegitimation`, `gutachtenFristgerecht68`.
15. Gestrichen: `zeichenErforderlich`, `lehrlingAusbildungSteht`, `ecgPflichtenDaneben`, `legitimationMitzufuehren`, `legitimation53`, `p57Anwendbar`, `daten` (jeweils `@nicht-modelliert` mit Grund); `p69/abs1/satz6` ebenso.
16. Freiheitsstrafe in Monaten und Tagen (`ueberDreiMonate`).
17. Grenztests ergänzt.
18. VwGH 2011/04/0049 zu § 53a zitiert.
19. ‚Nur‘ gestrichen; Satz jetzt `befreiung_mit_eignung`.
20. Werbefahrt: nur Waren; Rücktritt nach § 3 KSchG oder § 11 FAGG, mit Beweis. Die Vertreterfrage nennt Vitaminpillen (eine Ware) und bleibt.
21. `Ausnahmen3.seit`, `wohnsitzGenuegt`, `fortbetriebsrecht` (neu `kind43`, Ende mit 24) benutzt; der Typ heißt `Befreiung47`, weil er anders als `Geschaeftsfuehrer39.Befreiung` ein ‚befreit, wenn‘ abbildet. Kopf von `Fortbetrieb41` nachgezogen.
22. Die Köpfe nennen die Funktionen ohne Datum; `ruecktritt54alt` beginnt am 19. März 1994 (`NOR12082309`).
23. Tippfehler, Modultabelle, Zustelltag (`offen`), Rechtsprechung in `Schutz69`, `Stand43.beendet`.

Außerdem: die Sätze `fassungsgrenzen` tragen jetzt die Paragraphennummer, `anzeige_vier_wochen` heißt `werbeveranstaltung_vier_wochen`, `anzeige_wochenende` heißt `anzeige_betriebsstaette_wochenende`.

Dazu kam beim Nachprüfen: § 57 Abs 6 spricht von ‚die Veranstaltung‘; in Betriebsstätte oder Wohnung des Gewerbetreibenden geben `zusendungVollstaendig` und (bei Verstoß) `mussUntersagen` jetzt `offen`.

Mutation der geänderten und neuen Definitionen (`tools/mutiere.py`, `-j 1`): 354 Mutanten, 293 gültig, 269 getötet, 24 überlebt. Nach zusätzlichen Grenztests bleiben 17, alle gleichwertig: 7 Fassungskonstanten
mit demselben Datum, 5 vertauschte Glieder einer kommutativen Verknüpfung, 2 `argKalender` bei zurückberechneten Fristen, 3 Zweige, die bei keiner Eingabe verschieden ausgehen.

Kein Gate und kein Vollbau; gebaut mit `--wfail` sind die geänderten Module und ihre Aufrufer. Der Linkcheck der Webseite ist nicht gelaufen.

Offen: C-497/03 im Volltext; Versand rezeptfreier Arzneimittel aus Drittstaaten; die Volltexte der VwGH-Rechtssätze zu § 69.

