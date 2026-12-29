# Review: Heilvorkommen und Kurorte, zweite Prüfung

Zwei unabhängige Prüfer (frische Instanzen), ohne Netz und ohne Build: A las K-HKG und NÖ HKG, B las Oö., Salzburger und Tiroler HKG. Der Stand, den sie lasen, ist der vor den unten genannten Korrekturen. Keine Rechtsauskunft. Siehe README.

## Prüfer A

Ohne Netz und ohne Build geprüft (Volltexte im Themenordner, ältere Fassungen im .ris-cache, nur stichweise).

### Blindantworten (vor dem Diff)
- K Nachweis 1.3.2026: am 1.3.2027 noch gut, am 2.3.2027 älter als ein Jahr. K Kurort mit 1000 Gästen: Arzt im Ort. Beides deckt sich.
- NÖ Nachweis 15.3.2026: 15.6. gut, 16.6. zu alt. Zertifikat 13 Tage: offen („insbesondere“). Altbestand versiegt: nur „kann“. Deckt sich.
- Grenztage (Wochenende offen, Frühjahr 2020 offen bzw. fraglich, Fassungen 1.4.2021 / 1.1.2020 / 18.11.2020) decken sich mit den Beispielen.
- Kein Fund der Klasse 1.

### Funde
**A1 (2)** KHKG/Heilvorkommen.lean, Kopf „Nicht modelliert“ (Anlage 1: „Beträge 2180 Euro und S 30.000 überholt“).
Wortlaut Anl. 1 Art II Abs 3: Bewilligungen für Kuranstalten „sind bis 1. Jänner 2030 auf Antrag an Art. I dieses Gesetzes anzupassen. Erfolgt keine Anpassung, sind die entsprechenden Bewilligungen zu widerrufen.“
Geltende Frist mit Rechtsfolge, weder modelliert noch genannt; die Anlage wirkt als erledigt. Vorschlag: Frist samt Widerrufsfolge modellieren (Abs 2: alte Bewilligungen bleiben bestehen), mindestens nennen.

**A2 (2)** KHKG, „Nicht modelliert“: „§ 9 und § 11 (Vertrieb, Werbung: Verbote und Wertungen ohne Zahl)“.
§ 9 Abs 2a: „Die Nachweise dürfen zum Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“ § 11 Abs 2 knüpft an die Frist des § 7 an. Die Begründung ist falsch.
Vorschlag: § 9 Abs 2a im Docstring von `nachweisAktuell` und in Kopf/Modultabelle aufnehmen (gleiche Regel); Grund für § 11 berichtigen.

**A3 (2)** Heilvorkommen/Fristen.lean, `analyseSpaetestens` (nennt K-HKG § 10 Abs 1); KHKG-Kopf.
§ 10 Abs 2: „Für einfache kalte Quellen (Akratopegen) ist eine Vollanalyse nicht erforderlich.“ `.voll` gibt auch dafür nach 20 Jahren eine Fälligkeit; die Ausnahme steht nirgends.
Vorschlag: Eingabe `akratopege` (K: `.voll` ergibt `none`) oder die Ausnahme im Docstring und im KHKG-Kopf nennen. NÖ § 15 Abs 3 hat nur eine Ersatzmöglichkeit (Kontroll- statt Kleiner Analyse).

**A4 (2)** NoeHKG, „Nicht modelliert“. § 11 Abs 6 und 7 (Sperre samt Fristsetzung bei Auflagen, Aufhebung) sind weder modelliert noch genannt (ebenso Abs 1, 3 bis 5, 8); K und Tirol modellieren die Sperre.
Außerdem falsch: „§ 17 bis § 22 (Vertrieb, Werbung, Aufsicht)“; §§ 18, 21, 22 sind entfallen, §§ 19, 20 regeln die Kurkommission (§ 20 mit Zahlen und Mehrheiten).
Vorschlag: Sperre modellieren oder mit Grund nennen; Gruppierung berichtigen.

**A5 (2)** NoeHKG, § 12 (`stellvertreterRechtzeitig`) und Kopf: mutmaßliche Verweisfehler im geltenden Text nicht festgehalten.
§ 12 Abs 1 bis 3 verlangen die Eignung nach „§ 11 Abs. 2 lit.f“; lit f ist heute die Erreichbarkeit ärztlicher Hilfe, die persönlichen Voraussetzungen stehen in lit h.
Ähnlich: § 26 Abs 1 lit g nennt „§ 25 Abs. 3“ (§ 25 hat keine Absätze), lit i „§ 16 Abs. 3“ für die Untersagung (steht in Abs 2).
Vorschlag: im Kopf als Verdacht nennen; Fassungsgeschichte prüfen und dann nach AGENTS.md 8a (site/fehler) vorgehen.

**A6 (3)** KHKG, Docstring `nachweisAktuell`: „nicht vor dem Tag liegen, der ein Jahr früher liegt“. Nachweis 28.2.2027, Antrag 29.2.2028: nach dem Satz aktuell (ein Jahr früher = 28.2.2027), der Code gibt `some false` (richtig).
Vorschlag: „Der Antrag darf nicht nach dem ersten Jahrestag des Nachweises liegen“.

**A7 (3)** KHKG, „Geltungsbeginn“: „Für Sachverhalte vor dem jeweiligen Tag geben die Funktionen `none` aus“. `arztRegel`, `nutzungsanspruch`, `sperreZuVerfuegen`, `kurortNachweisSpaetestens` haben keinen Stichtag (die Nachweispflicht für alle Kurorte nach § 24a Abs 2 gilt erst seit 1.4.2021). Vorschlag: wie im NÖ-Kopf auf Frist-, Nachweis- und Strafefunktionen einschränken und die Ausnahme nennen.

**A8 (3)** KHKG, `entschaedigungBegehrenRechtzeitig` (§ 13 Z 3, Frist beim Bezirksgericht). Fristen.lean Annahme 2 rechnet das Verwaltungs-COVID-Gesetz; für Gerichtsfristen gälte das 1. COVID-19-JuBG (nicht nachgelesen). Das „offen“ bis Mai 2021 ist vermutlich zu weit, aber kein falsches Ja oder Nein. Vorschlag: im Docstring als Vereinfachung nennen.

**A9 (3)** KHKG, `gemeindeMeldungRechtzeitig`: § 24a Abs 1 gilt nur für den heilklimatischen Kurort, nicht (mehr) für den Luftkurort; die Funktion hat keine Kurortart. Der Docstring sagt „heilklimatisch“, eine Befunde- oder Grenzzeile zum Luftkurort fehlt.

**A10 (3)** KHKG, „Altbestand (§ 29)“: Abs 5 (alte Kurorte gelten weiter) und die Rücknahmeregeln Abs 3, 4, 6 fehlen; „oben beschrieben“ deckt nur Abs 1 und 2.

**A11 (3)** Fragen, `frage_noe_nachweis`: „drei Monate nach der Datierung ist der Nachweis nicht mehr aktuell“; am 15.6. ist er es noch. Vorschlag: „mehr als drei Monate nach der Datierung“. `frage_kaernten_nachweis`: „Darf der Antrag … gestellt werden?“ besser „Genügt der Nachweis?“.

**A12 (3)** NoeHKG, `zuruecknahmeAltbestand` (Annahme 8): Die Lesart „drei Alternativen“ ist fest verdrahtet, ohne Satz, der die kumulative Gegenlesart an einem Beispiel zeigt (AGENTS.md, offene Lesarten). Die Antwort „nie Pflicht“ bleibt in beiden richtig.

## Prüfer B

Ohne Netz und ohne Build; Beispielwerte sind aus den Definitionen gerechnet. NÖ und Kärnten nicht geprüft (auch ihre Fragen nicht).
Summe: Klasse 1: 1, Klasse 2: 5, Klasse 3: 6.

### Klasse 1

**B1 · Heilvorkommen/Fristen.lean `apothekeGenuegt` (und Verweis in TirHKG, „Nicht modelliert“): Tirol falsch.**
Tir. HKG § 11 Abs 5 lit d Z 2: „eine im Ort oder im Umkreis von höchstens fünf Kilometern vorhandene Verabreichungsstelle von Arzneimitteln“. Keine Grenze von 1000 Kurgästen (die gilt nur in Oö. und Sbg.).
`apothekeGenuegt 1000 false 3000 = false`, nach dem Tiroler Text genügt das. Docstring nennt ausdrücklich „Tir. HKG § 11“.
Vorschlag: Tir. aus dem Docstring streichen; eigene Funktion im TirHKG-Modul (`imKurort || entfernungMeter ≤ 5000`) mit Grenzsätzen 5000/5001 bei 1000 Gästen; Verweis im Kopf ändern.

### Klasse 2

**B2 · SbgHKG `fiktionStand`: Bescheid vor dem 28. 12. 2009 gilt als unmögliche Eingabe.**
§ 35 Abs 1 verschiebt nur den Fristbeginn. `fiktionStand ⟨2009,10,1⟩ (some ⟨2009,11,15⟩) ⟨2010,6,1⟩ = none`, obwohl der Bescheid ergangen ist (keine Fiktion, „erledigt“); ebenso `none` für jeden Prüftag vor dem 28. 12. 2009.
Vorschlag: Eingabeprüfung gegen den Eingang, Frist ab dem 28. 12. 2009; Bescheid davor = `erledigt`. Beispiel dazu.

**B3 · Fragen `frage_ooe_zuruecknahme`, OoeHKG `zuruecknahme`: Voraussetzung der Z 4 fehlt.**
§ 18 Z 4: „sonstige schwere Mängel, die geeignet sind, die erwartete Heilwirkung zu beeinträchtigen, trotz Aufforderung innerhalb einer festgesetzten angemessenen Frist nicht behoben werden“. Die Antwort sagt „Ja“ für jeden schweren Mangel; das Kopfzitat ersetzt die Eignung durch […].
Vorschlag: Frage, Antwort und Parameter-Doc um „geeignet, die Heilwirkung zu beeinträchtigen“ und die gesetzte Frist ergänzen; Zitat vollständig.

**B4 · OoeHKG „Nicht modelliert“, § 11 und § 12.**
§ 12 „(Rechtsübergang) … Wertungen und Verfahren“ trifft nicht zu: § 12 Abs 3 hat eine Frist („binnen einer Frist von acht Wochen, gerechnet vom Tode“) mit Untersagung; Sbg. § 26 Abs 3 ist modelliert. § 11 Abs 5 (Sperre: Pflicht; Androhung vor Z 2) steht ohne Grund draußen, Tir. § 17 ist modelliert.
Vorschlag: `stellvertreterRechtzeitig` mit `wochenfrist tod 8` (ab 30. 8. 2003 prüfen: Fassung § 12 seit 1. 7. 2012) und Sperre modellieren, oder als offen benennen.

**B5 · TirHKG „Nicht modelliert“, § 7 und § 12.**
„Wertungen und Behördenpflichten“ trägt nicht: § 7 Abs 3 hat klare Werberegeln (nur anerkannte Indikationen, keine Laienurteile, keine Anleitung zur Selbstbehandlung; strafbar nach § 25 Abs 1 lit e), § 12 Abs 5 eine Frist (Klimabeschreibung „im Zeitpunkt der Antragstellung nicht älter als ein Jahr“).
Vorschlag: modellieren (wie Oö. § 16) oder Grund berichtigen.

**B6 · SbgHKG `indikationenAnzeigeRechtzeitig`: § 10 Abs 4 fehlt.**
Für neue Indikationen läuft die Sechsmonatsfrist ab dem Bekanntwerden, nicht ab dem Bescheid. „Nicht modelliert“ führt § 10 Abs 4 als „Werbung mit angezeigten Indikationen“.
Vorschlag: Parameter allgemein `fristbeginn` mit Doc zu Abs 1 und 4, oder Abs 4 richtig als nicht modelliert nennen.

### Klasse 3

**B7 · Absätze, die es nicht gibt:** SbgHKG Kopf „§ 6 Abs 1, 2, 5 und 6“ (§ 6 hat keinen Abs 6); TirHKG Kopf „§ 18 Abs 1 und 3“ (§ 18 hat nur Abs 1 und 2).
**B8 · TirHKG `NutzungAbs5`:** Doc „abschließende Liste a) bis d)“ widerspricht Annahme 2 (nur notwendig). „abschließende“ streichen.
**B9 · Fristen `saeuerlingBadekurGenuegt`:** Doc nennt Tir. § 6 Abs 5 lit c nicht, der dieselben 700 mg/kg hat.
**B10 · OoeHKG `indikationsStand`:** § 2 Abs 5 Satz 2 erlaubt statt der Untersagung einen Bescheid mit Auflagen; der Parameter `versagtAm` und sein Doc nennen ihn nicht (wer ihn weglässt, erhält `fiktion` ohne Auflagen).
**B11 · OoeHKG Kopf, § 16 Abs 3:** „ohne Strafe in diesem Modell“ liest sich wie straflos; § 20 Abs 1 Z 1 bestraft den Verstoß.
**B12 · SbgHKG Kopf:** Die Dokumentnummer zu § 35 (`LSB40027940`) fehlt, obwohl § 35 Abs 1 modelliert ist.

### Geprüft ohne Fund
* Rechtsprechung im Salzburger Kopf passt zu RIS-WEB.md. RIS-WEB nennt nur §§ 6, 10, 16, 31; für §§ 9, 12, 26 habe ich die Volltexte durchsucht: kein Treffer zum HKG 1997 (§ 12 Abs 3 in 99/11/0294 ist das Regulativ). Der LVwG-Fall nennt auch §§ 13, 17 (Kurbezirk, Kurtaxe).
* Grenztage: Sbg. Fiktion (31. 3. 2026 → ab 1. 7.; Sonntag 28. 3. 2010 offen), Frühjahr 2020, Tir. § 18 Abs 2 (2. 3. 2026: Ende Samstag 2. 5., 4. 5. offen, 5. 5. ja), Vorlauf § 2 Abs 7, Jahrestage der Nachweise, Fassungsstichtage der Strafrahmen.
* Werbung Oö., § 21 Abs 2, § 6 Abs 4 Sbg., § 6 Abs 5 und § 17 Abs 1 Tir., Arzt-Schwelle, Analysefristen, übrige Fragen zu den drei Ländern.

## Erledigung

* A1: modelliert (`altbewilligungZuWiderrufen`), Frist 1. Jänner 2030.
* A2: § 9 Abs 2a im Docstring und Kopf, Begründung zu § 11 berichtigt.
* A3: `vollanalyseSpaetestens` mit der Ausnahme für Akratopegen.
* A4: Sperre nach § 11 Abs 6 modelliert, Liste der §§ berichtigt.
* A5: als Verdacht im Kopf genannt; die Fassungsgeschichte ist nicht geprüft, daher keine Seite unter „Fehler“.
* A6 bis A11: Docstrings, Köpfe und Fragen berichtigt.
* A12: Satz zur kumulativen Gegenlesart (`zuruecknahmeAltbestandEng`) ergänzt.
* B1: `apothekeGenuegt` gilt nur noch für Oö. und Sbg.; Tirol hat `verabreichungsstelleGenuegt`.
* B2: die Sbg. Fiktion rechnet mit dem Eingang; ein Bescheid vor dem 28. Dezember 2009 ist `erledigt`.
* B3: Voraussetzungen der Z 4 in Frage, Docstring und Zitat ergänzt.
* B4: Oö. Sperre und Fortbetriebsfrist modelliert.
* B5: Tir. Werbung (§ 7 Abs 3) und Alter der Klimabeschreibung (§ 12 Abs 5) modelliert.
* B6: Parameter allgemein `fristbeginn`, Abs 1 und 4 beschrieben.
* B7 bis B12: Absatzangaben, Docstrings und Dokumentnummer berichtigt.
