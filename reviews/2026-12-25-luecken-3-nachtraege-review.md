# Review: Lücken, Paket 3 (`git diff main...luecken-3`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

## Befunde

1. **Klasse 1, § 108 Abs 3 BAO (Rückschritt durch das Paket).** `AustrianLawLean/FinStrG/Verkuerzungszuschlag.lean:164,202` (auch `WrBaumSchG/Abgabe.lean:202`, Kalender). Diese Module rechnen BAO-Fristen mit `Regel.avg33`, das den 24. Dezember jetzt erst ab März 2013 als frei zählt. Die BAO nennt ihn schon in der Fassung für 1995 und 2012 (`NOR12043881`): „gesetzlichen Feiertag, Karfreitag oder 24. Dezember“. Beispiel: Festsetzung 10. 12. 2012, `zustimmungsfrist` endet jetzt Montag, 24. 12. 2012; richtig ist der 27. 12. Richtig wäre eine eigene Regel ohne Stichtag für die BAO, mit Test. `UStG.Meldepflicht` (ab 2020) ändert sich im Ergebnis nicht.
2. **Klasse 1, § 21 Abs 4 Satz 3 MRG (`10002531/p21/abs4/satz2`, `einzelFaelligAm`).** `MRG/Gemeinschaftsanlagen.lean`: Die Funktion nennt einen Fälligkeitstag auch für verfallene Kosten. `einzelFaelligAm .voll ⟨2027,1,10⟩ ⟨2029,4,28⟩` ergibt den 1. Mai 2029, obwohl die Kosten „vor mehr als einem Jahr“ fällig wurden und „nicht mehr geltend gemacht werden“ können. Richtig: `none`, wenn `geltendOhnePauschale` nein ergibt, oder die Einschränkung ausdrücklich ausweisen.
3. **Klasse 1, § 119 Abs 5 TKG (`rueckuebertragungRechtzeitig`).** `TKG/Wechsel.lean`: Die Funktion rechnet (Vertragsende + 1 Monat) + 1 Monat und lässt die Verschiebung der Frist des Abs 4 weg. Ende 10. 3. 2027: Die Frist des Abs 4 läuft bis 12. 4. (der 10. 4. ist Samstag), der Docstring zu `nummer_grenztage` sagt „bis 12. Mai rechtzeitig“, der Satz beweist aber: 10. 5. ja, 11. 5. nein. Richtig: ab dem verschobenen Ende der Antragsfrist rechnen (oder die andere Lesart begründen und den Text ändern).
4. **Klasse 2, § 160 Abs 2 UGB (`ausgeschiedenerHaftet`).** `UGB/Personengesellschaften.lean:248`: Der Parameter heißt Tag des Ausscheidens; die Frist beginnt aber „mit dem Ende des Tages, an dem das Ausscheiden … in das Firmenbuch eingetragen wird“. Ausscheiden 1. 1. 2027, Eintragung 1. 6. 2027, fällig 1. 5. 2032: Mit dem Tag des Ausscheidens ergibt sich nein, richtig ist ja. Die Regel ist schlicht: Eingabe sollte der Tag der Eintragung sein. Die Auslassung bestand schon vorher.
5. **Klasse 2, § 21 Abs 3 MRG, fehlender Rechtssatz (`geltendMitPauschale`).** OGH RS0070049 (5Ob101/91) sagt zur Geltendmachung bei Pauschale: »dadurch, daß der Vermieter bis zum 30.06. die das vorausgegangene Kalenderjahr umfassende Abrechnung … zur Einsicht durch die Hauptmieter auflegt und den Hauptmietern in geeigneter Weise Einsicht in die Belege gewährt.« Der Kopf nennt ihn nicht, und „mit der am `geltend` gelegten Abrechnung“ sagt nicht, dass Auflage und Einsicht nötig sind. Richtig: Rechtssatz aufnehmen und `geltend` so beschreiben (oder die zwei Wertungen verlangen).
6. **Klasse 2, § 21 Abs 3 Satz 4 bis 6 (`saldo`, `saldoTrifft`).** Die Verspätung der Abrechnung wirkt auf den Saldo nicht: `saldo` nimmt Kosten ohne Prüfung der Jahresfrist, und kein Docstring sagt, dass verfallene Kosten vorher abzuziehen sind. Für Versäumnis des Vermieters und Guthaben des Mieters gibt es damit keine Aussage (OGH RS0070085 ist nur unter „nicht gerechnet“ genannt). Richtig: in Annahmen und Docstring ausweisen, dass `kostenCent` nur rechtzeitig geltend gemachte Kosten sind.
7. **Klasse 3, neue @key an Funktionen, die nur ihre Eingabe zurückgeben.** § 1213 Abs 2 (`auseinandersetzungsstichtag`), § 1216 (`bekanntgabePflicht`), § 2 (`gesetzGiltUnabhaengigVonKenntnis`, Kenntnis unbenutzt); § 1213 Abs 1 Satz 2 wird nur durch einen ungenutzten Parameter „gerechnet“. Richtig: als solche ausweisen oder `@nicht-modelliert`.
8. **Klasse 4 (dringend), Kopftexte beschreiben noch die alte Rechnung.** `AVRAG/Betriebsuebergang.lean:95–121` („aufgerundete Monate“), `BMSVG/Abfertigung.lean` (Annahmen: „höchstens sechs ganze Monate“), `TKG/Entgelt.lean:92` und `TKG/Wechsel.lean:73` („ganze Monate“), `UGB/Personengesellschaften.lean` (Annahme 2 und „Nicht modelliert“: 60 Monate), `ABGB/Gesellschaft.lean:92–99` (Befund und Annahme 1: 60 Monate), `WRG/Bewilligung.lean:44,64,76` (Eingabe `monate`, „erst im 37. Monat“), `NAG/Titel.lean:101` („ganze Monate“). Richtig: auf Daten und Kalendertage umschreiben.
9. **Klasse 4, entfallene Satznamen.** `aufschub_endet_ohne_antrag` (`TKG/Entgelt.lean:86,108`, `site/module.md`), `nachhaftung_monoton` (`ABGB/Gesellschaft.lean:92,115`, `site/module.md:134`), `loesung_nur_binnen_eines_monats` (`AVRAG/Betriebsuebergang.lean:115`). Richtig: ersetzen (`aufschub_grenztage`, `nachhaftung_grenztage`, `loesung_nur_bei_verschlechterung`).
10. **Klasse 4, Fragen in `Fragen/Miete.lean`.** `frage_betriebskosten_zu_spaet`: „bis Ende 2028“ stimmt nach dem eigenen Modell nicht ganz (31. 12. 2028 ist Sonntag, der 2. 1. 2029 wäre noch rechtzeitig); richtig: „grundsätzlich bis Ende 2028, hier bis 2. Jänner 2029“ oder die Abrechnung später datieren. `frage_betriebskosten_nachzahlung`: Das „Ja“ setzt stillschweigend eine aufgelegte Abrechnung mit Einsicht voraus; ein bloßes Schreiben mit Nachzahlung genügt nach RS0070049 nicht.
11. **Klasse 4, Texte neben dem Code.** `Faelle/Handyvertrag.lean:73` nennt „Tagesgenaue Fristen“ noch als nicht modelliert. `CORRECTIONS.md` nennt `AsylG` nicht, obwohl `beginnVerlaengert` dort ein anderes Ergebnis liefert. Der Paketbericht führt `AussStrG` § 158 als nicht umgestellt; `fristEnde158` rechnet bereits tagesgenau.
12. **Klasse 4, Spannungen.** Die als Wortlautfragen abgelegten Einträge sind im Wortlaut erhalten. `UbG/MinderjaehrigeDaten` (Schule) und `StVG/Vollzugsgericht` stützen sich aber auf Erläuterungen und könnten Art „Materialien“ führen. `NSchG/Monat`: Verordnungen sind keine Verwaltungspraxis; die Art ist nur eine Notlösung.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `jahrespauschaleZulaessig` | § 21 Abs 3 Satz 1 MRG | stimmt für die 10 vH; gleichbleibende Höhe und Errechnung als nicht modelliert ausgewiesen |
| `anlagenAbrechnungRechtzeitig` | Abs 3 Satz 2 | stimmt |
| `abrechnungErzwingbar` | Abs 5, § 20 Abs 4 Satz 1 | stimmt; „nur bei Pauschale“ ist Lesart und nicht als Annahme geführt |
| `geltendMitPauschale` | Abs 3 Satz 4 | Frist stimmt; Befund 5 |
| `geltendOhnePauschale` | Abs 4 Satz 3 | stimmt (Jahrestag noch in der Frist) |
| `saldoTermin`, `saldoTrifft` | Abs 3 Satz 5, 6 | stimmen (übernächster Termin; Mieter am Termin); Befund 6 |
| `saldo` | Abs 3 Satz 5, 6 | Rechnung stimmt; Befund 6 |
| `einzelFaelligAm` | Abs 4 Satz 1, 2 | Zählung vertretbar; Befund 2 |
| `Regel.avg33`, `werktagAvg` | § 33 Abs 2, § 82 Abs 20 Z 1 AVG | stimmt für das AVG; Befund 1 für die BAO |
| `keineAmtsstunden` | § 148 Abs 2 StVG | stimmt |
| `verschiebbar`, `einspruchRechtzeitig` (Sbg) | § 33 Abs 2 AVG | Baustein stimmt; Sbg-Norm nicht neu gelesen |
| `ausscheidenderHaftet` | § 1202 Abs 2 ABGB | stimmt (Zustimmung, „innerhalb“ fünf Jahren) |
| `ausgeschiedenerHaftet` | § 160 Abs 1, 2 UGB | Abs 1 stimmt; Befund 4 |
| `beginnVerlaengert` | § 20 Abs 2 NAG | stimmt (Stichtag als Lesart ausgewiesen) |
| `erloschenDurchUnterbrechung` | § 27 Abs 1 lit g WRG | stimmt („über drei Jahre“) |
| `positiveWiederholbar` | § 77 Abs 1 UG | stimmt |
| `ummeldungQualitaetRechtzeitig` | § 11 Abs 4 MeldeG | stimmt |
| `weiterveranlagtWeilFristVersaeumt` | § 17 Abs 2 BMSVG | stimmt; Satz 2 ausgewiesen |
| `antragRechtzeitig`, `aufschubBesteht` | § 145 Abs 1, 2 TKG | stimmen |
| `mitnahmeAnspruch`, `schicksal` | § 119 Abs 4, 5 TKG | stimmen; Antrag auf Anschlussübertragung ausgewiesen |
| `rueckuebertragungRechtzeitig` | § 119 Abs 5 TKG | Befund 3 |
| `widerspruchMoeglich`, `loesungsrecht` | § 3 Abs 4, 5 AVRAG | stimmen (Monat, Beginn als Eingabe) |
| getaggte Funktionen §§ 3, 5, 8, 9, 1208–1211, 1213–1216 ABGB | jeweils | keine inhaltliche Änderung; § 1214 Abs 2 gegen den Text geprüft; Befund 7 |
| `pflichtAm` @key `p41a/abs45` | § 41a Abs 45 KSchG | stimmt (1. 10. 2026) |
| `belehrungspflichtig` @key `p43` | § 43 Abs 1 Z 9 EPG | stimmt; Gründe der `@nicht-modelliert` tragen |

## Zusatzfragen

1. **§ 21 MRG:** Pauschale und Einzelvorschreibung sind als zwei Fristfunktionen sauber getrennt; die Kopplung fehlt in `einzelFaelligAm` und beim Saldo (Befunde 2, 6). Fristen als materiell behandelt (Annahme 7; RS0107090 spricht von »Präklusivfrist«); Grenztage 31. 12. und Jahrestag stimmen. Von Hand: Abrechnung 30. 6. 2029 → 5. 7., übernächster Termin 5. 8.; Abrechnung am Fünften zählt den Termin nicht mit. Mieterwechsel stimmt mit RS0070107 (5Ob43/91) und RS0069893. Vollanwendung und WGG (`offen`) passen; kein Doppel mit `MRG.Mietzins`; WEG-Abrechnung wird nicht berührt.
2. **Monate und Jahre:** Beginn und Ende nach § 902 Abs 2 samt Monatsletztem und 29. 2. stimmen; `Wertung`/`offen` für freie Endtage ist vertretbar. Ausnahmen: Befunde 3 und 4. §§ 160 Abs 1 Satz 2 UGB und 1202 Abs 2 Satz 3 ABGB (Verjährung höchstens drei Jahre) sind nicht gerechnet, aber ausgewiesen.
3. **24. Dezember:** § 82 Abs 20 Z 1 AVG gelesen; BGBl. I Nr. 33/2013 ist am 13. 2. 2013 kundgemacht, also frei ab 1. 3. 2013. § 33 in der Fassung 28. 2. 2013 nennt den Tag nicht, ab 1. 3. 2013 schon. Aufrufer mit anderem Recht: BAO (Befund 1). ZPO (§ 126 Abs 2) und StPO (§ 84 Abs 1 Z 5) nennen den Tag nicht und laufen über `zpo126`; VStG, VwGVG und Landesverfahren folgen dem AVG. Die Beispiele mit Ende am 24. 12. vor 2013 (`Fristende`, `FristendeWerktag`, `GrundverkehrFrist`, `Strafzeit`) sind angepasst bzw. stimmen.
4. **StVG:** Stimmt: 2. November nur freitags, 24. und 31. Dezember, Karfreitag nach Satz 3; Feiertage nach ARG. Jahre vor 2000 sind als `Tag` nicht darstellbar; die Osterformel gilt auch nach 2100.
5. **@key:** siehe Wortvergleich und Befund 7.
6. **Spannungen:** Befund 12; kein Inhalt verloren, alle verbliebenen Arten sind zulässig.
7. **Geänderte Ergebnisse:** Befunde 1 und 11. Die Aussagen in `Handyvertrag` und `Werkstattverkauf` sind gleich geblieben.
8. **Signaturen:** Keine Verweise mehr auf `freiNachAvg`, `rueckuebertragungSpaetestens`, `nachhaftungMonate` (außer in `reviews/`); wohl aber auf entfallene Sätze (Befund 9).
9. **Nicht umgestellte Fristen mit falschem Ergebnis:**
   * `SbgCampG.bewilligungErlischt` (Lesart ganze Jahre): Rechtskraft 1. 3. 2027, Stand 1. 9. 2032, `5` → nicht erloschen, die fünf Jahre sind aber um.
   * `ZaDiG.ruegeVersaeumt`: Belastung 1. 1. 2027, Rüge 28. 2. 2028, Monate 1 und 14 → nicht versäumt, die 13 Monate endeten am 1. 2. 2028.
   * `UStG.Rechnung.fristEingehalten`: Leistung 15. 1., Rechnung 31. 7. → eingehalten, die sechs Monate endeten am 15. 7.
   * `WGG.Eigentum` (ganze Monate, „mehr als fünf Jahre“ = mehr als 60): fünf Jahre und zehn Tage → `60`, gilt nicht als mehr als fünf Jahre.
   * `DSGVO`, `AsylG` § 59 Abs 1a, `VGG.Garantie`, `TSchG` § 24a: falsch nur, wenn der Aufrufer vollendete Monate zählt; die Einheit ist dort nicht festgelegt.
   * `DMSG` § 37 Abs 9 und `AussStrG` § 158 rechnen mit Daten; hier kein Fehler gefunden. `GmbHG` § 35, `VerG` § 2 Abs 3 nicht geprüft.
10. **Fragen:** Miete: Sie-Form, kurz, Ja/Nein am Anfang, Befund 10. Die geänderten Fragen in `Telekom` und `AVRAG` stehen weiter in Ich-Form (vorbestehend), `frage_rechnung_bestritten` beginnt mit „Teilweise“.
11. **Rechtsprechung:** RS0070107, RS0069893, RS0112097, RS0108925, RS0107090, RS0070085, RS0134893, RS0070610 gelesen; die Wiedergaben im Kopf stimmen. Übersehen: RS0070049 (Befund 5); für die Fälligkeit gegenüber dem Vermieter auch RS0108926 (5Ob419/97x). § 160 UGB: 0 Rechtssätze zur Norm; § 3 AVRAG: 71 Treffer, Stichwortsuche zu Widerspruch und Monat ohne Treffer.
12. **Kopftexte:** Befunde 8 und 9; keine lokalen Pfade.
13. **Rechenprobe:** MRG 30. 6. 2029 → 5. 8.; AVG 24. 12. 2012 bleibt; StVG 1. 5. 2028 → Entlassung 28. 4.; ABGB/UGB 10. 3. 2027 → 10. 3. 2032; NAG 31. 8. 2027 → 29. 2. 2028; WRG 1. 1. 2020 → erloschen ab 2. 1. 2023; UG 10. 3. 2028; MeldeG und AVRAG 12. 4. 2027; BMSVG 10. 9. 2027; TKG Entgelt 10. 6. 2027; TKG Wechsel Befund 3. `SbgVAVbG` nicht von Hand gerechnet; die Module mit reinen @key- oder Spannungsänderungen haben keine neue Rechnung.
14. **Annahmen und nicht Modelliertes:** tragen, außer § 160 Abs 2 UGB (Befund 4).
15. **Ergebnisarten:** `ausserhalb Vollanwendung` → `offen`, wo § 21 schlicht nicht gilt (Modulkonvention). Tote Parameter siehe Befund 7.
16. **Alle @key:** `stellen.py` ordnet alles zu; gerechnet wird bis auf Befund 7.

## Werkzeuge
* `stellen.py --streng` über die geänderten Module (ohne Fragen und Fälle): 414/414 Absätze, 1011/1011 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise.
* `zitate_gate.py`: ein Fehler in `VbgCampG/Bewilligung.lean:13`; die Datei gehört nicht zum Diff.
* `kernlogik.py`: 0 harte Verstöße, 7 Warnungen.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* `mutiere.py`: nicht gelaufen (Vorgabe).

## Eigene Mutanten
Keine (Vorgabe).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
Kein Bau, kein Gate; die bewiesenen Sätze sind nur gelesen. Vollständigkeit der Mutationstabelle im Paketbericht. VwGH und VfGH zu § 21 MRG. Keine Entscheidungstexte, nur Rechtssätze. `GmbHG` § 35, `VerG` § 2 Abs 3, die Webseite.

## Ergebnis
Klasse 1: 3 (Befunde 1–3). Klasse 2: 3 (4–6). Klasse 3: 1 (7). Klasse 4: 5 (8–12).

**Urteil: nach kleinem Fix.**

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | Eigene Regel `Regel.bao108` (§ 108 Abs 3 BAO, 24. Dezember ohne Stichtag; `NOR12043881`, in Kraft seit 19. April 1980), `fristendeBao108`, `rechtzeitigMitOderOhneVerschiebungBao`, Satz `heiligabend_bao108_ohne_stichtag`. Umgestellt: FinStrG (acht Module über `…Bao`, Verkürzungszuschlag mit `zustimmungsfrist_heiligabend_2012`), `WrBaumSchG.Abgabe`, `VbgFischG.Revier` (Beitrag), `NOeBestG.Grab` (Gebühr), `UStG.Meldepflicht`. |
| 2 | `einzelFaelligAm` gibt für verfallene Kosten `none`. |
| 3 | Neue Funktion `antragsfristEnde`; der Monat der Rückübertragung läuft ab dem verschobenen Ende. Weichen die Lesarten ab, ist das Ergebnis `offen`. |
| 4 | Eingabe von `ausgeschiedenerHaftet` ist der Tag der Eintragung im Firmenbuch; davor wird die Haftung nicht verneint. |
| 5 | RS0070049 aufgenommen; `geltendMitPauschale` verlangt Auflage und Belegeinsicht als Wertungen. Die Abweichung zum 30. Juni steht unter den Spannungen. |
| 6 | `anrechenbareKosten` und der Satz `verfallene_kosten_kein_fehlbetrag` verbinden Verfall und Saldo. |
| 7 | § 1213 Abs 1 Satz 2 und Abs 2 `@nicht-modelliert`; `bekanntgabePflicht` rechnet jetzt mit der Möglichkeit der Bekanntgabe; der `@key` zu § 2 ABGB liegt auf `vorwerfbar`. |
| 8, 9 | Kopftexte auf Daten und Kalendertage umgeschrieben, entfallene Satznamen ersetzt, `site/module.md` neu erzeugt. |
| 10 | Beide Fragen in `Fragen.Miete` neu: Auflage und Belegeinsicht genannt, Frist „bis 2. Jänner 2029“. |
| 11 | `Faelle.Handyvertrag` berichtigt, `AsylG` in `CORRECTIONS.md` genannt, Angabe zu `AussStrG` § 158 im Paketbericht gestrichen. |
| 12 | `NSchG.Monat` unter den Wortlautfragen; `UbG.MinderjaehrigeDaten` mit Art „Materialien“. `StVG.Vollzugsgericht` unverändert: Die Erläuterungen schweigen zur Auslassung, eine belegte Abweichung gibt es nicht. |

Zusätzlich aus Antwort 9 umgestellt: `ZaDiG.ruegeVersaeumt`, `UStG.Rechnung.fristEingehalten`, `WGG.Eigentum` (Kalendertage). Die Fragen in `Telekom` und `AVRAG` stehen in Sie-Form. `SbgCampG` nicht angefasst.

**Mutation** (`tools/mutiere.py`, `-j 1`) über die geänderten Definitionen. Neue Grenzfälle für den Samstag und Listentage bei `bao108`, den offenen Fall der Rückübertragung und `antragZulaessig` im alten Fenster. Es überleben nur gleichwertige Mutanten:

| Überlebender | Grund |
| --- | --- |
| `Regel.frei`: `<` statt `≤` bei `heiligabendAvgFreiAb` | verglichen wird nur mit 24. Dezember |
| `Regel.frei` (`bao108`): `istKarfreitag` statt `istHeiligerAbend` in der Listenbedingung | beide Tage sind durch eigene Glieder ohnehin frei |
| `fristendeBao108`: Karfreitagsflag und -wertung | `bao108` liest sie nicht |
| `geltendMitPauschale`: Argumente von `Wertung.und` getauscht | `und` ist vertauschbar |
| `einzelFaelligAm`: `Datum.lt` statt `Datum.le` | bei Gleichheit dasselbe Datum |
| `antragsfristEnde`: Jahresgrenze 2000 verschoben | das TKG 2021 kennt keine Frist vor 2000 |

`FinStrG.Verkuerzungszuschlag.monatsende` hat keinen gültigen Mutanten.

**Offen:**

* `FinStrG.Entschaedigung` rechnet weiter wie nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb: Es geht um den Zivilanspruch der §§ 190, 191 FinStrG, nicht um eine BAO-Frist.
* `WGG.Eigentum.einwendungRechtzeitig` und `erklaerungRechtzeitig` zählen noch in Monaten.
* `zitate_gate.py` meldet ein Zitat in `VbgCampG/Bewilligung.lean` (außerhalb des Pakets).
* Kein Gate, kein Vollbau, keine Webseite gebaut.
