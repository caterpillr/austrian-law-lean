# Semantische Gegenprüfung: StEG 2005 (Nacharbeit)

* **Reviewer:** Claude-Subagent
* **Datum:** 2026-12-22
* **Geprüft:** `AustrianLawLean/StEG/Anspruch.lean`, `AustrianLawLean/StEG/Hoehe.lean`, `AustrianLawLean/StEG/Verfahren.lean`,
  `AustrianLawLean/Faelle/Haftentschaedigung.lean`, `AustrianLawLean/Fragen/Haftentschaedigung.lean`

Geprüft gegen den Wortlaut der §§ 1 bis 16 StEG 2005 und die gespeicherten Rechtssatz- und Entscheidungstexte. Nichts gebaut; die
Rechenbeispiele unten sind außerhalb von Lean nachgerechnet, Wochentage ebenso. Die nachgerechneten Daten und Wochentage der
vorhandenen Beispiele zur Verjährung und zum Fall 6.24 stimmen.

## Klasse 1: Modellfehler

### 1.1 Hemmungstage werden auch an das Mindestjahr nach Rechtskraft angehängt

* **Stelle:** `StEG/Verfahren.lean`, `fristEndeOhneHemmung`, `endeUnter`.
* **Befund:** Zuerst wird das Maximum aus „drei Jahre ab Kenntnis“ und „ein Jahr nach Rechtskraft“ gebildet, dann werden die
  Hemmungstage addiert. „keinesfalls aber vor einem Jahr nach Rechtskraft“ ist eine Untergrenze. Eine Hemmung, die lange vor der
  Rechtskraft ablief, kann dieses Jahr nicht verlängern. Die Lesarten im Kopf nennen das nicht.
* **Gegenbeispiel:** `beispielVerjaehrung` (Kenntnis 10. 1. 2026) mit `rechtskraft := 1. 12. 2028`, `aufforderung := 1. 2. 2026`.
  Drei Jahre samt 89 Tagen Hemmung enden im April 2029, die Untergrenze liegt am 1. 12. 2029 (Samstag), richtig wäre Montag,
  3. 12. 2029. Das Modell kommt auf den 28. 2. 2030 und antwortet bis dahin „nicht verjährt“.
* **Vorschlag:** `max (drei Jahre + Hemmung) (ein Jahr nach Rechtskraft)`. Soll eine Hemmung, die in das Jahr nach Rechtskraft fällt,
  auch die Untergrenze verlängern, das als offene Lesart führen (`Ende.aus`). Dazu ein Satz mit obigem Beispiel. Die
  Wiederaufnahmetage ebenso prüfen. Das AHG-Modell rechnet offenbar gleich; dort eigens prüfen.

### 1.2 Umkehrschluss liefert „wirksam“

* **Stelle:** `StEG/Hoehe.lean`, `verfuegungWirksam`, `abtretung_sonstige_unwirksam` (zweite Hälfte).
* **Befund:** § 6 Satz 2 sagt nur, wann Verfügungen unwirksam sind. Das Modell gibt für Unterhaltsforderungen `true` (wirksam). Die
  Lesart ist ausgewiesen, aber AGENTS.md 3.2 verbietet, aus dem Schweigen des Textes ein Ergebnis zu machen, erst recht „erlaubt“.
* **Gegenbeispiel:** `verfuegungWirksam .gesetzlicherUnterhalt = true`, obwohl die Verfügung aus anderen Gründen unwirksam sein kann
  und § 6 dazu nichts sagt.
* **Vorschlag:** `Option Bool` (`some false` für `.sonstige`, sonst `none`) oder `verfuegungNachParagraf6Unwirksam : Bool`.

## Klasse 2: Falsche oder überzogene Prosa

### 2.1 `unterbringung_abgewiesen_anspruch` beweist keinen Anspruch

* **Stelle:** `StEG/Anspruch.lean`, Docstring und Name des Satzes, Befund „zählt wie ein Freispruch“.
* **Befund:** Bewiesen ist nur `ungerechtfertigt l = true`. Die Ausschlüsse des § 3 Abs 1 bleiben ungeprüft, der Docstring sagt aber
  „ergibt … den Anspruch“.
* **Gegenbeispiel:** `{ muster with ausgang := .unterbringungAbgewiesen, zurechnungsunfaehig := true }` ergibt
  `.ausgeschlossen .zurechnungsunfaehig` (beim Unterbringungsantrag kein fernliegender Fall).
* **Vorschlag:** Satz `pruefeArt l .ungerechtfertigt = .anspruch …` mit den drei Ausschlüssen als Hypothesen, oder Name und Text auf
  „ist ungerechtfertigte Haft im Sinn der Z 2“ kürzen.

### 2.2 Frage zur Dreijahresfrist übergeht den Fristbeginn mit Rechtskraft (RS0122965 T1)

* **Stelle:** `Fragen/Haftentschaedigung.lean`, `frage_frist_drei_jahre`; `StEG/Verfahren.lean`, Rechtsprechung und Feld `kenntnis`.
* **Befund:** Beisatz T1 zu RS0122965 (1 Ob 171/15a): »Daher liegt erst mit Rechtskraft eines freisprechenden Erkenntnisses die
  Voraussetzung für einen Ersatzanspruch wegen ungerechtfertigter Haft nach § 2 Abs 1 Z 2 StEG 2005 vor, sodass (erst) mit diesem
  Zeitpunkt der Lauf der Verjährungsfrist nach § 8 Abs 1 Satz 1 StEG 2005 beginnt.« Die Frage knüpft allein an das Erfahren vom
  Freispruch und antwortet unbedingt „Am 18. September ist der Anspruch verjährt“. Das Modul Verfahren erwähnt T1 nicht.
* **Gegenbeispiel:** Freispruch am 15. 9. 2026 verkündet, rechtskräftig am 1. 3. 2027. Nach T1 läuft die Frist erst ab 1. 3. 2027;
  eine Klage am 18. 9. 2029 ist rechtzeitig.
* **Vorschlag:** In Frage und Feldbeschreibung „rechtskräftiger Freispruch, Kenntnis davon“; T1 im Kopf von Verfahren anführen.
  `grenze_rechtskraft` (Kenntnis 2026, Rechtskraft 2028) als Fall außerhalb der ungerechtfertigten Haft kennzeichnen.

### 2.3 „Der OGH hat ihn für die geltende Fassung nicht fortgeführt“

* **Stelle:** `StEG/Anspruch.lean`, Rechtsprechung zu RS0122965.
* **Befund:** Die Kette des Rechtssatzes führt nach 1 Ob 116/17s noch 1 Ob 113/18a (ohne Zusatz) und 1 Ob 197/19f („Vgl“). Der Text
  von 1 Ob 113/18a liegt nicht vor; die allgemeine Verneinung ist damit nicht belegt.
* **Vorschlag:** „1 Ob 116/17s weicht für die Fassung BBG 2011 ab“, oder 1 Ob 113/18a lesen.

### 2.4 Variante im Fall: „die Haftung ausgeschlossen“

* **Stelle:** `Faelle/Haftentschaedigung.lean`, Punkt „Die Variante“.
* **Befund:** Ausgeschlossen ist nur der Fall der ungerechtfertigten Haft. Die gesetzwidrige Haft bleibt in dieser Variante offen.
* **Gegenbeispiel:** `pruefeArt { lageA with zurechnungsunfaehig := true } .gesetzwidrig = .offen`.
* **Vorschlag:** „ist die Haftung wegen ungerechtfertigter Haft ausgeschlossen; Z 1 bleibt offen“, mit zweitem Konjunkt im Satz.

## Klasse 3: Lücken

### 3.1 Aufforderung: Absendetag oder Zugang

* `StEG/Verfahren.lean`, `Verjaehrung.aufforderung` („Tag der schriftlichen Aufforderung“). Die Frist zur Antwort und damit die
  Hemmung knüpfen an den Zugang bei der Finanzprokuratur (in 1 Ob 25/10y und 1 Ob 87/23k ist der Einlangens- bzw. Zugangstag
  festgehalten). **Gegenbeispiel:** Absendung am 10. 1. 2029, Einlangen am 11. 1. 2029: wer den Absendetag einsetzt, bekommt eine
  Hemmung, obwohl die Frist abgelaufen war. **Vorschlag:** Feld, Frage und Fall auf „Einlangen“ stellen.

### 3.2 Überschneidende Hemmungen doppelt gezählt, als feste Antwort

* `endeUnter`, Lesart „Zusammentreffen beider Hemmungen“. **Gegenbeispiel:** Wiederaufnahme vom 1. 12. 2028 bis 1. 3. 2029 (90 Tage),
  Aufforderung am 1. 12. 2028: Das Modell hängt 180 Tage an und sagt bis in den Juli 2029 „nicht verjährt“; ohne Doppelzählung ist die
  Frist im April abgelaufen. Kein Satz zeigt den Unterschied (AGENTS.md verlangt das bei fest verdrahteter Lesart).
* **Vorschlag:** Zwischen beiden Enden `offen`, oder wenigstens ein Satz mit diesem Beispiel.

### 3.3 `rueckersatz = .befugt` ohne die Schranken aus dem AHG

* `StEG/Verfahren.lean`, `rueckersatz`, `befugt`. § 7 Satz 2 erklärt §§ 3, 4, 5 AHG für anwendbar; § 3 Abs 3 AHG etwa beschränkt die
  Haftung bei Kollegialorganen auf bestimmte Stimmführer. Der Docstring nennt nur „Höhe und Verjährung“. §§ 4 und 5 AHG wurden hier
  nicht gelesen. **Gegenbeispiel:** Mitglied eines Senats, das nicht für den Beschluss gestimmt hat, mit `⟨true, true, .grob⟩`.
* **Vorschlag:** Schranken lesen; als Annahme im Docstring nennen oder als Eingabe führen.

### 3.4 `pruefeAb` gibt auch für unveränderte Regeln `none`

* § 14 Abs 3 nennt nur § 2 Abs 1 Z 2, § 3 Abs 1 Z 3 bis 5, Abs 2, 3 und § 5 Abs 2. Für Z 1 und Z 3 (mit § 4, § 10) sagt das Modell bei
  Beginn vor 2011 trotzdem nichts. **Gegenbeispiel:** `pruefeAb ⟨2010,12,31⟩ { muster with bindend := true } .gesetzwidrig = none`.
  Ehrlich, aber enger als nötig; mindestens als eigene Einschränkung benennen (Übergang nach § 14 Abs 1 und 2 beachten).

### 3.5 Anrechnung bei Wiederaufnahme mit Freispruch

* `StEG/Hoehe.lean`, `rahmen`. § 3 Abs 1 Z 1 nennt die Wiederaufnahme nur „mit einer nachfolgenden milderen Strafe oder weniger
  belastenden Maßnahme“. `rahmen` kennt keine Haftart; die Lesart im Kopf sagt zum Freispruch nach Wiederaufnahme nichts.
  **Vorschlag:** Im Docstring von `angerechnet` sagen, dass in diesem Fall die Z 1 nach dem Wortlaut nicht greift (bzw. offen ist).

### 3.6 § 11 Abs 1 Satz 1 und 4

* Aufschub von Erklärung und Zahlung und Unterbrechung des Rechtsstreits sind weder modelliert noch unter „Nicht modelliert“ genannt
  (Satz 1 steht im Kopf als Zitat). **Vorschlag:** ergänzen.

## Klasse 4: Unschärfen

* `StEG/Verfahren.lean`, Lesart „Zusammentreffen“: `klagefristEnde` gibt es hier nicht (gemeint `endeUnter`/`klagefrist`).
* „Fall 6.24“ ist doppelt vergeben (auch `AustrianLawLean/Faelle/Wettlokal.lean`).
* `StEG/Anspruch.lean`, Befund „Ein Anspruch setzt voraus, dass kein Ausschluss greift“: gilt nur für § 3 Abs 1 Z 2 bis 5, nicht für
  Z 1, § 3 Abs 2 und § 4.
* Unmögliche Eingaben werden still verrechnet: `ausgang := .freispruch` mit `diversion := true`; Zustellung der Antwort vor der
  Aufforderung.
* `StEG/Hoehe.lean`, `ganz_angerechnet_nichts`: als Rechtsprechungssatz bezeichnet, entfaltet aber nur die Subtraktion; als
  „ausgewiesen“ kennzeichnen.

## Ohne Fund

§ 2 Abs 1 Z 1 bis 3 samt § 10, die Zuordnung der Ausschlüsse Z 2 bis 5 zu den Haftarten, § 3 Abs 2 und § 4 (`minderung`), § 5 Abs 2
Grenzen auf beiden Seiten, § 9 Abs 2, § 11 Abs 1 Satz 3 und Abs 2, die Grenze in § 14 Abs 3, die Behandlung der offenen Eindeutigkeit
der Antwort. Die geprüften Rechtssatzzitate (RS0122965, RS0131057, RS0131058, RS0123973, RS0123972, RS0087692, RS0124097, RS0134100,
RS0126070, RS0126596) stimmen mit den gespeicherten Texten überein. Alle Fragen beginnen mit Ja oder Nein.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 Hemmung und Mindestjahr | Als offene Lesart geführt: `endeUnter` rechnet mit und ohne Hemmung des Mindestjahrs, `klagefrist` ist dazwischen offen (`beispiel_mindestjahr_offen`, `mitgehemmt_nie_frueher`). Nicht einseitig nach dem Vorschlag entschieden, weil § 8 die Frage nicht regelt. Das AHG-Modell ist nicht Teil dieses Pakets und bleibt zu prüfen. |
| 1.2 Umkehrschluss zu § 6 | `verfuegungWirksam` ersetzt durch `nachParagraph6Unwirksam`; `false` sagt nur, dass § 6 nicht greift. |
| 2.1 Name und Befund zum Unterbringungsantrag | Satz heißt `unterbringung_abgewiesen_ungerechtfertigt`, Docstring und Befund nennen die offenen Ausschlüsse. |
| 2.2 RS0122965 T1 | Rechtssatz im Kopf von `Verfahren.lean`; Frage nennt die Rechtskraft des Freispruchs und setzt `rechtskraft`. |
| 2.3 „nicht fortgeführt“ | Ersetzt durch „1 Ob 116/17s ist davon abgewichen“. |
| 2.4 Variante im Fall | Ausschluss auf die ungerechtfertigte Haft beschränkt; die gesetzwidrige bleibt offen. |
| 3.1 Aufforderung | Feld ist der Tag des Zugangs, als Lesart genannt. |
| 3.2 Überschneidende Hemmungen | Ein Tag hemmt nur einmal: `wiederaufnahmeTage` zählt nur Tage, die nicht schon durch die Aufforderung gehemmt sind. |
| 3.3 Schranken des AHG | `befugt` ausdrücklich als Befugnis dem Grunde nach; §§ 3 bis 5 AHG nicht geprüft, unter „Nicht modelliert“. Die Bestimmungen wurden nicht gelesen. |
| 3.4 `pruefeAb` | Gesetzwidrige Haft ab Beginn 1. 1. 2005, die geänderten Fälle ab 1. 1. 2011; Beispiele beidseitig. |
| 3.5 Anrechnung bei Freispruch nach Wiederaufnahme | Als Eingabekonvention zu `rahmen` in `Hoehe.lean` genannt. |
| 3.6 § 11 Abs 1 Satz 1 und 4 | Unter „Nicht modelliert“ genannt. |
| 4 | Alter Name entfernt; der Fall ist jetzt 6.25; Befund auf Z 2 bis 5 beschränkt; `ganz_angerechnet_nichts` als ausgewiesen gekennzeichnet. Widersprüchliche Eingaben (Freispruch mit Diversion, Antwort vor der Aufforderung) fängt das Modell weiterhin nicht ab: offen. |

Mutationstest nach den Änderungen (`tools/mutiere.py`, die drei Module): Überlebt haben nur gleichwertige Mutanten (Ersatzwert 0 oder 1 innerhalb eines `max`, vertauschte Argumente von `max`, Eindeutigkeit ohne Antwort, die nie gelesen wird).
