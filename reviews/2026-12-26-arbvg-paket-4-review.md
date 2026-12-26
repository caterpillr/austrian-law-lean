# Review ArbVG Paket 4 (§§ 131a bis 172), Branch `arbvg-4` (1aaf24211)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur lesend, 26. Dezember 2026. Nichts gebaut, kein Gate, keine Mutation. Pfade ohne Vorsatz relativ zu `AustrianLawLean/`.

**Ergebnis: noch nicht mergen.** K1: 3, K2: 9, K3: 7, K4: 5. Dazu 1 Hinweis zum Altbestand.
Die Rechnung zur Hemmung nach § 170 Abs 2 und die Grundtabelle zu § 132 halten; die Fehler liegen daneben.

## K1 – falsches Rechtsergebnis

**K1-1 `ArbVG/Sonderbetriebe133.lean:151` `arbvgBefristetesEnde`: erfundene Voraussetzung bei § 133a.**
§ 133a: „In Betrieben des Österreichischen Rundfunks, in denen Arbeitsverhältnisse mit journalistischen und programmgestaltenden Mitarbeitern … jeweils nur auf bestimmte Dauer abgeschlossen werden, endet …“. Das Wort „berufsüblich“ steht nur in § 133 Abs 3. Die Funktion verlangt `berufsueblichBefristet` für beide; wer beim ORF „nicht berufsüblich“ eingibt, verliert den Schutz.
Vorschlag: §§ 133 Abs 3 und 133a trennen (eigene Funktion oder Eingang Theater/ORF); bei § 133a nur „werden jeweils nur befristet abgeschlossen“. Doc-Kommentar der `structure` mitziehen.

**K1-2 `ArbVG/Strafbestimmungen160.lean:179` `arbvgVerfolgbar`, Kopf Z. 84: Postlauf beim Strafantrag.**
§ 169: „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33“ AVG. § 33 Abs 3 AVG: „In die Frist werden nicht eingerechnet: … die Tage von der Übergabe an einen Zustelldienst … bis zum Einlangen“. Der Strafantrag ist ein Anbringen an die Behörde. Der OGH wendet diese Kette bei §§ 105, 107 an (RS0052030: die Tage des Postenlaufes sind nicht einzurechnen).
Folge: am letzten Tag zur Post gegeben → Modell `false`, richtig ist fristgerecht. Der Kopf („sagt § 160 nicht“) übergeht § 169.
Vorschlag: Übergabe an den Zustelldienst als Eingabe (`AVG.Fristen.rechtzeitigMitPostlauf`), elektronisch nach § 33 Abs 3 Z 2 die Versendung; Wortlautfrage streichen; Doc und Grenztest.

**K1-3 `ArbVG/JugendOrgane131a.lean:184` `arbvgZjvrSitze`: Gleichstand wird nach Listenindex entschieden.**
§ 131b Abs 2 verweist auf § 51 Abs 2; dessen Satz 4: „Haben nach dieser Berechnung mehrere Wahlvorschläge den gleichen Anspruch auf eine Mitgliedsstelle, so entscheidet das Los.“ `NRWO.Mandatsverteilung.dhondt` bricht Gleichstände nach dem kleineren Index (dort unter „Nicht modelliert“ genannt, hier nicht). Beispiel: zwei Listen mit je 100 Stimmen, 5 Sitze → `[3, 2]`, richtig: Los.
Vorschlag: bei Gleichstand am letzten Sitz `none` (oder die Losmöglichkeiten), Grenztest.

## K2 – unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1 `Fragen/TendenzbetriebUndSchlichtung.lean:22` Forschungsinstitut: falsche Entwarnung.** „Die übrigen Rechte, etwa beim Kündigungsschutz, bleiben.“ § 132 Abs 1: „§§ 108 und 109 Abs. 1 und 2 sind anzuwenden, soweit nicht die besondere Zweckbestimmung betroffen ist.“ Im selben Beispiel liefert das Modell für §§ 108 und 109 `.giltNicht`; der Satz prüft nur `.uebrige`.
Vorschlag: „Auch die Informations- und Beratungsrechte in wirtschaftlichen Dingen entfallen, soweit der Forschungszweck betroffen ist.“ Theorem um § 108 ergänzen.

**K2-2 `site/befunde.md:77`: „auch im Tendenzbetrieb gilt § 109 bei Betriebsänderungen nach Z 1a, 5 und 6 jedenfalls“.** Die Ausnahme steht in Abs 1, Abs 2 und im letzten Satz von Abs 4 (innere Angelegenheiten), nicht in Abs 4 Satz 1 („soweit die Eigenart … dem entgegensteht“). Für einen kirchlichen Betrieb mit entgegenstehender Eigenart liefert `regelAbs4` (`ArbVG/Tendenzbetriebe132.lean:233`) `.giltNicht`.
Vorschlag: „Bei Forschung, Wohltätigkeit und Medien gilt …; bei Betrieben der Kirchen kann das anders sein.“

**K2-3 `ArbVG/Sonderbetriebe133.lean:70`: OGH 8 ObA 260/94 wird falsch zugeschrieben.** Der Kopf sagt, der OGH behandle gemeinsam verwaltete Häuser als einen Betrieb. Im Volltext steht das nur in der Wiedergabe der Begründung des Berufungsgerichts. Die rechtliche Beurteilung des OGH behandelt das Entgelt für Laubengänge und erwähnt § 134b nicht.
Vorschlag: streichen oder als Ansicht des Berufungsgerichts kennzeichnen.

**K2-4 `ArbVG/Strafbestimmungen160.lean:265` `arbvgCovidEnde`: Widerspruch zum Text und zu `Fortdauer62b.arbvgEnde2020` (Paket 2, noch nicht in main).**
§ 170 Abs 1: „verlängert sich bis zur Konstituierung eines entsprechenden Organs …, das nach dem 31. Oktober 2020 … gewählt worden ist.“ BGBl II 460/2020 verlängert nur „den … Zeitraum bis 31. Oktober 2020“.
(a) Ohne Nachfolger: hier `offen`, in Paket 2 `verlaengert none`. Nach dem Text ist verlängert.
(b) Wahl 1. 11. bis 31. 12. 2020: hier `offen`; der Wortlaut „nach dem 31. Oktober“ ist erfüllt, und die Verordnung nennt diese Schwelle nicht. Paket 2 schreibt dagegen „nach dem Ende des Zeitraums“.
(c) Beide Funktionen tragen `@key` für § 170 Abs 1.
Vorschlag: nur eine Funktion; (a) „verlängert, Ende noch offen“; (b) einheitlich entscheiden und die Gegenlesart nennen.

**K2-5 `ArbVG/Strafbestimmungen160.lean:228` `arbvgAltaktGilt`: `true` ohne Grundlage und gegen die selbst zitierten Rechtssätze.** RS0101804: Weitergeltung nur für nach dem Betriebsrätegesetz zulässige Betriebsvereinbarungen; eine Eingabe dafür fehlt. RS0114019: eine Tarifordnung kann durch Kollektivvertrag ersetzt werden; das Modell sagt trotzdem `true`. § 164 sagt nur, dass das Inkrafttreten Bestand und Wirksamkeit „nicht berührt“, nicht dass alte Akte heute noch gelten.
Vorschlag: umbenennen („durch das Inkrafttreten nicht berührt“) oder Zulässigkeit und spätere Beendigung als Eingaben mit `offen`.

**K2-6 `ArbVG/JugendOrgane131a.lean:189` `arbvgWahlvorstand`: `zbr = 0` → `nein`.** Null heißt sowohl „kein Mitglied des Zentralbetriebsrats im Wahlvorstand“ als auch „es gibt keinen Zentralbetriebsrat“; den zweiten Fall kennt das Paket (§ 131d Abs 1 Satz 2), für den Wahlvorstand regelt ihn der Text nicht.
Vorschlag: eigener Eingang, ohne Zentralbetriebsrat `offen`.

**K2-7 `ArbVG/Sonderbetriebe133.lean:247` `arbvgNebenstaetteEigenerBetrieb`: Straßenbahn und Obus ohne Einwohnerzahl.** Städte über 500 000 sind aus Z 1 ausgenommen; für sie gilt § 34, die Funktion kann aber `nein` liefern (etwa „nicht weit entfernt“).
Vorschlag: Einwohnerzahl übernehmen; außerhalb des § 134 keine Antwort.

**K2-8 `ArbVG/Strafbestimmungen160.lean:179` `arbvgVerfolgbar`: `true` aus notwendiger Bedingung.** § 160 Abs 2 sagt „nur … wenn“. Verjährung und strengere Strafnorm sind nicht geprüft.
Vorschlag: Name und Ergebnis auf „Antragserfordernis erfüllt“ begrenzen oder `offen` statt `true`.

**K2-9 `ArbVG/Schlichtungsstelle144.lean:165` / Z. 89: `@key 10008329/p144/abs4`, zugleich „Nicht modelliert: § 144 Abs 4“.** Mitteilung und unverzügliche Bestellung rechnet keine Funktion.
Vorschlag: `@key` durch `@nicht-modelliert` ersetzen.

## K3 – fehlende Prüfung

**K3-1 `@key` an Stellen, die die Regel nicht rechnen** (verschieben oder `@nicht-modelliert`):
- `ArbVG/Einigungsamt141.lean:125`: § 141 Abs 1 Satz 1 bis 3 an einer `structure`; Z. 169: Abs 5 Satz 5 (Wiederbestellung) an `arbvgAmtOffen`.
- `ArbVG/JugendOrgane131a.lean:142`: § 131a Abs 4 (Berichte, Enthebung) an `VersammlungsStellung`.
- `ArbVG/Sonderbetriebe133.lean`: § 133 Abs 1 Satz 1 und 2 (Z. 212), Abs 4 Satz 2 = Beratungspflicht (Z. 173), „§ 35 ist nicht anzuwenden“ in § 134 (Z. 247), § 134 Abs 5 Satz 2 und 3 (Z. 261), § 134a Abs 1 (Z. 270).
- `ArbVG/Strafbestimmungen160.lean:238`: § 164 Abs 2 Satz 3 (Dienstordnungen) und Satz 5 an `arbvgArbeitsordnungAufhebbar`.
- `ArbVG/Strafbestimmungen160.lean:338`: § 170 Abs 2 an einem `theorem`; gehört an `coronaFristEnde`.

**K3-2 Konstanten oder reine Eingabespiegel mit `@key`:** `arbvgSenderanlageIstBetrieb`, `arbvgSchlichtungWirkung`, `arbvgZustaendigkeiten`, `arbvgEntscheidungNoetig` (`!einigung`). `arbvgErnennungOrdnungsgemaess` heißt „ordnungsgemäß“, prüft aber nur die Anhörung.

**K3-3 `ArbVG/Sonderbetriebe133.lean:173`: Dauer der Frist zur Stellungnahme ist eine Lesart.** § 133 Abs 4 nennt „eine Woche vor Absendung“ für die Verständigung, aber keine Dauer der Stellungnahmefrist. „Eine Woche ab Verständigung“ (wie § 105) ist vertretbar, muss aber im Kopf als Lesart stehen; die Antwort zum Bühnenvertrag hängt daran. `ja` bei `arbvgNichtverlaengerungWirksam` heißt außerdem nur „nicht nach Satz 3 unwirksam“; das soll der Doc sagen.

**K3-4 `ArbVG/Kuendigungsverfahren.lean:356` `coronaFristEnde_grenzen` behauptet Fristenden auf Feiertagen 2020.** Mit `kalender2026` kommen 1. Mai 2020 (Freitag, Staatsfeiertag) und 21. Mai 2020 (Christi Himmelfahrt) heraus; rechtlich richtig sind 4. und 22. Mai.
Vorschlag: `beispielKalender2020` hierher ziehen und die richtigen Daten prüfen (zugleich der Grenzfall „Ende auf Feiertag nach der Hemmung“).

**K3-5 Fehlende Eingaben:** `arbvgHausBetriebsrat` (`Sonderbetriebe133.lean:294`) ohne „gemeinsam verwaltet, ein Eigentümer“; `arbvgKvFaehigkeitAlt` ohne „freiwillige Berufsvereinigung“ (§ 165).

**K3-6 `ArbVG/Einigungsamt141.lean:235` `arbvgSchiedsspruchZulaessig`: `2 ≤ n`.** Der Text verlangt die Erklärung der Streitteile; bei mehr als zwei Beteiligten genügen zwei nicht. Vorschlag: je Streitteil ein Wahrheitswert.

**K3-7 `ArbVG/Tendenzbetriebe132.lean:220`: ORF mit `zweck` (etwa erzieherisch) erhält für § 110 über Abs 1 `.giltNicht`**, obwohl Abs 3 „nach Maßgabe des Rundfunkgesetzes“ sagt. Die Konkurrenz ist weder genannt noch `offen`.

## K4 – Text

**K4-1** `ArbVG/Sonderbetriebe133.lean:63`: RS0131798 betrifft den Tendenzschutz der Theater (§ 133 Abs 6, so auch die RIS-Norm), nicht Abs 2.

**K4-2** `Fragen/TendenzbetriebUndSchlichtung.lean`: Europäischer Betriebsrat (Z. 85): „im Schnitt der letzten zwei Jahre“ fehlt (§ 171 Abs 5). Vorsitz (Z. 62): die Voraussetzung „zwei Wochen ab dem Antrag auf Errichtung“ fehlt. Auftrag des Landes (Z. 32): der Vorbehalt für Betriebe der Kirchen (Abs 4) fehlt. Keine Antwort nennt Österreich; „§§ 110 bis 112 sind nicht anzuwenden“ ist keine Alltagssprache.

**K4-3** `site/befunde.md:78`: „Das Modell … rechnete das bisher nicht“ ist Werkzeuggeschichte auf einer öffentlichen Seite; streichen (gehört in CORRECTIONS.md). Beide neuen Punkte nennen Lean-Namen (auf der Seite bisher üblich).

**K4-4** Die Zeile in CORRECTIONS.md zum geänderten Ergebnis fehlt (Wortlaut unten).

**K4-5** Köpfe: in `Tendenzbetriebe132.lean` ECLI bei RS0115537 ohne Vorsatz `ECLI:`; in `Strafbestimmungen160.lean` nennt der Befund zur Anfechtungsfrist nur § 105 Abs 4, nicht § 107.

## Frage 2: Hemmung nach § 170 Abs 2

- Text: „Der Fortlauf einer am 16. März 2020 laufenden oder nach diesem Tag zu laufen beginnenden Frist nach §§ 105 Abs. 4 oder 107 wird bis 30. April 2020 gehemmt.“ Hemmung, nicht Unterbrechung; die Wochenfrist des Betriebsrats in § 105 Abs 4 gehört dazu. Richtig umgesetzt. Die Fassung vom April 2020 (NOR40221509) hat denselben Abs 2; § 105 Abs 4 hatte am 1. April 2020 dieselben Fristen.
- Von Hand: Zugang 1. 4. → 14 Tage ab 1. 5. → 14. 5. ✓. Beginn 9. 3., eine Woche → 6 Tage verbraucht, Rest 1 → 1. 5. (Feiertag) → 4. 5. (K3-4). Beginn 15. 3. → 7. 5. ✓. Ende So 15. 3. → nach § 33 Abs 2 am 16. 3. → `offen`, vertretbar. Ende 16. 3. → gehemmt ✓. Beginn 29. und 30. 4., zwei Wochen → 14. 5. ✓. Beginn 1. 5. → 15. 5. ✓.
- Die neue Voraussetzung „Fristbeginn ab 30. 4. 2020“ trägt die vier Sätze; ab dort rechnet `coronaFristEnde` wie §§ 32, 33 AVG. Die Sätze sind enger, der Kopf sagt das.
- `Kuendigungsanfechtung` hat keine Kalenderdaten; der neue Vermerk ist hinnehmbar. Für einen Fall von 2020 antworten die Module aber verschieden (Zugang 1. 4., Tag 20: dort verspätet, hier rechtzeitig). Der Vermerk sollte sagen, dass seine Tageszahlen nur ohne Hemmung und ohne § 33 Abs 2 AVG gelten.
- Seiten: `site/fristen.md` und `site/gerichte.md` nennen die geltende Frist, kein Änderungsbedarf.
- Zeile für CORRECTIONS.md:

```
| 26. 12. 2026 | `ArbVG.Kuendigungsverfahren.anfechtungsfrist` (§§ 105 Abs 4, 107, 170 Abs 2 ArbVG) | Die Hemmung vom 16. März bis 30. April 2020 fehlte; bei Zugang am 1. April 2020 endete die Zweiwochenfrist am 15. April 2020. | Die Frist läuft bis 30. April nicht weiter (Zugang 1. April: Ende 14. Mai 2020); verschiebt nur § 33 Abs 2 AVG eine schon abgelaufene Frist in diese Zeit, ist das Ergebnis `offen`. | § 170 Abs 2 ArbVG; `reviews/2026-12-26-arbvg-paket-4.md` |
```

**Hinweis Altbestand:** `ArbVG/Kuendigungsverfahren.lean:77` rechnet bei der Anfechtungsklage den Tag des Einlangens; ob § 33 Abs 3 AVG anzuwenden ist, sei nicht geprüft. RS0052030 bejaht das. Eigenes Issue oder gleich mit K1-2 erledigen.

## Übrige Fragen

**0.** `stand/`: keine Norm verloren oder geändert, 36 neu. Alle ArbVG-Dokumentnummern der Köpfe stehen im Stand. Kein `.lake` im Arbeitsbaum. `@key`: K2-9, K3-1, K3-2.

**1. Fristen und Zahlen** in den neuen Modulen: siehe 3 bis 8 und 10; Abweichungen nur wie oben.

**3. § 132, je Betriebsart:** Abs 1 (§§ 110–112 nie; 108, 109 Abs 1 und 2 „soweit“; Z 1a, 5, 6 jedenfalls; § 109 Abs 3 `offen`), Abs 2 („insoweit“; § 99 Abs 3 nur Journalisten), Abs 3, Abs 4 (relativ nach Eigenart; innere Angelegenheiten samt Ausnahme) stimmen mit dem Text; „unmittelbar“, „soweit“, „insoweit“, „Eigenart“ sind Wertungen. Einschränkung: K3-7. Zu „karitativ“: 9 ObA 54/22i referiert auch Lehre, nach der Gewinnstreben den karitativen Charakter ausschließt; eine Eingabe dafür gibt es nicht.

**4.–8.** §§ 133 bis 134b: Zahlen 50/20, 500 000, 5, 10, 30 %, 35, 400, 20 stimmen. §§ 131a bis 131f: Stufen 250/251 und 500/501, höchstens vier, zwei Jahre, Konzern ab zwei Unternehmen stimmen. §§ 141 bis 159: Zusammensetzung, Stimmrecht, Fähigkeit, Fristen, Beschwerde stimmen; § 158 Z 1 bis 5 vollständig; § 97 Abs 2 (Z 1 bis 6a) wird als Eingabe geführt; kein Widerspruch zum Betriebsvereinbarungs-Modul, kein ASGG-Modul nennt die Schlichtungsstelle. § 160: Tatbestände, Privatankläger Z 1 bis 4, 2 180 Euro, sechs Wochen ab späterer Kenntnis stimmen (Postlauf: K1-2). §§ 163 bis 165: K2-5, K3-5. § 170 Abs 1: K2-4; das Wahlrechts-Modul rechnet kein Ende der Tätigkeitsdauer. §§ 171, 172: 1 000/150, EWR, Drittstaat, Katalog stimmen.

**9.** Ja aus notwendiger Bedingung: K2-8, K3-3. Unmögliche oder unvollständige Eingaben: K2-6, K2-7, K3-5, K3-6. Konstanten und Eingabespiegel: K3-2. Nicht gerechnete `@key`: K3-1. `@nicht-modelliert`: vertretbar (Verwaltungs- und Verweisnormen), außer K2-9. `doppelte-saetze.py`: keine Verdopplung zum Paket.

**10. Fristen** (H = Handlung, mit § 33 Abs 2 AVG; Z = Zeitablauf, ohne Verschiebung): § 131a Kalenderjahr (H, ohne Rechnung); § 131c zwei Jahre (Z ✓); § 133 Abs 3 Spielzeit (Z ✓); § 133 Abs 4 Verständigung rückwärts (nicht verschoben ✓), Stellungnahme (H ✓, Lesart); § 141 Abs 3 zwei Monate (H ✓), Abs 5 fünf Jahre (Z ✓); § 144 Abs 2 und 3, § 145 Abs 5 zwei Wochen (H ✓); § 146 Abs 2a vier Wochen (H ✓); § 160 Abs 2 sechs Wochen (H ✓, Postlauf fehlt); §§ 105, 107 (H ✓, Postlauf fehlt, Altbestand); § 170 Abs 1 Zeitraum, Abs 2 Hemmung ✓; § 171 Abs 5 Durchschnitt zweier Jahre.

**11.** Acht Fragen: Frage und Antwort vorhanden, klare Antwort zuerst, höchstens fünf Sätze, keine Lean-Namen. Mängel: K2-1, K4-2. Die Daten im Strafantrags-Beispiel (bis 13. April 2026) stimmen. Befunde-Punkte: K2-2, K4-3. Modultabellen und Satznamen: nur gelesen.

**12./13.** `zitate.py` online für die acht Fachmodule: OK. Daten, Geschäftszahlen und ECLI der Rechtssätze zu §§ 132, 133, 134 und zu § 160 (VwGH) gegen die Trefferlisten: keine Abweichung. Volltexte: 8 ObA 68/20p, 9 ObA 54/22i, 9 ObA 56/22h, 8 ObA 58/24y, 8 ObA 107/06b, 8 ObA 298/99b tragen die knappen Angaben; 8 ObA 260/94 nicht (K2-3). „Nichts gefunden“ zu § 132 Abs 2, VfGH, §§ 146, 158, 170, 171 hat sich bestätigt. Die Volltextsuche „Tendenzschutz Privatschule“ findet 8 ObA 117/04w und 9 ObA 12/96; im Kopf nicht genannt, ändern nichts am Modell. Abrufe: rund 40, also **über der Vorgabe von 30**.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| arbvgEinberufer, arbvgEinberufungOffen, arbvgVorsitzVersammlung, arbvgVersammlungsStellung | § 131a | stimmt (`@key` Abs 4: K3-1) |
| arbvgZjvrZahl, arbvgWeitereMitglieder | § 131b Abs 1, 3 | stimmt |
| arbvgZjvrSitze | § 131b Abs 2 | Abweichung (K1-3) |
| arbvgWahlvorstand | § 131b Abs 2 | Abweichung (K2-6) |
| arbvgZjvrEnde, arbvgEinvernehmen, arbvgAdressat, arbvgAusbildungsvorschlag, arbvgSitzungsRechte, arbvgVertreterNachAussen, arbvgKonzernjugendMoeglich | §§ 131c–131f | stimmt |
| tendenzAbs1, regelAbs1, regelAbs2, regelAbs4, ausnahmeAenderung | § 132 | stimmt |
| regelAbs23, anwendung | § 132 Abs 3 | stimmt bis auf K3-7 |
| arbvgTheaterGetrennt, arbvgTheaterFolge, arbvgTheaterAnwendbar | § 133 Abs 1, 2, 5, 6 | stimmt |
| arbvgBefristetesEnde | § 133 Abs 3, § 133a | Abweichung (K1-1) |
| arbvgVerstaendigungRechtzeitig, arbvgStellungnahmeEnde, arbvgNichtverlaengerungWirksam | § 133 Abs 4 | stimmt, Lesart (K3-3) |
| arbvgEinBetrieb, arbvgFlugBetriebsratMoeglich, arbvgSenderanlageIstBetrieb | § 134 | stimmt (K3-1, K3-2) |
| arbvgNebenstaetteEigenerBetrieb | § 134 | Abweichung (K2-7) |
| arbvgForstGleichstellbar | § 134a | stimmt |
| arbvgHausBetriebsrat, arbvgKostenJeHaus | § 134b | stimmt bis auf K3-5 |
| arbvgErnennungOrdnungsgemaess, arbvgVorschlagsfristEnde, arbvgBindungAnVorschlag, arbvgEnthebung, arbvgAmtOffen | § 141 | stimmt (K3-1, K3-2) |
| arbvgSenat…, arbvgStimmberechtigte | § 142 | stimmt |
| arbvgBeaTaetig, arbvgVereinbarungIstKv, arbvgGutachtenAufErsuchen | §§ 153, 154, 158 | stimmt |
| arbvgSchiedsspruchZulaessig | § 155 | Abweichung (K3-6) |
| arbvgSchlichtungErrichten, arbvgSitz, arbvgVorsitz…, arbvgBeisitzer…, arbvgAufnahmePflicht, arbvgListenFristEnde | §§ 144, 145 | stimmt (`@key`: K2-9) |
| arbvgSchlichtungFaehig, arbvgSchlichtungBeschluss, arbvgSchlichtungWirkung, arbvgEntscheidungNoetig | §§ 146, 159 | stimmt (K3-2) |
| arbvgPrivatanklaeger, arbvgStrafrahmenCent, arbvgStrafantragFristEnde | § 160 | stimmt |
| arbvgVerfolgbar | § 160 Abs 2 | Abweichung (K1-2, K2-8) |
| arbvgKvgArt3Weiter, arbvgArbeitsordnungAufhebbar | §§ 163, 164 | stimmt |
| arbvgAltaktGilt, arbvgKvFaehigkeitAlt | §§ 164, 165 | Abweichung (K2-5, K3-5) |
| arbvgCovidEnde | § 170 Abs 1 | Abweichung (K2-4) |
| arbvgKurzarbeitBvDarf | § 170 Abs 3 | stimmt |
| coronaFristEnde, anfechtungsfristAb, anfechtungsfrist | § 170 Abs 2 | stimmt |
| arbvgUnternehmenSchwellen, arbvgGruppeSchwellen, arbvgGeltung, arbvgDurchschnittErreicht, arbvgZentraleLeitung, arbvgErfasst, arbvgAuchBeiAuslandsleitung | §§ 171, 172 | stimmt |

## Übergangsrecht

Die Module geben die Fassung vom 26. 12. 2026 wieder; `coronaFristEnde` rechnet nur 2020, die übrigen Module haben keinen Stichtag. Für Sachverhalte vor späteren Änderungen (etwa Strafrahmen vor 2002) antworten sie mit geltendem Recht; das ist nicht überall vermerkt.

## Werkzeuge

`stellen.py --streng`: 0 Fehler (16 Warnungen, BAO). `hinweise.py --nur-fehler`: 0. `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests`: OK. `zitate.py --offline` über die geänderten Dateien: 4 nicht gefunden (die gezeigten in unveränderten Zeilen von `Kuendigungsanfechtung`), 11 Dokumente offline ohne Text.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate; die Theoreme sind nicht maschinell geprüft. `site/build.py` nicht ausgeführt (Diff: ein Eintrag ergänzt).
- AGENTS.md, CONTRIBUTING.md „Inhalt“ und die Anleitung zur semantischen Prüfung: nur auszugsweise gelesen (die Ausgabe war abgeschnitten).
- OLG-Rechtsprechung nicht gezielt gesucht; VwGH zu §§ 132, 133, 134, 144, 146, 158, 171 nicht eigens abgefragt.
- § 24 ASGG, TAG, ORF-Gesetz, § 56 VStG und §§ 82, 88a, 88b ArbVG (Verweisziele) nicht gelesen.
- § 264 ArbVG (Inkrafttreten, Verordnungsermächtigung Abs 34) nicht gelesen.

## Erledigung

26. Dezember 2026, Bericht eines KI-Agenten der Maintainer. Jeder Befund wurde am Normtext nachgeprüft; alle tragen. Paket 2 und 3 sind im Zweig mitgebaut.

| Befund | Erledigung |
|---|---|
| K1-1 | `Befristung` hat die Betriebsart (Theater, ORF); ‚berufsüblich‘ gilt nur für das Theater. `arbvg_befristung_faelle` zeigt den Unterschied. |
| K1-2 | `arbvgAntragsErfordernisErfuellt` nimmt den Aufgabetag (`AVG.Fristen.rechtzeitigMitPostlauf`); Wortlautfrage gestrichen. |
| K1-3 | `arbvgZjvrSitze` rechnet über `ArbVG.Wahlverfahren51.arbvgVerteilung`; bei 100 zu 100 Stimmen und fünf Sitzen entscheidet das Los. |
| K2-1 | Antwort zum Forschungsinstitut nennt die eingeschränkten Auskunfts- und Beratungsrechte; § 108 im Satz. |
| K2-2 | Befunde-Punkt neu; Kirchenbetriebe ausgenommen. |
| K2-3 | 8 ObA 260/94 als Begründung des Berufungsgerichts gekennzeichnet (Volltext gelesen). |
| K2-4 | `arbvgCovidEnde` entfernt; nur `ArbVG.Fortdauer62b.arbvgEnde2020`. Die Schwelle ‚nach dem 31. Oktober 2020‘ gilt nach Wortlaut; Gegenlesart im Kopf. |
| K2-5 | `arbvgAltaktGilt` hat Zulässigkeit nach dem Betriebsrätegesetz und spätere Beendigung als Wertungen. |
| K2-6 | Ohne Zentralbetriebsrat ist der Wahlvorstand `offen`. |
| K2-7 | Einwohnerzahl als Eingabe; Straßenbahn in großen Städten ohne Antwort. |
| K2-8 | Umbenannt auf das Antragserfordernis; der Doc sagt, dass ‚ja‘ keine Bestrafung bedeutet. |
| K2-9 | `@key` zu § 144 Abs 4 durch `@nicht-modelliert` ersetzt. |
| K3-1 | Falsche `@key` entfernt oder zu `@nicht-modelliert`; Dienstordnungen rechnet `arbvgAltaktGilt`. Zu § 170 Abs 2 siehe unten. |
| K3-2 | Konstanten entfernt; `arbvgSenderanlageIstBetrieb` rechnet, `arbvgErnennungNachAnhoerung` heißt nach dem Geprüften. |
| K3-3 | Lesart zur Wochenfrist samt Gegenlesart im Kopf; Doc zur Bedeutung von `ja`. |
| K3-4 | `beispielKalender2020` steht in `ArbVG.Kuendigungsverfahren`; Enden 4. und 22. Mai 2020. |
| K3-5 | Eingaben ergänzt; sonst keine Antwort. |
| K3-6 | Je Streitteil ein Wahrheitswert. |
| K3-7 | ORF mit Zweck nach Abs 1: § 110 ist `offen`, unter Spannungen genannt. |
| K4-1 | RS0131798 bei § 133 Abs 6 (Normfeld des RIS geprüft). |
| K4-2 | Alle acht Antworten neu: ohne Paragrafen, mit den fehlenden Voraussetzungen. |
| K4-3 | Beide Befunde-Punkte neu, ohne Lean-Namen. |
| K4-4 | Zeile in CORRECTIONS.md ergänzt. |
| K4-5 | ECLI-Vorsatz; § 107 im Befund. |
| Frage 2 | Vermerk in `ArbVG.Kuendigungsanfechtung` ergänzt. |

**Abweichungen.** `coronaFristEnde` trägt keinen `@key` für § 170 Abs 2: Ein Schlüssel nähme `ArbVG.Kuendigungsverfahren` samt §§ 105 bis 107 und AVG §§ 32, 33 in die
Satzabdeckung auf (72 Fehler in `stellen.py --streng`). Die Stelle ist über den Vermerk in `ArbVG.Fortdauer62b` zugeordnet. `site/fristen.md` hat keinen Satz zu
§ 170 und blieb unverändert. Im Kopf von `ArbVG.Fortdauer62b` ist der Text angeglichen; `Konzernvertretung88a`, `Jugendvertretung124` und `Zentralorgane76` passen
dazu und blieben unverändert. `arbvg_schiedsspruch_unterwerfung` hieß auch in Paket 3 so und heißt hier `arbvg_einigungsamt_schiedsspruch`.

**Verordnung nach § 272 Abs 33.** RIS BgblAuth, Suchworte ‚170 Arbeitsverfassungsgesetz‘: 31 Treffer; Titel ‚Arbeitsverfassungsgesetz‘ von 1. März bis 31. Dezember
2020: 3 Treffer. Keine Verordnung zu § 170 Abs 2 gefunden. Rund 10 RIS-Abrufe, davon 1 Entscheidungstext.

**Mutation** (`mutiere.py -j 1`, nur neue und geänderte Funktionen): 77 Mutanten, 72 gültig, 70 getötet, 2 überlebt. Die Überlebenden sind gleichwertig
(Datumsvergleich bei gleichen Daten in `arbvgBefristetesEnde`; vertauschte Argumente der symmetrischen Verknüpfung in `anwendung`). `arbvgZjvrSitze` hat keinen
gültigen Mutanten (reiner Aufruf; `arbvg_zjvr_wahl` prüft Ergebnisse mit und ohne Los).

**Offen.** Kein Gate, kein Vollbau, keine Linkprüfung. Feiertage 2020 nicht gegen das Feiertagsruhegesetz geprüft.
