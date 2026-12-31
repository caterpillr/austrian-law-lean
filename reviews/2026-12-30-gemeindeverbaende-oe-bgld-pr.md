# Review vor dem PR: Oö. Gemeindeverbändegesetz und Bgld. Gemeindeverbandsgesetz

Stand 30. Dezember 2026. Zweite semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne RIS-Abfragen (nur gespeicherte
Texte), ohne Build. Zuerst die Gesetzestexte, Fragen und Signaturen gelesen, dann die Modelle. Keine Rechtsauskunft.
Klassen: 1 falsches Ergebnis, 2 zu fest, Prüfung fehlt oder Widerspruch zum Text, 3 kleiner.

Abkürzungen: O = `AustrianLawLean/OoeGemVerbG/Organe.lean`, B = `AustrianLawLean/BgldGemVerbG/Organe.lean`,
F = `AustrianLawLean/Fragen/Gemeindeverbaende.lean`.

## Klasse 1

### 1. COVID-19: Ein Ende am Samstag, 21. 3. 2020, rutscht durch die Sperre

O und B, `covidBeruehrt`, `ende`. Geprüft wird nur der rechnerische Tag (`≥ 22. 3. 2020`). Der 21. 3. 2020 ist ein Samstag; das im Modell
selbst mitgeführte späte Ende ist der 23. 3. 2020 und liegt im Zeitraum. Gegenbeispiel: `beschwerdeFrist ⟨2020, 2, 22⟩` ergibt
`offen (21. 3., 23. 3.)`, und `rechtzeitig … ⟨2020, 4, 1⟩` ist `some .nein`. Nach der Lesart mit Verschiebung lief die Frist am 22. 3. noch;
der Kopf sagt für solche Fristen `none` zu. Ebenso `nachwahlFrist ⟨2020, 2, 8⟩` und `vorstandNeuwahlFrist ⟨2019, 9, 21⟩` (rechnerisch 21. 3.).
Ändern: das verschobene Ende prüfen (`Datum.le ⟨2020, 3, 22⟩ (Fristende.fristendeAvg33 rechnerisch)`), Randbeispiel ergänzen.

### 2. `versammlungZulaessig` erklärt einen Verband ohne oder mit nur einer Gemeinde für zulässig

B. § 1 Abs 3 Bgld.: „Ein Gemeindeverband kann aus zwei oder mehreren Gemeinden gebildet werden.“ `versammlungZulaessig false [] = true`,
`versammlungZulaessig false [5] = true`, `versammlungZulaessig true [9] = true`. Ebenso `OoeGemVerbG.jedeGemeindeVertreten … [] = some true`.
Ändern: unter zwei Gemeinden `false` bzw. `none`, oder § 1 Abs 3 als Bedingung aufnehmen; Beispiele ergänzen.

## Klasse 2

### 3. Docstring zu den beiden Enden sagt das Gegenteil

O und B, Docstring vor `covidBeruehrt` (gemeint ist `ende`): „stehen die beiden Enden fest, wenn der rechnerische Tag **kein** Werktag ist …
(`am`), und sonst sind sie verschieden“. Richtig ist: `am`, wenn der rechnerische Tag ein Werktag ist; sonst `offen`. Derselbe Docstring hängt
zudem an `covidBeruehrt` statt an `ende`. (Schon im ersten Review genannt, noch nicht behoben.)

### 4. § 7 Abs 2 Oö.: Der Text bestimmt den Fristbeginn nicht so deutlich, wie behauptet

O, `nachwahlFrist`: „Der Text bestimmt den Fristbeginn so“. § 7 Abs 2 lautet: „Ist diese Zusammensetzung nach Durchführung der Wahlen gemäß
Abs. 1 nicht gegeben, hat die … Gemeinde … innerhalb von sechs Wochen … zu wählen.“ Ab welchem Tag die sechs Wochen laufen, steht nicht da;
bei mehreren Gemeinden mit verschiedenen Wahltagen kommt auch die letzte Wahl in Betracht. Gewählt am 28. 6. 2027, die übrigen Gemeinden
am 15. 7.: Das Modell sagt am 10. 8. `nein`, nach der anderen Lesart wäre das zu früh. Ändern: als Lesart mit Gegenlesart nennen (oben im
Kopf), den Satz „Der Text bestimmt …“ streichen; in der Antwort zu `frage_ooe_nachwahl_frist` die Annahme nennen.

### 5. Frage zur Nachwahl: falsches Organ

F, `frage_ooe_nachwahl_frist`: „Ihr Gemeindeverband … muss einen fehlenden Vertreter nachwählen.“ Nach § 7 Abs 2 wählt die
verbandsangehörige **Gemeinde**. Ändern.

### 6. `einwohnerStichtag` wendet die Regel auf Jahre vor der Fassung an

O. Die Fassungsgrenze prüft nur den Abfragetag, nicht das Kalenderjahr: `einwohnerStichtag ⟨2026, 12, 30⟩ 2005 = some ⟨2003, 10, 31⟩`,
obwohl die Fassung erst seit 13. 7. 2019 gilt und frühere nicht gelesen sind. Ändern: auch `jahr` begrenzen (mindestens 2020; ob 2019 nach
dem 13. 7. erfasst ist, bleibt offen), Randbeispiele 2019/2020.

### 7. `versammlungZulaessig`: „bestellt“ ist nicht „zu bestellen“

B. § 8 Abs 1: „**Ist** ein Verbandsvorstand **zu bestellen** …“. Der Parameter heißt `vorstandBestellt`. Wer einen Verband beschreibt, der
einen Vorstand braucht (§ 7 Abs 3: hoheitliche Aufgaben des eigenen Wirkungsbereiches), ihn aber nicht bestellt hat, erhält mit acht
Sitzen `true`. Ändern: Parameter `vorstandZuBestellen`; im Docstring sagen, dass § 7 Abs 3 nicht geprüft wird.

### 8. § 22 Bgld.: Der Tag der Handlung ist nicht bestimmt

B, `beschwerdeFrist`, `rechtzeitig`. Für eine Beschwerde zählt nach § 33 Abs 3 AVG der Postlauf nicht in die Frist (aus eigenem Wissen,
nicht nachgelesen). Gibt jemand den Tag des Einlangens ein, ist `nein` falsch. Ändern: im Docstring und Kopf sagen, was `tag` ist
(Einbringen, bei Post der Tag der Übergabe), oder § 33 Abs 3 AVG als nicht modelliert nennen.
Dazu: Dass § 33 Abs 2 AVG hier „offen“ sei, ist sehr vorsichtig; über § 17 VwGVG liegt die Anwendung nahe (ebenfalls nicht nachgelesen).
Vor einer festen Verschiebung nachlesen; bis dahin im Befund diese Vermutung nennen.

## Klasse 3

9. **Satzzählung.** O, `vorstandGroesseZulaessig`: „3 und 9“ steht in § 8 Abs 1 **Satz 2**, nicht Satz 1. `jedeGemeindeVertreten`, `fassungAb`
   und Beispiel: die Mindestvertretung steht in § 7 Abs 1 **Satz 4**. B, `versammlungZulaessig`, Befund und „Nicht modelliert“: eine Stimme
   je Gemeinde ist § 8 Abs 1 **Satz 3**, neun Vertreter **Satz 4**; „§ 8 Abs 2 Satz 1 zweiter Teil“ ist Satz 2. O, „Nicht modelliert“:
   die Wahl aus der Mitte ist § 8 Abs 1 Satz 3, nicht Satz 1.
10. **`sitzungFrist` nimmt unmögliche Tage an.** § 5a Abs 2: wirksam „mit dem in der Verordnung bezeichneten Jahresbeginn“. Für den
    1. 6. 2027 kommt trotzdem ein Ende. Ändern: `none`, wenn nicht 1. Jänner (oder die Lesart „Jahresbeginn = Beginn eines anderen
    Haushaltsjahres“ nennen).
11. **§ 5a Abs 1 fehlt ganz**, auch unter „Nicht modelliert“: Anwesenheit der Vertreter von mindestens zwei Dritteln der Gemeinden,
    Mehrheit von drei Vierteln der abgegebenen Stimmen, Zustimmung aller Gemeinderäte. Das sind rechenbare Zahlen; mindestens nennen.
    Ebenso § 17a Abs 2 Oö. (keine Auflösung, solange eine Übertragung aufrecht ist) und § 16 Abs 2 Bgld. (Vertreter der austretenden
    Gemeinde nicht stimmberechtigt).
12. **Prüfblatt, „no effect“** (Stichprobe § 17a Oö., § 16 und § 11 Bgld.): § 11 Bgld. trägt (Verweis). § 17a Abs 2 Oö. ist kein bloßer
    Verweis, sondern eine Auflösungssperre; § 16 Abs 2 Bgld. ist eine Stimmrechtsregel. Beide wirken nicht auf die modellierten Funktionen,
    sind aber falsch begründet.
13. **Anwendungsbereich Oö.** „Nicht erfasst sind Verbände nach § 12 bis § 14“: Nach § 13 gelten für Verordnungsverbände die Regeln des
    2. Abschnitts sinngemäß; anders ist es nur, soweit § 14 oder ein Landesgesetz abweicht (ebenso § 18 Abs 3 Bgld.). Als bewusste Grenze so
    begründen. Dass für Verbände mit Sitz in Salzburg das Gesetz nach § 11a nicht gilt, fehlt.
14. **Fragen ohne Annahme.** `frage_ooe_vorstand_neuwahl`: „Ja“ gilt nur für einen Verband mit Verbandsvorstand nach dem 2. Abschnitt
    (nicht § 8 Abs 4, nicht § 14). In die Antwort.
15. **Befund weiter als der Satz.** O, „kann eine Frist nur verlängern … Gilt für alle Fristen …, sofern der Stichtag in der Fassung liegt“:
    `ooe_fruehestes_ende_rechnerisch` setzt auch `covidBeruehrt = false` voraus und sagt nichts über das späte Ende. Ebenso der Docstring in B.
16. **Nachträge zum Paket.** Beide Module haben keine `-- Modultabelle:`-Zeile und fehlen daher in `site/module.md`. Die Beschwerdefrist des
    § 22 Bgld. (vier Wochen gegen einen Bescheid) ist eine Frist für Betroffene; eine Zeile unter `site/beitraege/fristen/` ergänzen oder im
    Bericht begründen, warum nicht.

## Geprüft ohne Fund

Zahlen: Oö. zwei Monate, vier Monate, sechs Wochen, sechs Monate, 3 bis 9 (Grenzen eingeschlossen), 31. Oktober des Jahres J − 2;
Bgld. sechs Wochen, sechs Monate, vier Wochen, neun. Randtage: 1. 1. 2027 → 1. 3.; 28. 3. 2027 → 28. 7. und 28. 9.; 28. 6. → 9. 8.;
10. 4. → 22. 5. (spät 24. 5.); 4. 3. → 1. 4.


## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Behoben: `covidBeruehrt` prüft das verschobene Ende, in beiden Gesetzen. |
| 2 | Behoben: `versammlungMindestbesetzung` verlangt zwei Gemeinden (§ 1 Abs 3 Bgld.); `jedeGemeindeVertreten` gibt ohne Gemeinden `none`. |
| 3 | Behoben: Docstrings neu gefasst und richtig zugeordnet. |
| 4 | Behoben: Lesart benannt; neue Funktion `nachwahlRechtzeitig` gibt nie `nein`. |
| 5 | Behoben: Frage angepasst. |
| 6 | Behoben: Stichtag erst ab Kalenderjahr 2020. |
| 7 | Offen: ob ein Vorstand zu bestellen ist, bleibt Eingabe (im Kopf genannt). |
| 8 | Teilweise: Der Kopf sagt, dass der Aufrufer den Tag der Einbringung bestimmt (§ 33 Abs 3 AVG). |
| 9 | Behoben: Satzangaben berichtigt. |
| 10, 12, 13 | Teilweise: §§ 5a Abs 1, 17a Abs 2, 13, 11a unter „Nicht modelliert“. |
| 11 | Siehe 10. |
| 14 | Behoben: Annahme in der Antwort. |
| 15 | Behoben: Befund gestrichen, Hilfssatz als solcher bezeichnet. |
| 16 | Modultabelle ergänzt. Kein Fristen-Eintrag zu § 22 Bgld: Die Seite führt die Bescheidbeschwerde schon allgemein. |
