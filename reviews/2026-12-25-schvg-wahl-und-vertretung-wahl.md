# Semantische Prüfung: SchVG, Wahl der Landesschülervertretung (§§ 7 Abs 4, 8 bis 20), 25. 12. 2026

Keine Rechtsauskunft. Siehe README.

Geprüft: `AustrianLawLean/SchVG/Wahl.lean`, die Wahl-Fragen in `AustrianLawLean/Fragen/Schuelervertretung.lean` und die Änderung am
Kopf von `AustrianLawLean/SchVG/Landesvertretung.lean`, gegen die RIS-Gesamtfassung vom 25. 12. 2026. Die Antworten zu den Fragen
und die Grenztage wurden vor dem Lesen des Codes aus dem Text bestimmt. Die Funde 1, 3, 5 und 6 sind mit `#eval` gegen das gebaute
Modul nachgestellt. Nicht geprüft: `SchVG.Bund`, `SchVG.Sitzungen`, der Bau des ganzen Projekts und das Gate.

Die sechs Fragen zur Wahl sind richtig beantwortet. Die Grenztage (§ 9 Abs 3 mit Auflageende 2. 6. 2027, § 18 mit Kundmachung 25.
und 26. 6. 2027), die Punkteregel des § 13 und die Losgrenzen des § 16 stimmen.

## Klasse 1 (falsches Ergebnis)

### 1. `anfechtung`: Ungültigkeit auf einen Grund gestützt, dessen Ausschluss offen ist

`anfechtung true .ja [⟨.ja, .nein, .nein, false⟩, ⟨.ja, .ja, .offen, false⟩]` ergibt `.soweitUngueltig`.

Der erste Grund ist zulässig, kann aber das Ergebnis nicht beeinflussen. Beim zweiten steht nicht fest, ob er nach § 18 Abs 1 Satz 2
ausgeschlossen ist. `alleAusgeschlossen` ist `.nein`, `gemischt` ist `false` (kein Grund mit `.ja`), und das `foldr` über `erheblich`
nimmt alle Rügen, auch die mit offenem Ausschluss. Richtig ist `.offen`.

**Vorschlag:** je Rüge `r.ausgeschlossen.nicht.und r.erheblich` bilden und diese Werte mit `.oder` verknüpfen. Dazu einen Satz mit
genau diesem Beispiel.

## Klasse 2 (sachlicher Widerspruch)

### 2. `nachfolger`: Docstring und Satz führen verschiedene Lesarten

Der Docstring von `nachfolger` und die Wortlautfrage im Kopf sagen ‚ohne den Zurückgetretenen und ohne den anderen Amtsinhaber‘.
Beim Rücktritt des Landesschulsprechers ist der andere Amtsinhaber der Stellvertreter. Nach dieser Lesart folgt also der Dritte:
`nachfolger [(1,40),(2,30),(3,10)] 1 (some 2) = some 3`. Der Satz `nachfolger_wortlaut_ist_ruecktretender` übergibt dort `none` und
sagt ‚die Lesart rückt den Stellvertreter (2) auf‘. Die beiden Fälle des Satzes wenden die Lesart also verschieden an.

**Vorschlag:** die Lesart richtig beschreiben: Ausgeschlossen ist der Zurückgetretene; der Sprecher ist beim Rücktritt des
Stellvertreters ebenfalls ausgeschlossen; der Stellvertreter darf zum Sprecher aufrücken. Den Parameter entsprechend benennen
(etwa `hoeheresAmt`). Dass das frei gewordene Stellvertreteramt dann nicht geregelt ist, und dass früher Zurückgetretene (§ 20
Abs 2: weiter Mitglieder) nicht ausgeschlossen werden, gehört zu den Wortlautfragen.

### 3. `wahlberechtigt`: Der verhinderte Schulsprecher gilt als nicht wahlberechtigt

`wahlberechtigt (some .ahs) .schulsprecher false true _` ergibt `false`, auch ohne jede Bestätigung. Nach § 8 Abs 1 Satz 1 sind
alle Schulsprecher wahlberechtigt. § 15 Abs 1 spricht vom ‚Wahlberechtigten (§ 8 Abs. 1 erster Satz)‘, der vertreten wurde. Auch
§ 9 Abs 3 und § 18 Abs 1 knüpfen daran an. Wer das Ergebnis in `anfechtung` einsetzt, weist die Anfechtung des am Wahltag
verhinderten Schulsprechers als unzulässig ab. In BVwG W224 2234587-1 war ein Schulsprecher, der nicht gewählt hatte,
anfechtungsberechtigt.

**Vorschlag:** die Funktion als Befugnis zur Stimmabgabe am Wahltag benennen (`darfAbstimmen`) und im Docstring sagen, dass der
Schulsprecher wahlberechtigt im Sinn der §§ 9 und 18 bleibt. Die Vertretung nur für diese Befugnis rechnen.

## Klasse 3 (überzogen oder Voraussetzung fehlt)

### 4. `anfechtung`: `.offen`, obwohl feststeht, dass die Wahl nicht für ungültig erklärt wird

Beispiel aus `anfechtung_gemischt_offen`: `[⟨.nein, .ja, .nein, false⟩, ⟨.ja, .ja, .nein, true⟩]`. Der zulässige Grund ist keine
Verletzung. Ob die ganze Anfechtung unzulässig ist oder nur ein Grund fällt: Die Wahl bleibt in beiden Lesarten gültig. Dasselbe
gilt bei offener Rechtzeitigkeit, wenn kein Grund erheblich ist. AGENTS.md verlangt für die praktische Antwort ‚Feststehend schlägt
offen‘.

**Vorschlag:** eine Sicht `ungueltigZuErklaeren : Wertung` (`.nein`, sobald kein möglicherweise zulässiger Grund möglicherweise
erheblich ist), mit Beispiel.

### 5. `waehlbar`: Bereich fehlt, und der Tagessprecher ist zu eng benannt

* § 8 Abs 2 gilt ‚für den betreffenden Schulartbereich‘ (§ 6 Abs 1). `waehlbar .schulsprecher false false` ist `.ja`, auch für den
  Schulsprecher einer Schule außerhalb der drei Bereiche. `wahlberechtigt` hat dafür `bereich : Option Bereich`, `waehlbar` nicht.
  `waehlbar_mitglied_oder_sprecher` („ist immer wählbar“) behauptet damit zu viel.
* Z 2 nennt ‚die Tagessprecher‘, nicht nur den des Wahltages. Der Typ `Rolle` kennt nur `tagessprecherDesWahltags`. Wer
  Tagessprecher eines anderen Tages ist, lässt sich nur als `.keine` eingeben und erhält `.nein`.

**Vorschlag:** `waehlbar` um `bereich : Option Bereich` ergänzen. `Rolle` um `tagessprecher` erweitern (bei `waehlbar` wie Z 2,
bei `wahlberechtigt` nicht berechtigt).

### 6. `einwendungZulaessig`: festes `false` am Werktag nach einem freien Auflageende

`einwendungZulaessig true ⟨2027,5,22⟩ ⟨2027,6,5⟩ ⟨2027,6,7⟩` ergibt `false` (5. 6. 2027 ist ein Samstag). Ob § 33 Abs 2 AVG das
Ende des Auflagezeitraumes verschiebt, sagt der Text nicht. Das Prüfblatt nennt für § 9 Abs 3 eine ‚offene Verschiebung‘; sie ist
nur bei `entscheidungRechtzeitig` umgesetzt. Auch der Postlauf (§ 33 Abs 3 AVG) ist nicht berücksichtigt.

**Vorschlag:** Ergebnis `Wertung` mit `fristOffen ende.toTag`; vor dem Beginn und ohne Berechtigung weiter `.nein`.

### 7. `anfechtungRechtzeitig`: `.nein`, obwohl die Aufgabe zur Post genügen kann

Der Kopf sagt, der Postlauf werde nicht gerechnet, `einlangen` sei Eingabe. Für eine am 9. 7. 2027 aufgegebene und am 12. 7.
eingelangte Anfechtung liefert die Funktion dennoch ein festes `.nein`. Nach § 33 Abs 3 AVG, dessen Anwendung das Modul für diese
Frist voraussetzt (Abs 2), wäre sie rechtzeitig.

**Vorschlag:** einen Eingangsweg mit Aufgabetag führen (Muster `KSVFG/Anspruch.lean`, Konstruktor `post`). Mindestens im
Docstring sagen: Bei Postaufgabe ist der Aufgabetag einzusetzen, sofern die Sendung an die richtige Stelle adressiert ist.

### 8. `kommissionRichtigBesetzt`: Ersatzmitglieder ohne Beamteneigenschaft

§ 10 Abs 3 Satz 2: Die Ersatzmitglieder sind ‚in gleicher Weise‘ zu berufen, also aus dem Kreis der Beamten.
`kommissionRichtigBesetzt 3 3 3` ist auch dann `true`, wenn kein Ersatzmitglied Beamter ist. ‚Nicht modelliert‘ nennt die Lücke,
der Name behauptet aber ‚richtig besetzt‘.

**Vorschlag:** Parameter `beamteErsatz` ergänzen.

### 9. Befund zum Wortlaut des § 20 ist allgemein, bewiesen ist ein Beispiel

‚Der Wortlaut bestimmt den Zurückgetretenen selbst (`nachfolger_wortlaut_ist_ruecktretender`)‘: Der Satz rechnet eine Liste, und
`nachfolgerWortlaut` kennt den Zurückgetretenen gar nicht.

**Vorschlag:** Satz beweisen (hat der Zurückgetretene mehr Punkte als alle anderen, ist `nachfolgerWortlaut` genau er) oder im
Befund ‚zum Beispiel‘ schreiben.

## Klasse 4 (Prosa und kleinere Unschärfen)

10. Kopf von `Wahl.lean`: ‚Feiertage kennen sie nur für 2026 und 2027‘ (ebenso Annahme 3) stimmt nicht. `ARG.Feiertage.istFeiertag`
    rechnet jedes Jahr; die Kundmachung 1. 6. 2028 ergibt wegen Fronleichnam (15. 6.) auch am 16. 6. `.ja`. Außerdem steht unter
    ‚Geltungsbeginn‘ ein abgebrochener Satz (‚Die‘ vor ‚Für Daten vor 2000‘).
11. Befunde nennen Sätze, die weniger zeigen: `punkte_le_zahl` beweist nicht ‚höchstens einmal Punkte‘ (nur höchstens `zahl`);
    `anfechtung_gemischt_offen` zeigt nicht ‚macht die Anfechtung nicht allein zulässig‘ (das tut `anfechtung_faelle`);
    ‚Fest steht ein Mitglied nur, wenn …‘ ist `status_mitglied_iff` (privat), nicht `sichere_mitglieder_le`.
12. `status`: ‚`alle` sind die Wahlpunkte aller Wählbaren‘ muss ‚aller Wählbaren des Bereichs‘ heißen (§ 7 Abs 1). Nach dem
    Wortlaut kann auch eine Person ohne Punkte gewählt sein (`status 2 [10, 0] 0 = .mitglied`); das sollte als Annahme dastehen.
13. `frage_stellvertreter_ganzjaehrig`: Die Antwort ‚Offen‘ sollte Z 3 nennen (Mitglied einer Schülervertretung am Tag der
    Wahlausschreibung: ja).
14. `vorsitzGewaehlt 5 8` ist `true`, obwohl die Kommission drei Mitglieder hat (unmögliche Eingabe).
15. § 16 Abs 2 Satz 2 hat kein `@key` (`p16/abs2/satz2` passt zu `nachruecker`).
16. § 8 Abs 1 spricht von ‚sein Stellvertreter‘ in der Einzahl. Welcher von mehreren Stellvertretern wählt, ist nicht modelliert und
    nicht genannt.

## Mutmaßliche Fehler im geltenden Text (AGENTS.md 4.8a, im Paket nicht festgehalten)

* **§ 15 Abs 1** verweist für die Vertretung auf ‚§ 8 Abs. 2 zweiter Satz‘. § 8 Abs 2 hat keinen zweiten Satz; die Vertretung steht
  in § 8 Abs 1 zweiter Satz.
* **§ 27 Abs 1** (gehört zum Bund-Teil, betrifft aber § 20): Die geltende Fassung lässt ‚an die Stelle der Bildungsdirektion und der
  Stellvertreter‘ den Zentrallehranstaltensprecher und dessen Stellvertreter treten. Die Fassung zum 1. 1. 2017 (`NOR40150817`) hatte
  ‚an die Stelle des Landesschulsprechers und der Stellvertreter‘.

Vor einer Seite unter `site/fehler/` sind die Fassungsgeschichte und die Kundmachungen zu prüfen.

## Prüfblatt

* Als ‚no effect‘ markiert und nachgelesen: §§ 1 bis 3, § 12, § 17. Kein Einfluss auf die gerechneten Funktionen. Bei § 15
  (‚Vermerke no effect‘) trifft das für die Rechnung zu; der Verweisfehler in Abs 1 fehlt (siehe oben).
* Rechtsprechung: Die Aussagen zu W224 2234587-1 (Prüfung nur im Rahmen der Anfechtung, zumindest theoretischer Einfluss) und zu
  W128 2012404-1 und 2012478-1 (keine Parteistellung einzelner Mitglieder) stehen so in den drei Entscheidungen. Die beiden
  W128-Beschlüsse ergingen zum Verfahren vor dem Landesschulrat.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `anfechtung` verknüpft je Rüge „nicht ausgeschlossen“ und „erheblich“; Satz `anfechtung_ausschluss_offen`. |
| 2 | `nachfolger`: Parameter `hoeheresAmt`, Lesart als ‚ohne den Zurückgetretenen und ohne das höhere Amt‘ beschrieben; vakantes Amt und frühere Rücktritte als Wortlautfrage genannt. |
| 3 | `wahlberechtigt` heißt `darfAbstimmen`; der verhinderte Schulsprecher bleibt nach dem Docstring Wahlberechtigter. |
| 4 | Neue Sicht `ungueltigZuErklaeren`, Satz `ungueltig_faelle`. |
| 5 | `waehlbar` mit `bereich`, neue Rolle `tagessprecher`. |
| 6 | `einwendungRechtzeitig` gibt `Wertung` mit offener Verschiebung (`fristOffen`). |
| 7 | `anfechtungRechtzeitig` nimmt den Aufgabetag zur Post (§ 33 Abs 3 AVG). |
| 8 | `kommissionRichtigBesetzt` prüft auch die Ersatzmitglieder. |
| 9 | Befund als Beispiel formuliert. |
| 10 | Kopf berichtigt (Feiertage, abgebrochener Satz). |
| 11 | Befunde nennen `sichere_mitglieder_le` und `punkte`. |
| 12 | Docstring von `status`: Wählbare des Bereichs, 0 Punkte zählen. |
| 13 | Docstring der Frage nennt Z 3. |
| 14 | `vorsitzGewaehlt` weist mehr als drei Stimmen zurück. |
| 15 | `@key p16/abs2/satz2` an `nachruecker`. |
| 16 | Wortlautfrage ergänzt. |
| Verweise in § 15 Abs 1 und § 27 Abs 1 | Als Wortlautfragen im Kopf genannt. § 27: die Fassung davor (NOR40204219) nennt den Landesschulsprecher, die geltende (NOR40204220) die Bildungsdirektion. Fassungsgeschichte zu § 15 und Kundmachungen nicht geprüft, daher keine eigene Seite. |
