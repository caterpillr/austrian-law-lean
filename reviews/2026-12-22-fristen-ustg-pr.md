# Review: Fristenden an freien Tagen (PartG, Energieabgaben, WKlG) und Ausschlüsse der Kleinbetragsrechnung (UStG)

Datum: 22. Dezember 2026. Umfang: Issues #1158, #1167, #1173 und #1045, gelesen nach `.agents/skills/semantische-pruefung/SKILL.md`.
Normtexte: § 6 PartG, § 108 BAO, § 11 und § 19 UStG 1994, Art 11 und 25 des Binnenmarkt-Anhangs, Art 1 des Anhangs (nur Abs 7).
Die Folge der Vorsteuer-Funde ist mit `#eval` nachgerechnet.

## Klasse 2: sachliche Widersprüche

### 1. Vorsteuerabzug ohne ausgewiesene Steuer (`UStG.Vorsteuer.abzug`)

`abzug { rechnung := { gesamtbetrag := 100000, uidEmpfaenger := true, uidLeistender := true, steuerbetrag := false }, umstaende := { sonderfall := .innergemeinschaftlicheLieferung }, steuer := 20000 }`
ergibt `abziehbar 20000`. Ebenso `umstaende := { reverseChargeEu := true }` mit Hinweis und UID. Vor der Änderung ergab der zweite Fall
`rechnungMangelhaft`. Ursache: `mangelVoll` verlangt in diesen Fällen keinen Steuerbetrag mehr, und `abzug` verlässt sich auf `ordnungsgemaess`.
§ 12 Abs 1 Z 1 lit a verlangt gesondert ausgewiesene Steuer.

Vorschlag: In `abzug` vor der Annahme `.abziehbar` ablehnen, wenn `reverseChargeEu` oder `binnenmarktOhneSteuer` gilt und `schuldetInland` nicht
gilt (beim Dreiecksgeschäft gegebenenfalls als Steuerschuld des Empfängers führen), mit Gegenbeispiel als Satz.

### 2. Richtige Rechnung über eine innergemeinschaftliche Lieferung gilt als mangelhaft (`UStG.Rechnung.mangelVoll`)

`mangel { sonderfall := .innergemeinschaftlicheLieferung }` mit `steuersatz := false` ergibt `[steuersatzFehlt]`. § 11 Abs 1 Z 3 lit e verlangt bei
einer Steuerbefreiung einen Hinweis auf die Befreiung statt eines Steuersatzes, Art 11 Abs 1 Anhang den Hinweis auf die Steuerfreiheit.
Umgekehrt ist eine Rechnung ohne diesen Hinweis `ordnungsgemaess`. „Nicht modelliert“ nennt keines von beiden.

Vorschlag: Bei `innergemeinschaftlicheLieferung` und `neuesFahrzeug` keinen Steuersatz verlangen und ein Feld für den Befreiungshinweis
ergänzen; mindestens beides unter „Nicht modelliert“ nennen.

### 3. Neue Fahrzeuge an Unternehmer (`Sonderfall.neuesFahrzeug`)

Art 11 Abs 3 und Abs 2 Satz 2 (über Art 1 Abs 7) betreffen Erwerber, die nicht in Art 1 Abs 2 Z 2 genannt sind, vor allem Private. Der
Konstruktor heißt allgemein „innergemeinschaftliche Lieferung eines neuen Fahrzeugs“ und verlangt keine UID; `innergemeinschaftlicheLieferung`
ist als „ohne neue Fahrzeuge“ beschrieben. Wer ein neues Fahrzeug an einen Unternehmer liefert, bekommt damit „ordnungsgemäß“ ohne beide UID.

Vorschlag: Doc-Kommentare beider Konstruktoren auf den Erwerberkreis einschränken („neues Fahrzeug an einen Erwerber, der nicht in Art 1 Abs 2
Z 2 genannt ist“; an andere gilt `innergemeinschaftlicheLieferung`).

### 4. Antragsfrist zum 31. Dezember als `offen` (`Energieabgaben.Gemeinsam.antragRechtzeitigLesarten`)

Für den 31. Dezember führen § 108 Abs 3 BAO und Art 5 EuFrÜb immer zum selben Ende (24. Dezember und Karfreitag kommen nicht vor). `offen` setzt
also voraus, dass keine der beiden Vorschriften gilt. Dafür nennt das Modul weder Text noch Rechtssatz: § 108 Abs 3 erfasst „das Ende einer
Frist“, Art 5 jede gesetzliche Frist des Verwaltungsrechts, vor deren Ablauf eine Handlung vorzunehmen ist, und VwGH 95/18/0786 wendet ihn auf
materiellrechtliche Fristen an (siehe `Grundlagen.Fristende`). Außerdem sagt die Bibliothek für dieselbe Frist des § 5 Abs 8 ElAbgG zweierlei:
`bahnAntragsendeEffektiv` verschiebt, `antragRechtzeitigLesarten` lässt offen.

Vorschlag: Ende als `antragEnde (.handlung .avg33)` führen (2. Jänner 2029 `ja`, 3. Jänner `nein`); Befund, Kopf, `antrag_lesarten_sonntag_2028`,
`Fragen/Erdgasabgabe.lean` und die Angaben in `ErdgasAbgG.AbgabeAllaussagen` angleichen. Das Issue #1167 wollte `offen` nur, „solange keine
Entscheidung belegt ist“; wird daran festgehalten, muss der Kopf sagen, dass beide Rechtswege verschieben.

### 5. Rückerstattung am Montag nach einem Sonntag als `offen` (`PartG.Spenden.spendenRueckgabeRechtzeitig`)

Die Rückerstattung ist eine Leistung innerhalb einer gesetzlichen Frist. Art 5 EuFrÜb ordnet die Verlängerung an; `Grundlagen.Fristende` belegt
für Zahlungen und materiellrechtliche Fristen des Privat- und Verwaltungsrechts die Rechtsprechung und führt Sonntag und Feiertag dort
ausdrücklich nicht mehr als Lesart. „Mit keiner dazu gefundenen Entscheidung belegt“ (Doc-Kommentar, `frage_rueckerstattung_frist`) gilt nur
für das PartG selbst und verschweigt das.

Vorschlag: `(rueckerstattungEnde (.handlung .art5) erhalten).rechtzeitig tag.toTag` (1. März 2027 `ja`, 2. März `nein`, Karfreitag bleibt
`offen`); Sätze, Frage und Fall angleichen. Issue #1158 schlug beide Enden mit `offen` vor; soll es dabei bleiben, gehört die Gegenlage (OGH,
VwGH, Art 5) auch in Doc-Kommentar und Antwort.

### 6. Überholter Satz im Kopf von `UStG.Rechnung`

Absatz „Verwaltungspraxis“: Der letzte Satz des § 11 Abs 6 „steht im Zitat oben nicht“; er steht jetzt dort. Im selben Absatz heißt es, das Modell
schließe die Kleinbetragsrechnung „nur bei Reverse Charge im übrigen Gemeinschaftsgebiet“ aus und bilde die Fälle des § 19 über `sonderfall` ab.

Vorschlag: Klammerzusatz streichen; „schließt sie bei Reverse Charge im übrigen Gemeinschaftsgebiet und über `Umstaende.sonderfall` aus“.

## Klasse 3: überzogene oder nicht ausgewiesene Aussagen

### 7. Sätze, die nur Definitionen entfalten

`sonderfall_schliesst_klein_aus`, `sonderfall_volle_rechnung` und `ohne_steuerbetrag` folgen unmittelbar aus `kleinbetrag`, `mangel` und
`mangelVoll`, stehen aber ohne Hinweis in Modultabelle und Befunden. Vorschlag: im Doc-Kommentar als ausgewiesen kennzeichnen und in der
Modultabelle durch ein Rechenbeispiel tragende Sätze ersetzen oder streichen. Der Doc-Kommentar von `ohne_steuerbetrag` nennt außerdem das neue
Fahrzeug nicht, das der Satz mitumfasst.

## Klasse 4: kleinere Unschärfen

8. `WKlG.Verfahren.einreichung_grenzen` hält fest, dass eine Vollendung am 2. April 2029 verspätet ist. Der 1. April 2029 ist Ostersonntag, der
   2. April Ostermontag; in der Lesart mit § 33 Abs 2 AVG reicht die Frist bis 3. April. Der Doc-Kommentar sollte sagen, dass dies nur für die
   Lesart ohne Verschiebung gilt.
9. `WKlG.Verfahren`, Kopf: Für die Einwendungsfrist (Handlung der Nachbarn) verschieben § 33 Abs 2 AVG und Art 5 EuFrÜb einen Samstag beide. Warum
   trotzdem keine von beiden gelten könnte, steht nicht da. Ein Satz dazu (Verweis auf #1059) genügt.
10. `PartG.Spenden`, Kopf, „Stand der Suche“: „die zehn neuesten ohne die oben genannte gelesen“ ist unverständlich (welche Entscheidung?).

## Geprüft ohne Fund

* Daten und Wochentage der neuen Fristsätze (28. Februar und 1. März 2027, 31. Dezember 2028 bis 3. Jänner 2029, 19. bis 22. Juni 2027).
* `ausgang` ruft `ausgangMit id id id` auf und behält den Wortlaut der bisherigen Rechnung; `einreichungWirksam` ebenso.
* Wortlaut der vier Ausschlussgründe (§ 11 Abs 1 Z 2a, Abs 6, Art 11 Abs 5) gegen `Sonderfall.schliesstAus`; § 11 Abs 1a Satz 1 bis 3.
* Die Fragen beginnen mit Ja, Nein oder Offen.

Keine Rechtsauskunft.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Behoben: `UStG.Vorsteuer.Ergebnis.nichtModelliert`; `abzug` gibt ihn bei Rechnungen, auf denen nach dem Modell kein Steuerbetrag stehen muss. Gegenbeispiele ergänzt. |
| 2 | Kein Fehler: Das Feld `steuersatz` ist als „Steuersatz oder Hinweis auf die Steuerbefreiung“ definiert; der Doc-Kommentar des Sonderfalls sagt es jetzt. |
| 3 | Behoben: Doc-Kommentare beider Sonderfälle auf den Erwerberkreis eingeschränkt. |
| 4 | Bleibt `offen`, wie Issue #1167 es will; der Doc-Kommentar sagt jetzt, dass § 108 Abs 3 BAO und Art 5 EuFrÜb dem Wortlaut nach beide verschieben. |
| 5 | Bleibt `offen`, wie Issue #1158 es will; Doc-Kommentar und Frage nennen die Rechtsprechung zu anderen Zahlungsfristen. |
| 6 | Behoben. |
| 7 | Sätze als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| 8, 10 | Behoben. |
| 9 | Nicht geändert. |
