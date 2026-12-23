# Semantische Gegenprüfung: StEG 2005 (Endprüfung)

* **Reviewer:** Claude-Subagent
* **Datum:** 2026-12-22
* **Geprüft:** `AustrianLawLean/StEG/Anspruch.lean`, `AustrianLawLean/StEG/Hoehe.lean`, `AustrianLawLean/StEG/Verfahren.lean`,
  `AustrianLawLean/Faelle/Haftentschaedigung.lean`, `AustrianLawLean/Fragen/Haftentschaedigung.lean`

Geprüft gegen den zwischengespeicherten Wortlaut des StEG 2005 und die gespeicherten Rechtssatz- und Entscheidungstexte, ohne neue
RIS-Abfrage. Fall und Fragen wurden mit den importierten Modulen ohne Warnung gebaut. Die Gegenbeispiele zu 1.1 und 3.2 wurden in
Lean ausgewertet.

## Klasse 1: Modellfehler

### 1.1 Eine Aufforderung nach Ablauf der drei Jahre verlängert in der Lesart ohne gehemmtes Mindestjahr die abgelaufene Frist

* **Stelle:** `StEG/Verfahren.lean`, `endeUnter`, `klagefrist`.
* **Quelle:** § 8 Abs 2 StEG: „Die Verjährung wird durch eine Aufforderung gemäß § 9 für die dort bestimmte Frist […] gehemmt.“ Kopf,
  Lesart: Offen ist, ob die Hemmungstage auch das Mindestjahr „hinausschieben oder nur die Dreijahresfrist“.
* **Befund:** Die Aufforderung zählt, wenn sie spätestens am Ende von `max (Dreijahresfrist) (Mindestjahr)` ergeht. Bei
  `mitgehemmt = false` werden ihre Tage dann an die Dreijahresfrist gehängt, auch wenn diese bei der Aufforderung schon abgelaufen war.
  Nach der Lesart „nur die Dreijahresfrist“ ist dann nichts mehr zu hemmen. Das Modell kennt diese Antwort nicht und sagt fest „nicht
  verjährt“. Dasselbe gilt für `wiederaufnahmeTage`, die erst in das Mindestjahr fallen.
* **Gegenbeispiel:** `beispielVerjaehrung` (Kenntnis 10. 1. 2026) mit `rechtskraft := 1. 2. 2028`, `aufforderung := 31. 1. 2029`.
  Die Dreijahresfrist endete am 10. 1. 2029, das Mindestjahr endet am 1. 2. 2029. Für den 2. 2. 2029 liefert das Modell `.nein`
  (ebenso bis Anfang April). Richtig wäre `offen`: nur in der Lesart mit gehemmtem Mindestjahr ist der Anspruch noch nicht verjährt.
* **Vorschlag:** In der Lesart ohne gehemmtes Mindestjahr die Aufforderung nur zählen, wenn sie spätestens am (verschobenen) Ende der
  Dreijahresfrist ergeht; ein Beispiel mit den obigen Daten.

## Klasse 2: Sachliche Widersprüche

### 2.1 `pruefeAb` setzt bei der gesetzwidrigen Haft auf den Beginn, § 14 Abs 1 Z 1 auf das Ende

* **Stelle:** `StEG/Anspruch.lean`, Kopf („liegt die Grenze beim 1. Jänner 2005“), Docstring von `pruefeAb`, `## Nicht modelliert`,
  `beispiel_uebergang`.
* **Quelle:** § 14 Abs 1 Z 1: Das Gesetz ist anzuwenden, wenn „eine vor dem In-Kraft-Treten dieses Bundesgesetzes begonnene Anhaltung
  in den Fällen der gesetzwidrigen Haft oder der ungerechtfertigten Haft nach dem 31. Dezember 2004 geendet hat“.
* **Befund:** Für eine gesetzwidrige Haft, die 2004 begonnen und 2005 geendet hat, gilt das StEG 2005. Das Modell gibt `none` und
  erklärt das mit der „älteren Rechtslage“. Die Antwort ist zurückhaltend, die Begründung aber falsch. Auch § 14 Abs 1 Z 2
  (Wiederaufnahme: Rechtskraft der aufhebenden Entscheidung nach dem 31. 12. 2004) kommt nirgends vor.
* **Gegenbeispiel:** Haft vom 1. 12. 2004 bis 1. 3. 2005: `pruefeAb ⟨2004, 12, 1⟩ muster .gesetzwidrig = none`.
* **Vorschlag:** Das Ende der Anhaltung als Eingabe führen, oder wenigstens den Text ändern: Bei Beginn vor 2005 entscheidet § 14 Abs 1
  Z 1 nach dem Ende, das `pruefeAb` nicht kennt.

## Klasse 3: Überzogene Aussagen und Lücken

### 3.1 Antworten ohne die Annahme zum Haftbeginn

* **Stelle:** `Fragen/Haftentschaedigung.lean`, `frage_diversion`, `frage_anrechnung`, `frage_verdachtslage`.
* **Quelle:** § 14 Abs 3: § 3 Abs 1 Z 3 bis 5, Abs 2 und § 5 Abs 2 in der Fassung 2011 gelten, „wenn der Entzug der persönlichen
  Freiheit nach dem 31. Dezember2010 begonnen hat“.
* **Befund:** Nur `frage_rahmen_100_tage` nennt den Haftbeginn nach 2010. `frage_diversion` antwortet unbedingt „Nein“, obwohl der
  Ausschluss der Z 5 für früher begonnene Haft nicht gilt; die beiden anderen nennen Beträge bzw. das Verbot ohne diese Annahme.
* **Vorschlag:** In jede der drei Antworten „bei Haftbeginn nach 2010“ aufnehmen.

### 3.2 `frage_aufforderung` übergeht den Fristbeginn mit Rechtskraft (RS0122965 T1)

* **Stelle:** `Fragen/Haftentschaedigung.lean`, `frage_aufforderung`.
* **Quelle:** Beisatz T1 zu RS0122965: »Daher liegt erst mit Rechtskraft eines freisprechenden Erkenntnisses die Voraussetzung für
  einen Ersatzanspruch wegen ungerechtfertigter Haft«.
* **Befund:** Die Frage knüpft an das Erfahren vom Freispruch und setzt `rechtskraft := none`; die Antwort nennt fest den 10. April 2029
  als Ende. `frage_frist_drei_jahre` nennt die Rechtskraft, diese Frage nicht.
* **Gegenbeispiel:** Freispruch am 10. 1. 2026 erfahren, rechtskräftig am 1. 6. 2026: Die Frist beginnt erst dann.
* **Vorschlag:** „Mein Freispruch ist am 10. Jänner 2026 rechtskräftig geworden, und ich habe an diesem Tag davon erfahren“, mit
  `rechtskraft := some ⟨2026, 1, 10⟩`.

## Klasse 4: Unschärfen

* `StEG/Anspruch.lean`, `unterbringung_abgewiesen_ungerechtfertigt`: entfaltet nur die Definition (`simp [ungerechtfertigt, …]`), ist
  aber nicht als ausgewiesen gekennzeichnet und steht als Befund und in der Modultabelle. `StEG/Hoehe.lean`,
  `ganz_angerechnet_nichts`: als ausgewiesen gekennzeichnet, steht trotzdem in Befund und Modultabelle. Nicht gekennzeichnet sind auch
  `rueckersatz_befugt_gdw`, `klage_vor_frist_entscheidet`, `kein_kostenersatz_ohne_anerkenntnis`.
* `StEG/Verfahren.lean`, Befund „Fällt das Fristende auf einen Samstag, Sonntag oder Feiertag, rückt es“: allgemein formuliert, die
  genannten Sätze sind zwei Zahlenbeispiele (Samstag, Feiertag).
* `StEG/Anspruch.lean`, `verletzungArt5OderPersFrBVG := true` mit `gesetzwidrig := .nein` oder `.offen` ergibt `nichtErfuellt` bzw.
  `offen`, obwohl eine Haft unter Verletzung des Art 5 EMRK nicht zugleich gesetzmäßig sein kann.
* Widersprüchliche Eingaben werden weiterhin still verrechnet (schon bekannt): `diversion := true` bei `ausgang := .freispruch` oder
  `neuentscheidung := .neuerlichVerurteiltMilder` schließt aus, obwohl Z 5 „außer Verfolgung gesetzt“ verlangt; `angerechnet > tage`
  in `rahmen`; Antwort vor der Aufforderung.
* `StEG/Hoehe.lean`, Kopf: „…`pruefeAb`), (§ 13 Abs 3, …)“ ist ein Satzbruch.
* §§ 15 (Verweise) und 16 (Vollziehung) und § 13 Abs 1 und 2 (Inkrafttreten, Außerkrafttreten des StEG 1969) kommen weder im Modell
  noch unter „Nicht modelliert“ vor.

## Abdeckung

| Bestimmung | Stand |
|---|---|
| § 1 Abs 1 | Zitat in `Anspruch.lean`, Rahmen des Pakets |
| § 1 Abs 2 | „Nicht modelliert“ (`Anspruch.lean`) |
| § 2 Abs 1 | `pruefeArt`, `ungerechtfertigt`, `wiederaufnahmeErfuellt` |
| § 2 Abs 2 | „Nicht modelliert“ (`Verfahren.lean`) |
| § 3 Abs 1 Z 1 | `Hoehe.rahmen` (tageweise, Lesart) |
| § 3 Abs 1 Z 2 bis 5 | `ausschluss` |
| § 3 Abs 2 | `minderung`; Höhe „Nicht modelliert“ |
| § 4 | `minderung`; Z 1 bis 3 des Abs 1 „Nicht modelliert“ |
| § 5 Abs 1, Abs 3 | „Nicht modelliert“ (`Hoehe.lean`) |
| § 5 Abs 2 | `rahmen`, `imRahmenVorMinderung` |
| § 6 | `exekutionZulaessig`, `nachParagraph6Unwirksam` |
| § 7 | `rueckersatz`; Satz 2 „Nicht modelliert“ |
| § 8 | `klagefrist`, `verjaehrt` (siehe 1.1) |
| § 9 Abs 1 | Frist in `hemmungEnde`; Verfahrenshilfe „Nicht modelliert“ |
| § 9 Abs 2, Abs 3 | `kostenersatz`; Dauer, Höhe und Verordnung „Nicht modelliert“ |
| § 10 | `gesetzwidrigWirksam` (`Lage.bindend`) |
| § 11 | `klageNichtDurchWiederaufnahmeGesperrt`, `rueckforderungVoraussetzungenErfuellt`; Aufschub, Verständigung, Unterbrechung „Nicht modelliert“ |
| § 12 | „Nicht modelliert“ (`Verfahren.lean`) |
| § 13 Abs 1, 2 | nicht erwähnt |
| § 13 Abs 3, § 14 Abs 3 | `pruefeAb` |
| § 14 Abs 1, 2 | „Nicht modelliert“, für die gesetzwidrige Haft unzutreffend beschrieben (siehe 2.1) |
| §§ 15, 16 | nicht erwähnt |

## Ohne Fund

Die Grenzen des § 5 Abs 2 auf beiden Seiten, die Zuordnung der Ausschlüsse Z 2 bis 5 zu den Haftarten, § 3 Abs 2 Satz 2 und § 4 Abs 2
in `minderung`, § 6, § 9 Abs 2, § 11 Abs 1 Satz 3 und Abs 2, die Grenze des § 14 Abs 3, die offene Eindeutigkeit der Antwort, die Zahlen
im Fall. Alle Fragen beginnen mit Ja oder Nein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `endeUnter`: ohne Hemmung des Mindestjahrs wirkt die Aufforderung nur bis zum Ende der Dreijahresfrist; `beispiel_aufforderung_im_mindestjahr`. Zu den Wiederaufnahmetagen im Mindestjahr steht die Grenze im Kopf. |
| 2.1 | Text in Kopf und „Nicht modelliert“ berichtigt (§ 14 Abs 1 Z 1 stellt auf das Ende ab); das Modell antwortet weiterhin `none`. |
| 3.1 | „Bei Haftbeginn nach 2010“ in den drei Antworten. |
| 3.2 | Frage mit Rechtskraft am 10. Jänner 2026. |
| 4 | Ausgewiesene Sätze gekennzeichnet; aus Modultabelle und Befund genommen; Fristbefund auf die Beispiele beschränkt; Satzbruch behoben; §§ 13 bis 16 und widersprüchliche Eingaben unter „Nicht modelliert“. `unterbringung_abgewiesen_ungerechtfertigt` bleibt Befund, weil er einen Rechtssatz über den Wortlaut hinaus umsetzt (RS0131057). |
