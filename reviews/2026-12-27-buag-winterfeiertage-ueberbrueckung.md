# Review BUAG: Winterfeiertage, Überbrückungsgeld, Zuschläge, Todesfall, Strafen (§§ 3c, 13i bis 13q, 32 BUAG)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten (zweiter Leser): zuerst der Gesetzestext, dann das Modell. Nichts gebaut; Aussagen über Funktionswerte folgen aus dem Code.

**Ergebnis: nach Korrektur von K1 und K2 mergen.** K1: 2, K2: 4, K3: 4, K4: 2.
Pfade relativ zu `AustrianLawLean/BUAG/`.

## K1: falsches Rechtsergebnis

### K1.1 Abgeltungssätze 50/30 ohne zeitliche Schranke
`UeberbrueckungsAbgeltung.lean`, `abgeltungCent`, `prozent`, Kopf „Geltungsbeginn“.
§ 13m Abs 1 und 2 nannten in der Fassung 2016 (`NOR40163633`) und 2019 (`NOR40194417`) **35 % und 20 %**, ohne Sonderruhegeld und ohne Unterbrechung; 50 % und 30 % stehen erst in `NOR40232188` (BGBl. I Nr. 71/2021, seit 1. April 2021). `abgeltungCent` hat kein Datum. Gegenbeispiel: Jahrgang 1957, Pensionsantritt 2019, 3 051 Euro, zwölf Monate: Modell 18 306 Euro, damaliger Satz 35 % = 12 814,20 Euro. Auch die Grenze von 18 Monaten passt nicht zu Zuerkennungen 2015 (zwölf, `hoechstMonate`).
Vorschlag: Eingabe Tag des Pensionsantritts, `none` vor dem 1. April 2021; Kopf ergänzen. `summe_beider_anteile` gilt dann ausdrücklich für die geltende Fassung.

### K1.2 Teilzeit fehlt bei den Zuschlägen nach § 13k und Verordnung §§ 3a, 5
`Zuschlaege.lean`, `feiertagszuschlagCent`, `schichtzuschlagCent`, `abfertigungszuschlagCent`.
§ 13k Abs 3 erklärt § 21a Abs 3 bis 7 für sinngemäß anwendbar, die Verordnung rechnet mit dem Stundenlohn „gemäß § 21a Abs. 3 und 4“. Nach § 21a Abs 4 wird bei Teilzeit mit eigenen Stunden durch Stunden der übrigen gerechnet (bei mehr geleisteten Stunden mit diesen). Gegenbeispiel: 20 von 39 Stunden, 18 Euro, April 2026: Modell 28,08 Euro, richtig rund 14,40 Euro. Die Annahme steht nirgends; „Nicht modelliert“ nennt § 13k Abs 3 nur als Verweis über „Berechnung und Einhebung“.
Vorschlag: Stunden als Eingaben wie in `ueberbrueckungsZuschlagCent`. Auch § 21a Abs 2 letzter Satz (Teilwochen, je Arbeitstag ein Fünftel) und Abs 4a (fallweise Beschäftigte) als nicht modelliert nennen.

## K2: falsche oder zu weite Aussage, fehlende Voraussetzung

### K2.1 Antragsfrist: der Antrag des anderen wirkt mit
`UeberbrueckungsAbgeltung.lean`, `antragFristWertung`; `Fragen/BUAGUeberbrueckung.lean`, `frage_abgeltungsfrist`.
§ 13n Abs 4 letzter Satz: Stellt nur einer (Arbeitnehmer oder Arbeitgeber) einen Antrag, ist dem anderen sein Anspruch „unabhängig von einer Antragstellung zu gewähren“. Die Frage antwortet am 2. Juli 2026 ohne Einschränkung „zu spät“; hat der Arbeitgeber rechtzeitig beantragt, stimmt das nicht. Der Satz fehlt auch unter „Nicht modelliert“.
Vorschlag: Eingabe „der andere hat rechtzeitig beantragt“, sonst die Annahme in Frage und Docstring.

### K2.2 § 13n Abs 3a fehlt, obwohl der Kopf ihn nennt
`Ueberbrueckungsgeld.lean` (Titel, „Geltungsbeginn“, `arbeitstageVor`); `UeberbrueckungsAbgeltung.lean`, `prozent`.
Für Abs 3a gibt es keine Funktion (drei Arbeitstage vor Wiederaufnahme; zwei Wochen vor Ende der Unterbrechung). „Abs. 3 dritter Satz gilt sinngemäß“: Auch die verspätete Meldung der Unterbrechung senkt auf 30 % und 15 %; `prozent` beschreibt `verspaetet` nur als Verschiebung des Beginns.
Vorschlag: Docstring von `verspaetet` erweitern und die Fristen modellieren oder unter „Nicht modelliert“ führen.

### K2.3 `abgeltungCent`: Voraussetzungen weder Eingabe noch Annahme
§ 13m Abs 1 verlangt ein dem BUAG unterliegendes Arbeitsverhältnis, die sonstigen Voraussetzungen des § 13l Abs 1 und Nichtbezug; fällig erst bei Pensionsantritt oder Sonderruhegeld. Die Funktion prüft nur Jahrgang und Strafen und nennt das weder im Docstring noch in den Annahmen (nur `frage_abgeltung` tut es teilweise).
Vorschlag: Annahme ausweisen oder `Ueberbrueckungsgeld.anspruch`-ähnliche Eingabe.

### K2.4 § 32 Abs 4: LSD-BG erst seit 1. April 2021
`Strafen.lean`, `strafrahmen`, „Geltungsbeginn“.
`NOR40185933` (2017 und 2020) verweist in Abs 4 auf „§ 7b Abs. 8 oder § 7i AVRAG“, nicht auf §§ 26 bis 29 LSD-BG (§ 40 Abs 46 nennt § 32 Abs 4). Das Modell schließt für Tattage 2017 bis März 2021 mit `lsdbg` aus.
Vorschlag: für diese Zeit bei `lsdbg` `none`, oder den Parameter als „vorrangige Lohndumping-Übertretung nach der damaligen Fassung“ beschreiben.

## K3: kleiner

1. `invaliditaetsAbgeltungCent` hat keinen Jahrgang, obwohl § 40 Abs 25 und der Kopf ihn für „§ 13m“ nennen. Ob das für den 2021 neu gefassten Abs 3 gilt, ist als Lesart auszuweisen.
2. § 43 Abs 4 (Spenglerbetriebe, Einbeziehung 1. Jänner 2025): Wochen beim selben Arbeitgeber werden für § 13l Abs 1 angerechnet. `Antrag.wochenNach40` und `wochenNach56` sind als BUAG-pflichtige Wochen beschrieben; unter diesem Wortlaut fehlen die angerechneten. Doc der Felder ergänzen.
3. `Zuschlaege.lean`, „Geltungsbeginn“: April 2021 für § 13o mit § 40 Abs 46 begründet. Abs 46 betrifft nur § 13o Abs 2; die Teilzeitregel stand schon davor im Text (`NOR40225166`, Abs 41: 1. Jänner 2021). Grenze oder Begründung berichtigen.
4. `Todesfall.zuordnung` kennt die Zahl der Angehörigen nicht und gibt auch ohne solche `.angehoerige`; `anteilNenner` gibt dort `none`.

## K4: Prosa

1. `Zuschlaege.lean`, „Rechtsprechung“: „zu §§ 13i bis 13q: kein Treffer (zu §§ 13k und 13o nicht eigens abgefragt …)“ widerspricht sich.
2. `frage_winterfeiertage`: Die Annahme „kein Anspruch auf Feiertagsentgelt aus einem anderen Arbeitsverhältnis“ (§ 13j Abs 1) steht nicht in der Antwort.

## Geprüft ohne Fund

Winterfeiertage (Tage 2021/22 und 2025/26, Formel, 30,1 %, 30 % Abzug, Stufen 14/20/26, Verfall), Überbrückungsgeld (Anspruch, 169,5, Teilzeit, 18 Monate, Ruhen, Auszahlungstag), § 13q Abs 1, § 3c, Strafrahmen und Zählung je Arbeitnehmer. Die 17 % vor Dezember 2020 und die Rechtsprechung zu § 32 wurden nicht nachgelesen.

Prüfblatt: §§ 13p, 33k und 37 selbst gelesen, „keine Wirkung“ bzw. „nur Erfassung“ trifft zu. `judikatur "BUAG §13l"` wiederholt (Justiz Rechtssätze und Entscheidungstexte, VwGH): je 0 Treffer. Das RIS warnt, dass neuere Justiz-Entscheidungstexte keine Norm tragen.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| K1.1 Sätze 50/30 ohne Datum | `UeberbrueckungsAbgeltung.abgeltungCent` verlangt den Anspruchstag; vor dem 1. April 2021 `none` (Wortlaut der Vorfassungen `NOR40163633`, `NOR40194417` geprüft: 35 und 20 Prozent) |
| K1.2 Teilzeit bei den Zuschlägen | `Zuschlaege.massgeblicheStunden` und `wochenzuschlag`; Winterfeiertage, Schichturlaub und Abfertigung nehmen die Wochenstunden; fallweise Beschäftigte, Teilwochen und Lehrlinge unter „Nicht modelliert“ |
| K2.1 § 13n Abs 4 letzter Satz | Parameter `andererRechtzeitig` in `antragFristWertung`; Frage angepasst |
| K2.2 § 13n Abs 3a | `unterbrechungsMeldungRechtzeitig`, `neuerlicherBezugRechtzeitig`; Sinngemäß-Verweis im Docstring von `prozent` |
| K2.3 Voraussetzungen des § 13m Abs 1 | als Annahme im Docstring von `abgeltungCent` |
| K2.4 § 32 Abs 4 vor April 2021 | `strafrahmen` gibt bei `lsdbg` vor dem 1. April 2021 `none`; Geltungsbeginn nennt die AVRAG-Fassung |
| K3.1 Jahrgang bei Abs 3 | `invaliditaetsAbgeltungCent` verlangt den Jahrgang (Lesart genannt) |
| K3.2 § 43 Abs 4 | unter „Nicht modelliert“ in `Ueberbrueckungsgeld` |
| K3.3 Geltungsbeginn § 13o | Begründung berichtigt |
| K3.4 `zuordnung` ohne Angehörige | Parameter `angehoerigeVorhanden`, sonst `none` |
| K4.1, K4.2 | Rechtsprechungsabsatz berichtigt; Annahme in `frage_winterfeiertage` |
